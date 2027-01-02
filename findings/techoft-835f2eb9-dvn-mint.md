---
id: techoft-835f2eb9-dvn-mint
format: 2
title: "Forged bridge messages mint TECH without backing"
status: confirmed
severity: MEDIUM
justification: "Forged keys mint tokens and release locked originals; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"
  name: "TechOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe2008f6bd220dcffdf6d9d96d660db1f82aa4226"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"
  fn: "symbol()(string)"
  is: "TECH"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"
  fn: "totalSupply()(uint256)"
  is: 2051483368206000000000000
  says: "the supply here is 2,051,483 TECH"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"
  fn: "peers(uint32)(bytes32)"
  args: [30106]
  is: "0x000000000000000000000000e9a3b326c5b06fa848b11e07080c3ac926fbe787"
  says: "a sender is set for Avalanche, so its messages are accepted"
  for: [notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6", 30106]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Avalanche counts"
  for: [notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000007a23612f07d81f16b26cf0b5a4c3eca0e8668df2000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Avalanche counts with two required verifiers, and one of 3 optional"
  for: [what, evidence-2, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2, notes]
- id: "quorum-d56e4eab"
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2, notes]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2, notes]
- id: "quorum-7a23612f"
  call: "0x7a23612f07d81f16b26cf0b5a4c3eca0e8668df2"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"]
  is: "0xe2008f6bd220dcffdf6d9d96d660db1f82aa4226"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000007a23612f07d81f16b26cf0b5a4c3eca0e8668df2000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0xe2008f6bd220dcffdf6d9d96d660db1f82aa4226"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000007a23612f07d81f16b26cf0b5a4c3eca0e8668df2000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xe2008f6bd220dcffdf6d9d96d660db1f82aa4226"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xe2008f6bd220dcffdf6d9d96d660db1f82aa4226"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 4 owners"
  for: [notes]
- id: "owner"
  call: "0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"
  fn: "owner()(address)"
  is: "0xe2008f6bd220dcffdf6d9d96d660db1f82aa4226"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork (test_835f2eb9): minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/MintersBelow11.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "ecdsa-589dedbd"
  source: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: "ecdsa-d56e4eab"
  source: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  file: "contracts/uln/MultiSig.sol"
  line: 65
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: "ecdsa-38027580"
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: "ecdsa-7a23612f"
  source: "0x7a23612f07d81f16b26cf0b5a4c3eca0e8668df2"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: "ecdsa-a59ba433"
  source: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: "owner-setpeer"
  source: "0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oapp/OAppCore.sol"
  line: 43
  has: "function setPeer(uint32 _eid, bytes32 _peer) public virtual onlyOwner {"
  says: "the owner sets the peer for a route"
  for: [notes]
- id: "owner-setdelegate"
  source: "0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oapp/OAppCore.sol"
  line: 80
  has: "function setDelegate(address _delegate) public onlyOwner {"
  says: "the owner can name another delegate, which sets the verifiers"
  for: [justification, notes]
- id: "owner-inspector"
  source: "0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFTCore.sol"
  line: 94
  has: "function setMsgInspector(address _msgInspector) public virtual onlyOwner {"
  says: "the owner can set a message inspector"
  for: [notes]
- id: "inspector"
  call: "0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"
  fn: "msgInspector()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no message inspector is set"
  for: [notes]
- id: "no-pause"
  selector: "0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"
  fn: "pause()"
  absent: true
  says: "the code has no pause function"
  for: [notes]
- id: "no-cap"
  selector: "0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"
  fn: "cap()"
  absent: true
  says: "the code has no supply cap function"
  for: [notes]
