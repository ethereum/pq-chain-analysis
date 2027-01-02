---
id: pangeaoftv2-34b725a4-dvn-mint
format: 2
title: Forged bridge messages mint DINU that redeems the originals locked on Solana
status: confirmed
severity: CRITICAL
justification: Forged verifier keys mint DINU that redeems the originals locked on Solana; nobody can change the verifiers.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  name: PangeaOFTV2
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x34b725a4268e409d15cd70cc09489d99372306ea#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xf17639b2d8efa07a31a6e06ab255540125e1027a'
value:
  usd: 0
  whose: null
  basis: escrow
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move holders to a token whose verifiers check post-quantum signatures; closing the Solana route stops the release but leaves the lock stuck.
evidence_level: executed
checks:
- id: mint
  source: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  file: lib/layerzero/oft-evm/contracts/OFT.sol
  line: 85
  has: _mint(_to, _amountLD);
  says: a delivered transfer mints the amount the message states
  for:
  - what
  - evidence-1
- id: symbol
  call: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  fn: symbol()(string)
  is: DINU
  says: the token's symbol
  for:
  - what
- id: supply
  call: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  fn: totalSupply()(uint256)
  is: 1000000000000000000
  says: the supply the token reports is 1,000,000,000 DINU
  for:
  - evidence-3
  - notes
- id: self-token
  call: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  fn: token()(address)
  is: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  says: the application is the token itself, so it mints rather than paying from an escrow
  for:
  - what
  - notes
- id: local-supply
  call: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  fn: localSupply()(uint256)
  is: 183513557672953000
  says: the balances on Ethereum add up to 183,513,557 DINU
  for:
  - evidence-3
  - notes
- id: peer
  call: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  fn: peers(uint32)(bytes32)
  args:
  - 30102
  is: '0x00000000000000000000000034b725a4268e409d15cd70cc09489d99372306ea'
  says: a sender is set for BNB Chain, so its messages are accepted
  for:
  - what
  - notes
- id: peer-30168
  call: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  fn: peers(uint32)(bytes32)
  args:
  - 30168
  is: '0x1656d65bc311b52c965cbebacc12aaf82620784d5d8108e72579b9f46f36bc2e'
  says: a sender is set for Solana, so its messages are accepted
  for:
  - what
  - notes
- id: peer-30184
  call: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  fn: peers(uint32)(bytes32)
  args:
  - 30184
  is: '0x00000000000000000000000034b725a4268e409d15cd70cc09489d99372306ea'
  says: a sender is set for Base, so its messages are accepted
  for:
  - what
  - notes
- id: peer-30416
  call: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  fn: peers(uint32)(bytes32)
  args:
  - 30416
  is: '0x00000000000000000000000034b725a4268e409d15cd70cc09489d99372306ea'
  says: a sender is set for Robinhood Chain, so its messages are accepted
  for:
  - what
  - notes
- id: library
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0x34b725a4268e409d15cd70cc09489d99372306ea'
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
  - '0x34b725a4268e409d15cd70cc09489d99372306ea'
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
  - '0x34b725a4268e409d15cd70cc09489d99372306ea'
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
  - '0x34b725a4268e409d15cd70cc09489d99372306ea'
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
  data: '0x43ea4fa900000000000000000000000034b725a4268e409d15cd70cc09489d99372306ea0000000000000000000000000000000000000000000000000000000000007596'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: a message from BNB Chain counts with 0 required verifiers and two of 5 optional
  for:
  - what
  - evidence-2
  - justification
- id: verifiers-30168
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000034b725a4268e409d15cd70cc09489d99372306ea00000000000000000000000000000000000000000000000000000000000075d8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: a message from Solana counts with 0 required verifiers and two of 5 optional
  for:
  - what
  - evidence-2
  - notes
- id: verifiers-30184
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000034b725a4268e409d15cd70cc09489d99372306ea00000000000000000000000000000000000000000000000000000000000075e8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: a message from Base counts with 0 required verifiers and two of 5 optional
  for:
  - what
  - evidence-2
  - notes
- id: verifiers-30416
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa900000000000000000000000034b725a4268e409d15cd70cc09489d99372306ea00000000000000000000000000000000000000000000000000000000000076d0'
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
  - '0x34b725a4268e409d15cd70cc09489d99372306ea'
  is: '0xf7052a4e38e241bc66bfae6eb27d10b2a42cacb4'
  says: the endpoint lets the launch factory, its delegate, set the verifiers
  for:
  - justification
  - notes
- id: factory-pins
  source: '0xf7052a4e38e241bc66bfae6eb27d10b2a42cacb4'
  file: src/v2/LaunchFactoryBaseV2.sol
  lines:
  - 130
  - 136
  has: LaunchOwner has no way to change the delegate
  says: the factory pins each route once and calls the endpoint again only in addChain for a new eid
  for:
  - what
  - justification
  - action
  - notes
