---
id: gobridgemanager-v1-380ad444-signer-key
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
  address: "0x380ad444391c839b8d6dfd398c602e09c474a06f"
  name: "GoBridgeManager_V1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x380ad444391c839b8d6dfd398c602e09c474a06f#code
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
- id: "ecdsa"
  source: "0x380ad444391c839b8d6dfd398c602e09c474a06f"
  file: "src/GoBridgeManager_V1.sol"
  line: 456
  has: "address signer = ECDSA.recover(digest, q.signature);"
  says: "the fee quote's signer is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "role"
  source: "0x380ad444391c839b8d6dfd398c602e09c474a06f"
  file: "src/GoBridgeManager_V1.sol"
  line: 457
  has: "if (!hasRole(OPS_ADMIN_ROLE, signer)) revert ErrBadSignature();"
  says: "the recovered signer must hold the ops role, else the call reverts"
  for:
  - evidence-1
  - what
- id: "call-verify"
  source: "0x380ad444391c839b8d6dfd398c602e09c474a06f"
  file: "src/GoBridgeManager_V1.sol"
  line: 265
  has: "_verifyFeeQuote(feeQuote, uint64(block.chainid), request.destChainId);"
  says: "initiateBridge always verifies the fee quote"
  for:
  - what
- id: "signer-has"
  call: "0x380ad444391c839b8d6dfd398c602e09c474a06f"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x7281a06530430c928fbd948f9c020be986527f437101783d53aeb9ba7cc0d064", "0x4fcf369f63ad85e95994ebfe1f5e4287f005d550"]
  is: true
  says: "the deployer holds the ops role at the block"
  for:
  - what
- id: "paused"
  call: "0x380ad444391c839b8d6dfd398c602e09c474a06f"
  fn: "paused()(bool)"
  is: true
  says: "the contract is paused at the block"
  for:
  - what
- id: "pausegate"
  source: "0x380ad444391c839b8d6dfd398c602e09c474a06f"
  file: "src/GoBridgeManager_V1.sol"
  line: 249
  has: ") external payable nonReentrant whenNotPaused {"
  says: "initiateBridge cannot run while paused"
  for:
  - what
- id: "safe-admin"
  call: "0x380ad444391c839b8d6dfd398c602e09c474a06f"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xa251901e8b9a88df46ce1e69ba0f5f6891206977"]
  is: true
  says: "the Safe holds the default admin role"
  for:
  - justification
  - action
- id: "grant"
  source: "0x380ad444391c839b8d6dfd398c602e09c474a06f"
  file: "src/GoBridgeManager_V1.sol"
  line: 162
  has: "function setOPSAdmin(address setter, bool allow) external onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: "the default admin can grant or revoke the ops role"
  for:
  - justification
  - action
- id: "roleadmin"
  call: "0x380ad444391c839b8d6dfd398c602e09c474a06f"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x7281a06530430c928fbd948f9c020be986527f437101783d53aeb9ba7cc0d064"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the ops role's admin is the default admin role"
  for:
  - notes
  - justification
- id: "signer-code"
  code: "0x4fcf369f63ad85e95994ebfe1f5e4287f005d550"
  is: "delegation"
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "the ops signer's account holds an EIP-7702 delegation, not real code"
  for:
  - notes
  - justification
- id: "safe-guardian"
  call: "0x380ad444391c839b8d6dfd398c602e09c474a06f"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041", "0xa251901e8b9a88df46ce1e69ba0f5f6891206977"]
  is: true
  says: "the Safe holds the guardian role, which can unpause"
  for:
  - notes
  - justification
- id: "safe-code"
  call: "0xa251901e8b9a88df46ce1e69ba0f5f6891206977"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the admin is a Safe 1.4.1 account"
  for:
  - notes
  - justification
- id: "safe-threshold"
  call: "0xa251901e8b9a88df46ce1e69ba0f5f6891206977"
  fn: "getThreshold()(uint256)"
  is: "1"
  says: "the Safe needs one owner's approval"
  for:
  - notes
  - justification
- id: "safe-owners"
  call: "0xa251901e8b9a88df46ce1e69ba0f5f6891206977"
  fn: "getOwners()(address[])"
  is: ["0x9bed4388323e28ae4362c10f02f68008c43278a4"]
  says: "the Safe has one owner"
  for:
  - notes
  - justification
- id: "safe-owner-code"
  code: "0x9bed4388323e28ae4362c10f02f68008c43278a4"
  is: "empty"
  says: "the Safe's owner is a plain key account"
  for:
  - notes
  - justification
- id: "burn"
  source: "0x380ad444391c839b8d6dfd398c602e09c474a06f"
  file: "src/GoBridgeManager_V1.sol"
  line: 306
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
  claims: "c078931276eae267045d2ff16955795cd2b7f798f5df9f04a5fed2d4bc4bbaf3"
related:
- gobridgemanager-v1-380ad444-rotate-signer-before-migrating
---

## What happens

This bridge starts a transfer only with a fee quote signed by its fee service, checked with ECDSA. A quantum attacker who derives that key can quote itself a lower fee. The signature releases nothing, so users' funds are not exposed through it.

## Evidence

- [_verifyFeeQuote](https://etherscan.io/address/0x380ad444391c839b8d6dfd398c602e09c474a06f#code) recovers the quote signer with ECDSA and requires it to hold the ops role.

## Reviewer notes

### Mechanism

initiateBridge (line 249, whenNotPaused) calls _verifyFeeQuote (line 265), which recovers the EIP-712 FeeQuote signer with OpenZeppelin ECDSA.recover (line 456) and reverts unless hasRole(OPS_ADMIN_ROLE, signer) (line 457). setOPSAdmin (lines 162-165, onlyRole(DEFAULT_ADMIN_ROLE)) grants or revokes the ops role. finalizeBridge checks no signature: it is gated by the Reactive callback sender and rvm_id. Rated LOW (exposure rubric): the check guards only a fee quote on the sender's own transfer. The path is dormant at the block: the manager is paused, and the guardian role that can unpause it is held by a one-owner Safe whose owner is a key account. A request pulls and burns the caller's own tokens; the quote only sets the fees it reports.

### Checks

- eth_getCode at block 26,700,000: 19,941 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x380ad444391c839b8d6dfd398c602e09c474a06f: verified, name GoBridgeManager_V1
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the pause flag, the ops and guardian roles and the admin Safe read at the block; LOW kept (exposure rubric, step 3: one known operator changes a setting, and nothing held can be taken through the check).