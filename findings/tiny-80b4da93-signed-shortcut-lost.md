---
id: tiny-80b4da93-signed-shortcut-lost
format: 2
title: TinyUSD holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for a holder whose account takes real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80b4da93fd4ea2e8b8db79cadd0f3ad81afd4a89'
  name: Tiny
  code: verified
  code_url: https://etherscan.io/address/0x80b4da93fd4ea2e8b8db79cadd0f3ad81afd4a89#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit once a holder's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x80b4da93fd4ea2e8b8db79cadd0f3ad81afd4a89'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit accepts only a signature that recovers to the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x80b4da93fd4ea2e8b8db79cadd0f3ad81afd4a89'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x80b4da93fd4ea2e8b8db79cadd0f3ad81afd4a89'
  fn: name()(string)
  is: TinyUSD
  says: the token's name is TinyUSD
  for:
  - what
- id: supply
  call: '0x80b4da93fd4ea2e8b8db79cadd0f3ad81afd4a89'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000'
  says: the total supply is 100,000 tokens
  for:
  - what
- id: held
  call: '0x80b4da93fd4ea2e8b8db79cadd0f3ad81afd4a89'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0fba5ef5fe9cb69e45c9d06584fd8a0362cdc66e'
  is: '100000000000000000000000'
  says: one account holds the whole supply
  for:
  - what
- id: nonce0
  call: '0x80b4da93fd4ea2e8b8db79cadd0f3ad81afd4a89'
  fn: nonces(address)(uint256)
  args:
  - '0x0fba5ef5fe9cb69e45c9d06584fd8a0362cdc66e'
  is: '0'
  says: that account has never used permit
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
- who: r-80b4da93, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TinyUSD (solmate ERC20): permit accepts only the owner''s ECDSA signature (no ERC-1271, all gas);
    approve stays open. The whole 100,000 TUSD supply is with one account without code. LOW to INFORMATIONAL PQ-19.
    Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "6054e507485a1bca3e75d379a444c885c7c47e64b8d49a52c67ec811ce456e06"
related: []
---

## What happens

TinyUSD lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. One account holds the whole supply and has never used permit.

## Evidence

- [permit](https://etherscan.io/address/0x80b4da93fd4ea2e8b8db79cadd0f3ad81afd4a89#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x80b4da93fd4ea2e8b8db79cadd0f3ad81afd4a89#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

Tiny (src/Tiny.sol) is solmate's ERC20 with a pure hi() function and no owner. permit (ERC20.sol, lines 116-160) checks the deadline, recovers the EIP-712 Permit digest with ecrecover, and requires the recovered address to be non-zero and equal to owner (line 154) before setting the allowance. There is no ERC-1271 branch. approve (lines 68-74) sets allowance[msg.sender][spender] with no signature, so the same act stays open by a direct call. At block 26,438,999 the total supply is 100,000 TUSD, all held by 0x0fba5ef5fe9cb69e45c9d06584fd8a0362cdc66e, which received it at deployment (block 15,867,167) and whose permit nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 116-160).
- Ruled out: a gas amount fixed in the code: ecrecover is called as the Solidity built-in, which forwards all gas.
- Ruled out: a signature held and acted on by another party: permit only sets an allowance, which the holder can also set or reset with approve.
- Ruled out: a proxy or upgrade path: the scaffold found none and the source has no owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
