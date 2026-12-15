---
id: gobridgemanager-v1-380ad444-rotate-signer-before-migrating
format: 2
title: GoBridge fee-quote signers must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer moves its account to real code; the admin Safe can grant the role
  to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x380ad444391c839b8d6dfd398c602e09c474a06f'
  name: GoBridgeManager_V1
  code: verified
  code_url: https://etherscan.io/address/0x380ad444391c839b8d6dfd398c602e09c474a06f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the admin Safe grant the ops role to a new signing key with setOPSAdmin before the quote signer moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x380ad444391c839b8d6dfd398c602e09c474a06f'
  file: src/GoBridgeManager_V1.sol
  line: 456
  has: address signer = ECDSA.recover(digest, q.signature);
  says: the fee quote's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x380ad444391c839b8d6dfd398c602e09c474a06f'
  file: src/GoBridgeManager_V1.sol
  line: 457
  has: if (!hasRole(OPS_ADMIN_ROLE, signer)) revert ErrBadSignature();
  says: the recovered signer must hold the ops role, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: call-verify
  source: '0x380ad444391c839b8d6dfd398c602e09c474a06f'
  file: src/GoBridgeManager_V1.sol
  line: 265
  has: _verifyFeeQuote(feeQuote, uint64(block.chainid), request.destChainId);
  says: initiateBridge always verifies the fee quote
  for:
  - what
- id: grant
  source: '0x380ad444391c839b8d6dfd398c602e09c474a06f'
  file: src/GoBridgeManager_V1.sol
  line: 162
  has: function setOPSAdmin(address setter, bool allow) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin can grant or revoke the ops role
  for:
  - action
  - evidence-2
  - justification
- id: grantline
  source: '0x380ad444391c839b8d6dfd398c602e09c474a06f'
  file: src/GoBridgeManager_V1.sol
  line: 163
  has: if (allow) _grantRole(OPS_ADMIN_ROLE, setter);
  says: setOPSAdmin grants the ops role to the given address
  for:
  - evidence-2
- id: roleadmin
  call: '0x380ad444391c839b8d6dfd398c602e09c474a06f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x7281a06530430c928fbd948f9c020be986527f437101783d53aeb9ba7cc0d064'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the ops role's admin is the default admin role
  for:
  - justification
- id: signer-has
  call: '0x380ad444391c839b8d6dfd398c602e09c474a06f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7281a06530430c928fbd948f9c020be986527f437101783d53aeb9ba7cc0d064'
  - '0x4fcf369f63ad85e95994ebfe1f5e4287f005d550'
  is: true
  says: the deployer holds the ops role at the block
  for:
  - what
- id: signer-admin
  call: '0x380ad444391c839b8d6dfd398c602e09c474a06f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4fcf369f63ad85e95994ebfe1f5e4287f005d550'
  is: false
  says: the deployer does not hold the default admin role
  for:
  - notes
