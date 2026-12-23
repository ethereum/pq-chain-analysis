---
id: aori-0736bdc9-rotate-signer-before-migrating
format: 2
title: Aori settlements stop if LayerZero's DVN signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if DVN signers take real code; the owner can switch Aori to another DVN config by a direct call.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x0736bdc975af0675b9a045384efed91360d25479"
  name: "Aori"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0736bdc975af0675b9a045384efed91360d25479#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x941327e206b8d8cfe1014a8a95b05e1536dfd00d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the owner set a new DVN config through the LayerZero endpoint before any DVN signer account takes real code.
evidence_level: source
sources:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the DVNs' operators submit their signers' signatures, and Aori's owner, its endpoint delegate, replaces the DVN set by a direct setConfig (MessageLibManager.sol 307) with no DVN signature; a new DVN set can then verify settlements. Read by #4320."
related: []
checks:
- id: settle
  source: "0x0736bdc975af0675b9a045384efed91360d25479"
  file: contracts/Aori.sol
  line: 621
  has: "onlySolver {"
  says: a whitelisted solver sends a settlement message from the destination chain
  for: [what, evidence-1]
- id: settlefn
  source: "0x0736bdc975af0675b9a045384efed91360d25479"
  file: contracts/Aori.sol
  line: 617
  has: "function settle("
  says: settle sends the fill list through LayerZero
  for: [what]
- id: lzreceive
  source: "0x0736bdc975af0675b9a045384efed91360d25479"
  file: contracts/Aori.sol
  line: 901
  has: "function _lzReceive("
  says: the settlement arrives through LayerZero's lzReceive
  for: [what, evidence-1]
- id: handle
  source: "0x0736bdc975af0675b9a045384efed91360d25479"
  file: contracts/Aori.sol
  line: 698
  has: "_settleOrder(orderId, filler);"
  says: _handleSettlement settles each filled order for the filler named in the message
  for: [what, evidence-1]
- id: unlock
  source: "0x0736bdc975af0675b9a045384efed91360d25479"
  file: contracts/Aori.sol
  line: 658
  has: "bool successUnlock = balances[filler][order.inputToken].increaseUnlockedNoRevert("
  says: the filler's unlocked balance grows by the order's amount
  for: [what, evidence-1, whose]
- id: withdraw
  source: "0x0736bdc975af0675b9a045384efed91360d25479"
  file: contracts/Aori.sol
  line: 872
  has: "token.safeTransfer(holder, amount);"
  says: withdraw pays the filler's unlocked balance
  for: [what, evidence-1]
- id: endpoint
  call: "0x0736bdc975af0675b9a045384efed91360d25479"
  fn: endpoint()(address)
  is: "0x1a44076050125825900e736c501f859c50fe728c"
  says: Aori reads LayerZero's endpoint as its verifier
  for: [what, evidence-2]
