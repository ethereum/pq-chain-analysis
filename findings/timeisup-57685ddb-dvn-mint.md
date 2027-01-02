---
id: timeisup-57685ddb-dvn-mint
format: 2
title: "Forged LayerZero messages mint TUP without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint TUP at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x57685ddbc1498f7873963cee5c186c7d95d91688"
  name: "TimeIsUp"
  project: timeisup
  label:
  code: verified
  code_url: https://etherscan.io/address/0x57685ddbc1498f7873963cee5c186c7d95d91688#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x123e587f469fcb3c5992793d081be8d643fd78e1"
value:
  usd: 11
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x57685ddbc1498f7873963cee5c186c7d95d91688"
  file: "node_modules/@layerzerolabs/solidity-examples/contracts/token/oft/OFT.sol"
  line: 34
  has: "_mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x57685ddbc1498f7873963cee5c186c7d95d91688"
  fn: "token()(address)"
  is: "0x57685ddbc1498f7873963cee5c186c7d95d91688"
  says: "it is the token itself, TUP"
  for: [what]
- id: "supply"
  call: "0x57685ddbc1498f7873963cee5c186c7d95d91688"
  fn: "totalSupply()(uint256)"
  is: 19611906811754634638
  says: "the supply here is 19.61 TUP"
  for: [evidence-3, notes]
- id: "remote"
  call: "0x57685ddbc1498f7873963cee5c186c7d95d91688"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [158]
  is: "0x57685ddbc1498f7873963cee5c186c7d95d9168857685ddbc1498f7873963cee5c186c7d95d91688"
  says: "a sender is trusted on Polygon zkEVM"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x57685ddbc1498f7873963cee5c186c7d95d91688"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x57685ddbc1498f7873963cee5c186c7d95d91688"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa900000000000000000000000057685ddbc1498f7873963cee5c186c7d95d91688000000000000000000000000000000000000000000000000000000000000009e"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000057e200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Polygon zkEVM counts once two verifiers confirm it"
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
  call: "0x57685ddbc1498f7873963cee5c186c7d95d91688"
  fn: "owner()(address)"
  is: "0x123e587f469fcb3c5992793d081be8d643fd78e1"
  says: "its owner"
  for: [what, evidence-2, justification, action, notes]
- id: "owner-key"
  code: "0x123e587f469fcb3c5992793d081be8d643fd78e1"
  is: "empty"
  says: "the owner is a plain key"
  for: [what, evidence-2, notes]
- id: "owner-sent"
  nonce: "0x123e587f469fcb3c5992793d081be8d643fd78e1"
  min: 42
  says: "transactions it has sent"
  for: [notes]
- id: "switch"
  call: "0x57685ddbc1498f7873963cee5c186c7d95d91688"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000660000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x123e587f469fcb3c5992793d081be8d643fd78e1"
  is: "0x"
  says: "the owner can set the verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x57685ddbc1498f7873963cee5c186c7d95d91688"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000660000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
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
- id: "project"
  source: "0x57685ddbc1498f7873963cee5c186c7d95d91688"
  file: "src/TimeIsUp.sol"
  line: 28
  has: "contract TimeIsUp is OFT {"
  says: "the verified source names the contract TimeIsUp"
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
  note: "tools/verify_card.py, another model, from --prepare: checks ok: mint line 34, two verifiers over three keys on Polygon zkEVM, owner switch passes and is refused from another, run and route scan back the route and key counts"
  claims: "5e4f1bd040387366f58329aab71ad6d88c25d9de4dba660eaf4706569f8c19ab"
- who: "skylenet:T-01a2d566-8563-7652-be1b-e161ed8cd94c, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks ok: mint line 34, two verifiers over three keys on Polygon zkEVM, owner switch passes and is refused from another, run and route scan back the route and key counts"
  claims: "0ce5dd1c512fd48a37c5f01f0335337f2ca63bb059392391afbaa61afd60b05d"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

This LayerZero v1 bridge mints TUP when a message from Polygon zkEVM or another chain says so; no route needs fewer keys. Three forged verifier keys on that route are enough, or one forged key of the owner, which can switch the verifiers first. Either way a quantum attacker mints TUP at will.

## Evidence

- [Its code](https://etherscan.io/address/0x57685ddbc1498f7873963cee5c186c7d95d91688#code) mints whatever amount a delivered transfer states.
- [One plain key](https://etherscan.io/address/0x123e587f469fcb3c5992793d081be8d643fd78e1) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Polygon zkEVM through once two verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/43371ce6cb32dd47f0d4e295ca00c89ca085b6a5/lz1-minters-3/run.txt), test keys in the verifiers' place mint 19.61 TUP, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with receive library version 5, ReceiveUln301 0x245b6e8f; commitVerification delivers the packet. The app checks its trusted sender, and its credit mints through the token (node_modules/@layerzerolabs/solidity-examples/contracts/token/oft/OFT.sol line 34). Trusted senders are set for 102 (BNB Chain), 106 (Avalanche), 109 (Polygon), 110 (Arbitrum), 112 (Fantom), 125 (Celo), 145 (Gnosis), 158 (Polygon zkEVM), 167 (Moonriver), 184 (Base), 214 (Scroll) (routes); the weakest is Polygon zkEVM (route 158), needing two verifiers and three keys.

Who can change it: the owner, a plain key (42 transactions), sets the verifiers through the app's setConfig: one key, fewer than the route's three (switch, refused from another). LayerZero's OneSig 0xbe010a7e, five of nine signers, owns the endpoint and the library and can change their defaults (lz-endpoint-owner, lz-threshold, lz-signers): more keys.

Rating: one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 24,233 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL, upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x123e587f469fcb3c5992793d081be8d643fd78e1
- Sourcify for 0x57685ddbc1498f7873963cee5c186c7d95d91688: verified, name TimeIsUp
- value at block 26,740,000: 0.01 ETH + 0 priced tokens = $11
- `value.usd` is what the contract holds; what minted tokens would sell for was not measured.
- One verifier short in the run is refused.
- Every LayerZero v1 chain id from 101 to 459 read for a trusted sender (routes): 11 routes; 112 (Fantom) 5, 158 (Polygon zkEVM) 3, the rest 6.
- Fewest keys: three, through Polygon zkEVM (route 158), with 0x589dedbd (2), 0xa59ba433 (1) (verifiers, quorums, run). The owner needs one, fewer than that (switch).
- Runs: Polygon zkEVM (run). Not run: the other routes, which need as many keys or more, and a team pause.
- Team: the verified source names the contract TimeIsUp (project).
- whose: poolBalance (0.00701633 ETH) is what TUP sellers can take; toBeShared (0.00038738 ETH) is split, a quarter (1.31%) to the employer 0xc22bb320 and the rest to holders and liquidity; both parts, so mixed.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route (Polygon zkEVM), or switching the verifiers first (#7194); corrected from BNB Chain (six keys) to Polygon zkEVM (158), two verifiers and three keys.
- 2027-01-02: confirmed by skylenet:T-01a2d566-8563-7652-be1b-e161ed8cd94c (#7502): every route read.
- 2027-01-02: whose read from the payers and the split of the balance; see Checks.
