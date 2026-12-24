---
id: gobridgemanager-v1-274df598-signer-key
format: 2
title: "GoBridge accepts fee quotes signed with one ECDSA key"
status: candidate
severity: LOW
justification: "A forged quote only changes the fee on the caller's own transfer; the admin Safe can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x274df598aca76e85a7a3a3c5a09ce076cded3eae"
  name: "GoBridgeManager_V1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x274df598aca76e85a7a3a3c5a09ce076cded3eae#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Check a post-quantum signature on fee quotes in the next version of this contract."
evidence_level: source
checks:
- id: "verify"
  source: "0x274df598aca76e85a7a3a3c5a09ce076cded3eae"
  file: "src/GoBridgeManager_V1.sol"
  lines: [460, 461]
  has: "if (!hasRole(OPS_ADMIN_ROLE, signer)) revert ErrBadSignature();"
  says: "the quote's signer is recovered with ECDSA and must hold the ops role"
  for:
  - evidence-1
  - what
- id: "callsite"
  source: "0x274df598aca76e85a7a3a3c5a09ce076cded3eae"
  file: "src/GoBridgeManager_V1.sol"
  line: 266
  has: "_verifyFeeQuote(feeQuote, uint64(block.chainid), request.destChainId);"
  says: "initiateBridge checks the fee quote on every request"
  for:
  - evidence-1
  - what
- id: "unpause"
  source: "0x274df598aca76e85a7a3a3c5a09ce076cded3eae"
  file: "src/GoBridgeManager_V1.sol"
  line: 233
  has: "function unpause() external onlyRole(GUARDIAN_ROLE) { _unpause(); }"
  says: "a guardian can unpause"
  for:
  - what
- id: "paused"
  call: "0x274df598aca76e85a7a3a3c5a09ce076cded3eae"
  fn: "paused()(bool)"
  is: true
  says: "the bridge is paused at the block"
  for:
  - what
- id: "guardian-role"
  call: "0x274df598aca76e85a7a3a3c5a09ce076cded3eae"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041", "0xa251901e8b9a88df46ce1e69ba0f5f6891206977"]
  is: true
  says: "the Safe holds the guardian role"
  for:
  - what
- id: "admin-role"
  call: "0x274df598aca76e85a7a3a3c5a09ce076cded3eae"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xa251901e8b9a88df46ce1e69ba0f5f6891206977"]
  is: true
  says: "the Safe holds the default admin role"
  for:
  - justification
  - action
- id: "setops"
  source: "0x274df598aca76e85a7a3a3c5a09ce076cded3eae"
  file: "src/GoBridgeManager_V1.sol"
  lines: [162, 165]
  has: "function setOPSAdmin(address setter, bool allow) external onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: "the default admin grants or revokes the ops role"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- gobridgemanager-v1-274df598-rotate-signer-before-migrating
---

## What happens

This bridge starts a transfer only with a fee quote signed by its fee service, checked with ECDSA. A quantum attacker who derives that key can quote itself a lower fee. The signature releases nothing, so users' funds are not exposed through it.

## Evidence

- [_verifyFeeQuote](https://etherscan.io/address/0x274df598aca76e85a7a3a3c5a09ce076cded3eae#code) recovers the quote's signer with ECDSA and requires the ops role; initiateBridge always calls it.

## Reviewer notes

### Mechanism

initiateBridge (lines 243-320) calls _verifyFeeQuote (line 266) on every request. setOPSAdmin (lines 162-165), callable by DEFAULT_ADMIN_ROLE, grants or revokes OPS_ADMIN_ROLE; grantRole does the same. The contract is paused (paused() true); the guardian can unpause (line 233). finalizeBridge (lines 326-439) takes no signature: it is gated by the Reactive callback sender list. The source nonce is 8 (slot 9), so eight requests were started. Rated LOW (exposure rubric): the check guards only a fee quote on the sender's own transfer.

### Checks

- eth_getCode at block 26,700,000: 20,088 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x274df598aca76e85a7a3a3c5a09ce076cded3eae: verified, name GoBridgeManager_V1
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
