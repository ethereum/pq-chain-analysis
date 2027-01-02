---
id: cortexadapter-00000d49-dvn-mint
format: 2
title: "Forged bridge messages mint CX without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x00000d4900d72e000000fb00c004fe9abc7ca600"
  name: "CortexAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00000d4900d72e000000fb00c004fe9abc7ca600#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x74d12d242a739ce435dd24c27e8a2e217938b346"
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
  source: "0x00000d4900d72e000000fb00c004fe9abc7ca600"
  file: "src/CortexAdapter.sol"
  line: 101
  has: "IMintableToken(address(innerToken)).mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0x00000d4900d72e000000fb00c004fe9abc7ca600"
  fn: "token()(address)"
  is: "0x000000000000012def132e61759048be5b5c6033"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0x000000000000012def132e61759048be5b5c6033"
  fn: "symbol()(string)"
  is: "CX"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x000000000000012def132e61759048be5b5c6033"
  fn: "totalSupply()(uint256)"
  is: 394640853506500359935497161
  says: "the supply here is 394,640,853 CX"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x00000d4900d72e000000fb00c004fe9abc7ca600"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x00000000000000000000000000000d4900d72e000000fb00c004fe9abc7ca600"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x00000d4900d72e000000fb00c004fe9abc7ca600", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000000000d4900d72e000000fb00c004fe9abc7ca6000000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with two required verifiers, no optional one"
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
  args: ["0x00000d4900d72e000000fb00c004fe9abc7ca600"]
  is: "0x74d12d242a739ce435dd24c27e8a2e217938b346"
  says: "this account may change the verifiers"
  for: [justification, action, what, evidence-2]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000000000d4900d72e000000fb00c004fe9abc7ca600000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x74d12d242a739ce435dd24c27e8a2e217938b346"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action, what, evidence-2]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000000000d4900d72e000000fb00c004fe9abc7ca600000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x74d12d242a739ce435dd24c27e8a2e217938b346"
  is: "contract"
  says: "that account is a contract"
  for: [notes, what, evidence-2]
- id: "delegate-threshold"
  call: "0x74d12d242a739ce435dd24c27e8a2e217938b346"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [notes, what, evidence-2]
- id: "owner"
  call: "0x00000d4900d72e000000fb00c004fe9abc7ca600"
  fn: "owner()(address)"
  is: "0x74d12d242a739ce435dd24c27e8a2e217938b346"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/MintersBelow25.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b7b3500e083d99ee9e703b82f534cefd1719a202/minter-routes-7526/routes.txt"
  says: "every chain with a peer at the block, the verifiers each route needs and the fewest of their keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b7b3500e083d99ee9e703b82f534cefd1719a202/minter-routes-7526/rt.py"
  says: "the script that read them"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/aeb805a4b2e1c131786c44c5005cca8ba528edea/minter-homes-7526/README.md"
  says: "the other end of every open route mints and burns; none locks CX"
  for: [notes]
- id: "home-data"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/aeb805a4b2e1c131786c44c5005cca8ba528edea/minter-homes-7526/home.txt"
  says: "what the other chains answered"
  for: [notes]
- id: "safe-owners"
  call: "0x74d12d242a739ce435dd24c27e8a2e217938b346"
  fn: "getOwners()(address[])"
  is: ["0x0a6419994df33a0a7d5e402f2aaea34b4e88e741", "0x17e856a839f02848b54e4366c0b028d59edf7e2e", "0x480003248418e93d546e96305615a3ee2bbcd352"]
  says: "the Safe's owners"
  for: [what, notes]
- id: "signer-1-key"
  code: "0x17e856a839f02848b54e4366c0b028d59edf7e2e"
  is: "empty"
  says: "an owner of the Safe that is a plain key"
  for: [what, notes]
- id: "signer-1-sent"
  nonce: "0x17e856a839f02848b54e4366c0b028d59edf7e2e"
  min: 2
  says: "transactions that owner has sent, so its key has signed"
  for: [what, notes]
- id: "signer-2-key"
  code: "0x480003248418e93d546e96305615a3ee2bbcd352"
  is: "empty"
  says: "an owner of the Safe that is a plain key"
  for: [what, notes]
- id: "signer-2-sent"
  nonce: "0x480003248418e93d546e96305615a3ee2bbcd352"
  min: 2
  says: "transactions that owner has sent, so its key has signed"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: All 7 routes need 589dedbd (2) + a59ba433 (1) = 3 keys (routes.txt); delegate is a 2-of-3 Safe whose two checked plain-key owners sent txs; run-1 mints supply"
  claims: "a94542f342e4324ae0a0656722be8e0fece04fb6f0d1eed13424d0218189abba"
related: []
---

## What happens

This LayerZero bridge mints CX when a message from BNB Chain or six other chains says so. Three forged verifier keys on each route are enough, or two forged keys of the owner's Safe, which can switch the verifiers first. Either way a quantum attacker mints CX at will.

## Evidence

- [Its code](https://etherscan.io/address/0x00000d4900d72e000000fb00c004fe9abc7ca600#code) mints whatever amount a delivered message states.
- [The owner's Safe](https://etherscan.io/address/0x74d12d242a739ce435dd24c27e8a2e217938b346), two of whose owners suffice, may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/run-1.txt), test keys in the verifiers' place mint 394,640,853 CX, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at CortexAdapter.sol line 101.

Routes and the fewest keys each needs (routes): BNB Chain, Avalanche, Polygon, Arbitrum, Optimism, Solana and Base: three keys. Who can change it: 0x74d12d24, a Safe that needs 2 of its 3 owners, sets the verifiers (switch; refused from another account). Two of its owners, 0x17e856a8 and 0x48000324, are plain keys that have sent transactions (signer-1, signer-2).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 13,120 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x74d12d242a739ce435dd24c27e8a2e217938b346
- Sourcify for 0x00000d4900d72e000000fb00c004fe9abc7ca600: verified, name CortexAdapter
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes); a second reading gave the same peers and keys.
- Fewest keys: 3, through BNB Chain, Avalanche, Polygon, Arbitrum, Optimism, Solana and Base; the switch: two keys, fewer than any route needs.
- Runs: BNB Chain (run). Not run: a pause by the team.
- The other end of every open route is the token itself or a contract that mints and burns; none locks CX (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7526): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194).