- id: factory-wire
  source: '0xf7052a4e38e241bc66bfae6eb27d10b2a42cacb4'
  file: src/v2/LaunchFactoryBaseV2.sol
  line: 1129
  has: endpoint.setConfig(token, r.receiveLib, receive_);
  says: the factory sets each route verifier config from its fixed table
  for:
  - justification
  - notes
- id: add-chain
  source: '0xf7052a4e38e241bc66bfae6eb27d10b2a42cacb4'
  file: src/v2/UniswapLaunchFactoryV2Joiner.sol
  line: 125
  has: if (msg.sender != admin) revert NotAdmin();
  says: only the factory admin can add a chain
  for:
  - justification
  - notes
- id: add-peer
  source: '0xf17639b2d8efa07a31a6e06ab255540125e1027a'
  file: src/v2/LaunchOwnerV2.sol
  line: 178
  has: if (had != bytes32(0)) revert PeerAlreadySet(eid, had);
  says: a peer already set is refused, so addChain cannot repoint an existing route
  for:
  - justification
  - notes
- id: factory-admin
  call: '0xf7052a4e38e241bc66bfae6eb27d10b2a42cacb4'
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
  call: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  fn: owner()(address)
  is: '0xf17639b2d8efa07a31a6e06ab255540125e1027a'
  says: the token is owned by its LaunchOwner contract
  for:
  - justification
  - notes
- id: owner-no-delegate
  bytecode: '0xf17639b2d8efa07a31a6e06ab255540125e1027a'
  has: ca5eb5e1
  absent: true
  says: the LaunchOwner's code has no setDelegate selector, so it cannot name another delegate
  for:
  - what
  - justification
  - action
  - notes
- id: owner-sealed
  call: '0xf17639b2d8efa07a31a6e06ab255540125e1027a'
  fn: sealed_()(bool)
  is: true
  says: its peers are sealed
  for:
  - what
  - justification
  - action
  - notes
- id: owner-admin
  call: '0xf17639b2d8efa07a31a6e06ab255540125e1027a'
  fn: admin()(address)
  is: '0x5a48b7f87e8f80fde6123c9d10545fcd54fefd6f'
  says: the LaunchOwner admin
  for:
  - notes
- id: owner-setpeer-refused
  call: '0xf17639b2d8efa07a31a6e06ab255540125e1027a'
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
  source: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  file: lib/layerzero/oft-evm/contracts/OFTCore.sol
  line: 277
  has: _credit(toAddress, _toLD(_message.amountSD()), _origin.srcEid);
  says: the receive path credits the amount the message states
  for:
  - what
  - notes
- id: endpoint-only
  source: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  file: lib/layerzero/oapp-evm/contracts/oapp/OAppReceiver.sol
  line: 103
  has: if (address(endpoint) != msg.sender) revert OnlyEndpoint(msg.sender);
  says: only the endpoint can call lzReceive
  for:
  - what
  - notes
- id: peer-only
  source: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  file: lib/layerzero/oapp-evm/contracts/oapp/OAppReceiver.sol
  line: 106
  has: if (_getPeerOrRevert(_origin.srcEid) != _origin.sender) revert OnlyPeer(_origin.srcEid, _origin.sender);
  says: only the peer on file for that chain can deliver a message
  for:
  - what
  - notes
- id: no-pause
  selector: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  fn: pause()
  absent: true
  says: the token has no pause function
  for:
  - notes
- id: no-mint
  selector: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  fn: mint(address,uint256)
  absent: true
  says: the token has no mint function
  for:
  - notes
- id: report-supply
  source: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  file: src/v2/PangeaOFTV2.sol
  line: 285
  has: Set the reported supply. Moves no balance and mints nothing.
  says: reportSupply changes only a reported figure and mints nothing
  for:
  - notes
- id: supply-mode
  call: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  fn: supplyMode()(uint8)
  is: 1
  says: the supply mode
  for:
  - notes
- id: supply-reporter
  call: '0x34b725a4268e409d15cd70cc09489d99372306ea'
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
  says: Solana's peer is an Adapter store that locks DINU in escrow and pays it out on an inbound message; program immutable
  for:
  - what
  - evidence-3
  - justification
  - action
  - notes
