---
id: wonderland-9b06f3c5-dvn-mint
format: 2
title: "Forged LayerZero messages mint Volta without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint Volta at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x9b06f3c5de42d4623d7a2bd940ec735103c68a76"
  name: "Wonderland"
  project: volta-club
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9b06f3c5de42d4623d7a2bd940ec735103c68a76#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x355d72fb52ad4591b2066e43e89a7a38cf5cb341"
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
  source: "0x9b06f3c5de42d4623d7a2bd940ec735103c68a76"
  file: "contracts/token/oft/OFT.sol"
  line: 34
  has: "_mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x9b06f3c5de42d4623d7a2bd940ec735103c68a76"
  fn: "token()(address)"
  is: "0x9b06f3c5de42d4623d7a2bd940ec735103c68a76"
  says: "it is the token itself, Volta"
  for: [what]
- id: "supply"
  call: "0x9b06f3c5de42d4623d7a2bd940ec735103c68a76"
  fn: "totalSupply()(uint256)"
  is: 351792908717319255888705
  says: "the supply here is 351,792 Volta"
  for: [evidence-3, notes]
- id: "remote"
  call: "0x9b06f3c5de42d4623d7a2bd940ec735103c68a76"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [112]
  is: "0x9b06f3c5de42d4623d7a2bd940ec735103c68a769b06f3c5de42d4623d7a2bd940ec735103c68a76"
  says: "a sender is trusted on Fantom"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x9b06f3c5de42d4623d7a2bd940ec735103c68a76"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x9b06f3c5de42d4623d7a2bd940ec735103c68a76"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa90000000000000000000000009b06f3c5de42d4623d7a2bd940ec735103c68a760000000000000000000000000000000000000000000000000000000000000070"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Fantom counts once three verifiers confirm it"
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
  call: "0x9b06f3c5de42d4623d7a2bd940ec735103c68a76"
  fn: "owner()(address)"
  is: "0x355d72fb52ad4591b2066e43e89a7a38cf5cb341"
  says: "its owner"
  for: [what, evidence-2, justification, action, notes]
- id: "owner-safe"
  call: "0x355d72fb52ad4591b2066e43e89a7a38cf5cb341"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "a Safe that needs three signatures"
  for: [what, evidence-2, notes]
- id: "switch"
  call: "0x9b06f3c5de42d4623d7a2bd940ec735103c68a76"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x355d72fb52ad4591b2066e43e89a7a38cf5cb341"
  is: "0x"
  says: "the owner can set the verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x9b06f3c5de42d4623d7a2bd940ec735103c68a76"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: "another account is refused"
  for: [notes]
- id: "run"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/43371ce6cb32dd47f0d4e295ca00c89ca085b6a5/lz1-minters-3/run.txt"
  says: "the run on a fork of the weakest route: minted with test keys, refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/43371ce6cb32dd47f0d4e295ca00c89ca085b6a5/lz1-minters-3/Lz1Minters3.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/43371ce6cb32dd47f0d4e295ca00c89ca085b6a5/minter-routes-7502/routes.txt"
  says: "every LayerZero v1 chain id from 101 to 459 read for a trusted sender, with each route's verifiers and keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/43371ce6cb32dd47f0d4e295ca00c89ca085b6a5/minter-routes-7502/lz1routes.py"
  says: "the script that read them"
  for: [notes]
- id: "lz-endpoint-owner"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "owner()(address)"
  is: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  says: "LayerZero's OneSig owns the endpoint"
  for: [notes]
- id: "lz-threshold"
  call: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  fn: "threshold()(uint256)"
  is: 5
  says: "the OneSig acts on five of its nine signers"
  for: [notes]
- id: "lz-signers"
  call: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  fn: "totalSigners()(uint256)"
  is: 9
  says: "it has nine signers"
  for: [notes]
- id: "safe-owners"
  call: "0x355d72fb52ad4591b2066e43e89a7a38cf5cb341"
  fn: "getOwners()(address[])"
  is: ["0xf2d725d9ca9e08c4900a59efb96ab0890e60bfdb", "0x2dbf671fb5213857f842485a989b2c415f80d004", "0xbcba62449e58ce93c9b143a0dc4105be9d674d56", "0x122b47e9afd64fdb047519c4fc2cab5ae07eff85", "0x2d5b4c8710911adc4ad6881310df8ba4daab17ee", "0xa26980b8291c5799811b24eb753748a1face1475", "0x69fb25bed509deb35ec4137e056d15dc7296d550"]
  says: "the Safe's owners"
  for: [what, notes]
