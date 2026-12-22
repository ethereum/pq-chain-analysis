---
id: aori-a041a8f5-rotate-signer-before-migrating
format: 2
title: Aori v2 settlements stop if LayerZero's DVN signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Each DVN's admin submits its signers' signatures and can have them vouch; the owner can also set a new DVN config.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-21
block: 26680000
contract:
  address: "0xa041a8f5d796de4ae21da10e90908549c17d1107"
  name: "Aori"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa041a8f5d796de4ae21da10e90908549c17d1107#code
  proxy_of: "0xa38fca792cd722208ad367853c8cfd7c7ac1c36e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x941327e206b8d8cfe1014a8a95b05e1536dfd00d"
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the owner set a new DVN config through the LayerZero endpoint before any DVN signer account takes real code.
evidence_level: source
sources:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-read ok: five required DVNs recover signers in admin-only execute (DVN.sol:171), owner is endpoint delegate for setConfig; USDC balance 6.23 matches $6"
  claims: "1989dff97640a3deb27b2843099ebb86f7fa214269fa65b7c84c986a5bf2b3f1"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: each required DVN''s admin sends the execute that checks its signers'' signatures and calls a migrated signer''s wallet first, whose code vouches; Aori''s owner, its endpoint delegate, can also replace the DVN set with setConfig (a plain caller check), and its emergency functions move any balance, so nothing locks'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-read ok: five ECDSA DVNs for Base, execute is onlyRole(ADMIN_ROLE) (DVN.sol:171), owner is endpoint delegate for setConfig, emergency paths (Aori.sol:238,244)"
  claims: "619502025926c522e19c9a9109d16b34764867ce676b4646072631f27fa78f29"
related: []
checks:
- id: settle
  source: "0xa38fca792cd722208ad367853c8cfd7c7ac1c36e"
  file: contracts/Aori.sol
  line: 600
  has: "function settle(uint32 srcEid, address filler, bytes calldata extraOptions) external payable nonReentrant whenNotPaused onlySolver {"
  says: a whitelisted solver sends a settlement message from the destination chain
  for: [what, evidence-1]
- id: solver
  source: "0xa38fca792cd722208ad367853c8cfd7c7ac1c36e"
  file: contracts/Aori.sol
  line: 270
  has: "if (!_getAoriStorage().isAllowedSolver[msg.sender]) revert InvalidSolver();"
  says: only a whitelisted solver may send a settlement
  for: [what, evidence-1]
- id: lzreceive
  source: "0xa38fca792cd722208ad367853c8cfd7c7ac1c36e"
  file: contracts/Aori.sol
  line: 687
  has: "function _lzReceive("
  says: the settlement arrives through LayerZero's lzReceive
  for: [what, evidence-1]
- id: handle
  source: "0xa38fca792cd722208ad367853c8cfd7c7ac1c36e"
  file: contracts/lib/AoriSettleLib.sol
  line: 101
  has: "function handleSettlement(bytes calldata payload, uint32 senderEid) external {"
  says: the receive handler settles each filled order in the payload
  for: [what, evidence-1]
- id: settleorder
  source: "0xa38fca792cd722208ad367853c8cfd7c7ac1c36e"
  file: contracts/lib/AoriSettleLib.sol
  line: 125
  has: "function _settleOrder(AoriStorageData storage $, bytes32 orderId, Order memory order, address filler) internal {"
  says: each order is settled for the filler named in the message
  for: [what, evidence-1]
- id: unlock
  source: "0xa38fca792cd722208ad367853c8cfd7c7ac1c36e"
  file: contracts/lib/AoriSettleLib.sol
  line: 149
  has: "bool successFiller = $.balances[filler][order.inputToken].increaseUnlockedNoRevert(totalToFiller);"
  says: the filler's unlocked balance grows by the order's amount
  for: [what, evidence-1, whose]
- id: withdraw
  source: "0xa38fca792cd722208ad367853c8cfd7c7ac1c36e"
  file: contracts/Aori.sol
  line: 662
  has: "function withdraw(address token, uint256 amount) external nonReentrant whenNotPaused {"
  says: withdraw pays the filler's unlocked balance
  for: [what, evidence-1]
- id: pay
  source: "0xa38fca792cd722208ad367853c8cfd7c7ac1c36e"
  file: contracts/lib/AoriAdminLib.sol
  line: 248
  has: "token.safeTransfer(holder, amount);"
  says: withdraw transfers the token to its holder
  for: [what, evidence-1, justification]
- id: endpoint
  call: "0xa041a8f5d796de4ae21da10e90908549c17d1107"
  fn: endpoint()(address)
  is: "0x1a44076050125825900e736c501f859c50fe728c"
  says: Aori reads LayerZero's endpoint as its verifier
  for: [what, evidence-2]
- id: owner
  call: "0xa041a8f5d796de4ae21da10e90908549c17d1107"
  fn: owner()(address)
  is: "0x941327e206b8d8cfe1014a8a95b05e1536dfd00d"
  says: the owner that sets the endpoint delegate
  for: [action, evidence-3]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: delegates(address)(address)
  args: ["0xa041a8f5d796de4ae21da10e90908549c17d1107"]
  is: "0x941327e206b8d8cfe1014a8a95b05e1536dfd00d"
  says: Aori's endpoint delegate is its owner
  for: [action, evidence-3]