- id: signer-code
  code: '0x4fcf369f63ad85e95994ebfe1f5e4287f005d550'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the ops signer's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: paused
  call: '0x380ad444391c839b8d6dfd398c602e09c474a06f'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: pausegate
  source: '0x380ad444391c839b8d6dfd398c602e09c474a06f'
  file: src/GoBridgeManager_V1.sol
  line: 249
  has: ) external payable nonReentrant whenNotPaused {
  says: initiateBridge cannot run while paused
  for:
  - what
- id: safe-admin
  call: '0x380ad444391c839b8d6dfd398c602e09c474a06f'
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
- id: safe-guardian
  call: '0x380ad444391c839b8d6dfd398c602e09c474a06f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  - '0xa251901e8b9a88df46ce1e69ba0f5f6891206977'
  is: true
  says: the Safe holds the guardian role, which can unpause
  for:
  - what
- id: safe-ops
  call: '0x380ad444391c839b8d6dfd398c602e09c474a06f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7281a06530430c928fbd948f9c020be986527f437101783d53aeb9ba7cc0d064'
  - '0xa251901e8b9a88df46ce1e69ba0f5f6891206977'
  is: true
  says: the Safe also holds the ops role
  for:
  - notes
- id: safe-code
  call: '0xa251901e8b9a88df46ce1e69ba0f5f6891206977'
  fn: VERSION()(string)
  is: 1.4.1
  says: the admin is a Safe 1.4.1 account
  for:
  - action
  - evidence-2
- id: safe-threshold
  call: '0xa251901e8b9a88df46ce1e69ba0f5f6891206977'
  fn: getThreshold()(uint256)
  is: 1
  says: the Safe needs one owner's approval
  for:
  - action
  - evidence-2
- id: safe-owners
  call: '0xa251901e8b9a88df46ce1e69ba0f5f6891206977'
  fn: getOwners()(address[])
  is:
  - '0x9bed4388323e28ae4362c10f02f68008c43278a4'
  says: the Safe has one owner
  for:
  - notes
- id: safe-owner-code
  code: '0x9bed4388323e28ae4362c10f02f68008c43278a4'
  is: empty
  says: the Safe's owner is a plain key account
  for:
  - notes
- id: unpause
  source: '0x380ad444391c839b8d6dfd398c602e09c474a06f'
  file: src/GoBridgeManager_V1.sol
  line: 233
  has: function unpause() external onlyRole(GUARDIAN_ROLE) { _unpause(); }
  says: a guardian can unpause
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-380ad444, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GoBridgeManager_V1: initiateBridge accepts a fee quote only if ECDSA.recover gives an OPS_ADMIN_ROLE
    holder (lines 265, 456-457), with no ERC-1271 path. The admin, a 1-of-1 Safe (0xa251901e) holding DEFAULT_ADMIN_ROLE
    and GUARDIAN_ROLE, can grant the role to a new key with setOPSAdmin and can unpause. A migration notice: LOW
    re-rated INFORMATIONAL, impact liveness. The contract is paused at the block. Its quote signer, the deployer,
    holds an EIP-7702 delegation, which still recovers. The reader read the role logs from deployment and gave the
    author the holders; the author backed them with hasRole calls and dropped the open question. The refuter agreed,
    with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: _verifyFeeQuote (src/GoBridgeManager_V1.sol:456-457) needs an ECDSA quote signer with OPS role, no ERC-1271 or direct path; setOPSAdmin:162 rotates it; paused, guardian Safe can unpause."
  claims: "976f379e8bc4fe30280b891fc4118d1d20e86bd283599f64a4b02650c705ec0b"
related: []
---

## What happens

This bridge starts a transfer only with a fee quote signed by an ECDSA key holding its ops role. If that key's account takes real code, quotes fail; an EIP-7702 delegation, as the signer has, still works. It is paused at this block; its admin Safe can unpause it.

## Evidence

- [_verifyFeeQuote](https://etherscan.io/address/0x380ad444391c839b8d6dfd398c602e09c474a06f#code) recovers the quote signer with ECDSA and requires it to hold the ops role.
- [setOPSAdmin](https://etherscan.io/address/0x380ad444391c839b8d6dfd398c602e09c474a06f#code) lets the default admin, a 1-of-1 Safe, grant or revoke the ops role.

## Reviewer notes

### Mechanism

initiateBridge (line 249, whenNotPaused) calls _verifyFeeQuote (line 265), which recovers the EIP-712 FeeQuote signer with OpenZeppelin ECDSA.recover (line 456) and reverts unless hasRole(OPS_ADMIN_ROLE, signer) (line 457). setOPSAdmin (lines 162-165, onlyRole(DEFAULT_ADMIN_ROLE)) grants or revokes the ops role. At the block the Safe 0xa251901e8b9a88df46ce1e69ba0f5f6891206977 (version 1.4.1, threshold 1, one owner 0x9bed4388323e28ae4362c10f02f68008c43278a4 with no code) holds DEFAULT_ADMIN_ROLE, GUARDIAN_ROLE and OPS_ADMIN_ROLE. Being real code, the Safe cannot produce an ECDSA signature that recovers to itself, and _verifyFeeQuote has no ERC-1271 path, so its ops role does not sign quotes, today or after the change. The deployer 0x4fcf369f63ad85e95994ebfe1f5e4287f005d550 holds OPS_ADMIN_ROLE (granted by the Safe after deployment, per the reader's log scan) and is the working quote signer; its account carries an EIP-7702 delegation, which EIP-8151 still recovers. The contract is paused; the Safe holds GUARDIAN_ROLE and can unpause. finalizeBridge checks no signature: it is gated by the Reactive callback sender and rvm_id.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an ops signer with code: _verifyFeeQuote has none (lines 442-458).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover through Solidity's ecrecover, which forwards all gas.
- Ruled out: the user's Permit2 signature in _pullWithPermit is checked by the Permit2 contract, not here; any card for it belongs to Permit2.
- Ruled out: a direct path without the quote: initiateBridge always calls _verifyFeeQuote (line 265), for native and token inputs alike.
- Ruled out: the Safe's own ops role: the Safe is real code and the quote check has no ERC-1271 path, so it signs no quotes now or after the change; the live signer is the deployer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
