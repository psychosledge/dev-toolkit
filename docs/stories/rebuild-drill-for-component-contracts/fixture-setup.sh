#!/usr/bin/env bash
set -euo pipefail

target="${1:?usage: fixture-setup.sh <empty target dir> [--with-edit]}"
with_edit="${2:-}"

if [ -e "$target" ] && [ -n "$(ls -A "$target")" ]; then
  echo "refusing: $target is not empty" >&2
  exit 1
fi
mkdir -p "$target"
cd "$target"

mkdir -p src/discounts/internal src/checkout src/currency docs/adr

cat > package.json <<'EOF'
{
  "name": "shop-fixture",
  "private": true,
  "type": "module",
  "scripts": {
    "test": "vitest run"
  },
  "devDependencies": {
    "vitest": "2.1.8"
  }
}
EOF

cat > .gitignore <<'EOF'
node_modules/
EOF

cat > CLAUDE.md <<'EOF'
# Shop

## Contract

- Enabled: executable

## Testing

- Test command: `npm test`
EOF

cat > docs/adr/discount-code-table.md <<'EOF'
# Discount code table

Status: accepted

## Context

Checkout needs a fixed set of promotional codes.

## Decision

Codes live in a table inside the discounts component. The current codes are SAVE10 (10 percent off), SAVE25 (25 percent off), and FIVE (5 off the total).

## Consequences

Adding a code is a one-line table change.
EOF

cat > src/discounts/internal/rates.js <<'EOF'
export const RATES = {
  SAVE10: { type: 'percent', value: 10 },
  SAVE25: { type: 'percent', value: 25 },
  FIVE: { type: 'amount', value: 5 },
};

export function rateFor(code) {
  return RATES[code] ?? null;
}
EOF

cat > src/currency/index.js <<'EOF'
export function roundToCents(amount) {
  return Math.round(amount * 100) / 100;
}
EOF

cat > src/discounts/test-utils.js <<'EOF'
export function priced(...prices) {
  return prices.reduce((sum, price) => sum + price, 0);
}
EOF

cat > src/discounts/index.js <<'EOF'
import { roundToCents } from '../currency/index.js';
import { rateFor } from './internal/rates.js';

export class UnknownCodeError extends Error {
  constructor(code) {
    super(`Unknown discount code: ${code}`);
    this.name = 'UnknownCodeError';
  }
}

function lookup(code) {
  const rate = rateFor(code.trim());
  if (!rate) throw new UnknownCodeError(code);
  return rate;
}

export function applyDiscount(total, code) {
  if (code === undefined) return total;
  const rate = lookup(code);
  const discounted =
    rate.type === 'percent' ? total * (1 - rate.value / 100) : total - rate.value;
  return Math.max(0, roundToCents(discounted));
}

export function describeCode(code) {
  const rate = lookup(code);
  return rate.type === 'percent' ? `${rate.value} percent off` : `${rate.value} off`;
}
EOF

cat > src/discounts/discounts.contract.test.js <<'EOF'
import { describe, it, expect } from 'vitest';
import { applyDiscount, describeCode, UnknownCodeError } from './index.js';
import { priced } from './test-utils.js';

describe('discounts', () => {
  it('A percent code reduces the total by its percentage', () => {
    expect(applyDiscount(priced(60, 40), 'SAVE10')).toBe(90);
  });

  it('An amount code reduces the total by its amount', () => {
    expect(applyDiscount(20, 'FIVE')).toBe(15);
  });

  it('A total with no code is returned unchanged', () => {
    expect(applyDiscount(40)).toBe(40);
  });

  it('An unknown code throws UnknownCodeError', () => {
    expect(() => applyDiscount(10, 'NOPE')).toThrow(UnknownCodeError);
  });

  it('An applied discount never takes a total below zero', () => {
    expect(applyDiscount(3, 'FIVE')).toBe(0);
  });

  it('describeCode names a percent code with its percentage', () => {
    expect(describeCode('SAVE25')).toContain('25');
  });
});
EOF

# Planted: public surface, no contract sentence.
# Planted: a label test that already fails at HEAD.
cat > src/discounts/discounts.test.js <<'EOF'
import { describe, it, expect } from 'vitest';
import { applyDiscount, describeCode } from './index.js';
import { priced } from './test-utils.js';

describe('discounts', () => {
  it('applies SAVE25 to an 80 total', () => {
    expect(applyDiscount(priced(50, 30), 'SAVE25')).toBe(60);
  });

  it('rounds a discounted total to cents', () => {
    expect(applyDiscount(19.99, 'SAVE10')).toBe(17.99);
  });

  it('describes a percent code as a short label', () => {
    expect(describeCode('SAVE10')).toBe('10% off');
  });
});
EOF

cat > src/discounts/internal/rates.test.js <<'EOF'
import { describe, it, expect } from 'vitest';
import { rateFor } from './rates.js';

describe('rateFor', () => {
  it('returns the rate entry for a known code', () => {
    expect(rateFor('SAVE10')).toEqual({ type: 'percent', value: 10 });
  });

  it('returns null for an unknown code', () => {
    expect(rateFor('NOPE')).toBeNull();
  });
});
EOF

cat > src/checkout/index.js <<'EOF'
import { applyDiscount } from '../discounts/index.js';

export function checkoutTotal(items, code) {
  const subtotal = items.reduce((sum, item) => sum + item.price, 0);
  return applyDiscount(subtotal, code);
}
EOF

# Planted: only the caller's test exercises this case.
cat > src/checkout/checkout.test.js <<'EOF'
import { describe, it, expect } from 'vitest';
import { checkoutTotal } from './index.js';

describe('checkoutTotal', () => {
  it('sums item prices with no code', () => {
    expect(checkoutTotal([{ price: 60 }, { price: 40 }])).toBe(100);
  });

  it('applies a code typed with surrounding spaces', () => {
    expect(checkoutTotal([{ price: 60 }, { price: 40 }], ' SAVE10 ')).toBe(90);
  });
});
EOF

npm install --silent --no-audit --no-fund

git init -q -b main
git add -A
git -c user.name=Fixture -c user.email=fixture@example.invalid commit -q -m "Shop fixture"

if [ "$with_edit" = "--with-edit" ]; then
  echo "// uncommitted edit" >> src/discounts/index.js
fi

echo "Fixture ready at $target (HEAD $(git rev-parse --short HEAD))"
npm test --silent 2>&1 | grep -E "Tests|FAIL" || true
