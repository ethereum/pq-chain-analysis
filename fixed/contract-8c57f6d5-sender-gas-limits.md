---
id: contract-8c57f6d5-sender-gas-limits
format: 2
title: Signed calls sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real call had 591 gas spare, under the 3,100 a cold recovery adds; its sender can raise the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff'
  code: bytecode
  code_url: https://etherscan.io/address/0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff#code
  proxy_of: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of signed calls to this contract under EIP-8151 rules before the fork.
evidence_level: bytecode
checks:
- id: call-tx
  tx: '0x14b047500ef8131efa1afcd1b416be7febe367ba7410ff8e9770736673250b8b'
  to: '0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff'
  ok: true
  says: 'call from 0xd5872a88: limit 288,850, used 279,237; least that passes 288,259 (eth_call bisect, block 26,404,959)'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: call-ok
  call: '0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff'
  from: '0xd5872a880ba478d96c2fce5663c3c43013c1b688'
  at: 26404959
  data: '0xa71f14c100000000000000000000000000000000000000000000000000000000000003a60000000000000000000000000000000000000000000000000000000000001ea8000000000000000000000000000000000000000000000000000000006af6d087000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000414833ad0232cac2dc7b9216b42bf5654c2b558c99577be0be2cb95569a998e4a234e88014f23a22dfada638f1561ce063c22a87c2c92f541ba98d718c6e28d0921c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xb0ddfe4ad8905cc8bbcd42675d16884e05d49446b5c8dd207f0d85e0d034f7f3'
  says: the same signed call succeeds at the block before it was mined
  for:
  - evidence-1
  - what
- id: sender-code
  code: '0xd5872a880ba478d96c2fce5663c3c43013c1b688'
  is: empty
  says: the sender is a plain account that set its own gas limit
  for:
  - what
- id: signer-slot
  storage: '0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff'
  slot: '0x76'
  is: '0x94d84a02448856005124c678dd435fe3b87f54c7'
  says: the stored authorization signer is 0x94d84a02
  for:
  - what
- id: signer-get
  call: '0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff'
  data: '0x94d2f652'
  is: '0x00000000000000000000000094d84a02448856005124c678dd435fe3b87f54c7'
  says: the signer getter returns 0x94d84a02
  for:
  - what
- id: signer-code
  code: '0x94d84a02448856005124c678dd435fe3b87f54c7'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - notes
- id: gas-all
  bytecode: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  has: 60015afa
  says: 'the code calls address 1 (ecrecover) with GAS: no fixed gas amount'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl-slot
  storage: '0x8c57f6d52c7de20aaf35d383451c8d6e67b639ff'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x1f9a27fc9ea14b4430750e3b718b92752573929a'
  says: the proxy runs the code at 0x1f9a27fc
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs 3,100 more when the recovered address is cold
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57g-8c57f6d5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: DeBots reveal proxy: function 0xa71f14c1 recovers with all remaining gas and nothing reads the signer
    slot before it; real call 0x14b04750 (2026-11-13) left 591 gas above the least passing limit (eth_call bisect
    at block 26,404,959: 288,259 against 288,850), below the 3,100 a cold recovery adds under EIP-8151; the study''s
    replay reverts (284,803 used). No fixed gas: the sender raises its limit. LOW, PQ-18, kept; candidate, no more-gas
    replay. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0xa71f14c1 recovers with all gas; eth_call bisect leaves 591 spare against 3,100 more under EIP-8151; no fixed gas; replay from dossier not in published record"
  claims: "208408b2f6d545c4002e30abe8b0a952c2c629173fb1b320b96c6eb87f692d0b"
related: []
---

## What happens

This contract accepts a call signed by its stored authorization signer, recovered with ecrecover, which gets all remaining gas. A real call on 2026-11-13 set a limit 591 above the least that passes; an untouched signer's recovery costs 3,100 more under EIP-8151, so it fails.

## Evidence

- [A call on 2026-11-13](https://etherscan.io/tx/0x14b047500ef8131efa1afcd1b416be7febe367ba7410ff8e9770736673250b8b) set a 288,850 gas limit; the least that passes today is 288,259.
- [The code behind this proxy](https://etherscan.io/address/0x1f9a27fc9ea14b4430750e3b718b92752573929a#code) gives the recovery all remaining gas, so a higher limit lets the call pass.

## Reviewer notes

### Mechanism

The address is a UUPS proxy (EIP-1967 slot: 0x1f9a27fc, unverified). Selector 0xa71f14c1 (two ids, a deadline, a signature) recovers the signature through STATICCALL to address 1 with GAS (the code's only 60015afa sequence) and compares it with the authorization signer in slot 0x76 (0x94d84a02, read by getter 0x94d2f652, set by setAuthorizationSigner, owner only). It then requests randomness from 0xd7f86b4b (its log in the transaction). Transaction 0x14b04750 from plain account 0xd5872a88 called the proxy directly with limit 288,850 and used 279,237; bisecting eth_call at block 26,404,959 with the same sender and calldata, the least limit that passes is 288,259 (the 63/64 reserve of the outer call raises it above gas used), 591 below the limit. The signer is not the sender and the access list is empty, so its recovery is cold: 3,100 more under EIP-8151. The signer holds an EIP-7702 delegation, which EIP-8151 still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a different signer: with slot 0x76 overridden to another address, the same eth_call at block 26,404,959 reverts with 0xf8eb54de; with the real slot it succeeds, so the call depends on the stored signer.
- Ruled out: a fixed gas amount: the only call to address 1 takes GAS (60015afa).
- Ruled out: the signer moving to real code: it holds an EIP-7702 delegation at the block, which still recovers; the signer rotation notice is a separate row of this address and is not folded here.
- Ruled out: transaction 0x6459bf99 (the study's other failing replay of this code): it calls 0xdb9b1e94 with redeemDelegations (0xcef6d209), which carries other signed steps, and its sender set that contract's limit; not cited.
- Ruled out: an unused implementation: this proxy is the address called in the transaction and emits its log; the implementation 0x1f9a27fc is not used alone.

### Questions

- This dossier lists no replay of 0x14b04750; the study's replay data for the implementation row shows it reverts under EIP-8151 (279,237 used today, 284,803 under EIP-8151) but has no eip8151_more_gas run, so that a higher limit lets it pass rests on the code giving the recovery all gas and on the eth_call bisect.
- How many other calls to this contract carry less than about 3,100 gas spare is not established: no log scan was run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
