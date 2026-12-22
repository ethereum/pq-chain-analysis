---
id: cerc20immutable-cdea28bb-signed-shortcut-lost
format: 2
title: Cozy protection token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  name: CErc20Immutable
  code: verified
  code_url: https://etherscan.io/address/0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988#code
  copies: 20
  family: 1af978b4357da3029f9f9d34afe25dfe
  upgradeable: 'no'
  admin: '0x1725d89c5cf12f1e9423dc21fdadc81c491a868b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit for any holder account that moves to real code.
evidence_level: source
checks:
- id: name
  call: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  fn: name()(string)
  is: Cozy-USDC-6-Convex Curve tBTC Trigger
  says: the token's name is a Cozy protection token
  for:
  - what
- id: supply
  call: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: permit-ok
  call: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cbd2bc51611d1c055342cca469234cc50f603d7b000553addc4070ad1139f3b4644cc70429a94e1222e2fa2afea1fdfb75e82fa1ca5902038d943e351072d678e'
  is: 0x
  says: a permit signed with ECDSA by the owner named in the call is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  data: '0xd505accf000000000000000000000000222222222222222222222222222222222222222200000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cbd2bc51611d1c055342cca469234cc50f603d7b000553addc4070ad1139f3b4644cc70429a94e1222e2fa2afea1fdfb75e82fa1ca5902038d943e351072d678e'
  reverts_with: Invalid signature
  says: 'the same signature for another owner is rejected: the recovered address must be the owner'
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  fn: approve(address,uint256)
  says: the direct approve function exists
  for:
  - action
  - what
- id: no1271
  selector: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call in the code
  for:
  - notes
- id: permit-src
  source: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  file: contracts/CToken.sol
  line: 261
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "Invalid signature");
  says: permit requires the recovered address to be the owner
  for:
  - evidence-1
  - justification
- id: approve-src
  source: '0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988'
  file: contracts/CToken.sol
  line: 205
  has: function approve(address spender, uint256 amount) external returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cdea28bb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Cozy protection token (CErc20Immutable, verified on Blockscout after the study): permit requires
    the address ECDSA recovers to be the named owner (CToken.sol line 261), shown also by two simulated calls at
    the block, and approve (line 205) is the direct path; no ERC-1271 selector. A holder whose account takes real
    code loses only permit: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. No tokens exist
    at the block (totalSupply 0). The refuter agreed. When filing, the local gate found the name now readable; the
    reader refreshed the dossier''s facts with the tool''s own reader (verified, name CErc20Immutable) and, after
    the model check rejected the card''s ''unverified'' wording, rewrote the evidence and notes on the verified
    source; the card is now confirmed on source evidence.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ecrecover result to be the named owner (CToken.sol:261, both simulated permits as stated); approve (CToken.sol:205) is the direct path; no ERC-1271; code now verified"
  claims: "c9f2b1ebfca48aa6e9d13b44e97c58eff598d112b026dae17839076f5f320f8e"
related: []
---

## What happens

This Cozy protection token lets a holder approve a spender with a signed permit, checked against the holder named in the call. A holder whose account takes real code can no longer use permit; approve still works. No tokens exist at the block.

## Evidence

- [permit](https://eth.blockscout.com/address/0xcdea28bb9e923ab33cbc5cf2652b98d700d8f988?tab=contract) requires the address ECDSA recovers to be the named holder (CToken.sol line 261); approve needs no signature (line 205).

## Reviewer notes

### Mechanism

Verified on Blockscout after the study (CErc20Immutable). permit (CToken.sol, line 261) builds an EIP-712 digest with domain (name, chainId, verifyingContract), recovers the signer and requires it to equal the owner argument, else reverts 'Invalid signature'. A simulated permit signed by the key 0x...01 for its own address succeeds; the same signature with another owner reverts. approve (0x095ea7b3) is the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the code.
- Ruled out: a gas amount fixed for the recovery: the scanner found no constant gas, and the simulated permit succeeds through the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