- id: setpeer
  source: "0xa38fca792cd722208ad367853c8cfd7c7ac1c36e"
  file: contracts/Aori.sol
  line: 227
  has: "function setPeer(uint32 _eid, bytes32 _peer) public override onlyOwnerOrOperator {"
  says: the owner or an operator sets the peer for each chain
  for: [what, action]
- id: upgrade
  source: "0xa38fca792cd722208ad367853c8cfd7c7ac1c36e"
  file: contracts/Aori.sol
  line: 736
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyOwner { }"
  says: the owner can upgrade the contract
  for: [action, notes]
- id: setconfig
  source: "0x1a44076050125825900e736c501f859c50fe728c"
  file: contracts/MessageLibManager.sol
  line: 307
  has: "function setConfig(address _oapp, address _lib, SetConfigParam[] calldata _params) external onlyRegistered(_lib) {"
  says: the delegate sets the OApp's receive config through the endpoint
  for: [action, evidence-3]
- id: auth
  source: "0x1a44076050125825900e736c501f859c50fe728c"
  file: contracts/EndpointV2.sol
  line: 356
  has: "if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();"
  says: the endpoint accepts config calls from the OApp or its delegate
  for: [action, evidence-3]
- id: recvlib
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ["0xa041a8f5d796de4ae21da10e90908549c17d1107", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: the receive library for Base is ReceiveUln302
  for: [what, evidence-2]
- id: uln
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  fn: getUlnConfig(address,uint32)((uint64,uint8,uint8,uint8,address[],address[]))
  args: ["0xa041a8f5d796de4ae21da10e90908549c17d1107", 30184]
  is: [10, 5, 0, 0, ["0x380275805876ff19055ea900cdb2b46a94ecf20d", "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd", "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"], []]
  says: Base messages need five required DVNs
  for: [what, evidence-2]
- id: checkverifiable
  source: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  file: contracts/uln/ReceiveUlnBase.sol
  line: 98
  has: "if (!_verified(_config.requiredDVNs[i], _headerHash, _payloadHash, _config.confirmations)) {"
  says: the receive library requires each required DVN's verification
  for: [what, evidence-2]
- id: dvnrecover
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the first required DVN recovers each signer with ECDSA
  for: [what, evidence-2, justification]
- id: ecdsa
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  line: 139
  has: "address signer = ecrecover(hash, v, r, s);"
  says: ECDSA.tryRecover calls ecrecover
  for: [what, evidence-2, justification]
- id: dvn2
  source: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the second required DVN also recovers its signers with ECDSA
  for: [what, notes]
- id: dvn3
  source: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the third required DVN also recovers its signers with ECDSA
  for: [what, notes]
- id: dvn4
  source: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the fourth required DVN also recovers its signers with ECDSA
  for: [what, notes]
- id: dvn5
  source: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  file: contracts/uln/MultiSig.sol
  line: 65
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the fifth required DVN also recovers its signers with ECDSA
  for: [what, notes]
- id: quorum1
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: quorum()(uint64)
  is: 2
  says: the first required DVN needs two of its two signers
  for: [what, notes]
- id: quorum2
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: quorum()(uint64)
  is: 2
  says: the second required DVN needs two of its three signers
  for: [what, notes]
- id: quorum3
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: quorum()(uint64)
  is: 1
  says: the third required DVN needs its one signer
  for: [what, notes]
- id: quorum4
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: quorum()(uint64)
  is: 1
  says: the fourth required DVN needs one of its two signers
  for: [what, notes]
- id: quorum5
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: quorum()(uint64)
  is: 2
  says: the fifth required DVN needs two of its three signers
  for: [what, notes]
- id: size1
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: signerSize()(uint64)
  is: 2
  says: the first required DVN has two signers
  for: [notes]
- id: size2
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: signerSize()(uint64)
  is: 3
  says: the second required DVN has three signers
  for: [notes]
- id: size3
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: signerSize()(uint64)
  is: 1
  says: the third required DVN has one signer
  for: [notes]
- id: size4
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: signerSize()(uint64)
  is: 2
  says: the fourth required DVN has two signers
  for: [notes]
- id: size5
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: signerSize()(uint64)
  is: 3
  says: the fifth required DVN has three signers
  for: [notes]
- id: live
  call: "0xa041a8f5d796de4ae21da10e90908549c17d1107"
  fn: paused()(bool)
  is: false
  says: the contract is not paused, so settlements are live
  for: [what]
- id: emergencycancel
  source: "0xa38fca792cd722208ad367853c8cfd7c7ac1c36e"
  file: contracts/Aori.sol
  line: 238
  has: "function emergencyCancel(bytes32 orderId, address recipient) external onlyOwner"
  says: the owner can cancel an active order and return its funds without a message
  for: [notes]
- id: emergencybalance
  source: "0xa38fca792cd722208ad367853c8cfd7c7ac1c36e"
  file: contracts/Aori.sol
  line: 244
  has: "function emergencyWithdrawFromBalance(address token, uint256 amount, address user, bool isLocked, address recipient) external onlyOwner"
  says: the owner can move any user's locked or unlocked balance without a message
  for: [notes]
- id: ownerdelegate
  source: "0xa38fca792cd722208ad367853c8cfd7c7ac1c36e"
  file: node_modules/@layerzerolabs/oapp-evm-upgradeable/contracts/oapp/OAppCoreUpgradeable.sol
  line: 101
  has: "function setDelegate(address _delegate) public onlyOwner {"
  says: Aori's own setDelegate lets the owner name the endpoint delegate
  for: [action, notes]
- id: dvnexec1
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: only the DVN's admin submits the verification its signers signed
  for: [what, justification, notes]
- id: dvnexec2
  source: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: only the DVN's admin submits the verification its signers signed
  for: [what, justification, notes]
- id: dvnexec3
  source: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  file: contracts/uln/dvn/DVN.sol
  line: 176
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: only the DVN's admin submits the verification its signers signed
  for: [what, justification, notes]
- id: dvnexec4
  source: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: only the DVN's admin submits the verification its signers signed
  for: [what, justification, notes]
- id: dvnexec5
  source: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  file: contracts/uln/VerifierNetwork.sol
  line: 169
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: only the DVN's admin submits the verification its signers signed
  for: [what, justification, notes]
---

## What happens

Aori v2 credits a filler's unlocked balance when a LayerZero settlement message arrives, verified by five required DVNs that recover signers with ECDSA. Each DVN's admin submits its signers' signatures, so a migrated signer's wallet can vouch; the owner can also set new DVNs.

## Evidence

- [Aori](https://etherscan.io/address/0xa041a8f5d796de4ae21da10e90908549c17d1107#code) credits the filler's unlocked balance in `_settleOrder` only on a LayerZero message from its peer.
- [ReceiveUln302](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) requires each of five required DVNs' verifications; each DVN recovers its signers with ECDSA.
- The [endpoint](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#code) lets Aori's owner, its delegate, set a new DVN config with `setConfig`.

## Reviewer notes

### Mechanism

A whitelisted solver calls `settle` (line 600, onlySolver) from the destination chain to send the fill list through LayerZero; on Ethereum the endpoint delivers it to `_lzReceive` (line 687), which calls `handleSettlement` (AoriSettleLib line 101) and `_settleOrder` (line 125), moving the offerer's locked balance to the filler's unlocked balance (line 149). `withdraw` pays the filler (line 662; AoriAdminLib line 248). The endpoint accepts the message only after the receive library checks each required DVN's verification (ReceiveUlnBase line 98): for Base the config needs five required DVNs (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433, 0xd56e4eab). Each DVN recovers its quorum of signers with `ECDSA.tryRecover` (MultiSig line 91 or 104; 0xd56e4eab line 65) and requires the recovered signer in its committee. Under EIP-8151 a signer with real code recovers no address unless its wallet vouches; each DVN's admin sends `execute`, so the signers' operator can have them vouch, and the committee or the OApp's DVN config can be replaced.

Aori's owner is its endpoint delegate (`delegates(aori)` returns the owner 0x941327e2), and the endpoint lets the OApp or its delegate call `setConfig` (EndpointV2 line 356, MessageLibManager line 307) to install a new ULN config with another DVN set; the owner can also change the delegate and upgrade the contract (line 736). The contract holds offerers' locked balances; value at the block is $6 in USDC.

### Checks

- Read at block 26,680,000: proxy 0xa041a8f5 (EIP-1967 implementation 0xa38fca79), upgradeable yes, owner 0x941327e2 (a live account), endpoint 0x1a4407…, delegate 0x941327e2, not paused; the receive library for Base is 0xc02ab4… with five required DVNs and no optional DVN.
- Each required DVN recovers its signers with ECDSA.tryRecover; their quorums are 2 of 2, 2 of 3, 1 of 1, 1 of 2 and 2 of 3 (`quorum1`-`quorum5`, `size1`-`size5`).
- The owner is the delegate, so it can call `setConfig` directly, or set a new delegate; it can also upgrade the contract.
- The contract holds offerers' locked balances and fills' unlocked balances (users').
- Nothing locks: the owner's emergencyCancel and emergencyWithdrawFromBalance (lines 238, 244) move an order's or a user's balance with no message, so impact is liveness (`emergencycancel`, `emergencybalance`).
- Only each DVN's admin submits its signers' verification (`execute` is onlyRole(ADMIN_ROLE), `dvnexec*`), so the signers' operator sends the checking transaction and can have them vouch in it.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: confirmed by casparschwa; impact corrected from funds-loss to liveness (owner emergency paths), and sorted into fixed/: the owner, the endpoint delegate, replaces the DVN set.
- 2026-12-22: casparschwa corrected the justification and What happens: each DVN's admin, not a relayer, submits its signers' signatures.
