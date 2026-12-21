---
id: scusds-aad5ae26-signed-shortcut-lost
format: 2
title: Permit approvals recover the owner with ecrecover
status: confirmed
severity: INFORMATIONAL
justification: permit recovers with ecrecover and compares with the owner; approve sets the same allowance directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaad5ae2696d5e119cc96eafc9f829515828d147a'
  name: scUSDS
  code: verified
  code_url: https://etherscan.io/address/0xaad5ae2696d5e119cc96eafc9f829515828d147a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xaad5ae2696d5e119cc96eafc9f829515828d147a'
  file: src/steth/scUSDS.sol
  has: contract scUSDS is ERC4626
  says: the contract is declared scUSDS
  line: 16
  for:
  - name
- id: permit-head
  source: '0xaad5ae2696d5e119cc96eafc9f829515828d147a'
  file: lib/solmate/src/tokens/ERC20.sol
  has: function permit(
  says: permit is declared in the token base
  line: 116
  for:
  - what
- id: permit-body
  source: '0xaad5ae2696d5e119cc96eafc9f829515828d147a'
  file: lib/solmate/src/tokens/ERC20.sol
  has: ecrecover(
  says: the whole permit function recovers with ecrecover
  lines:
  - 116
  - 160
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xaad5ae2696d5e119cc96eafc9f829515828d147a'
  file: lib/solmate/src/tokens/ERC20.sol
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit requires the deadline not to have passed
  line: 125
  for:
  - notes
- id: compare
  source: '0xaad5ae2696d5e119cc96eafc9f829515828d147a'
  file: lib/solmate/src/tokens/ERC20.sol
  has: recoveredAddress == owner
  says: the recovered address is compared with the owner argument
  line: 154
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0xaad5ae2696d5e119cc96eafc9f829515828d147a'
  file: lib/solmate/src/tokens/ERC20.sol
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets the allowance
  line: 156
  for:
  - justification
  - what
- id: approve-head
  source: '0xaad5ae2696d5e119cc96eafc9f829515828d147a'
  file: lib/solmate/src/tokens/ERC20.sol
  has: function approve(address spender, uint256 amount)
  says: approve is declared in the same base
  line: 68
  for:
  - what
- id: approve-act
  source: '0xaad5ae2696d5e119cc96eafc9f829515828d147a'
  file: lib/solmate/src/tokens/ERC20.sol
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance
  line: 69
  for:
  - justification
  - what
- id: no-1271
  selector: '0xaad5ae2696d5e119cc96eafc9f829515828d147a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code does not contain the ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: supply
  call: '0xaad5ae2696d5e119cc96eafc9f829515828d147a'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: valid
  call: '0xaad5ae2696d5e119cc96eafc9f829515828d147a'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c7038615ae64c7cb6286d5ffde1ef256640150c8035587f3ecc1d6f161fdbe83d3be0da71e4b692b0bf70618101758670df2aded2cfd5ffa50f1575c0069113a5'
  is: 0x
  says: permit called with a signature of a throwaway key over its owner argument returns
  for:
  - what
- id: changed
  call: '0xaad5ae2696d5e119cc96eafc9f829515828d147a'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e9ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c7038615ae64c7cb6286d5ffde1ef256640150c8035587f3ecc1d6f161fdbe83d3be0da71e4b692b0bf70618101758670df2aded2cfd5ffa50f1575c0069113a5'
  reverts_with: INVALID_SIGNER
  says: the same call with the value changed by one reverts with INVALID_SIGNER
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xaad5ae26, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers with ecrecover and compares with the owner; approve sets
    the same allowance directly.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit-body/compare/act (ERC20.sol 116-160, 154, 156) and approve-head/approve-act (68-69) cover both halves; no override of permit/approve in the source; no-1271, supply 0, valid and changed calls match the text; permit is stated live by the differential and no balance by supply 0."
  claims: "9b2133748b4f82b8e9d37a1c6721311856cbc0bdfaf2573100bd84d6598f10e6"
related: []
---

## What happens

permit recovers the signer with ecrecover and requires the recovered address to equal the owner it is given, then sets the allowance. approve sets the caller's allowance directly. The code has no ERC-1271 selector. Total supply reads 0. A valid permit call returns; with its value changed it reverts.

## Evidence

- [permit](https://etherscan.io/address/0xaad5ae2696d5e119cc96eafc9f829515828d147a#code) recovers the signer with ecrecover and compares it with the owner.

## Reviewer notes

### Mechanism

permit-body: permit recovers with ecrecover; compare: it requires the recovered address to equal owner; deadline: it requires the deadline not passed; act: it sets the allowance; approve-act: approve sets the caller's allowance; no-1271: the selector is absent; valid and changed: a differential of one changed argument.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: permit-body, no-1271: no ERC-1271 selector in the runtime code, recovery by ecrecover in permit-body.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
