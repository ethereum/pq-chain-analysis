---
id: usdz-a469b7ee-dvn-mint
format: 2
title: "Forged bridge messages mint USDz without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xa469b7ee9ee773642b3e93e842e5d9b5baa10067"
  name: "USDz"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa469b7ee9ee773642b3e93e842e5d9b5baa10067#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc88729a8f57cd88fda7f94478985e5df108fd679"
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
- id: mint
  source: "0xa469b7ee9ee773642b3e93e842e5d9b5baa10067"
  file: "lib/LayerZero-v2/oapp/contracts/oft/OFT.sol"
  line: 96
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0xa469b7ee9ee773642b3e93e842e5d9b5baa10067"
  fn: "token()(address)"
  is: "0xa469b7ee9ee773642b3e93e842e5d9b5baa10067"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0xa469b7ee9ee773642b3e93e842e5d9b5baa10067"
  fn: "symbol()(string)"
  is: "USDz"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xa469b7ee9ee773642b3e93e842e5d9b5baa10067"
  fn: "totalSupply()(uint256)"
  is: 804949661475016303620608
  says: "the supply here is 804,949 USDz"
  for: [evidence-3, notes]
- id: peer
  call: "0xa469b7ee9ee773642b3e93e842e5d9b5baa10067"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x00000000000000000000000004d5ddf5f3a8939889f11e97f8c4bb48317f1938"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xa469b7ee9ee773642b3e93e842e5d9b5baa10067", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a469b7ee9ee773642b3e93e842e5d9b5baa1006700000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a4fe5a5b
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xa469b7ee9ee773642b3e93e842e5d9b5baa10067"]
  is: "0xc88729a8f57cd88fda7f94478985e5df108fd679"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000a469b7ee9ee773642b3e93e842e5d9b5baa10067000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc88729a8f57cd88fda7f94478985e5df108fd679"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000a469b7ee9ee773642b3e93e842e5d9b5baa10067000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-threshold
  call: "0xc88729a8f57cd88fda7f94478985e5df108fd679"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that account is a Safe that needs this many signatures"
  for: [notes]
- id: delegate-owners
  call: "0xc88729a8f57cd88fda7f94478985e5df108fd679"
  fn: "getOwners()(address[])"
  is: ["0x21ae1055c747cc59051327b5f334ea0899fe90f2", "0x82e09977ced7de0f93548d89c227d2e1bf8f3337", "0x68f5549648ec500056319474f88a71619eea57d0", "0x380c2798660b9289279db77f1b5821fd7542456c", "0xeb3056aa1c395e78cacf19b9747583949c14b574", "0xbbee3d18c8ea290ff6f7e05fc7ce7bb0f81d34a8"]
  says: "the Safe's owners"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/run-3.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/MintersBelow3.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: not-paused
  call: "0xa469b7ee9ee773642b3e93e842e5d9b5baa10067"
  fn: "paused()(bool)"
  is: false
  says: "USDz is not paused, so its credit runs"
  for: [what, notes]
- id: pause-guard
  source: "0xa469b7ee9ee773642b3e93e842e5d9b5baa10067"
  file: "src/USDz.sol"
  lines: [442, 445]
  has: 'whenNotPaused'
  says: "USDz credits a delivered message only while it is not paused"
  for: [what, notes]
- id: peer-manta
  call: "0xa469b7ee9ee773642b3e93e842e5d9b5baa10067"
  fn: "peers(uint32)(bytes32)"
  args: [30217]
  is: "0x00000000000000000000000004d5ddf5f3a8939889f11e97f8c4bb48317f1938"
  says: "a sender is set for Manta, so its messages are accepted"
  for: [what, notes]
- id: verifiers-manta
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a469b7ee9ee773642b3e93e842e5d9b5baa100670000000000000000000000000000000000000000000000000000000000007609"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Manta counts with one required verifier"
  for: [what, justification, notes]
- id: run-cheapest
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8c1f22ae751d86166068635b6cedc345aec0e020/minter-routes/keys.txt"
  says: "the run on a fork with the fewest keys: two mint, and one verifier short is refused"
  for: [what, justification, notes]
- id: run-cheapest-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8c1f22ae751d86166068635b6cedc345aec0e020/minter-routes/Cheapest.t.sol"
  says: "the test that made it"
  for: [notes]
- id: routes
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8c1f22ae751d86166068635b6cedc345aec0e020/minter-routes/routes.txt"
  says: "every LayerZero route into it at the block, with its verifiers and the keys each needs"
  for: [what, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Closed: not-paused reads paused() = false and pause-guard cites USDz.sol 442-445 (_credit whenNotPaused), so the pause guard is read at the block; peer, quorums, 2-of-6 Safe as before; MEDIUM holds."
  claims: "fec7caf0af973b766aaf0c448c4f896e9198b436c07f81d2afb6d129a182637a"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Manta route needs one verifier, 0x589dedbd, quorum 2; Blast 3, Base and Arbitrum 6. Fork run mints with 2, refused one short. Safe is 2 of 6, so switching takes 2, no fewer."
  claims: "8f9674884589c481b1c2a756419aa64a98b85a5f132cc99f4ff76aabb710038a"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

USDz is minted on LayerZero messages from other chains. One from Manta counts once one verifier signs it with ECDSA keys; no other route needs fewer. With two of those keys a quantum attacker mints USDz at will, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0xa469b7ee9ee773642b3e93e842e5d9b5baa10067#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Base through once four verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/run-3.txt), test keys in the verifiers' place mint 804,949 USDz. Before, the supply was 804,949.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 96. On the route run, Base, that takes four required verifiers, no optional one: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xc88729a8, a Safe that needs 2 of its 6 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 19,467 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0xc88729a8f57cd88fda7f94478985e5df108fd679
- Sourcify for 0xa469b7ee9ee773642b3e93e842e5d9b5baa10067: verified, name USDz
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 804,949 USDz; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.
- USDz's `_credit`, which a delivered message calls, runs only while the token is not paused; it is not paused at the block.
- Fewest keys: two, through Manta, with 0x589dedbd (run-cheapest). The account that can switch the verifiers needs two, no fewer (switch).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2026-12-30: pause guard and the census reader's points of #6707 checked and added (#6695).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
