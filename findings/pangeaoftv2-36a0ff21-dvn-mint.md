---
id: pangeaoftv2-36a0ff21-dvn-mint
format: 2
title: Forged bridge messages mint DRIFT without backing
status: confirmed
severity: HIGH
justification: Forged verifier keys mint at will and dilute holders; the launch factory pinned the verifiers for good.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  name: PangeaOFTV2
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xba47c3205f83cc38e63cf9bce4ee133b90d2ade3'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move holders to a token whose verifiers can switch to post-quantum ones; this token's routes are pinned for good.
evidence_level: executed
checks:
- id: mint
  source: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  file: lib/layerzero/oft-evm/contracts/OFT.sol
  line: 85
  has: _mint(_to, _amountLD);
  says: a delivered transfer mints the amount the message states
  for:
  - what
  - evidence-1
- id: symbol
  call: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  fn: symbol()(string)
  is: DRIFT
  says: the token's symbol
  for:
  - what
- id: supply
  call: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  fn: totalSupply()(uint256)
  is: 1038936588124732468
  says: the supply the token reports is 1,038,936,588 DRIFT
  for:
  - evidence-3
  - notes
- id: self-token
  call: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  fn: token()(address)
  is: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  says: the application is the token itself, so it mints rather than paying from an escrow
  for:
  - what
  - notes
- id: local-supply
  call: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  fn: localSupply()(uint256)
  is: 961943728031322000
  says: the balances on Ethereum add up to 961,943,728 DRIFT
  for:
  - evidence-3
  - notes
- id: peer
  call: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  fn: peers(uint32)(bytes32)
  args:
  - 30102
  is: '0x00000000000000000000000036a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  says: a sender is set for BNB Chain, so its messages are accepted
  for:
  - what
  - notes
- id: peer-30168
  call: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  fn: peers(uint32)(bytes32)
  args:
  - 30168
  is: '0x95b1b3230386e3203e874937ee130ed9b3a9628d5ae54beab1d25c75b3c0a56a'
  says: a sender is set for Solana, so its messages are accepted
  for:
  - what
  - notes
- id: peer-30184
  call: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  fn: peers(uint32)(bytes32)
  args:
  - 30184
  is: '0x00000000000000000000000036a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  says: a sender is set for Base, so its messages are accepted
  for:
  - what
  - notes
- id: peer-30416
  call: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  fn: peers(uint32)(bytes32)
  args:
  - 30416
  is: '0x00000000000000000000000036a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  says: a sender is set for Robinhood Chain, so its messages are accepted
  for:
  - what
  - notes
- id: library
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  - 30102
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: the library that decides whether a message from BNB Chain counts
  for:
  - evidence-2
  - notes
- id: library-30168
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  - 30168
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: the library that decides whether a message from Solana counts
  for:
  - evidence-2
  - notes
- id: library-30184
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  - 30184
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: the library that decides whether a message from Base counts
  for:
  - evidence-2
  - notes
- id: library-30416
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  - 30416
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: the library that decides whether a message from Robinhood Chain counts
  for:
  - evidence-2
  - notes
- id: verifiers
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000036a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea0000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: a message from BNB Chain counts with 0 required verifiers and two of 5 optional
  for:
  - what
  - evidence-2
  - justification
- id: verifiers-30168
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000036a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea00000000000000000000000000000000000000000000000000000000000075d8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: a message from Solana counts with 0 required verifiers and two of 5 optional
  for:
  - what
  - evidence-2
  - notes
- id: verifiers-30184
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000036a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea00000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: a message from Base counts with 0 required verifiers and two of 5 optional
  for:
  - what
  - evidence-2
  - notes
- id: verifiers-30416
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000036a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea00000000000000000000000000000000000000000000000000000000000076d0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: a message from Robinhood Chain counts with 0 required verifiers and two of 3 optional
  for:
  - what
  - evidence-2
  - notes
- id: quorum-38027580
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: quorum()(uint64)
  is: 2
  says: signatures this verifier needs of its own ECDSA signers
  for:
  - what
  - notes
- id: quorum-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: quorum()(uint64)
  is: 2
  says: signatures this verifier needs of its own ECDSA signers
  for:
  - what
  - notes
- id: quorum-5fa03555
  call: '0x5fa03555f186e53a644405817e1beac894bd6562'
  fn: quorum()(uint64)
  is: 1
  says: signatures this verifier needs of its own ECDSA signers
  for:
  - what
  - notes
