---
id: idregistrar-ec8554c3-rotate-signer-before-migrating
format: 2
title: Name registrar stops taking orders if its order signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the order signer moves to real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec8554c3ff5b986a6f631c402d281e27a7a42b5c'
  name: IDRegistrar
  code: verified
  code_url: https://etherscan.io/address/0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8#code
  proxy_of: '0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new order signer with setOrderSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8'
  file: src/IDRegistrar.sol
  line: 623
  has: if (ECDSA.recover(digest, signature) != orderSigner) revert InvalidOrderSignature();
  says: registerWithOrder recovers the order signature with ECDSA and requires the stored order signer
  for:
  - evidence-1
  - justification
  - what
- id: onlyorder
  source: '0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8'
  file: src/IDRegistrar.sol
  line: 486
  has: if (registerOnlyWithOrder) revert RegisterDisabled();
  says: the unsigned register path reverts while registerOnlyWithOrder is set
  for:
  - evidence-2
  - what
- id: flag
  call: '0xec8554c3ff5b986a6f631c402d281e27a7a42b5c'
  fn: registerOnlyWithOrder()(bool)
  is: true
  says: at the block only signed orders register names
  for:
  - evidence-2
  - what
- id: paused
  call: '0xec8554c3ff5b986a6f631c402d281e27a7a42b5c'
  fn: paused()(bool)
  is: false
  says: the registrar is not paused at the block
  for:
  - what
- id: label
  call: '0xec8554c3ff5b986a6f631c402d281e27a7a42b5c'
  fn: parentLabel()(string)
  is: eth.xid
  says: names are registered under eth.xid
  for:
  - what
- id: signer
  call: '0xec8554c3ff5b986a6f631c402d281e27a7a42b5c'
  fn: orderSigner()(address)
  is: '0xace8a67561465cddf3c0ccc6475e56c428362f7e'
  says: the stored order signer at the block
  for:
  - evidence-1
  - what
- id: signercode
  code: '0xace8a67561465cddf3c0ccc6475e56c428362f7e'
  is: empty
  says: the order signer has no code at the block
  for:
  - notes
- id: setter
  source: '0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8'
  file: src/IDRegistrar.sol
  lines:
  - 378
  - 381
  has: function setOrderSigner(address _orderSigner) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin role can replace the order signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: flagsetter
  source: '0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8'
  file: src/IDRegistrar.sol
  lines:
  - 388
  - 390
  has: function setRegisterOnlyWithOrder(bool _registerOnlyWithOrder) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin role can reopen unsigned registration
  for:
  - what
- id: admin
  call: '0xec8554c3ff5b986a6f631c402d281e27a7a42b5c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef'
  is: true
  says: 0xf8e0...b4ef holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminlive
  nonce: '0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef'
  min: 173
  says: the admin account has sent transactions
  for:
  - notes
- id: totalbal
  call: '0xec8554c3ff5b986a6f631c402d281e27a7a42b5c'
  fn: totalBalance()(uint256)
  is: 0
  says: no referrer balance is owed at the block
  for:
  - whose
- id: ownerwd
  source: '0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8'
  file: src/IDRegistrar.sol
  line: 357
  has: function withdrawOwnerBalance(uint256 amount) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin withdraws what is not owed to referrers
  for:
  - whose
- id: tokenbal
  call: '0x97ce28f5f432eb442020aab045a979920d2162b6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xec8554c3ff5b986a6f631c402d281e27a7a42b5c'
  is: 3499516
  says: the registrar holds 3.499516 of its payment token
  for:
  - whose
- id: tokenname
  call: '0x97ce28f5f432eb442020aab045a979920d2162b6'
  fn: name()(string)
  is: Mock USDC
  says: the payment token is named Mock USDC
  for:
  - notes
- id: paytoken
  storage: '0xec8554c3ff5b986a6f631c402d281e27a7a42b5c'
  slot: 7
  is: '0x00000000000000000000000097ce28f5f432eb442020aab045a979920d2162b6'
  says: the payment token stored by the registrar
  for:
  - notes
- id: admincode
  code: '0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef'
  is: empty
  says: the admin is an account with no code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ec8554c3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-125, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IDRegistrar behind an EIP-1967 proxy sells eth.xid names; at block 26,438,999 unsigned registration
    is switched off and registerWithOrder accepts only orders whose ECDSA signature recovers to one stored order
    signer (no code, nonce 0), with no ERC-1271 path. It breaks only if that signer''s account moves to real code:
    a migration notice, INFORMATIONAL, PQ-17 (was LOW). The fix: the admin (an account with no code holding DEFAULT_ADMIN_ROLE)
    sets a new signer with setOrderSigner first, or reopens unsigned registration. The refuter agreed; on its one
    remark I added a check that the admin has no code, behind the action and the mechanism''s word EOA. Project
    left empty: no verified line names a team.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registerWithOrder requires ECDSA.recover == orderSigner (IDRegistrar.sol:623), unsigned register is off (flag true, line 486), and admin can replace signer (line 378)."
  claims: "c0f94d6e26ba2f4f876e413ccf47b1da42b728449405b8836c26d86fcb4d2142"
related: []
---

## What happens

This registrar sells eth.xid names. At the block it registers them only with orders signed by one stored key, checked with ECDSA. If that key's account moves to real code, registration stops until the admin sets a new signer or reopens unsigned registration. An EIP-7702 delegation keeps working.

## Evidence

- [registerWithOrder](https://etherscan.io/address/0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8#code) recovers the order signature with ECDSA and compares it with the stored order signer.
- [setOrderSigner](https://etherscan.io/address/0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8#code) lets the [admin](https://etherscan.io/address/0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef) replace that key; unsigned registration is switched off.

## Reviewer notes

### Mechanism

The proxy runs IDRegistrar (EIP-1967 slot). registerWithOrder (lines 577-691) requires orderSigner to be set, builds an EIP-712 digest of the order, marks it used and requires ECDSA.recover(digest, signature) == orderSigner (line 623), then takes payment and registers the name in the IDRegistry. register (line 472) is the unsigned path, but it reverts while registerOnlyWithOrder is true (line 486), which it is at the block. setOrderSigner (line 378) and setRegisterOnlyWithOrder (line 388) are DEFAULT_ADMIN_ROLE only; 0xf8e0...b4ef holds that role at the block and is an EOA with 173 transactions. The order signer 0xace8...2f7e has no code and nonce 0. The payment token at storage slot 7 is 0x97ce...62b6, named Mock USDC; the proxy holds 3,499,516 units (6 decimals) of it and no ETH; totalBalance (referrer balances) is 0, so the balance is the operator's, withdrawable by withdrawOwnerBalance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: registerWithOrder and verifyOrder call only ECDSA.recover (lines 623, 781).
- Ruled out: a direct path: register is the unsigned path, disabled while registerOnlyWithOrder is true; the admin can turn it back on (line 388).
- Ruled out: the user's USDC permit inside registerWithOrder is the token's own signature check, wrapped in try/catch (lines 638-642), and is not this contract's key.
- Ruled out: the admin was read from the RoleGranted log of the deployment transaction 0x561b38377fbc90acbec0cc99a3ace17801eba227e0f632bc73f1fb0f28d2c329 (block 24,586,981) and confirmed with hasRole at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
