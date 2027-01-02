---
id: metazero-328a268b-dvn-mint
format: 2
title: "Forged LayerZero messages mint MZERO without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint MZERO at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x328a268b191ef593b72498a9e8a481c086eb21be"
  name: "MetaZero"
  project: metazero
  label:
  code: verified
  code_url: https://etherscan.io/address/0x328a268b191ef593b72498a9e8a481c086eb21be#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4e1986ee46617a03eb74f681944e85c26bac7bfe"
value:
  usd: 1000
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x328a268b191ef593b72498a9e8a481c086eb21be"
  file: "MetaZero.sol"
  line: 2247
  has: "_mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x328a268b191ef593b72498a9e8a481c086eb21be"
  fn: "token()(address)"
  is: "0x328a268b191ef593b72498a9e8a481c086eb21be"
  says: "it is the token itself, MZERO"
  for: [what]
- id: "supply"
  call: "0x328a268b191ef593b72498a9e8a481c086eb21be"
  fn: "totalSupply()(uint256)"
  is: 99999700000000000000000000
  says: "the supply here is 99,999,700 MZERO"
  for: [evidence-3, notes]
- id: "remote"
  call: "0x328a268b191ef593b72498a9e8a481c086eb21be"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [109]
  is: "0x328a268b191ef593b72498a9e8a481c086eb21be328a268b191ef593b72498a9e8a481c086eb21be"
  says: "a sender is trusted on Polygon"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x328a268b191ef593b72498a9e8a481c086eb21be"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x328a268b191ef593b72498a9e8a481c086eb21be"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa9000000000000000000000000328a268b191ef593b72498a9e8a481c086eb21be000000000000000000000000000000000000000000000000000000000000006d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Polygon counts once four verifiers confirm it"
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
  call: "0x328a268b191ef593b72498a9e8a481c086eb21be"
  fn: "owner()(address)"
  is: "0x4e1986ee46617a03eb74f681944e85c26bac7bfe"
  says: "its owner"
  for: [what, evidence-2, justification, action, notes]
- id: "owner-key"
  code: "0x4e1986ee46617a03eb74f681944e85c26bac7bfe"
  is: "empty"
  says: "the owner is a plain key"
  for: [what, evidence-2, notes]
- id: "owner-sent"
  nonce: "0x4e1986ee46617a03eb74f681944e85c26bac7bfe"
  min: 65
  says: "transactions it has sent"
  for: [notes]
- id: "switch"
  call: "0x328a268b191ef593b72498a9e8a481c086eb21be"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4e1986ee46617a03eb74f681944e85c26bac7bfe"
  is: "0x"
  says: "the owner can set the verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x328a268b191ef593b72498a9e8a481c086eb21be"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: "another account is refused"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b2f97523c9361a0b31a034fc95ccb0828decdd96/lz1-minters-2/run-1.txt"
  says: "the run on a fork: minted with test keys, refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b2f97523c9361a0b31a034fc95ccb0828decdd96/lz1-minters-2/Lz1Minters2.t.sol"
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
- id: "library-owner"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  fn: "owner()(address)"
  is: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  says: "LayerZero's OneSig owns the receive library"
  for: [notes]
- id: "project"
  source: "0x328a268b191ef593b72498a9e8a481c086eb21be"
  file: "MetaZero.sol"
  line: 2270
  has: "// https://metazero.gg/"
  says: "the verified source names MetaZero and its site"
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
  note: "tools/verify_card.py, another model, from --prepare: checks ok: mint line 2247, four verifiers over six keys, owner switch passes and is refused from another, run and route scan back the route and key counts"
  claims: "0e699ef1bd44f4d8b92165e041431c643e0dde3e6ce25c536e6855ae59bb14ef"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

This LayerZero v1 bridge mints MZERO when a message from Polygon says so. Six forged verifier keys on that route are enough, or one forged key of the owner, which can switch the verifiers first. Either way a quantum attacker mints MZERO at will.

## Evidence

- [Its code](https://etherscan.io/address/0x328a268b191ef593b72498a9e8a481c086eb21be#code) mints whatever amount a delivered transfer states.
- [One plain key](https://etherscan.io/address/0x4e1986ee46617a03eb74f681944e85c26bac7bfe) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Polygon through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/b2f97523c9361a0b31a034fc95ccb0828decdd96/lz1-minters-2/run-1.txt), test keys in the verifiers' place mint 99,999,700 MZERO, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with receive library version 5, ReceiveUln301 0x245b6e8f; the executor calls commitVerification, which delivers the packet through the v1 endpoint. The app checks the sender it trusts for the chain, and its credit mints through the token (MetaZero.sol line 2247). Trusted senders are set for 109 (Polygon) (routes); the weakest is Polygon (route 109), needing four verifiers and six keys.

Who can change it: the owner, a plain key (65 transactions), sets the verifiers through the app's setConfig: one key, fewer than the route's six (switch, refused from another). LayerZero's OneSig 0xbe010a7e, five of nine signers, owns the endpoint and the library and can change their defaults (lz-endpoint-owner, lz-threshold, lz-signers): more keys.

Rating: one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 19,880 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL, upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x4e1986ee46617a03eb74f681944e85c26bac7bfe
- Sourcify for 0x328a268b191ef593b72498a9e8a481c086eb21be: verified, name MetaZero
- value at block 26,740,000: 0.00 ETH + 1 priced token = $1,000
- `value.usd` is what the contract holds; what minted tokens would sell for was not measured.
- One verifier short in the run is refused.
- Every LayerZero v1 chain id from 101 to 459 read for a trusted sender (routes): 109; it needs six keys (routes).
- Fewest keys: six, through Polygon (route 109), with 0x38027580 (2), 0x589dedbd (2), 0xa4fe5a5b (1), 0xa59ba433 (1) (verifiers, quorums, run). The owner needs one, fewer than that (switch).
- Runs: Polygon (run). Not run: the other routes, which need as many keys or more, and a pause by the team.
- Team: the verified source names MetaZero and its site metazero.gg (project).
- whose: its 999.915289 USDC is 999.915189 USDC sent at block 19,248,868 by the plain account 0xfceb09d3 and 0.0001 USDC from a spam contract at block 23,901,980; neither the owner 0x4e1986ee nor the tax wallet 0xa7c85d22 paid, so users.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route (Polygon), or switching the verifiers first (#7194).
- 2027-01-02: confirmed by skylenet:T-01a2d566-8563-7652-be1b-e161ed8cd94c (#7502): every route read.
- 2027-01-02: whose read from the payers and the split of the balance; see Checks.
