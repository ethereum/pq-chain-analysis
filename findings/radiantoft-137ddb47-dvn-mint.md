---
id: radiantoft-137ddb47-dvn-mint
format: 2
title: "Forged LayerZero messages mint RDNT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint RDNT at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x137ddb47ee24eaa998a535ab00378d6bfa84f893"
  name: "RadiantOFT"
  project: radiant
  label:
  code: verified
  code_url: https://etherscan.io/address/0x137ddb47ee24eaa998a535ab00378d6bfa84f893#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0235a22a38dd09291800e097bd2ebe6e3b4d5f04"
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
  source: "0x137ddb47ee24eaa998a535ab00378d6bfa84f893"
  file: "@layerzerolabs/solidity-examples/contracts/token/oft/v2/OFTV2.sol"
  line: 40
  has: "_mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x137ddb47ee24eaa998a535ab00378d6bfa84f893"
  fn: "token()(address)"
  is: "0x137ddb47ee24eaa998a535ab00378d6bfa84f893"
  says: "it is the token itself, RDNT"
  for: [what]
- id: "supply"
  call: "0x137ddb47ee24eaa998a535ab00378d6bfa84f893"
  fn: "totalSupply()(uint256)"
  is: 160684710917540330000000000
  says: "the supply here is 160,684,710 RDNT"
  for: [evidence-3, notes]
- id: "remote"
  call: "0x137ddb47ee24eaa998a535ab00378d6bfa84f893"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [110]
  is: "0x3082cc23568ea640225c2467653db90e9250aaa0137ddb47ee24eaa998a535ab00378d6bfa84f893"
  says: "a sender is trusted on Arbitrum"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x137ddb47ee24eaa998a535ab00378d6bfa84f893"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x137ddb47ee24eaa998a535ab00378d6bfa84f893"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa9000000000000000000000000137ddb47ee24eaa998a535ab00378d6bfa84f893000000000000000000000000000000000000000000000000000000000000006e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts once four verifiers confirm it"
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
  call: "0x137ddb47ee24eaa998a535ab00378d6bfa84f893"
  fn: "owner()(address)"
  is: "0x0235a22a38dd09291800e097bd2ebe6e3b4d5f04"
  says: "its owner"
  for: [what, evidence-2, justification, action, notes]
- id: "owner-safe"
  call: "0x0235a22a38dd09291800e097bd2ebe6e3b4d5f04"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "a Safe that needs four signatures"
  for: [what, evidence-2, notes]
- id: "switch"
  call: "0x137ddb47ee24eaa998a535ab00378d6bfa84f893"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0235a22a38dd09291800e097bd2ebe6e3b4d5f04"
  is: "0x"
  says: "the owner can set the verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x137ddb47ee24eaa998a535ab00378d6bfa84f893"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: "anyone else is refused"
  for: [notes]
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
- id: "team"
  source: "0x137ddb47ee24eaa998a535ab00378d6bfa84f893"
  file: "contracts/radiant/token/RadiantOFT.sol"
  line: 12
  has: "@author Radiant Devs"
  says: "its source names Radiant's developers as its authors"
  for: [project]
- id: "owner-owners"
  call: "0x0235a22a38dd09291800e097bd2ebe6e3b4d5f04"
  fn: "getOwners()(address[])"
  is: ["0xa3c8d968134d5ae3c32c25d72a0d37c4b623002d", "0xfa71410931970f5ca5fefee8f2c236d5b97d513a", "0xb8b1d4239bd1b5f648012717bee318625824c778", "0xc6ec21750da7bcae87452e10127b21172e39a21a", "0x8882dc6b444d22306f7c45765bddc75acbdc8ba9", "0x28a664bd3962eec459b6f3477e0eeadc1fa0b926", "0xd0a16e09d8b0d77503c5f3ec05287b06c6c6cfcf", "0x7e733bed445460b5f67929594c3b16ed450f8e89", "0xbbb33de35c4489e98965945b088ea5361df9eb26", "0x0c75fa5a5f1c0997e3eea425cfa13184ed0ec9e5", "0xe1c6aed39d02d0898a72c77a3b8e29810dfb0140"]
  says: "the Safe's eleven owners"
  for: [justification, notes]
