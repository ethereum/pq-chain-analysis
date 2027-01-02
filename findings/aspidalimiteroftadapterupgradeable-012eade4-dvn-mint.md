---
id: aspidalimiteroftadapterupgradeable-012eade4-dvn-mint
format: 2
title: "Forged bridge messages mint aETH without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x012eade4c69d81e7064fc5766c5b86dd954c96ea"
  name: "AspidaLimiterOFTAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x012eade4c69d81e7064fc5766c5b86dd954c96ea#code
  proxy_of: "0xecc8e61c44ff611cff54602ad4a5f63913e9c8c6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xff39f76ebde476343a60fb19501d8fef982c87a6"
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
  source: "0xecc8e61c44ff611cff54602ad4a5f63913e9c8c6"
  file: "src/OFT/AspidaLimiterOFTAdapter.sol"
  line: 79
  has: "IAspidaERC20(address(innerToken)).mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "limit-rule"
  source: "0xecc8e61c44ff611cff54602ad4a5f63913e9c8c6"
  file: "src/OFT/AspidaLimiterOFTAdapter.sol"
  line: 74
  has: "whenNotPaused checkLimit(_amountLD)"
  says: "a mint must be within the limit, and the adapter not paused"
  for: [what, notes]
- id: "limit"
  call: "0x012eade4c69d81e7064fc5766c5b86dd954c96ea"
  fn: "limit()(uint256)"
  is: 500000000000000000000
  says: "the limit is 500 aETH"
  for: [what, notes]
- id: "used"
  call: "0x012eade4c69d81e7064fc5766c5b86dd954c96ea"
  fn: "usedAmount()(uint256)"
  is: 348990000000000000
  says: "0.349 aETH of it is used, so 499.65 aETH can still be minted"
  for: [what, notes]
- id: "not-paused"
  call: "0x012eade4c69d81e7064fc5766c5b86dd954c96ea"
  fn: "paused()(bool)"
  is: false
  says: "the adapter is not paused"
  for: [notes]
- id: "limit-setter"
  source: "0xecc8e61c44ff611cff54602ad4a5f63913e9c8c6"
  file: "src/OFT/AspidaLimiterOFTAdapter.sol"
  line: 33
  has: "function _setLimit(uint256 _limit) external onlyOwner {"
  says: "the owner can change the limit"
  for: [notes]
