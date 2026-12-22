---
id: contract-89aef982-signed-shortcut-lost
format: 2
title: Traders whose accounts take real code lose relayed cross-chain quotes
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a trader's account takes real code; that trader can still send a pool-signed quote
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89aef982de66fe6df58ed0251e0841ccb2da6e4a'
  project: hashflow
  label: 'deployed by Hashflow: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x89aef982de66fe6df58ed0251e0841ccb2da6e4a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe8bc44ae4ba6eddb88c8c087fd9b479dff729850'
value:
  usd: 8506
  basis: held
activity: {}
impact: liveness
action: Tell traders who will move their accounts to real code to send pool-signed quotes themselves instead of
  signing relayed ones.
evidence_level: bytecode
checks:
- id: rfqm-branch
  bytecode: '0x89aef982de66fe6df58ed0251e0841ccb2da6e4a'
  has: 14610c59578760a00151610c5b565b85
  says: the expected signer is the pool's signer argument for quote type 0 and quote word 0xa0 (the trader) otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x89aef982de66fe6df58ed0251e0841ccb2da6e4a'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: invalid-signer
  bytecode: '0x89aef982de66fe6df58ed0251e0841ccb2da6e4a'
  has: 48617368666c6f77547261636b65723a20496e76616c6964207369676e6572
  says: 'the revert reason ''HashflowTracker: Invalid signer'' when the recovered address does not match'
  for:
  - evidence-1
  - what
- id: relayer-signer
  bytecode: '0x89aef982de66fe6df58ed0251e0841ccb2da6e4a'
  has: 856001600160a01b0316876001600160a01b031614610c285760405162461bcd60e51b815260206004820152601b60248201527f52656c61796572206d75737420626520706f6f6c207369676e6572
  says: for a type-1 quote the relayer must equal the pool's signer
  for:
  - what
- id: no-1271
  bytecode: '0x89aef982de66fe6df58ed0251e0841ccb2da6e4a'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - what
- id: router-type0
  bytecode: '0xe2e3441004e7d377a2d97142e75d465e0dd36af9'
  has: 6106893382606001518361010001518460c001516001600160a01b0316612087
  says: for a type-0 quote the router pulls the base token from the caller to the pool
  for:
  - action
  - evidence-2
  - justification
  - what
- id: router-type1
  bytecode: '0xe2e3441004e7d377a2d97142e75d465e0dd36af9'
  has: 6106bf8160a0015182606001518361010001518460c001516001600160a01b0316612087
  says: for a type-1 quote the router pulls the base token from quote word 0xa0 to the pool
  for:
  - evidence-2
  - what
- id: router-tf
  bytecode: '0xe2e3441004e7d377a2d97142e75d465e0dd36af9'
  has: 6323b872dd
  says: the router's token pull is a transferFrom
  for:
  - evidence-2
- id: governance
  call: '0x89aef982de66fe6df58ed0251e0841ccb2da6e4a'
  fn: getGovernance()(address)
  is: '0xd33d83aac02456839400140d3e4c9a80347ac2f8'
  says: this contract's governance at the block
  for:
  - evidence-2
- id: router-live
  call: '0xd33d83aac02456839400140d3e4c9a80347ac2f8'
  fn: getRouter()(address)
  is: '0xe2e3441004e7d377a2d97142e75d465e0dd36af9'
  says: governance names this router at the block
  for:
  - evidence-2
- id: gov-ua
  call: '0xd33d83aac02456839400140d3e4c9a80347ac2f8'
  data: '0x6488470b'
  is: '0x00000000000000000000000089aef982de66fe6df58ed0251e0841ccb2da6e4a'
  says: governance still names this contract as its cross-chain UA
  for:
  - notes
- id: remote-110
  call: '0x89aef982de66fe6df58ed0251e0841ccb2da6e4a'
  data: '0x2c7e7c7d000000000000000000000000000000000000000000000000000000000000006e'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000028ed2f78f4ceb26c2e40056fba5468d8aa0e10543889aef982de66fe6df58ed0251e0841ccb2da6e4a000000000000000000000000000000000000000000000000'
  says: the trusted remote for LayerZero chain 110 is set
  for:
  - notes