- id: "owner-key-a3c8d968"
  code: "0xa3c8d968134d5ae3c32c25d72a0d37c4b623002d"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-fa714109"
  code: "0xfa71410931970f5ca5fefee8f2c236d5b97d513a"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-b8b1d423"
  code: "0xb8b1d4239bd1b5f648012717bee318625824c778"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-c6ec2175"
  code: "0xc6ec21750da7bcae87452e10127b21172e39a21a"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-8882dc6b"
  code: "0x8882dc6b444d22306f7c45765bddc75acbdc8ba9"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-28a664bd"
  code: "0x28a664bd3962eec459b6f3477e0eeadc1fa0b926"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-d0a16e09"
  code: "0xd0a16e09d8b0d77503c5f3ec05287b06c6c6cfcf"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-7e733bed"
  code: "0x7e733bed445460b5f67929594c3b16ed450f8e89"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-bbb33de3"
  code: "0xbbb33de35c4489e98965945b088ea5361df9eb26"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-0c75fa5a"
  code: "0x0c75fa5a5f1c0997e3eea425cfa13184ed0ec9e5"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "owner-key-e1c6aed3"
  code: "0xe1c6aed39d02d0898a72c77a3b8e29810dfb0140"
  is: "empty"
  says: "an owner of the Safe, a plain key"
  for: [justification, notes]
- id: "lz-endpoint-owner"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "owner()(address)"
  is: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  says: "LayerZero's OneSig owns the endpoint, which sets the default library version"
  for: [notes]
- id: "lz-threshold"
  call: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  fn: "threshold()(uint256)"
  is: 5
  says: "it acts on five of its signers' signatures"
  for: [notes]
- id: "lz-signers"
  call: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  fn: "totalSigners()(uint256)"
  is: 9
  says: "it has nine signers"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Routes 102/110/184 each need 6 DVN keys (routes.txt, quorums); owner Safe 4 of 11 plain keys passes setConfig, others refused; fork run minted 160,684,710 RDNT; @author Radiant Devs"
  claims: "4eb7eb182718fbac32985d6819b1ace8ff29dfbd7394324eff283550c4a833ad"
- who: "skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Routes 102/110/184 each need 6 DVN keys (routes.txt, quorums); owner Safe 4 of 11 plain keys passes setConfig, others refused; fork run minted 160,684,710 RDNT; @author Radiant Devs"
  claims: "0f651933c328d8f6e27acf29133675387e927bc289c43f5447fe160033db838f"
related: []
---

## What happens

This LayerZero v1 bridge mints RDNT when a message from Arbitrum or another chain says so. Six forged verifier keys on that route are enough, or four forged keys of the owner's Safe, which can switch the verifiers first. Either way a quantum attacker mints RDNT at will.

## Evidence

- [Its code](https://etherscan.io/address/0x137ddb47ee24eaa998a535ab00378d6bfa84f893#code) mints whatever amount a delivered transfer states.
- [A Safe that needs four of 11 signatures](https://etherscan.io/address/0x0235a22a38dd09291800e097bd2ebe6e3b4d5f04) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Arbitrum through once four have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/run-1.txt), test keys in the verifiers' place mint 160,684,710 RDNT, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with receive library version 5, ReceiveUln301 0x245b6e8f, which takes a packet once the app's DVNs verify it; the executor then calls commitVerification, which delivers it through the v1 endpoint. The app checks the sender it trusts for the chain, and its credit mints through the token (OFTV2.sol line 40). The route from Arbitrum needs four verifiers: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433; together they need six keys. Trusted senders are set for chains 102, 110 and 184; each needs the same four verifiers, six keys. A failed credit would be stored by the non-blocking app rather than revert.

Who can change it: the owner, a Safe that needs four of 11 signatures, sets the verifiers through the app's setConfig. That is four keys, fewer than the route's six (switch, refused from another account). The app pins no library of its own (routes), so it follows the endpoint's default, which LayerZero's OneSig 0xbe010a7e, five of nine, sets (lz-endpoint-owner, lz-threshold): more keys than the owner's.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 23,597 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x0235a22a38dd09291800e097bd2ebe6e3b4d5f04
- Sourcify for 0x137ddb47ee24eaa998a535ab00378d6bfa84f893: verified, name RadiantOFT
- value at block 26,740,000: 0.00 ETH + 1 priced token = $0
- `value.usd` is what the contract itself holds. What the minted tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v1 chain id from 101 to 459 read for a trusted sender (routes): 102, 110, 184. Runs: Arbitrum (run). Not run: the other routes, which need as many keys or more, and a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293 (#7467): every open route read; the front names the owner's four keys, which can switch the verifiers first (#7194); the team, Radiant, from its source.
