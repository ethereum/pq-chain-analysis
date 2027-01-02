---
id: entertokenoftwithfee-5bc4e94c-dvn-mint
format: 2
title: "Forged LayerZero messages mint ENTER without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint ENTER at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x5bc4e94ce63c5470515cbddc903f813580a2a08d"
  name: "ENTERTokenOFTWithFee"
  project: enter
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5bc4e94ce63c5470515cbddc903f813580a2a08d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8b3f2965c10e5a1b4d709054e415a98789e8b5bc"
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
  source: "0x5bc4e94ce63c5470515cbddc903f813580a2a08d"
  file: "v2/contracts/token/oft/v2/fee/OFTWithFee.sol"
  line: 40
  has: "_mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x5bc4e94ce63c5470515cbddc903f813580a2a08d"
  fn: "token()(address)"
  is: "0x5bc4e94ce63c5470515cbddc903f813580a2a08d"
  says: "it is the token itself, ENTER"
  for: [what]
- id: "supply"
  call: "0x5bc4e94ce63c5470515cbddc903f813580a2a08d"
  fn: "totalSupply()(uint256)"
  is: 404459414372360000000000
  says: "the supply here is 404,459 ENTER"
  for: [evidence-3, notes]
- id: "remote"
  call: "0x5bc4e94ce63c5470515cbddc903f813580a2a08d"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [102]
  is: "0x5bcedd074db2ef46a1a8d62993beab531e31ef735bc4e94ce63c5470515cbddc903f813580a2a08d"
  says: "a sender is trusted on BNB Chain"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x5bc4e94ce63c5470515cbddc903f813580a2a08d"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x5bc4e94ce63c5470515cbddc903f813580a2a08d"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa90000000000000000000000005bc4e94ce63c5470515cbddc903f813580a2a08d0000000000000000000000000000000000000000000000000000000000000066"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts once four verifiers confirm it"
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
  call: "0x5bc4e94ce63c5470515cbddc903f813580a2a08d"
  fn: "owner()(address)"
  is: "0x8b3f2965c10e5a1b4d709054e415a98789e8b5bc"
  says: "its owner"
  for: [what, evidence-2, justification, action, notes]
- id: "owner-key"
  code: "0x8b3f2965c10e5a1b4d709054e415a98789e8b5bc"
  is: "empty"
  says: "the owner is a plain key"
  for: [what, evidence-2, notes]
- id: "owner-sent"
  nonce: "0x8b3f2965c10e5a1b4d709054e415a98789e8b5bc"
  min: 20
  says: "transactions it has sent"
  for: [notes]
- id: "switch"
  call: "0x5bc4e94ce63c5470515cbddc903f813580a2a08d"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000660000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8b3f2965c10e5a1b4d709054e415a98789e8b5bc"
  is: "0x"
  says: "the owner can set the verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x5bc4e94ce63c5470515cbddc903f813580a2a08d"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000660000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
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
  source: "0x5bc4e94ce63c5470515cbddc903f813580a2a08d"
  file: "v2/contracts/token/oft/v2/fee/OFTWithFee.sol"
  line: 8
  has: "contract ENTERTokenOFTWithFee is BaseOFTWithFee, ERC20 {"
  says: "the verified source names the token ENTERTokenOFTWithFee"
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
  note: "tools/verify_card.py, another model, from --prepare: checks ok: mint line 40, four verifiers over six keys on BNB Chain, owner switch passes and is refused from another, run and route scan back the route and key counts"
  claims: "12677892a0f507e301d86c5a414e30dccf503ac60fd82b64fbc9decb4efc9a3c"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

This LayerZero v1 bridge mints ENTER when a message from BNB Chain or Avalanche says so. Six forged verifier keys on either route are enough, or one forged key of the owner, which can switch the verifiers first. Either way a quantum attacker mints ENTER at will.

## Evidence

- [Its code](https://etherscan.io/address/0x5bc4e94ce63c5470515cbddc903f813580a2a08d#code) mints whatever amount a delivered transfer states.
- [One plain key](https://etherscan.io/address/0x8b3f2965c10e5a1b4d709054e415a98789e8b5bc) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/b2f97523c9361a0b31a034fc95ccb0828decdd96/lz1-minters-2/run-1.txt), test keys in the verifiers' place mint 404,459 ENTER, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with receive library version 5, ReceiveUln301 0x245b6e8f; the executor calls commitVerification, which delivers the packet through the v1 endpoint. The app checks the sender it trusts for the chain, and its credit mints through the token (v2/contracts/token/oft/v2/fee/OFTWithFee.sol line 40). Trusted senders are set for 102 (BNB Chain), 106 (Avalanche) (routes); the weakest is BNB Chain (route 102), needing four verifiers and six keys.

Who can change it: the owner, a plain key (20 transactions), sets the verifiers through the app's setConfig: one key, fewer than the route's six (switch, refused from another). LayerZero's OneSig 0xbe010a7e, five of nine signers, owns the endpoint and the library and can change their defaults (lz-endpoint-owner, lz-threshold, lz-signers): more keys.

Rating: one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,665 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL, upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x8b3f2965c10e5a1b4d709054e415a98789e8b5bc
- Sourcify for 0x5bc4e94ce63c5470515cbddc903f813580a2a08d: verified, name ENTERTokenOFTWithFee
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract holds; what minted tokens would sell for was not measured.
- One verifier short in the run is refused.
- Every LayerZero v1 chain id from 101 to 459 read for a trusted sender (routes): 102, 106; each needs six keys (routes).
- Fewest keys: six, through BNB Chain (route 102; Avalanche, route 106, also needs six), with 0x38027580 (2), 0x589dedbd (2), 0xa4fe5a5b (1), 0xa59ba433 (1) (verifiers, quorums, run). The owner needs one, fewer than that (switch).
- Runs: BNB Chain (run). Not run: the other routes, which need as many keys or more, and a pause by the team.
- Team: the verified source names the token ENTERTokenOFTWithFee (project).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route (BNB Chain), or switching the verifiers first (#7194).
- 2027-01-02: confirmed by skylenet:T-01a2d566-8563-7652-be1b-e161ed8cd94c (#7502): every route read.