- id: "delegate-owners"
  call: "0xe2008f6bd220dcffdf6d9d96d660db1f82aa4226"
  fn: "getOwners()(address[])"
  is: ["0x4416337160bfeae9d0ae9a0b4020d753996bc235", "0xbbff05abd75a1f5532d22bdcbd2df71533433c1e", "0x03d4fe730136df50b13542e0b1cc276251517500", "0xd76ed14e9dbb0983489f4a1bbb45ec18ac78b7df"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0x4416337160bfeae9d0ae9a0b4020d753996bc235"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0xbbff05abd75a1f5532d22bdcbd2df71533433c1e"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0x03d4fe730136df50b13542e0b1cc276251517500"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-4"
  code: "0xd76ed14e9dbb0983489f4a1bbb45ec18ac78b7df"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-module"
  call: "0xe2008f6bd220dcffdf6d9d96d660db1f82aa4226"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "the Safe has no module"
  for: [notes]
- id: "delegate-guard"
  storage: "0xe2008f6bd220dcffdf6d9d96d660db1f82aa4226"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0"
  says: "no transaction guard is set"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9cbe75635c14b849ebda894cedadea66d479d577/minter-homes-7429/README.md"
  says: "on Avalanche the bridge locks 670.6 million TECH and pays them out to whoever sends TECH home"
  for: [what, notes]
- id: "peer-30110"
  call: "0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x000000000000000000000000488ef48ff9d803087cc96b347fc250244a9e8260"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [notes]
- id: "peer-30181"
  call: "0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"
  fn: "peers(uint32)(bytes32)"
  args: [30181]
  is: "0x000000000000000000000000c752f7ceffd8a52e541b256d2c73e65f8bac60c7"
  says: "a sender is set for Mantle, so its messages are accepted"
  for: [what, notes]
- id: "peer-30184"
  call: "0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000e9a3b326c5b06fa848b11e07080c3ac926fbe787"
  says: "a sender is set for Base, so its messages are accepted"
  for: [notes]
- id: "library-30110"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [notes]
- id: "library-30181"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6", 30181]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Mantle counts"
  for: [what, notes]
- id: "library-30184"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [notes]
- id: "verifiers-30110"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000007a23612f07d81f16b26cf0b5a4c3eca0e8668df2000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Arbitrum counts with two required verifiers, and one of 3 optional"
  for: [what, evidence-2, notes]
- id: "verifiers-30181"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000835f2eb9b3dd2913f59019bfbc7b61a12ef96cd600000000000000000000000000000000000000000000000000000000000075e5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000007a23612f07d81f16b26cf0b5a4c3eca0e8668df20000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  says: "a message from Mantle counts with two required verifiers, and one of 3 optional"
  for: [what, evidence-2, justification, notes]
- id: "verifiers-30184"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000835f2eb9b3dd2913f59019bfbc7b61a12ef96cd600000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000007a23612f07d81f16b26cf0b5a4c3eca0e8668df2000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Base counts with two required verifiers, and one of 3 optional"
  for: [what, evidence-2, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d444-d270-7737-bae0-7555104d50ad, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every re-runnable check holds at block 26,740,000: two required and one of three optional ECDSA verifiers (five keys), the 2-of-4 Safe switches them with no module or guard, and Avalanche's bridge releases 670.6 million TECH sent home."
  claims: "55c5388bc0e380e9e60d454bc6cead34e54e5a523c7af4963e13329791a50569"
- who: "skylenet:T-01a2d444-d270-7737-bae0-7555104d50ad, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,740,000: Mantle, the weakest route, needs four ECDSA keys, the others five; two keys of the 2-of-4 Safe switch the verifiers, fewer than the four the front names; Avalanche's 670.6 million release stands."
  claims: "1acaad6fd22e6a2faeae344105cabe8ca077dba8011d15e0b912fcb59e40fdf5"
related: []
---

## What happens

This bridge mints TECH on a message from Mantle, its weakest route. Two required verifiers and one of three optional must sign it, four ECDSA keys. A quantum attacker who recovers four keys mints TECH at will, and sent home to Avalanche, releases the 670.6 million TECH locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Mantle through once two required verifiers and one of three optional have signed it: four ECDSA keys. Its Avalanche, Arbitrum and Base routes need five.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 2,051,483 TECH, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85 (its `_credit`), with no cap, pause or rate-limit function in the code and no message inspector set. The owner sets the peer and the delegate, and can set a message inspector; none of these changes the verifiers except through the delegate.

Peers are set for 4 chains: Avalanche, Arbitrum, Mantle and Base. Avalanche, Arbitrum and Base each count a message with two required verifiers and one of three optional (five keys); Mantle, the weakest, requires 589dedbd (quorum 2) and 7a23612f (quorum 1) plus one of three optional (a59ba433, quorum 1), four keys. The run uses Avalanche. Who can change it: 0xe2008f6b, a Safe that needs 2 of 4 owners (plain keys, no module, no guard), sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,492 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xe2008f6bd220dcffdf6d9d96d660db1f82aa4226
- Sourcify for 0x835f2eb9b3dd2913f59019bfbc7b61a12ef96cd6: verified, name TechOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- No pause function, rate limit or supply cap exists; no message inspector is set. The owner can set the peer, the delegate and a message inspector.
- The Safe that sets the verifiers needs 2 of its 4 plain ECDSA keys, with no module and no guard.
- A shorter way in: two keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the four keys the weakest route needs.
- Where forged TECH can go: its bridge on Avalanche locks 670.6 million TECH and pays them out to whoever sends TECH home; sending TECH home from Ethereum is accepted. The other ends on Arbitrum, Mantle and Base mint too and hold none locked (home, read on Avalanche on 2 January 2027).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the guards, the shorter way in and where forged TECH goes (#7429).
