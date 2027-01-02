---
id: mtoken-3f24e1d7-dvn-mint
format: 2
title: "Forged bridge messages mint mUSD without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3f24e1d7a973867fc2a03fe199e5502514e0e11e"
  name: "MToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3f24e1d7a973867fc2a03fe199e5502514e0e11e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x55b259d79d6f9cdaa5eb8972bc0f14594cd59d35"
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
  source: "0x3f24e1d7a973867fc2a03fe199e5502514e0e11e"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 84
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x3f24e1d7a973867fc2a03fe199e5502514e0e11e"
  fn: "symbol()(string)"
  is: "mUSD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x3f24e1d7a973867fc2a03fe199e5502514e0e11e"
  fn: "totalSupply()(uint256)"
  is: 6394393915355000000000000
  says: "the supply here is 6,394,393 mUSD"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x3f24e1d7a973867fc2a03fe199e5502514e0e11e"
  fn: "peers(uint32)(bytes32)"
  args: [30217]
  is: "0x0000000000000000000000003fa1993e14133a019db6da85fde3779998d8aa2c"
  says: "a sender is set for Manta, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x3f24e1d7a973867fc2a03fe199e5502514e0e11e", 30217]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Manta counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003f24e1d7a973867fc2a03fe199e5502514e0e11e0000000000000000000000000000000000000000000000000000000000007609"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Manta counts with three required verifiers, no optional one"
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x3f24e1d7a973867fc2a03fe199e5502514e0e11e"]
  is: "0x55b259d79d6f9cdaa5eb8972bc0f14594cd59d35"
  says: "this account may change the verifiers"
  for: [justification, action, what, evidence-2]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003f24e1d7a973867fc2a03fe199e5502514e0e11e000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076090000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x55b259d79d6f9cdaa5eb8972bc0f14594cd59d35"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action, what, evidence-2]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003f24e1d7a973867fc2a03fe199e5502514e0e11e000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076090000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x55b259d79d6f9cdaa5eb8972bc0f14594cd59d35"
  is: "empty"
  says: "that account is a plain key"
  for: [notes, what, evidence-2]
- id: "delegate-sent"
  nonce: "0x55b259d79d6f9cdaa5eb8972bc0f14594cd59d35"
  min: 88
  says: "transactions it has sent"
  for: [notes, what, evidence-2]
- id: "owner"
  call: "0x3f24e1d7a973867fc2a03fe199e5502514e0e11e"
  fn: "owner()(address)"
  is: "0x55b259d79d6f9cdaa5eb8972bc0f14594cd59d35"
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
  says: "the other end of every open route that could be read mints and burns; none locks mUSD"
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
  note: "tools/verify_card.py, another model, from --prepare: Manta route needs 3 DVNs with quorums 2+2+1 = 5 keys; delegate/owner 0x55b259d7 is a plain key (nonce 88) whose switch passes and is refused from another account; run mints supply"
  claims: "20dd427336bad062d8a61f5b49c498a78546aa622af5f3199babdf3cd2427aa4"
related: []
---

## What happens

This LayerZero bridge mints mUSD when a message from Manta says so. Five forged verifier keys are enough, or one forged key of the owner, a plain key that can switch the verifiers first. Either way a quantum attacker mints mUSD at will.

## Evidence

- [Its code](https://etherscan.io/address/0x3f24e1d7a973867fc2a03fe199e5502514e0e11e#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0x55b259d79d6f9cdaa5eb8972bc0f14594cd59d35) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Manta through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt), test keys in the verifiers' place mint 6,394,393 mUSD, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 84.

Routes and the fewest keys each needs (routes): Manta: five keys. Who can change it: 0x55b259d7, a plain key that has sent 88 transactions, sets the verifiers (switch; refused from another account) and is the owner.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,188 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x55b259d79d6f9cdaa5eb8972bc0f14594cd59d35
- Sourcify for 0x3f24e1d7a973867fc2a03fe199e5502514e0e11e: verified, name MToken
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes).
- Fewest keys: 5, through Manta; the switch: one key, fewer than any route needs.
- Runs: Manta (run). Not run: a pause by the team.
- The other end of every open route that could be read is the token itself or a contract that mints and burns; none locks mUSD (home); the end on Manta is an adapter of another token that holds none of it.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7552): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194).
