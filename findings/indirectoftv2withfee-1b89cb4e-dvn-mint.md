---
id: indirectoftv2withfee-1b89cb4e-dvn-mint
format: 2
title: "Forged LayerZero messages mint SKYA without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint SKYA; its token's admin can move minting to a new bridge, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x1b89cb4e324af944383d70074527c6751caed01b"
  name: "IndirectOFTV2WithFee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1b89cb4e324af944383d70074527c6751caed01b#code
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
impact: funds-loss
action: "Move SKYA's minting to a bridge that checks post-quantum signatures, once one exists, and revoke this one."
evidence_level: executed
checks:
- id: "mint"
  source: "0x1b89cb4e324af944383d70074527c6751caed01b"
  file: "contracts/oft/fee/IndirectOFTV2WithFee.sol"
  line: 51
  has: "IMintableBurnable(innerToken).mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x1b89cb4e324af944383d70074527c6751caed01b"
  fn: "token()(address)"
  is: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  says: "the token it mints, SKYA"
  for: [what]
- id: "supply"
  call: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  fn: "totalSupply()(uint256)"
  is: 339539075693323552482140441
  says: "the supply here is 339,539,075 SKYA"
  for: [evidence-3, notes]
- id: "remote"
  call: "0x1b89cb4e324af944383d70074527c6751caed01b"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [184]
  is: "0x90ed8f1dc86388f14b64ba8fb4bbd23099f182401b89cb4e324af944383d70074527c6751caed01b"
  says: "a sender is trusted on Base"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x1b89cb4e324af944383d70074527c6751caed01b"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x1b89cb4e324af944383d70074527c6751caed01b"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa90000000000000000000000001b89cb4e324af944383d70074527c6751caed01b00000000000000000000000000000000000000000000000000000000000000b8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts once four verifiers confirm it"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "owner"
  call: "0x1b89cb4e324af944383d70074527c6751caed01b"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "its owner is renounced, so nobody can set its own verifiers"
  for: [what, evidence-2, justification, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/run-1.txt"
  says: "the run on a fork: minted with test keys, refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/Lz1Minters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c264fa4bb38269feab18af09849a1d948adf6119/minter-routes-7467/routes.txt"
  says: "every chain with a trusted sender, the verifiers each needs and their keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c264fa4bb38269feab18af09849a1d948adf6119/minter-routes-7467/lz1routes.py"
  says: "the script that read them"
  for: [notes]
- id: "app-default"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x39e3f9380000000000000000000000001b89cb4e324af944383d70074527c6751caed01b00000000000000000000000000000000000000000000000000000000000000b8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "the app set no verifiers of its own for Base: the library's default applies"
  for: [what, evidence-2, notes]
- id: "lz-owner"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  fn: "owner()(address)"
  is: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  says: "LayerZero's OneSig owns the library and sets its defaults"
  for: [what, evidence-2, notes]
- id: "lz-threshold"
  call: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  fn: "threshold()(uint256)"
  is: 5
  says: "it acts on five of its signers' signatures"
  for: [what, evidence-2, notes]
- id: "lz-signers"
  call: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  fn: "totalSigners()(uint256)"
  is: 9
  says: "it has nine signers"
  for: [notes]
- id: "lz-switch"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x29460b0b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  is: "0x"
  says: "the OneSig can set the default verifiers for messages from Base"
  for: [what, evidence-2, notes]
- id: "lz-switch-other"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x29460b0b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "Ownable: caller is not the owner"
  says: "anyone else is refused"
  for: [what, evidence-2, notes]
- id: "token-minter"
  call: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x1b89cb4e324af944383d70074527c6751caed01b"]
  is: true
  says: "the token lets this bridge mint"
  for: [what, justification, action, notes]
- id: "token-mint-role"
  source: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  file: "contracts/SekuyaToken.sol"
  line: 48
  has: "require(hasRole(MINTER_ROLE, _msgSender())"
  says: "only an account with the minter role mints"
  for: [justification, action, notes]
- id: "token-cap"
  source: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  file: "contracts/SekuyaToken.sol"
  line: 49
  has: "require((totalSupply() + amount) <= MAX_SUPPLY"
  says: "no mint takes the supply past the cap"
  for: [what, notes]
- id: "token-cap-amount"
  call: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  fn: "MAX_SUPPLY()(uint256)"
  is: 1000000000000000000000000000
  says: "the cap is 1,000,000,000 SKYA"
  for: [what, notes]
- id: "token-admin"
  call: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x68789e65b2439d51481f24e8c35f5d68e898cb56"]
  is: true
  says: "this Safe holds the token's admin role"
  for: [justification, action, notes]
- id: "token-admin-safe"
  call: "0x68789e65b2439d51481f24e8c35f5d68e898cb56"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "a Safe that needs three signatures"
  for: [justification, notes]
- id: "token-admin-granted"
  logs: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x00000000000000000000000068789e65b2439d51481f24e8c35f5d68e898cb56"]
  from: 21834932
  to: 21834932
  count: 1
  says: "the role was granted to it in block 21,834,932"
  for: [notes]
- id: "token-revoke"
  call: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  data: "0xd547741f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000001b89cb4e324af944383d70074527c6751caed01b"
  from: "0x68789e65b2439d51481f24e8c35f5d68e898cb56"
  is: "0x"
  says: "the Safe can revoke this bridge's minter role"
  for: [justification, action, notes]
- id: "token-revoke-other"
  call: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  data: "0xd547741f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000001b89cb4e324af944383d70074527c6751caed01b"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "AccessControl: account 0x1111111111111111111111111111111111111111 is missing role"
  says: "anyone else is refused"
  for: [notes]
- id: "token-admin-deployer"
  call: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x7a157731305abcd1b700466b48c4a8dd55585a53"]
  is: false
  says: "the deployer no longer holds the admin role"
  for: [notes]
- id: "token-admin-owners"
  call: "0x68789e65b2439d51481f24e8c35f5d68e898cb56"
  fn: "getOwners()(address[])"
  is: ["0x0449613458f8fafeee98c9d6d8f62b8a4046f613", "0x15a55eeaacc84e788d59e334e0ff2359cba0eebe", "0xca77dc764f396421a80049ac33f3a811d893dcf1", "0xd22b7e4b96dc83f85350020370c17467761e95c3", "0x469e997e4a70ffc6279d466031062c92ed682e9d"]
  says: "the admin Safe's five owners"
  for: [justification, notes]
- id: "token-admin-key-04496134"
  code: "0x0449613458f8fafeee98c9d6d8f62b8a4046f613"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "token-admin-key-15a55eea"
  code: "0x15a55eeaacc84e788d59e334e0ff2359cba0eebe"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "token-admin-key-ca77dc76"
  code: "0xca77dc764f396421a80049ac33f3a811d893dcf1"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "token-admin-key-d22b7e4b"
  code: "0xd22b7e4b96dc83f85350020370c17467761e95c3"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "token-admin-key-469e997e"
  code: "0x469e997e4a70ffc6279d466031062c92ed682e9d"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "lz-endpoint-owner"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "owner()(address)"
  is: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  says: "LayerZero's OneSig owns the endpoint, which sets the default library version"
  for: [notes]
- id: "lz-signer-list"
  call: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  fn: "getSigners()(address[])"
  is: ["0x67d4d42ceb2144c7cb92e820ca74000910563b23", "0xf215c7478359a9150261ca877d9094a17e5d4aae", "0x67898c4420e25e83c90dc247cf20aa27afb9b53a", "0x771dcacb96024d1e55fd21fe8a8187aa7ec9e77e", "0xd144dad189f060bf6fda615cca60479329dd9e35", "0xdfe4027209c795b84d39ffbff86bf73572571bad", "0x2be094f1c9aaf76ad3a789ea4f047bbe7d1db552", "0xff68e4635fd0bb2685da6c6553b33a6b7f6188d9", "0xaefd7fc77cc80532b5ef4ce786b8f0c6d93d5f33"]
  says: "the OneSig's nine signers"
  for: [what, evidence-2, notes]
- id: "lz-signer-67d4d42c"
  code: "0x67d4d42ceb2144c7cb92e820ca74000910563b23"
  is: "empty"
  says: "a OneSig signer, a plain key"
  for: [what, evidence-2, notes]
- id: "lz-signer-f215c747"
  code: "0xf215c7478359a9150261ca877d9094a17e5d4aae"
  is: "empty"
  says: "a OneSig signer, a plain key"
  for: [what, evidence-2, notes]
- id: "lz-signer-67898c44"
  code: "0x67898c4420e25e83c90dc247cf20aa27afb9b53a"
  is: "empty"
  says: "a OneSig signer, a plain key"
  for: [what, evidence-2, notes]
- id: "lz-signer-771dcacb"
  code: "0x771dcacb96024d1e55fd21fe8a8187aa7ec9e77e"
  is: "empty"
  says: "a OneSig signer, a plain key"
  for: [what, evidence-2, notes]
- id: "lz-signer-d144dad1"
  code: "0xd144dad189f060bf6fda615cca60479329dd9e35"
  is: "empty"
  says: "a OneSig signer, a plain key"
  for: [what, evidence-2, notes]
- id: "lz-signer-dfe40272"
  code: "0xdfe4027209c795b84d39ffbff86bf73572571bad"
  is: "empty"
  says: "a OneSig signer, a plain key"
  for: [what, evidence-2, notes]
- id: "lz-signer-2be094f1"
  code: "0x2be094f1c9aaf76ad3a789ea4f047bbe7d1db552"
  is: "empty"
  says: "a OneSig signer, a plain key"
  for: [what, evidence-2, notes]
- id: "lz-signer-ff68e463"
  code: "0xff68e4635fd0bb2685da6c6553b33a6b7f6188d9"
  is: "empty"
  says: "a OneSig signer, a plain key"
  for: [what, evidence-2, notes]
- id: "lz-signer-aefd7fc7"
  code: "0xaefd7fc77cc80532b5ef4ce786b8f0c6d93d5f33"
  is: "empty"
  says: "a OneSig signer, a plain key"
  for: [what, evidence-2, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Base (184) follows ReceiveUln301's default (app-default empty): 4 DVNs, 6 keys; OneSig 5 of 9 plain keys passes setDefaultUlnConfigs, others refused; run mints under cap; Safe 3/5 revokes"
  claims: "86d967f92990a8c35990654d1d0f36ee2d412fc37ee3941822ce8dc47a18d9e9"
- who: "skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Base (184) follows ReceiveUln301's default (app-default empty): 4 DVNs, 6 keys; OneSig 5 of 9 plain keys passes setDefaultUlnConfigs, others refused; run mints under cap; Safe 3/5 revokes"
  claims: "6f1b4db605290454c38975f9c4117ef0670cffa358cc1f3e2f762132c05339ad"
related: []
---

## What happens

This LayerZero v1 bridge mints SKYA when a message from Base says so, up to the token's cap of 1,000,000,000. Six forged verifier keys on that route are enough, or five forged keys of LayerZero's own multisig, which can switch the verifiers first. Either way a quantum attacker mints SKYA.

## Evidence

- [Its code](https://etherscan.io/address/0x1b89cb4e324af944383d70074527c6751caed01b#code) mints whatever amount a delivered transfer states.
- Its owner is renounced, so [LayerZero's multisig](https://etherscan.io/address/0xbe010a7e3686fdf65e93344ab664d065a0b02478) sets its verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Base through once four have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/run-1.txt), test keys in the verifiers' place mint 339,539,075 SKYA, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with ReceiveUln301 0x245b6e8f (version 5), which takes a packet once the app's DVNs verify it; the executor's commitVerification delivers it. The app checks the sender it trusts for the chain, and its credit mints through the token (IndirectOFTV2WithFee.sol line 51). The route from Base needs four verifiers: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433; together they need six keys. Base (184) is the only chain with a trusted sender. The token mints only for its minter role, which this bridge has, and never past its cap of 1,000,000,000 (token-cap). A failed credit would be stored by the non-blocking app rather than revert.

Who can change it: the app's owner is renounced (owner), so nobody of its own sets its verifiers. It sets none of its own for Base (app-default) and pins no library (routes), so it follows ReceiveUln301's defaults, which LayerZero's OneSig 0xbe010a7e, five of nine, can set (lz-switch, refused from another account): five keys, fewer than the route's six, and shared infrastructure. The token's admin, a Safe 0x68789e65 that needs three of five (token-admin), can revoke this bridge's minter role (token-revoke) and grant it to a new bridge.

Rating: the token's administration can move minting to a new bridge, once one checks post-quantum signatures: a new deployment plus a setting ("A setting with nothing to switch to"): MEDIUM. The same admin can grant the minter role to any account; that is a power of its own, not folded in here.

### Checks

- eth_getCode at block 26,740,000: 17,911 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() returns the zero address (owner)
- Sourcify for 0x1b89cb4e324af944383d70074527c6751caed01b: verified, name IndirectOFTV2WithFee
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. What the minted tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v1 chain id from 101 to 459 read for a trusted sender (routes): 184 only. Run: Base (run). Not run: a switch by the OneSig, and a pause.
- The token's deployer 0x7a157731 no longer holds its admin role (token-admin-deployer); the Safe got it in block 21,834,932 (token-admin-granted).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293 (#7467): the owner is renounced, not a plain key; the front names LayerZero's OneSig, five keys, which can switch the verifiers first (#7194); MEDIUM rests on the token's admin Safe, which can move minting to a new bridge.
