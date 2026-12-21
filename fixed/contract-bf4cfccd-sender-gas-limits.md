---
id: contract-bf4cfccd-sender-gas-limits
format: 2
title: Vault governance proposals sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: The sender sets the gas limit; two real proposals that pass today revert in their EIP-8151 replays.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  code: bytecode
  code_url: https://etherscan.io/address/0xbf4cfccd11257e568a936a7867d138f54a43cffa#code
  proxy_of: '0x81bb05904e3102b4312f855ccee48904deaa0a7c'
  copies: 3
  family: dfe2cd89bb4eb5db0ff4881d9415b0ab
  upgradeable: 'yes'
  admin: '0x643381adf2f9a677539daef42a92cba2b12e17c6'
value:
  usd: 13428
  basis: held
activity:
  txs_90d: 2150
impact: liveness
action: Re-estimate gas limits for governance proposals under EIP-8151 in whatever builds and sends them.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000081bb05904e3102b4312f855ccee48904deaa0a7c'
  says: the proxy runs the code at 0x81bb05904e3102b4312f855ccee48904deaa0a7c
  for:
  - what
- id: domain
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - StrikeFinanceVault
  - '2'
  - '1'
  - '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the proxy's EIP-712 domain name is StrikeFinanceVault
  for:
  - what
- id: module
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: governanceModule()(address)
  is: '0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23'
  says: its governance module is 0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23
  for:
  - what
- id: gov-call
  bytecode: '0x81bb05904e3102b4312f855ccee48904deaa0a7c'
  has: 7f00000000000000000000000062a012bdb4ddeb6b6ac4f48536855493e1c79c236001600160a01b0316846040516129bc9190615afd565b5f60405180830381855af4
  says: the implementation delegate-calls the governance module with no fixed gas amount
  for:
  - evidence-3
  - what
- id: rec-mod
  bytecode: '0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23'
  has: 019060a0016020604051602081039080840390855afa
  says: the governance module recovers signatures by a call to address 1 given no fixed gas amount
  for:
  - action
  - evidence-3
  - what
- id: rec-impl
  bytecode: '0x81bb05904e3102b4312f855ccee48904deaa0a7c'
  has: 019060a0016020604051602081039080840390855afa
  says: the implementation recovers signatures by a call to address 1 given no fixed gas amount
  for:
  - notes
- id: gov-gate
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  data: '0x2aba9a2800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000184232097e9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e7000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0xf2d0dde600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003'
  says: 'a governance proposal with one bad signature reverts: 3 governor signatures needed'
  for:
  - what
- id: governors
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: governors()(address[])
  is:
  - '0x043a204e4c35382782eb48cc6267a4f8756ea39d'
  - '0x26e2f57a6133908f2317a500428465880be1bd8d'
  - '0x2b0b0ee395e5ec8c9444150e9aaa9d01a925f95b'
  - '0x3e657bf5ee5a8aaea5dd5b8b76ab94f01a0fb5fe'
  - '0xbb54b102933de67a92cb6ad86ef01bdbfe9c6aa5'
  says: the vault lists five governors
  for:
  - what
- id: gov-thr
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: governorThreshold()(uint64)
  is: 3
  says: three governor signatures are needed
  for:
  - what
- id: tx
  tx: '0x0ca7d270f2a3f4016d5627d8be32b14f2097c8cc4e9ceae1f20332278fc729ab'
  to: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  ok: true
  says: a real proposal, limit 206,406, gasUsed 198,081, succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx2
  tx: '0x1187638a2408ff524aa2f86f90ee7c9175219577c94fb69a66d35e206f1a1b32'
  to: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  ok: true
  says: the next proposal, limit 206,167, gasUsed 197,846, succeeded
  for:
  - evidence-2
  - justification
  - what
- id: r1-today
  replay: '0x0ca7d270f2a3f4016d5627d8be32b14f2097c8cc4e9ceae1f20332278fc729ab'
  run: today
  ok: true
  says: the replay of the first proposal succeeds today
  for:
  - evidence-1
  - justification
  - what
- id: r1-8151
  replay: '0x0ca7d270f2a3f4016d5627d8be32b14f2097c8cc4e9ceae1f20332278fc729ab'
  run: eip8151
  ok: false
  says: the replay of the first proposal reverts under EIP-8151 with its own gas limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r2-today
  replay: '0x1187638a2408ff524aa2f86f90ee7c9175219577c94fb69a66d35e206f1a1b32'
  run: today
  ok: true
  says: the replay of the second proposal succeeds today
  for:
  - evidence-2
  - justification
  - what
- id: r2-8151
  replay: '0x1187638a2408ff524aa2f86f90ee7c9175219577c94fb69a66d35e206f1a1b32'
  run: eip8151
  ok: false
  says: the replay of the second proposal reverts under EIP-8151 with its own gas limit
  for:
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0x043a204e4c35382782eb48cc6267a4f8756ea39d'
  at: 26405090
  is: empty
  says: 'the sender had no code: it set its own gas limit'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender-gov
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: isGovernor(address)(bool)
  args:
  - '0x043a204e4c35382782eb48cc6267a4f8756ea39d'
  is: true
  says: the sender is itself a governor
  for:
  - what
