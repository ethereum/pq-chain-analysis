---
id: deusdoftmintburnadapter-6d012515-dvn-mint
format: 2
title: "Forged bridge messages mint deUSD without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x6d0125151ad5b8e740b2ead196babb7f6af2d2d1"
  name: "deUSDOFTMintBurnAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6d0125151ad5b8e740b2ead196babb7f6af2d2d1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd7cdbde6c9da34fcb2917390b491193b54c24f24"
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
  source: "0x6d0125151ad5b8e740b2ead196babb7f6af2d2d1"
  file: "lib/devtools/packages/oft-evm/contracts/MintBurnOFTAdapter.sol"
  line: 111
  has: "minterBurner.mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0x6d0125151ad5b8e740b2ead196babb7f6af2d2d1"
  fn: "token()(address)"
  is: "0x15700b564ca08d9439c58ca5053166e8317aa138"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0x15700b564ca08d9439c58ca5053166e8317aa138"
  fn: "symbol()(string)"
  is: "deUSD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x15700b564ca08d9439c58ca5053166e8317aa138"
  fn: "totalSupply()(uint256)"
  is: 92148475057527646146972125
  says: "the supply here is 92,148,475 deUSD"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x6d0125151ad5b8e740b2ead196babb7f6af2d2d1"
  fn: "peers(uint32)(bytes32)"
  args: [30378]
  is: "0x3f4d17fb4602ffe5000c94015459e416e32a238a68f888fd17f0a7ae1fdf6644"
  says: "a sender is set for Sui, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x6d0125151ad5b8e740b2ead196babb7f6af2d2d1", 30378]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Sui counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000006d0125151ad5b8e740b2ead196babb7f6af2d2d100000000000000000000000000000000000000000000000000000000000076aa"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Sui counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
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
  args: ["0x6d0125151ad5b8e740b2ead196babb7f6af2d2d1"]
  is: "0x0f04909e8ac81b8727ff7f0b2ef4e9f817033978"
  says: "this account may change the verifiers"
  for: [justification, action, what, evidence-2]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006d0125151ad5b8e740b2ead196babb7f6af2d2d1000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076aa0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0f04909e8ac81b8727ff7f0b2ef4e9f817033978"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action, what, evidence-2]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006d0125151ad5b8e740b2ead196babb7f6af2d2d1000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076aa0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x0f04909e8ac81b8727ff7f0b2ef4e9f817033978"
  is: "delegation"
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "that account is a key with an EIP-7702 delegation"
  for: [notes, what, evidence-2]
- id: "delegate-sent"
  nonce: "0x0f04909e8ac81b8727ff7f0b2ef4e9f817033978"
  min: 343
  says: "transactions it has sent"
  for: [notes, what, evidence-2]
- id: "owner"
  call: "0x6d0125151ad5b8e740b2ead196babb7f6af2d2d1"
  fn: "owner()(address)"
  is: "0xd7cdbde6c9da34fcb2917390b491193b54c24f24"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/MintersBelow31.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/routes.txt"
  says: "every chain with a peer at the block, the verifiers each route needs and the fewest of their keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/rt.py"
  says: "the script that read them"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/README.md"
  says: "the other end of every open route that could be read mints and burns; none locks deUSD"
  for: [notes]
- id: "home-data"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/peers.txt"
  says: "what the other chains answered"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sui is the only route: required 589dedbd (q2) and a59ba433 (q1) = 3 keys; delegate 0x0f04909e (EIP-7702 key, nonce 343) passes setConfig, refused from another; run mints 92,148,475"
  claims: "5dcf422b0785c75364a0e738c92a6fa3fe563bd3c63ba3c50cf3a6c324d5d16e"
related: []
---

## What happens

This LayerZero bridge mints deUSD when a message from Sui says so. Three forged verifier keys are enough, or one forged key of the delegate, a key that can switch the verifiers first. Either way a quantum attacker mints deUSD at will.

## Evidence

- [Its code](https://etherscan.io/address/0x6d0125151ad5b8e740b2ead196babb7f6af2d2d1#code) mints whatever amount a delivered message states.
- [One key](https://etherscan.io/address/0x0f04909e8ac81b8727ff7f0b2ef4e9f817033978) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Sui through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt), test keys in the verifiers' place mint 92,148,475 deUSD, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at MintBurnOFTAdapter.sol line 111.

Routes and the fewest keys each needs (routes): Sui: three keys. Who can change it: 0x0f04909e, a key with an EIP-7702 delegation that has sent 343 transactions, sets the verifiers (switch; refused from another account); the owner 0xd7cdbde6, a Safe that needs 3 of its 5 owners, can name another delegate.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 11,207 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xd7cdbde6c9da34fcb2917390b491193b54c24f24
- Sourcify for 0x6d0125151ad5b8e740b2ead196babb7f6af2d2d1: verified, name deUSDOFTMintBurnAdapter
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes).
- Fewest keys: 3, through Sui; the switch: one key, fewer than any route needs.
- Runs: Sui (run). Not run: a pause by the team.
- The other end of every open route that could be read is the token itself or a contract that mints and burns; none locks deUSD (home); the other end, on Sui, was not read.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7552): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194).