- id: "token"
  call: "0x012eade4c69d81e7064fc5766c5b86dd954c96ea"
  fn: "token()(address)"
  is: "0xfc87753df5ef5c368b5fba8d4c5043b77e8c5b39"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0xfc87753df5ef5c368b5fba8d4c5043b77e8c5b39"
  fn: "symbol()(string)"
  is: "aETH"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xfc87753df5ef5c368b5fba8d4c5043b77e8c5b39"
  fn: "totalSupply()(uint256)"
  is: 1155633410075183285
  says: "the supply here is 1 aETH"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x012eade4c69d81e7064fc5766c5b86dd954c96ea"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000005f898dc62d699ecbed578e4a9bef46009ea8424b"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x012eade4c69d81e7064fc5766c5b86dd954c96ea", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000012eade4c69d81e7064fc5766c5b86dd954c96ea0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with four required verifiers, no optional one"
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x012eade4c69d81e7064fc5766c5b86dd954c96ea"]
  is: "0xec852538b5b6a62390fee1432756a61834b7d79a"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000012eade4c69d81e7064fc5766c5b86dd954c96ea000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xec852538b5b6a62390fee1432756a61834b7d79a"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000012eade4c69d81e7064fc5766c5b86dd954c96ea000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xec852538b5b6a62390fee1432756a61834b7d79a"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xec852538b5b6a62390fee1432756a61834b7d79a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 5 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0x012eade4c69d81e7064fc5766c5b86dd954c96ea"
  fn: "owner()(address)"
  is: "0xec852538b5b6a62390fee1432756a61834b7d79a"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2f9f631f9cf05d60e754838b56c8a20a3165b80e/message-minters-below-8/MintersBelow5.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0xec852538b5b6a62390fee1432756a61834b7d79a"
  fn: "getOwners()(address[])"
  is: ["0xa0ec8923d6af33808b7ea8cec9ab491b5576edb5", "0xad07abb85e250c4d3b81ee91b60e6005bfc2cc77", "0x753f584e35dfcf1ab2a38b76d12132d24f8dfbad", "0x20ddc7abad0536fbbbd1a86e2e43e0a55989d8c4", "0xf7f570d69c5e683984d84166a6185992eba78b6a"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0xa0ec8923d6af33808b7ea8cec9ab491b5576edb5"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0xad07abb85e250c4d3b81ee91b60e6005bfc2cc77"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0x753f584e35dfcf1ab2a38b76d12132d24f8dfbad"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-4"
  code: "0x20ddc7abad0536fbbbd1a86e2e43e0a55989d8c4"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-5"
  code: "0xf7f570d69c5e683984d84166a6185992eba78b6a"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "withdraw-run"
  call: "0x5341864d99b50155f782c562bd15ac4a0a3c117e"
  data: "0x2e1a7d4d00000000000000000000000000000000000000000000000000027ca57357c000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xfc87753df5ef5c368b5fba8d4c5043b77e8c5b39":
      stateDiff:
        "0x39f736e682de45e8abde5cbf5940ad514d2fdad3ae224aa7417631a4bc67751a": "0x00000000000000000000000000000000000000000000000000027ca57357c000"
        "0xc456f37b422637de39a9ca6be4861e5afec098ca11d39a59268aa81d08d5cf8c": "0x00000000000000000000000000000000000000000000000000027ca57357c000"
  is: "0x"
  says: "a stranger with 0.0007 aETH turns them into ETH"
  for: [notes]
- id: "withdraw-pot"
  call: "0x5341864d99b50155f782c562bd15ac4a0a3c117e"
  fn: "withdrawableAmount()(uint256)"
  is: 794159685806873
  says: "0.0008 ETH were there to pay with at the block"
  for: [notes]
- id: "queue-rule"
  source: "0x55b6af0e89ead974a80b70c5b30589b088113e24"
  file: "contracts/core/WithdrawalQueue.sol"
  line: 112
  has: "_withdrawalQueue(_receiver, _amount);"
  says: "an amount above that is put in a queue"
  for: [notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1bd4f46b08d692620656caa5f14af587ee65add4/minter-homes-2/README.md"
  says: "anyone may turn aETH into ETH here; on the five other chains no aETH is locked"
  for: [notes]
- id: "peer-weak"
  call: "0x012eade4c69d81e7064fc5766c5b86dd954c96ea"
  fn: "peers(uint32)(bytes32)"
  args: [30243]
  is: "0x00000000000000000000000055b6af0e89ead974a80b70c5b30589b088113e24"
  says: "a sender is set for Blast, so its messages are accepted too"
  for: [what, notes]
- id: "library-weak"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x012eade4c69d81e7064fc5766c5b86dd954c96ea", 30243]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the same library decides whether a message from Blast counts"
  for: [evidence-2, notes]
- id: "verifiers-weak"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000012eade4c69d81e7064fc5766c5b86dd954c96ea0000000000000000000000000000000000000000000000000000000000007623"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Blast counts with one required verifier, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "run-weak"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run.txt"
  says: "the run on a fork for Blast: minted with two test keys, refused without them"
  for: [what, evidence-3, justification, notes]
- id: "run-weak-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/WeakRoutes.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: aETH: four verifiers, six keys; a 3-of-5 Safe can switch them and sets the 500 aETH limit; withdraw is open to anyone but had 0.0008 ETH to give"
  claims: "bf0ab674f5263b49bc5c426eb013a21063aac01c9d987df2e313219675089e78"
- who: "skylenet:T-01a2d4de-20f4-7587-964c-4d45cb859238, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Blast's route needs two keys (one verifier, quorum 2); the 3-of-5 Safe that is delegate and owner switches verifiers; the fork run mints 100 aETH with two test keys and refuses without them."
  claims: "270c939004a4b7aa76a5987418aba5b3f0d7ed6d8752434deeb27e1214fe46f9"
related: []
---

## What happens

This LayerZero bridge mints aETH when a message from another chain says so. Two forged verifier keys on the route from Blast are enough, or three of the Safe that can switch the verifiers first. They mint up to 499.65 aETH, what is left of a 500 aETH limit that the owner can raise.

## Evidence

- [Its code](https://etherscan.io/address/0xecc8e61c44ff611cff54602ad4a5f63913e9c8c6#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Blast through once one verifier has signed it; from the other four chains it asks for four.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run.txt), two test keys in that verifier's place mint 100 aETH, a hundred times the supply here; without them, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at AspidaLimiterOFTAdapter.sol line 79, once the adapter is not paused and the mint fits in the limit (line 74). The limit is 500 aETH, 0.349 aETH of it used; the owner sets it (line 33).

Peers are set for 5 chains. Four of them need four verifiers, six keys; Blast (30243) needs one, two keys. Who can change it: 0xec852538, a Safe that needs 3 of 5 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 2,188 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xecc8e61c44ff611cff54602ad4a5f63913e9c8c6
- EIP-1967 admin slot at block 26,740,000: 0xff39f76ebde476343a60fb19501d8fef982c87a6
- Sourcify for 0x012eade4c69d81e7064fc5766c5b86dd954c96ea: verified, name TransparentUpgradeableProxy
- Sourcify for 0xecc8e61c44ff611cff54602ad4a5f63913e9c8c6: verified, name AspidaLimiterOFTAdapterUpgradeable
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Runs: BNB Chain (run) and Blast (run-weak). Not run: the other routes, and a pause by the team.
- The adapter's limit and pause are set by the owner, the same Safe that sets the verifiers.
- Another way in: three keys of that Safe can name other verifiers at once (switch), and are ECDSA too. Blast's verifier needs two.
- Where forged aETH can go: anyone may turn it into ETH one for one at Aspida's contract 0x5341864d (withdraw-run). That had 0.0008 ETH to give at the block (withdraw-pot). A larger amount waits in a queue, paid from ETH that comes in later (queue-rule). On the five other chains each end burns and mints, and holds none locked (home).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the other ways in (#7392).
- 2027-01-02: the weakest open route, Blast, gives the number of keys (#7435).