- id: "safe-owner-1"
  code: "0xf2d725d9ca9e08c4900a59efb96ab0890e60bfdb"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, notes]
- id: "safe-owner-2"
  code: "0x2dbf671fb5213857f842485a989b2c415f80d004"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, notes]
- id: "safe-owner-3"
  code: "0xbcba62449e58ce93c9b143a0dc4105be9d674d56"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, notes]
- id: "safe-owner-4"
  code: "0x122b47e9afd64fdb047519c4fc2cab5ae07eff85"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, notes]
- id: "safe-owner-5"
  code: "0x2d5b4c8710911adc4ad6881310df8ba4daab17ee"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, notes]
- id: "safe-owner-6"
  code: "0xa26980b8291c5799811b24eb753748a1face1475"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, notes]
- id: "safe-owner-7"
  code: "0x69fb25bed509deb35ec4137e056d15dc7296d550"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, notes]
- id: "project"
  source: "0x9b06f3c5de42d4623d7a2bd940ec735103c68a76"
  file: "contracts/sifu/Wonderland.sol"
  line: 10
  has: "contract Wonderland is Ownable, OFT {"
  says: "the verified source names the contract Wonderland"
  for: [project]
- id: "project-name"
  call: "0x9b06f3c5de42d4623d7a2bd940ec735103c68a76"
  fn: "name()(string)"
  is: "Volta Club"
  says: "the token's on-chain name is Volta Club"
  for: [project]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d566-8563-7652-be1b-e161ed8cd94c, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks ok: mint line 34, three verifiers over five keys on Fantom, Safe 3-of-7 switch passes and is refused from another, run and route scan back the counts"
  claims: "6a00d9316252c5d94be63e82632df48bc3166294b694045034864a580d8ea78a"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

This LayerZero v1 bridge mints Volta when a message from Fantom or another chain says so; no route needs fewer keys. Five forged verifier keys on that route, or three forged keys of the Safe that owns it, which can switch the verifiers first, let a quantum attacker mint Volta at will.

## Evidence

- [Its code](https://etherscan.io/address/0x9b06f3c5de42d4623d7a2bd940ec735103c68a76#code) mints whatever amount a delivered transfer states.
- [A Safe needing three signatures](https://etherscan.io/address/0x355d72fb52ad4591b2066e43e89a7a38cf5cb341) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Fantom through once three verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/43371ce6cb32dd47f0d4e295ca00c89ca085b6a5/lz1-minters-3/run.txt), test keys in the verifiers' place mint 351,792 Volta, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with receive library version 5, ReceiveUln301 0x245b6e8f; the executor calls commitVerification, which delivers the packet through the v1 endpoint. The app checks the sender it trusts for the chain, and its credit mints through the token (contracts/token/oft/OFT.sol line 34). Trusted senders are set for 106 (Avalanche), 110 (Arbitrum), 112 (Fantom) (routes); the weakest is Fantom (route 112), needing three verifiers and five keys.

Who can change it: the owner, a Safe that needs three of seven signatures, sets the verifiers through the app's setConfig: three keys, fewer than the route's five (switch, refused from another). LayerZero's OneSig 0xbe010a7e, five of nine signers, owns the endpoint and the library and can change their defaults (lz-endpoint-owner, lz-threshold, lz-signers): more keys.

Rating: one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,138 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL, upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x355d72fb52ad4591b2066e43e89a7a38cf5cb341
- Sourcify for 0x9b06f3c5de42d4623d7a2bd940ec735103c68a76: verified, name Wonderland
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract holds; what minted tokens would sell for was not measured.
- One verifier short in the run is refused.
- Every LayerZero v1 chain id from 101 to 459 read for a trusted sender (routes): 3 routes; 112 (Fantom) 5, the other 2 six.
- Fewest keys: five, through Fantom (route 112), with 0x38027580 (2), 0x589dedbd (2), 0xa59ba433 (1) (verifiers, quorums, run). The Safe needs three, fewer than that (switch, owner-safe, safe-owners).
- Runs: Fantom (run). Not run: the other routes, which need as many keys or more, and a pause by the team.
- Team: the verified source names the contract Wonderland, and the token's on-chain name is Volta Club (project, project-name).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route (Fantom), or switching the verifiers first (#7194).
- 2027-01-02: front corrected: every route read; the weakest is Fantom (112), three verifiers and five keys, replacing Avalanche and six keys (#7194).
- 2027-01-02: confirmed by skylenet:T-01a2d566-8563-7652-be1b-e161ed8cd94c (#7502): every route read.
