---
id: gobridgemanager-v1-274df598-rotate-signer-before-migrating
format: 2
title: GoBridge fee quotes fail if its ops signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an ops signer moves to real code, and the admin can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x274df598aca76e85a7a3a3c5a09ce076cded3eae'
  name: GoBridgeManager_V1
  code: verified
  code_url: https://etherscan.io/address/0x274df598aca76e85a7a3a3c5a09ce076cded3eae#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the ops role to a new key with setOPSAdmin before moving any fee-quote signer's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x274df598aca76e85a7a3a3c5a09ce076cded3eae'
  file: src/GoBridgeManager_V1.sol
  lines:
  - 460
  - 461
  has: if (!hasRole(OPS_ADMIN_ROLE, signer)) revert ErrBadSignature();
  says: the quote's signer is recovered with ECDSA and must hold the ops role
  for:
  - evidence-1
  - justification
  - what
- id: callsite
  source: '0x274df598aca76e85a7a3a3c5a09ce076cded3eae'
  file: src/GoBridgeManager_V1.sol
  line: 266
  has: _verifyFeeQuote(feeQuote, uint64(block.chainid), request.destChainId);
  says: initiateBridge checks the fee quote on every request
  for:
  - evidence-1
  - what
- id: setops
  source: '0x274df598aca76e85a7a3a3c5a09ce076cded3eae'
  file: src/GoBridgeManager_V1.sol
  lines:
  - 162
  - 165
  has: function setOPSAdmin(address setter, bool allow) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin grants or revokes the ops role
  for:
  - action
  - evidence-2
  - justification
- id: unpause
  source: '0x274df598aca76e85a7a3a3c5a09ce076cded3eae'
  file: src/GoBridgeManager_V1.sol
  line: 233
  has: function unpause() external onlyRole(GUARDIAN_ROLE) { _unpause(); }
  says: a guardian can unpause
  for:
  - what
- id: paused
  call: '0x274df598aca76e85a7a3a3c5a09ce076cded3eae'
  fn: paused()(bool)
  is: true
  says: the bridge is paused at the block
  for:
  - what
- id: admin-role
  call: '0x274df598aca76e85a7a3a3c5a09ce076cded3eae'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa251901e8b9a88df46ce1e69ba0f5f6891206977'
  is: true
  says: the Safe holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: guardian-role
  call: '0x274df598aca76e85a7a3a3c5a09ce076cded3eae'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  - '0xa251901e8b9a88df46ce1e69ba0f5f6891206977'
  is: true
  says: the Safe holds the guardian role
  for:
  - what
- id: safe-version
  call: '0xa251901e8b9a88df46ce1e69ba0f5f6891206977'
  fn: VERSION()(string)
  is: 1.4.1
  says: the admin is a Safe 1.4.1
  for:
  - evidence-2
- id: ops-4fcf
  call: '0x274df598aca76e85a7a3a3c5a09ce076cded3eae'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7281a06530430c928fbd948f9c020be986527f437101783d53aeb9ba7cc0d064'
  - '0x4fcf369f63ad85e95994ebfe1f5e4287f005d550'
  is: true
  says: the deployer holds the ops role
  for:
  - evidence-3
- id: code-4fcf
  code: '0x4fcf369f63ad85e95994ebfe1f5e4287f005d550'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the deployer's account holds an EIP-7702 delegation, not real code
  for:
  - evidence-3
- id: deploy-tx
  tx: '0x53e5aa43f913a231a0d0661d200fe2b3d64225023f935b9a70ed3b71d02e08e9'
  to: null
  ok: true
  says: the creation transaction, sent by 0x4fcf..., which emitted the role grants to the Safe
  for:
  - evidence-3
- id: rvm-id
  storage: '0x274df598aca76e85a7a3a3c5a09ce076cded3eae'
  slot: '0x4'
  is: '0x0000000000000000000000004fcf369f63ad85e95994ebfe1f5e4287f005d550'
  says: rvm_id, which the constructor sets to the deployer (msg.sender), is 0x4fcf...
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-274df598, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: ops-role quote signer checked by ECDSA only; admin Safe can grant the role anew;
    paused but reopenable; INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyFeeQuote (src/GoBridgeManager_V1.sol:460-461) requires an ECDSA signer with the ops role, called at line 266; setOPSAdmin (162-165) lets the admin Safe rotate it."
  claims: "1e322317ba747443352943c0fb1dc8e9b995c8495e669442dfb25a04d8993261"
related: []
---

## What happens

This bridge accepts a new bridge request only with a fee quote signed by an account that holds its ops role, checked with ECDSA. If that account moves to real code, its quotes stop verifying; an EIP-7702 delegation keeps working. The bridge is paused at this block; its guardian can unpause it.

## Evidence

- [_verifyFeeQuote](https://etherscan.io/address/0x274df598aca76e85a7a3a3c5a09ce076cded3eae#code) recovers the quote's signer with ECDSA and requires the ops role; initiateBridge always calls it.
- [setOPSAdmin](https://etherscan.io/address/0x274df598aca76e85a7a3a3c5a09ce076cded3eae#code) lets the admin, a Safe at 0xa251901e8b9a88df46ce1e69ba0f5f6891206977, grant or revoke the ops role.
- The ops role is held by [0x4fcf369f63ad85e95994ebfe1f5e4287f005d550](https://etherscan.io/address/0x4fcf369f63ad85e95994ebfe1f5e4287f005d550), the deployer, an account with an EIP-7702 delegation.

## Reviewer notes

### Mechanism

initiateBridge (lines 243-320) calls _verifyFeeQuote (line 266) on every request. _verifyFeeQuote (lines 446-462) builds an EIP-712 digest of the quote, recovers the signer with OpenZeppelin ECDSA.recover (line 460) and reverts unless that address holds OPS_ADMIN_ROLE (line 461). Under EIP-8151 a signer whose account has real code recovers nothing, so its quotes revert with ErrBadSignature and no new bridge request can start until another ops key signs. setOPSAdmin (lines 162-165), callable by DEFAULT_ADMIN_ROLE, grants or revokes OPS_ADMIN_ROLE; grantRole does the same. At the block DEFAULT_ADMIN_ROLE is held by the Safe 0xa251... (1.4.1, threshold 1), which also holds GUARDIAN_ROLE and OPS_ADMIN_ROLE; the deployer 0x4fcf... (an EOA with an EIP-7702 delegation) holds OPS_ADMIN_ROLE only. The contract is paused (paused() true); the guardian can unpause (line 233). finalizeBridge (lines 326-439) takes no signature: it is gated by the Reactive callback sender list. The source nonce is 8 (slot 9), so eight requests were started.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifyFeeQuote uses ECDSA.recover only (lines 459-461).
- Ruled out: a direct path that skips the quote: initiateBridge calls _verifyFeeQuote unconditionally (line 266); an ops holder calling it itself still needs a signed quote.
- Ruled out: a rated issue: no fixed gas amount (OpenZeppelin ECDSA uses a plain staticcall through ecrecover); a quote is checked when the user submits it, and a failed check only reverts that request, so nothing already acted on is voided.
- Ruled out: the users' Permit2 signatures: those are checked by Permit2, not by this contract.
- Ruled out: copies: the code-copies table lists this address alone for its code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