- id: send-home
  call: '0x34b725a4268e409d15cd70cc09489d99372306ea'
  fn: send((uint32,bytes32,uint256,uint256,bytes,bytes,bytes),(uint256,uint256),address)((bytes32,uint64,(uint256,uint256)),(uint256,uint256))
  args:
  - - 30168
    - '0x00000000000000000000000000000000000000000000000000000000c0ffee77'
    - 1000000000000
    - 0
    - 0x
    - 0x
    - 0x
  - - 1351092182134140
    - 0
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  value: 1351092182134140
  from: '0x000000000004444c5dc75cb358380d2e3de08a90'
  is:
  - - '0xf6f23125163132aedba476665a2b81940cffa3d926d48efbeac847dfe38ffad1'
    - 35
    - - 1351092182134140
      - 0
  - - 1000000000000
    - 998000000000
  says: 'a holder''s ordinary send to Solana passes: 1,000 DINU is debited, 998 burned, and a message goes to the peer'
  for:
  - what
  - evidence-3
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at block 26,740,000: all four routes need two forged keys, nobody can change the verifiers, and Solana's Adapter store locks 758,777,704.38 DINU that the send home redeems; no fix is available."
  claims: "fa1a6ec8780ff084a962accafb8ec789a30ca78965a30f13fab8561c042b84e2"
related: []
---

## What happens

DINU is a LayerZero token: a message from any of its four peers mints the amount it states once two verifiers sign it with ECDSA keys. Nobody can change the verifiers. A quantum attacker who recovers two keys mints DINU, sends it to Solana and is paid from the 758.8 million DINU locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x34b725a4268e409d15cd70cc09489d99372306ea#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) accepts a message from any of its four peers once two verifiers sign it; two keys suffice.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/3d3ffa1c682d15d7bcd3f092d7a10e2f91e81cd6/message-minters-below-29/run-1.txt), test keys in the verifiers' place mint 1,000,000,000 DINU; [Solana's lock](https://github.com/skylenet/pq-chain-analysis/blob/ad8c7e765bb0ec004ba79959c56144c5adb8a6c8/minter-homes/solana-pangea/README.md) holds 758,777,704 DINU that a genuine message from this token pays out.

## Reviewer notes

### Mechanism

The endpoint delivers a message once the receive library's approvals are met; the token checks the sender and mints at OFT.sol:85. Peers: BNB Chain, Solana, Base, Robinhood Chain; 0 required, 2 optional each (2 of 5, 2 of 5, 2 of 5, 2 of 3). Quorum-1 verifiers 0x5fa03555, 0xa4fe5a5b (first three) and 0xa59ba433 have disjoint signers; quorum-2 rejects repeats: two keys are the fewest.

Who can change it: delegate factory 0xf7052a4e pins each route once, and calls it again only in addChain for a new eid; owner LaunchOwnerV2 0xf17639b2 has no setDelegate, is sealed, setPeer reverts; the endpoint owner cannot set an OApp's config; LayerZero's defaults are shared infrastructure. Factory admin 0x93620a4a can addChain a new eid and peer (a new minter), never an existing route.

Rating: CRITICAL. Holds nothing; value.usd 0. Solana's peer is Adapter: escrow holds 758,777,704.380043 DINU; peer is this token, no limits, unpaused. A forged mint sent home unlocks the originals. Store admin 0x46orND2... can only close the route, leaving the lock stuck. The forged mint redeems the originals locked on Solana (#7302).

### Checks

- code 13,095 bytes; no proxy; owner() 0xf17639b2; Sourcify: PangeaOFTV2
- value.usd 0 (no feed); whose empty (the lock backs holders' tokens); source names no team, project empty
- Solana (solana-peer, slot 488,969,453): store 2WCmb1v8... Adapter; mint 7Tm28BFy... no authority; escrow J7FmL8ps... holds 758,777,704.380043 DINU (tvl 758,754,441.484328); peer is this token; no limits; unpaused; program immutable
- routes 30102/30168/30184/30416: 2 of 5 optional on the first three (quorums 2,2,1,1,1), 2 of 3 on 30416 (2,1,1); quorum-1 signers 0xe6a3, 0x6a2f, 0x86f0, 0x598c disjoint: two keys are fewest
- mint path: OFTCore._lzReceive credits the message amount; only endpoint and peer deliver (OAppReceiver 103, 106); no pause, no mint function; reportSupply changes only a reported figure
- verifier change: factory pins each route; owner has no setDelegate, is sealed, setPeer reverts; endpoint owner cannot set an OApp's config; defaults are shared infrastructure; addChain only adds a new eid
- send home (send-home): send from PoolManager to Solana of 1,000 DINU passes (1,000 sent, 998 burned, 2 fee); the message pays from escrow. Store admin 0x46orND2... (PDA) can change the peer or set a rate limit: closes the route, lock stuck; pauser not set; none acted
- run minted 1,000,000,000, the reported supply; balances here 183,513,557; one verifier short refused; other routes not run
- rated CRITICAL: the forged mint redeems the originals locked on Solana (#7302)

### History

- 2027-01-02: scaffolded by tools/new_finding.py at 26740000.
- 2027-01-02: filed from #6611; judgment, checks and run written.
- 2027-01-02: peers read (#7524): no EVM peer escrows; Solana unread.
- 2027-01-02: Solana peer read (#7540): Adapter locks 758,777,704.380043 DINU; send home passes; HIGH to CRITICAL (step 3: redeems locked originals; #7302).
