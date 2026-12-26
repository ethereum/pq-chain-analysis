---
id: gobridgemanager-v1-274df598-signer-key
format: 2
title: "GoBridge accepts fee quotes signed with one ECDSA key"
status: confirmed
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
- id: "safe-version"
  call: "0xa251901e8b9a88df46ce1e69ba0f5f6891206977"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the admin is a Safe 1.4.1"
  for:
  - notes
  - justification
- id: "ops-4fcf"
  call: "0x274df598aca76e85a7a3a3c5a09ce076cded3eae"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x7281a06530430c928fbd948f9c020be986527f437101783d53aeb9ba7cc0d064", "0x4fcf369f63ad85e95994ebfe1f5e4287f005d550"]
  is: true
  says: "the deployer holds the ops role"
  for:
  - notes
  - justification
- id: "code-4fcf"
  code: "0x4fcf369f63ad85e95994ebfe1f5e4287f005d550"
  is: "delegation"
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "the deployer's account holds an EIP-7702 delegation, not real code"
  for:
  - notes
  - justification
- id: "burn"
  source: "0x274df598aca76e85a7a3a3c5a09ce076cded3eae"
  file: "src/GoBridgeManager_V1.sol"
  line: 308
  has: "goUSD.burn(goUSDAmount);"
  says: "initiateBridge burns the goUSD bought with the caller's own tokens"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyFeeQuote needs an ops-role ECDSA signer; the quote sets only reported fees on the caller's own burned transfer; paused, Safe can unpause"
  claims: "8e0b1961cd9996f6b5263e008c11cecbc23ca65c3e0b4d4ebcb72d8070d709a5"
related:
- gobridgemanager-v1-274df598-rotate-signer-before-migrating
---

## What happens

This bridge starts a transfer only with a fee quote signed by its fee service, checked with ECDSA. A quantum attacker who derives that key can quote itself a lower fee. The signature releases nothing, so users' funds are not exposed through it.

## Evidence

- [_verifyFeeQuote](https://etherscan.io/address/0x274df598aca76e85a7a3a3c5a09ce076cded3eae#code) recovers the quote's signer with ECDSA and requires the ops role; initiateBridge always calls it.

## Reviewer notes

### Mechanism

initiateBridge (lines 243-320) calls _verifyFeeQuote (line 266) on every request. setOPSAdmin (lines 162-165), callable by DEFAULT_ADMIN_ROLE, grants or revokes OPS_ADMIN_ROLE; grantRole does the same. The contract is paused (paused() true); the guardian can unpause (line 233). finalizeBridge (lines 326-439) takes no signature: it is gated by the Reactive callback sender list. The source nonce is 8 (slot 9), so eight requests were started. Rated LOW (exposure rubric): the check guards only a fee quote on the sender's own transfer. The path is dormant at the block: the manager is paused, and the guardian role that can unpause it is held by a Safe. The ops key that signs quotes holds an EIP-7702 delegation, not real code. A request pulls and burns the caller's own tokens; the quote only sets the fees it reports.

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

- 2026-12-24: confirmed by a second reader: the pause flag, the ops and guardian roles and the admin Safe read at the block; LOW kept (exposure rubric, step 3: one known operator changes a setting, and nothing held can be taken through the check).