- id: quorum-a4fe5a5b
  call: '0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  fn: quorum()(uint64)
  is: 1
  says: signatures this verifier needs of its own ECDSA signers
  for:
  - what
  - notes
- id: quorum-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: quorum()(uint64)
  is: 1
  says: signatures this verifier needs of its own ECDSA signers
  for:
  - what
  - notes
- id: pangeadvn-signers
  call: '0x5fa03555f186e53a644405817e1beac894bd6562'
  fn: signers()(address[])
  is:
  - '0xe6a37e6537506a9ab0ab5e58d4e457227a68f035'
  says: the PangeaDVN's one signer
  for:
  - what
  - notes
- id: a59ba433-signer-1
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signers(address)(bool)
  args:
  - '0x86f0f839417da25586832187967fb830b9bc1d75'
  is: true
  says: one of the two signers of the quorum-1 verifier 0xa59ba433
  for:
  - what
  - notes
- id: a59ba433-signer-2
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signers(address)(bool)
  args:
  - '0x598ca3934788fdf2e8dc31a749a45609c54e64f7'
  is: true
  says: the other signer of 0xa59ba433
  for:
  - what
  - notes
- id: a59ba433-signer-size
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: signerSize()(uint64)
  is: 2
  says: its signer set is exactly those two
  for:
  - what
  - notes
- id: a4fe5a5b-signers
  call: '0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  fn: getSigners()(address[])
  is:
  - '0x6a2fd45c6d6070ed25e5cd7d7142b9a54afeba5a'
  says: the one signer of the quorum-1 verifier 0xa4fe5a5b
  for:
  - what
  - notes
- id: dvn-duplicates
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/MultiSig.sol
  line: 94
  has: if (currentSigner <= lastSigner) return (false, Errors.DuplicatedSigner);
  says: 'a verifier quorum counts distinct signers: the same key cannot sign twice'
  for:
  - what
  - notes
- id: dvn-ecdsa
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: ECDSA.tryRecover(messageDigest, signature);
  says: each verifier recovers its signers with ECDSA
  for:
  - what
  - notes
- id: pangeadvn-ecdsa
  source: '0x5fa03555f186e53a644405817e1beac894bd6562'
  file: src/dvn/PangeaDVN.sol
  line: 287
  has: ECDSA.tryRecover(signed, signatures[i * 65:(i + 1) * 65]);
  says: PangeaDVN recovers each signature with ECDSA
  for:
  - what
  - notes
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args:
  - '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  is: '0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a'
  says: the endpoint lets the launch factory, its delegate, set the verifiers
  for:
  - justification
  - notes
- id: factory-pins
  source: '0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a'
  file: src/v2/LaunchFactoryBaseV2.sol
  lines:
  - 110
  - 116
  has: LaunchOwner has no way to change the delegate
  says: the factory pins each route once and calls the endpoint again only in addChain for a new eid
  for:
  - what
  - justification
  - action
  - notes
- id: factory-wire
  source: '0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a'
  file: src/v2/LaunchFactoryBaseV2.sol
  line: 1044
  has: endpoint.setConfig(token, r.receiveLib, receive_);
  says: the factory sets each route verifier config from its fixed table
  for:
  - justification
  - notes
- id: add-chain
  source: '0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a'
  file: src/v2/UniswapLaunchFactoryV2Joiner.sol
  line: 108
  has: if (msg.sender != admin) revert NotAdmin();
  says: only the factory admin can add a chain
  for:
  - justification
  - notes
- id: add-peer
  source: '0xba47c3205f83cc38e63cf9bce4ee133b90d2ade3'
  file: src/v2/LaunchOwnerV2.sol
  line: 178
  has: if (had != bytes32(0)) revert PeerAlreadySet(eid, had);
  says: a peer already set is refused, so addChain cannot repoint an existing route
  for:
  - justification
  - notes
- id: factory-admin
  call: '0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a'
  fn: admin()(address)
  is: '0x93620a4a7d45a770ff2e801eb84b03a7630ae8b6'
  says: the factory admin
  for:
  - notes
- id: factory-admin-key
  code: '0x93620a4a7d45a770ff2e801eb84b03a7630ae8b6'
  is: empty
  says: the factory admin is a plain key that has signed transactions
  for:
  - notes
- id: factory-admin-nonce
  nonce: '0x93620a4a7d45a770ff2e801eb84b03a7630ae8b6'
  min: 1
  says: the factory admin has signed transactions
  for:
  - notes