- id: team
  call: '0x89aef982de66fe6df58ed0251e0841ccb2da6e4a'
  data: '0x35b4fd1c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'HashflowLayerZeroUA: Pool not authorized.'
  says: the contract names itself HashflowLayerZeroUA in its revert reason
  for:
  - project
- id: trade-usdt
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000002150dd462b496bd5e4a37b5411c13319427be83e'
  - '0x000000000000000000000000d0cd2141774c2b0f86858a63e8b83b41bdc77a57'
  from: 14713402
  to: 14713402
  count: 1
  says: in the 2022 type-0 trade the trader's own USDT went to the pool
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-89aef982-s, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19), candidate on bytecode. Hashflow''s LayerZero sender
    checks a relayed RFQ-m quote''s ECDSA signature against the trader''s address (quote word 0xa0), with no ERC-1271
    path; the router governance names (0xe2e3...6af9) takes a pool-signed RFQ-t quote''s tokens from the caller,
    so a trader with real code can still trade directly. The pool-signer path is the separate filed card. Dormancy
    and whose the 4.71 ETH stay open. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show type-1 quotes need ECDSA recovery of quote word 0xa0 (the trader), no ERC-1271; router type 0 pulls from the caller, a direct path remains"
  claims: "cbdf04c89a988985efab0f58a533bb8c0f4e4b02030e1e9b63b1d64adbe32946"
related: []
---

## What happens

For a relayed cross-chain quote, this contract requires the pool's signer as relayer and the ECDSA signature to recover the trader's own address. A trader whose account takes real code loses that path; an EIP-7702 delegation keeps working. It can still send a pool-signed quote and pay itself.

## Evidence

- The [contract code](https://etherscan.io/address/0x89aef982de66fe6df58ed0251e0841ccb2da6e4a#code) expects the quote's trader as signer of a relayed quote and reverts with "Invalid signer" otherwise.
- [Hashflow's router](https://etherscan.io/address/0xe2e3441004e7d377a2d97142e75d465e0dd36af9#code), which governance names, takes tokens from the caller for a pool-signed quote and from the trader for a relayed one.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x0d199e1f takes a 14-word quote (word 0 the quote type, 0x60 the source pool, 0xa0 the trader, 0x1a0 the signature) plus relayer and signer arguments from the pool. It requires the caller to be the source pool, the chain id to match and a trusted remote. For type 1 (RFQ-m) it requires the relayer to equal the pool's signer ('Relayer must be pool signer'), then requires the ECDSA recovery of the signature (a staticcall to address 1 with all gas) to equal quote word 0xa0, else 'HashflowTracker: Invalid signer'. For type 0 (RFQ-t) the expected signer is the pool's signer argument instead. There is no ERC-1271 call. Governance 0xd33d83aa names router 0xe2e3...6af9 and this contract as its cross-chain UA. In that router's cross-chain trade (selector 0x0031b016), for a non-native base token, type 0 pulls the base token with transferFrom from the caller (CALLER), and type 1 from quote word 0xa0; so word 0xa0 is the trader who pays. A trader whose account has real code can no longer sign a type-1 quote, but can call the router itself with a type-0 quote that the pool's signer signed, paying from its own account. In the 2022 trade 0x3f11...23f4 (older router 0x32c8), quote word 5 held the transaction's sender 0x2150...83e, whose USDT went to the pool.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Fixed gas: the recovery staticcall forwards all remaining gas (DUP6 GAS STATICCALL), so nothing fails at activation.
- Ruled out: An ERC-1271 path for a trader with code: selector 0x1626ba7e is absent from the code.
- Ruled out: Entry by own signature only (PQ-21): the trade stays open by a direct call with a pool-signed quote (router type-0 branch pulls from the caller), so this is a lost signed shortcut, not a lost entry.
- Ruled out: Path closed: governance still names this contract as UA and a live router, and the trusted remote for chain 110 is set at the block.
- Ruled out: The pool-signer key (type 0) is a separate issue on this address, filed as contract-89aef982-rotate-signer-before-migrating.

### Questions

- When did this contract last send a trade, and was any relayed (type 1) quote ever used? The study's lead says no recovery after block 15,721,639; only LayerZero endpoint logs or traces show it.
- Do the pool's market makers still issue pool-signed (type 0) cross-chain quotes to traders? That is off-chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