- id: call-before
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  data: '0x2aba9a28000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002e4054b3398000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000001176592e0000000000000000000000000000000000000000000000000000000022ecb25c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041bcfa0795bf24a3dd5b249ffded7d2adafa752584a5ebb34353a3829265a2654130108807c359b5d177337f467f7e599eb78906d0fc6858885db28a9627b0b5af1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f9776eb5550f726481fc165107e70f32fe9362ae9d360db1dc16cd2b521e0365529bde7aa89104abebc244db4bff94a01c913dd3cf99e00262515c31ef659af01c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004183678e4e1ed4ae1e2e159528c4db10261253b1384b4c9b94a4eb2ae1de9f2f1e6999656d67b2322cccb9cb6e7d18a0d80e73954c03bdab8fdc86d9550af7028d1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x043a204e4c35382782eb48cc6267a4f8756ea39d'
  at: 26405090
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000207e01762d6ffa891bf4c51415525d4cea2048d9111a358f653cb2175474efecd5'
  says: the same proposal from the same sender succeeds as a call at block 26,405,090
  for:
  - what
- id: govs-now
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: governors()(address[])
  at: 26538999
  is:
  - '0x043a204e4c35382782eb48cc6267a4f8756ea39d'
  - '0x26e2f57a6133908f2317a500428465880be1bd8d'
  - '0x2b0b0ee395e5ec8c9444150e9aaa9d01a925f95b'
  - '0x3e657bf5ee5a8aaea5dd5b8b76ab94f01a0fb5fe'
  - '0xbb54b102933de67a92cb6ad86ef01bdbfe9c6aa5'
  says: the same five governors are listed at block 26,538,999
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bf4cfccd-gas, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: StrikeFinanceVault proxy: governance proposals carry 3 governor signatures recovered by module 0x62a0...bd
    with no fixed gas (one warm sender, two cold: +6,400); proposals 0x0ca7d270 and 0x1187638a, sent to this proxy
    by a governor, revert in their EIP-8151 replays. The first''s smallest passing limit is 205,530 (876 spare;
    author''s bisect, re-measured by the reader; the refuter''s 206,113 did not reproduce). Governors set limits.
    LOW PQ-18, liveness, whose not set, candidate (no more-gas run). Refuter agreed with no objection.'
related: []
---

## What happens

StrikeFinanceVault takes governance proposals carrying three governor signatures, each recovered with no fixed gas amount. Two real proposals from a governor succeed today and revert in EIP-8151 replays of the same transactions.

## Evidence

- [A real proposal](https://etherscan.io/tx/0x0ca7d270f2a3f4016d5627d8be32b14f2097c8cc4e9ceae1f20332278fc729ab) set a 206,406 gas limit and used 198,081 after refunds; its EIP-8151 replay reverts.
- [The next proposal](https://etherscan.io/tx/0x1187638a2408ff524aa2f86f90ee7c9175219577c94fb69a66d35e206f1a1b32) from the same sender, with a 206,167 limit, also reverts in its EIP-8151 replay.
- [The governance module](https://etherscan.io/address/0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23#code) recovers each signature by a call to address 1 given all but 1/64 of the remaining gas.

## Reviewer notes

### Mechanism

Unverified; read from bytecode. ERC1967Proxy 0xbf4cfccd11257e568a936a7867d138f54a43cffa runs 0x81bb05904e3102b4312f855ccee48904deaa0a7c (EIP-712 name StrikeFinanceVault, version 2). Selector 0x2aba9a28 takes a bytes payload and delegate-calls it, with no fixed gas amount, into the constant governance module 0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23. Both proposals call proposeSetRateLimit (0x054b3398) there with three 65-byte signatures; the module recovers each with a STATICCALL to address 1 given GAS and needs governorThreshold (3) governors, else InsufficientGovernorSignatures. Not re-runnable: bisecting the gas of an eth_call of the first proposal from its sender at block 26,405,090 gives a smallest passing limit of 205,530, 876 below the 206,406 the sender set. The sender 0x043a204e4c35382782eb48cc6267a4f8756ea39d is one of the governors; at least two of the three recovered addresses are other accounts that nothing touched earlier in the transaction, so each costs a cold recovery under EIP-8151, more than the margin. No eip8151_more_gas run exists, so that a higher limit fixes it rests on the module and the proxy forwarding all but 1/64 of the remaining gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL to address 1 given all but 1/64 of the remaining gas, and the delegate-calls forward all but 1/64 of the remaining gas.
- Ruled out: another signed step in the transactions: both call only this proxy, whose governance module checks the governors' signatures.
- Ruled out: a path closed for good: the same five governors are listed at block 26,538,999.
- Ruled out: the vault's key-rotation migration notice (validators, governors and guardians replaceable by governance): filed under this address's signer-upgrade-only row as a rotate-signer notice, not folded here.
- Ruled out: the earlier filed card bf4cfccd-sender-gas-limits was confirmed; with unverified code and no more-gas replay this draft stays a candidate.

### Questions

- Replay 0x0ca7d270f2a3f4016d5627d8be32b14f2097c8cc4e9ceae1f20332278fc729ab under eip8151_more_gas: the dossier holds no such run, so the fix rests on the code fixing no gas amount and on the eth_call bisect (smallest passing limit 205,530 at block 26,405,090).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
