---
id: hooktoken-1e21ca28-signed-shortcut-lost
format: 2
title: Hook holders lose signed approvals after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose permit under EIP-8151 but can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e21ca282fd415c975adef3fb8afb5641f6dd07f'
  name: HookToken
  code: verified
  code_url: https://etherscan.io/address/0x1e21ca282fd415c975adef3fb8afb5641f6dd07f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe5cf73f96f57d56d6e44bd82d8af95727a2fab04'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to switch to direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x1e21ca282fd415c975adef3fb8afb5641f6dd07f'
  file: https://github.com/Vectorized/solady/blob/v0.1.26/src/tokens/ERC20.sol
  lines:
  - 389
  - 469
  has: if iszero(eq(mload(returndatasize()), owner))
  says: permit checks deadline and holder recovery before storing the allowance; it has no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1e21ca282fd415c975adef3fb8afb5641f6dd07f'
  file: https://github.com/Vectorized/solady/blob/v0.1.26/src/tokens/ERC20.sol
  lines:
  - 186
  - 212
  has: mstore(0x00, caller())
  says: approve writes the caller's allowance without recovery; Permit2's fixed allowance restriction also applies
  for:
  - action
  - evidence-2
  - justification
  - what
- id: trading
  call: '0x1e21ca282fd415c975adef3fb8afb5641f6dd07f'
  fn: tradingOpen()(bool)
  is: true
  says: Trading is open at the pinned block
  for:
  - what
- id: supply
  call: '0x1e21ca282fd415c975adef3fb8afb5641f6dd07f'
  fn: totalSupply()(uint256)
  is: 2000000000000000000000000
  says: This address has issued token supply
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1e21ca28, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: HookToken inherits permit and approve without overriding either; both share the Permit2 allowance
    restriction and no trading gate. Pinned supply and trading state support the deployed token notice. PQ-19 INFORMATIONAL
    depends on holder migration; prepare direct approvals. Author and refuter agree; no corrections or replay claim.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Inherited permit uses uncapped recovery and shares allowance storage and Permit2 restrictions with direct approve; pinned supply and trading state match the notice."
  claims: "ce14fd73bf8d186b603c4a99fd3223430371175bebde0ca9798074ca11d18c7f"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Inherited permit uses uncapped recovery and shares allowance storage and Permit2 restrictions with direct approve; pinned supply and trading state match the notice."
  claims: "ce14fd73bf8d186b603c4a99fd3223430371175bebde0ca9798074ca11d18c7f"
related: []
---

## What happens

Hook sets allowances through signed permits or direct approvals; trading is open. Under EIP-8151, holders moving to real code lose permit but keep direct approve calls. EIP-7702 delegations keep the signed path.

## Evidence

- [permit](https://etherscan.io/address/0x1e21ca282fd415c975adef3fb8afb5641f6dd07f#code) checks recovery against the holder before storing allowance.
- [approve](https://etherscan.io/address/0x1e21ca282fd415c975adef3fb8afb5641f6dd07f#code) stores the caller's allowance without a signature.

## Reviewer notes

### Mechanism

HookToken inherits Solady ERC20 without overriding permit or approve. permit checks deadline, hashes the current holder nonce and domain, calls recovery with gas(), compares the result to owner, and updates nonce and allowance. An empty recovery response for a migrated holder fails this comparison. approve writes the caller's allowance directly. Both functions retain the same special restriction on Permit2 allowance changes. Neither calls the transfer hook. HookToken's transfer gate is open at the block; totalSupply is 2000000000000000000000000. No signature simulation or fork replay was performed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 alternative: the inherited permit body uses recovery, not a contract signature callback.
- Ruled out: Fixed recovery gas: the source forwards gas(), not a fixed 3000-gas budget.
- Ruled out: Closed approval path: neither approve nor permit invokes the trading hook; tradingOpen also reads true.
- Ruled out: Implementation-only address: the scaffold identifies no proxy, and this address has nonzero token supply.
- Ruled out: Permit2 exception applies equally to approve and permit; direct approval is not claimed to change Permit2's fixed infinite allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
