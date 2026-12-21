---
id: contract-61968339-fixed-gas-recovery
format: 2
title: ETIX raffle's Oraclize draws will always fail under EIP-8151
status: confirmed
severity: CRITICAL
justification: The 3,000 gas for the proof's signature check is fixed in code with no proxy or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61968339a34c727c1887040a16fe7d715f4667ac'
  code: bytecode
  code_url: https://etherscan.io/address/0x61968339a34c727c1887040a16fe7d715f4667ac#code
  copies: 1
  upgradeable: 'no'
  admin: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire the raffle and tell ETIX holders before EIP-8151 activates; the code cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x61968339a34c727c1887040a16fe7d715f4667ac'
  has: 6001610bb8f1
  says: the precompile at 0x01 is called with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: oar
  bytecode: '0x61968339a34c727c1887040a16fe7d715f4667ac'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds the Oraclize address resolver
  for:
  - what
- id: callback
  call: '0x61968339a34c727c1887040a16fe7d715f4667ac'
  data: '0x38bbfa500000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the proof callback reverts for a caller that is not the oracle
  for:
  - what
- id: token
  call: '0x61968339a34c727c1887040a16fe7d715f4667ac'
  fn: name()(string)
  is: EtherFlipRaffleToken
  says: the contract is the EtherFlipRaffleToken
  for:
  - what
  - whose
- id: owner
  call: '0x61968339a34c727c1887040a16fe7d715f4667ac'
  fn: owner()(address)
  is: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  says: the owner at the block
  for:
  - action
- id: no-proxy
  storage: '0x61968339a34c727c1887040a16fe7d715f4667ac'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x61968339a34c727c1887040a16fe7d715f4667ac'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: s1-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first Oraclize sender's count at block 12,000,000
  for:
  - what
- id: s1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: s2-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count in August 2021
  for:
  - what
- id: s2-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: s2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged since January 2022
  for:
  - what
- id: adminslot
  storage: '0x61968339a34c727c1887040a16fe7d715f4667ac'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-61968339, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: EtherFlipRaffleToken (ETIX, unverified): the Oraclize proof''s recovery is a CALL to precompile
    0x01 with a constant 3,000 gas (6001610bb8f1), the only recovery site; no proxy or upgrade path. Re-rated MEDIUM
    -> CRITICAL PQ-14 (a fixed gas amount with no update path is CRITICAL whatever it holds; holds 0 ETH, no calls
    in 90 days). Candidate: bytecode evidence, whether the raffle still runs, and the #662 family question (lead''s
    option A). Refuter agreed; reader added only the family question.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Proof recovery calls precompile 1 with constant 3,000 gas (6001610bb8f1), no EIP-1967 slot and no upgradeTo; callback is oracle-only: no update path, CRITICAL"
  claims: "2180e400b8b702135306232046261f233ebb18a013ae048662fd73bca9bcf047"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed-gas re-run: 6001610bb8f1 present once in the deployed code; the EIP-1967 slot is 0 and upgradeTo is absent, so the 3,000-gas recovery has no update path"
  claims: "88c507d5755da3428be3f662236dec5858c556b0159725d0472eb86da7158c66"
related: []
---

## What happens

The EtherFlipRaffleToken (ETIX) contract draws its raffle with Oraclize random numbers and checks the oracle's proof signature with a fixed 3,000 gas. Under EIP-8151 that check always fails, so no draw resolves. The oracle's known senders have sent nothing since January 2022.

## Evidence

- The [contract's code](https://etherscan.io/address/0x61968339a34c727c1887040a16fe7d715f4667ac#code) calls the signature check with a constant 3,000 gas (PUSH2 0x0bb8 CALL).

## Reviewer notes

### Mechanism

Unverified code (14,500 bytes). It is an ERC-20 (name EtherFlipRaffleToken, symbol ETIX, 15,000,000 supply, 0 decimals) with manualRaffle() and the Oraclize callbacks __callback(bytes32,string) and __callback(bytes32,string,bytes). It stores the Oraclize address resolver 0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed. The randomDS proof verification recovers signatures through the precompile with a constant 3,000 gas (bytes 6001610bb8f1: PUSH1 0x01 PUSH2 0x0bb8 CALL). Under EIP-8151 a recovery costs more than 3,000, so the call fails and the proof check fails for every proof. __callback(bytes32,string,bytes) reverts from any sender but the oracle's callback address. The address has no EIP-1967 slot and no upgradeTo, so the constant cannot change.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path: the EIP-1967 slot is empty and the code has no upgradeTo(address).
- Ruled out: anyone else resolving a draw: __callback(bytes32,string,bytes) from 0x…dead reverts.
- Ruled out: funds stuck in this contract: it holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: confirmed at block 26,438,999 for #884: the fixed-gas bytes 6001610bb8f1 appear once, no DELEGATECALL, the EIP-1967 implementation and admin slots are zero and upgradeTo is absent; the raffle question is answered by the card's own facts (no transactions in 90 days, senders silent since January 2022).