- id: owner
  call: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  fn: owner()(address)
  is: '0xba47c3205f83cc38e63cf9bce4ee133b90d2ade3'
  says: the token is owned by its LaunchOwner contract
  for:
  - justification
  - notes
- id: owner-no-delegate
  bytecode: '0xba47c3205f83cc38e63cf9bce4ee133b90d2ade3'
  has: ca5eb5e1
  absent: true
  says: the LaunchOwner's code has no setDelegate selector, so it cannot name another delegate
  for:
  - what
  - justification
  - action
  - notes
- id: owner-sealed
  call: '0xba47c3205f83cc38e63cf9bce4ee133b90d2ade3'
  fn: sealed_()(bool)
  is: true
  says: its peers are sealed
  for:
  - what
  - justification
  - action
  - notes
- id: owner-admin
  call: '0xba47c3205f83cc38e63cf9bce4ee133b90d2ade3'
  fn: admin()(address)
  is: '0x5a48b7f87e8f80fde6123c9d10545fcd54fefd6f'
  says: the LaunchOwner admin
  for:
  - notes
- id: owner-setpeer-refused
  call: '0xba47c3205f83cc38e63cf9bce4ee133b90d2ade3'
  fn: setPeer(uint32,bytes32)
  args:
  - 30102
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: '0x423311c0'
  from: '0x5a48b7f87e8f80fde6123c9d10545fcd54fefd6f'
  says: 'the LaunchOwner refuses a new peer even from its admin: the peer set is sealed'
  for:
  - what
  - justification
  - notes
- id: endpoint-auth
  source: '0x1a44076050125825900e736c501f859c50fe728c'
  file: contracts/EndpointV2.sol
  lines:
  - 355
  - 356
  has: if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();
  says: only the OApp or its delegate can change its libraries or config
  for:
  - notes
- id: endpoint-config
  source: '0x1a44076050125825900e736c501f859c50fe728c'
  file: contracts/MessageLibManager.sol
  lines:
  - 307
  - 308
  has: _assertAuthorized(_oapp);
  says: the endpoint owner cannot set an OApp's verifier config; only the OApp or its delegate can
  for:
  - notes
- id: credit
  source: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  file: lib/layerzero/oft-evm/contracts/OFTCore.sol
  line: 277
  has: _credit(toAddress, _toLD(_message.amountSD()), _origin.srcEid);
  says: the receive path credits the amount the message states
  for:
  - what
  - notes
- id: endpoint-only
  source: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  file: lib/layerzero/oapp-evm/contracts/oapp/OAppReceiver.sol
  line: 103
  has: if (address(endpoint) != msg.sender) revert OnlyEndpoint(msg.sender);
  says: only the endpoint can call lzReceive
  for:
  - what
  - notes
- id: peer-only
  source: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  file: lib/layerzero/oapp-evm/contracts/oapp/OAppReceiver.sol
  line: 106
  has: if (_getPeerOrRevert(_origin.srcEid) != _origin.sender) revert OnlyPeer(_origin.srcEid, _origin.sender);
  says: only the peer on file for that chain can deliver a message
  for:
  - what
  - notes
- id: no-pause
  selector: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  fn: pause()
  absent: true
  says: the token has no pause function
  for:
  - notes
- id: no-mint
  selector: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  fn: mint(address,uint256)
  absent: true
  says: the token has no mint function
  for:
  - notes
- id: report-supply
  source: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  file: src/v2/PangeaOFTV2.sol
  line: 285
  has: Set the reported supply. Moves no balance and mints nothing.
  says: reportSupply changes only a reported figure and mints nothing
  for:
  - notes
- id: supply-mode
  call: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  fn: supplyMode()(uint8)
  is: 0
  says: the supply mode
  for:
  - notes
- id: supply-reporter
  call: '0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea'
  fn: supplyReporter()(address)
  is: '0xd7af0c412911dce5f864d949aba14a3048dd87b2'
  says: only this account can change the reported supply, which mints nothing
  for:
  - notes
- id: run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/3d3ffa1c682d15d7bcd3f092d7a10e2f91e81cd6/message-minters-below-29/run-1.txt
  says: 'the run on a fork: minted with test keys, and refused with one verifier missing'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: run-test
  ref: https://github.com/ethereum/pq-chain-analysis/blob/3d3ffa1c682d15d7bcd3f092d7a10e2f91e81cd6/message-minters-below-29/MintersBelow29.t.sol
  says: the test that made it
  for:
  - evidence-3
  - notes