- id: owner
  call: "0x0736bdc975af0675b9a045384efed91360d25479"
  fn: owner()(address)
  is: "0x941327e206b8d8cfe1014a8a95b05e1536dfd00d"
  says: the owner that sets the endpoint delegate
  for: [action, evidence-3]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: delegates(address)(address)
  args: ["0x0736bdc975af0675b9a045384efed91360d25479"]
  is: "0x941327e206b8d8cfe1014a8a95b05e1536dfd00d"
  says: Aori's endpoint delegate is its owner
  for: [action, evidence-3]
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
  args: ["0x0736bdc975af0675b9a045384efed91360d25479", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: the receive library for Base is ReceiveUln302
  for: [what, evidence-2]
- id: uln
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  fn: getUlnConfig(address,uint32)((uint64,uint8,uint8,uint8,address[],address[]))
  args: ["0x0736bdc975af0675b9a045384efed91360d25479", 30184]
  is: [10, 4, 1, 1, ["0x380275805876ff19055ea900cdb2b46a94ecf20d", "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"], ["0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"]]
  says: Base messages need four required DVNs and one of one optional DVN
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
  says: the DVN recovers each signer with ECDSA
  for: [what, evidence-2, justification]
- id: dvnsigners
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: contracts/uln/dvn/MultiSig.sol
  line: 95
  has: "if (!signers[currentSigner]) return (false, Errors.SignerNotInCommittee);"
  says: a recovered signer must be in the DVN's committee
  for: [what, evidence-2, justification]
- id: live
  call: "0x0736bdc975af0675b9a045384efed91360d25479"
  fn: paused()(bool)
  is: false
  says: the contract is not paused, so settlements are live
  for: [what]
- id: ownernonce
  nonce: "0x941327e206b8d8cfe1014a8a95b05e1536dfd00d"
  min: 1
  says: the owner has sent transactions and is a live account
  for: [action, notes]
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
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: quorum()(uint64)
  is: 1
  says: the third required DVN needs one of its two signers
  for: [what, notes]
- id: quorum4
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: quorum()(uint64)
  is: 2
  says: the fourth required DVN needs two of its three signers
  for: [what, notes]
- id: quorum5
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: quorum()(uint64)
  is: 1
  says: the optional DVN needs its one signer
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
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: signerSize()(uint64)
  is: 2
  says: the third required DVN has two signers
  for: [notes]
- id: size4
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: signerSize()(uint64)
  is: 3
  says: the fourth required DVN has three signers
  for: [notes]
- id: size5
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: signerSize()(uint64)
  is: 1
  says: the optional DVN has one signer
  for: [notes]
- id: ecdsa
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: ECDSA.sol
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
  source: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the third required DVN also recovers its signers with ECDSA
  for: [what, notes]
- id: dvn4
  source: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  file: contracts/uln/MultiSig.sol
  line: 65
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the fourth required DVN also recovers its signers with ECDSA
  for: [what, notes]
- id: dvn5
  source: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the optional DVN also recovers its signers with ECDSA
  for: [what, notes]
- id: endpointverify
  source: "0x1a44076050125825900e736c501f859c50fe728c"
  file: contracts/EndpointV2.sol
  line: 151
  has: "function verify(Origin calldata _origin, address _receiver, bytes32 _payloadHash) external {"
  says: the endpoint records each DVN's verification before lzReceive
  for: [what, evidence-2]
---

## What happens

Aori credits a filler's unlocked balance on Ethereum when a settlement message arrives through LayerZero, verified for Base by four required DVNs and one optional, which recover signers with ECDSA. If DVN signers' accounts take real code, settlements stop until the owner sets a new DVN config.

## Evidence

- [Aori](https://etherscan.io/address/0x0736bdc975af0675b9a045384efed91360d25479#code) credits the filler's unlocked balance in `_handleSettlement` only on a LayerZero message from its peer.
- [ReceiveUln302](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) requires each required DVN's verification; each DVN recovers its signers with ECDSA.
- The [endpoint](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#code) lets Aori's owner, its delegate, set a new DVN config with `setConfig`.

## Reviewer notes

### Mechanism

A whitelisted solver sends the settlement with `settle` (line 617, onlySolver) from the destination chain; on Ethereum the message is delivered to `_lzReceive` (line 901), which calls `_handleSettlement` and `_settleOrder` (line 698), moving the offerer's locked balance to the filler's unlocked balance (line 658). `withdraw` pays the filler (line 872). The endpoint accepts the message only after the receive library checks each required DVN's verification (`_checkVerifiable`, ReceiveUlnBase line 98): for Base the config needs four required DVNs (0x38027580, 0x589dedbd, 0xa59ba433, 0xd56e4eab) and one of one optional DVN (0xa4fe5a5b). Each DVN recovers its quorum of signers with `ECDSA.tryRecover` (DVN 0x38027580, MultiSig line 91) and requires the recovered signer in its committee (line 95). Under EIP-8151 a signer with real code recovers no address, so that DVN cannot verify until its committee or the OApp's DVN config is replaced.

Aori's owner is its endpoint delegate (`delegates(aori)` returns the owner), and the endpoint lets the OApp or its delegate call `setConfig` (EndpointV2 line 356, MessageLibManager line 307) to install a new ULN config with another DVN set; the owner can also change the delegate with `setDelegate` (OAppCore line 80). The contract holds offerers' locked balances; value at the block is 3 priced tokens worth about $0.02.

### Checks

- Read at block 26,680,000: Aori is not a proxy, not paused, owner 0x941327e2 (a live account), endpoint 0x1a4407…, delegate 0x941327e2; the receive library for Base is 0xc02ab4… with four required DVNs and one of one optional DVN.
- Each of the four required DVNs and the optional DVN recovers its signers with ECDSA.tryRecover (`dvn2`-`dvn5`); their quorums are 2 of 2, 2 of 3, 1 of 2, 2 of 3 and 1 of 1 (`quorum1`-`quorum5`, `size1`-`size5`).
- The owner is the delegate, so it can call `setConfig` directly; the DVN's own setter (`execute`, onlyRole ADMIN_ROLE) also requires the current signers' signatures (DVN line 188).

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-21: #4320 (second reader): the DVN set read is the one for Base; covered, moved to fixed/.