- id: peers-read
  ref: https://github.com/ethereum/pq-chain-analysis/blob/72282c222b6656bab11e50d8a8215a0849952a4a/minter-peer-escrow/peers.md
  says: on every EVM peer token() is the peer itself with a balance of 0
  for:
  - notes
- id: solana-peer
  ref: https://github.com/skylenet/pq-chain-analysis/blob/ad8c7e765bb0ec004ba79959c56144c5adb8a6c8/minter-homes/solana-pangea/README.md
  says: Solana's peer is a Native OFT store that mints and burns, with only fees in escrow; program immutable
  for:
  - notes
sources:
- who: CPerezz:helper-01a2b9b9, Claude
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5ef-fe40-741e-9d71-8b7810191a94, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at block 26,740,000: all four routes need two forged keys (quorum-1 verifiers disjoint), nobody can change the verifiers, and the Solana peer is Native (mints and burns, no lock)."
  claims: "3d27a4f0d7f176a8944e2ad8418d3dd761998e6ecb9015b3384384e3809a5bfc"
related: []
---

## What happens

DRIFT is a LayerZero token: a message from any of its four peers mints the amount it states once two verifiers sign it with ECDSA keys. Two keys are enough on every route, and nobody can change the verifiers. A quantum attacker who recovers two keys mints DRIFT at will.

## Evidence

- [Its code](https://etherscan.io/address/0x36a0ff21ed15388dbbccf3e3e9c52b0f643fe6ea#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) accepts a message from any of its four peers once two verifiers sign it; two keys suffice.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/3d3ffa1c682d15d7bcd3f092d7a10e2f91e81cd6/message-minters-below-29/run-1.txt), test keys in the verifiers' place mint 1,038,936,588 DRIFT; the balances on Ethereum add up to 961,943,728.

## Reviewer notes

### Mechanism

The endpoint delivers a message once the receive library's approvals are met; the token checks the sender and mints at OFT.sol:85. Peers: BNB Chain, Solana, Base, Robinhood Chain; 0 required, 2 optional each (2 of 5, 2 of 5, 2 of 5, 2 of 3). Quorum-1 verifiers 0x5fa03555, 0xa4fe5a5b (first three) and 0xa59ba433 have disjoint signers; quorum-2 rejects repeats: two keys are the fewest.

Who can change it: delegate factory 0x42cbf0f8 pins each route once, and calls it again only in addChain for a new eid; owner LaunchOwnerV2 0xba47c320 has no setDelegate, is sealed, setPeer reverts; the endpoint owner cannot set an OApp's config; LayerZero's defaults are shared infrastructure. Factory admin 0x93620a4a can addChain a new eid and peer (a new minter), never an existing route.

Rating: HIGH. Holds nothing; value.usd 0; supplyMode 0: totalSupply() is a reported figure reportSupply can set. EVM peers burn and mint; the Solana peer is Native (mints and burns, fees only): no peer locks originals.

### Checks

- code 13,095 bytes; no proxy; owner() 0xba47c320; Sourcify: PangeaOFTV2
- value.usd 0 (no feed); whose empty (holds nothing); source names no team, project empty
- Solana (solana-peer, slot 488,969,453): store B5LuXCYJ... Native; tvl 0; escrow 25,940.6009 DRIFT (fees); peer is this token; no limits; unpaused; program immutable
- routes 30102/30168/30184/30416: 2 of 5 optional on the first three (quorums 2,2,1,1,1), 2 of 3 on 30416 (2,1,1); quorum-1 signers 0xe6a3, 0x6a2f, 0x86f0, 0x598c disjoint: two keys are fewest
- mint path: OFTCore._lzReceive credits the message amount; only endpoint and peer deliver (OAppReceiver 103, 106); no pause, no mint function; reportSupply changes only a reported figure
- verifier change: factory pins each route; owner has no setDelegate, is sealed, setPeer reverts; endpoint owner cannot set an OApp's config; defaults are shared infrastructure; addChain only adds a new eid
- run minted 1,038,936,588, the reported supply; balances here 961,943,728; one verifier short refused; other routes not run
- rated HIGH: the forged mint creates new units and redeems no pooled value

### History

- 2027-01-02: scaffolded by tools/new_finding.py at 26740000.
- 2027-01-02: filed from #6611; judgment, checks and run written.
- 2027-01-02: peers read (#7524): no EVM peer escrows; Solana unread.
- 2027-01-02: Solana peer read (#7540): Native, mints and burns, no lock; two keys on every route; confirmed HIGH.
