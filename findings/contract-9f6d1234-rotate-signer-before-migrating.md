---
id: contract-9f6d1234-rotate-signer-before-migrating
format: 2
title: NFT sale stops signed mints if its validator key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the validator's account moves to real code; the owner can set a new validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240'
  code: bytecode
  code_url: https://etherscan.io/address/0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaf8acd46c4df16254f5ad9e9c342e92d84688463'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Set a new validator with setValidator before the current validator's account moves to real code.
evidence_level: bytecode
checks:
- id: sel-presale
  selector: '0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240'
  fn: presaleMint(uint256,uint256,uint256,bytes)
  says: the code has the signed presaleMint function
  for:
  - what
- id: sel-public
  selector: '0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240'
  fn: publicMint(uint256,uint256,uint256,bytes)
  says: the code has the signed publicMint function
  for:
  - what
- id: sel-setval
  selector: '0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240'
  fn: setValidator(address)
  says: the code has a setter for the validator
  for:
  - action
  - evidence-2
- id: prefix
  bytecode: '0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240'
  has: 457468657265756d205369676e6564204d6573736167653a
  says: the code hashes with the Ethereum signed-message prefix before ECDSA recovery
  for:
  - what
- id: msg-invalid
  bytecode: '0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240'
  has: 496e76616c696456616c696461746f72
  says: the code holds the InvalidValidator revert reason
  for:
  - evidence-1
- id: rev-presale
  call: '0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240'
  data: '0xd043298b00000000000000000000000000000000000000000000000000000000000007d0000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041997c61aa10e2330c076d6ba7abca1e71703a8f039291db103a62e085c9b2cf0d3f7e31ec9028229acc83093fbb722fa700fd6e4ea15d584df1bf384eb0051e0d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: InvalidValidator
  says: presaleMint with a valid signature from another key, before its deadline, reverts with InvalidValidator
  for:
  - evidence-1
  - justification
  - what
- id: rev-public
  call: '0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240'
  data: '0x2091798a00000000000000000000000000000000000000000000000000000000000007d0000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041997c61aa10e2330c076d6ba7abca1e71703a8f039291db103a62e085c9b2cf0d3f7e31ec9028229acc83093fbb722fa700fd6e4ea15d584df1bf384eb0051e0d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: InvalidValidator
  says: publicMint with a valid signature from another key, before its deadline, reverts with InvalidValidator
  for:
  - evidence-1
  - what
- id: val
  call: '0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240'
  fn: validator()(address)
  is: '0xe3687612d8ef590f461c615f50b373bb6a8657fc'
  says: the stored validator key
  for:
  - evidence-1
  - justification
  - what
- id: val-code
  code: '0xe3687612d8ef590f461c615f50b373bb6a8657fc'
  is: empty
  says: the validator's account has no code
  for:
  - evidence-1
  - justification
  - what
- id: val-nonce
  nonce: '0xe3687612d8ef590f461c615f50b373bb6a8657fc'
  is: 0
  says: 'the validator key has never sent a transaction: an off-chain signing key'
  for:
  - notes
- id: owner
  call: '0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240'
  fn: owner()(address)
  is: '0xaf8acd46c4df16254f5ad9e9c342e92d84688463'
  says: the owner
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0xaf8acd46c4df16254f5ad9e9c342e92d84688463'
  min: 425
  says: 'the owner key is live: it has sent 425 transactions'
  for:
  - notes
- id: setval-owner
  call: '0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240'
  data: '0x1327d3d8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xaf8acd46c4df16254f5ad9e9c342e92d84688463'
  is: 0x
  says: setValidator succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setval-other
  call: '0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240'
  data: '0x1327d3d8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: setValidator reverts for anyone but the owner
  for:
  - evidence-2
  - what
- id: paused
  call: '0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: tx2022
  tx: '0x33318067d3c5f82453f585f86ee8b7e8d4a9bdb2878bbdcb8c8c3108bbc7d854'
  to: '0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240'
  ok: true
  says: a presaleMint with a signature succeeded in block 15,630,130
  for:
  - evidence-3
- id: val2022
  storage: '0x9f6d1234f654c5bd691ba0b056be80fe3fe3a240'
  slot: 9
  is: '0xe3687612d8ef590f461c615f50b373bb6a8657fc'
  at: 15630130
  says: the same validator was set when that mint succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9f6d1234, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card presents a live sale; it should state that no signed mint is recorded since
    October 2022 (all 1,205 recoveries in blocks 15,630,130-15,631,847), while the validator can still sign one
    (the card was edited after this answer)'
- who: reader-74, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT sale (bytecode evidence, candidate) whose presale and public mints need a signature
    that recovers the stored validator (slot 9, an account with no code). The owner (no code, 425+ transactions)
    can replace it with setValidator, shown by calls at the block. Migration notice under PQ-17, INFORMATIONAL (re-rated
    from the study''s LOW). The refuter agreed on the mechanism but objected that the card read as a running sale,
    while signed mints stopped in October 2022. The guards show the path open (not paused, validator set), so the
    card stands. I reworded what-1 to say what buyers can do, and recorded the use history in the mechanism.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rev-presale/rev-public revert InvalidValidator for another key's signature; validator() is a codeless key; setValidator succeeds only from the live owner; paused() is false"
  claims: "8d8c121474dc87d92d77c8749692c416c3551d2966ff8609e5ff17924189001c"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks and live eth_calls settle it: signed mints recover the stored validator (owner-only setValidator), the path is open at the block, and the validator key has no code."
  claims: "8d8c121474dc87d92d77c8749692c416c3551d2966ff8609e5ff17924189001c"
related: []
---

## What happens

Buyers of this NFT collection can mint only with a signature that must recover the stored validator key; the sale is not paused. If the validator's account moves to real code, signed mints fail until the owner sets a new key. An EIP-7702 delegation keeps working.

## Evidence

- Signed mints revert with InvalidValidator unless the signature recovers the [validator](https://etherscan.io/address/0xe3687612d8ef590f461c615f50b373bb6a8657fc), an account without code.
- Only the [owner](https://etherscan.io/address/0xaf8acd46c4df16254f5ad9e9c342e92d84688463) can replace the validator, with setValidator.
- A [2022 mint](https://etherscan.io/tx/0x33318067d3c5f82453f585f86ee8b7e8d4a9bdb2878bbdcb8c8c3108bbc7d854) succeeded with a signature while the same validator was set.

## Reviewer notes

### Mechanism

The code is unverified. presaleMint and publicMint (uint256 tokenId, uint256 deadline, uint256 price, bytes signature) revert with DeadlineExceeded when the deadline has passed, then hash the message with the Ethereum signed-message prefix, recover it with ECDSA and revert with InvalidValidator unless it equals the address in slot 9 (validator()). Further guards visible in the code's revert strings: the price must equal the ETH sent, a per-address mint limit (slot 10, 3 at the block), token not yet minted, not paused. setValidator writes slot 9 and is owner-only (a call from the owner succeeds, from another address reverts with Ownable). The validator has nonce 0 and no code at the block, so it is an off-chain signing key, presumed live. The owner, an account without code with 425 transactions, also holds MINTER_ROLE and can mint directly with mint(address,uint256), but buyers have no unsigned path. The deadline is part of the signed data, so the validator can open new mints at any time. Use: the study's traces show signed mints only in blocks 15,630,130 to 15,631,847 (October 2022) and none up to block 24.7M; later calls are approvals. The path stays open at the block (not paused, validator set), so the notice stands for its next use.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the only STATICCALL in the code forwards all remaining gas (GAS then STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for a validator with code: the code has no isValidSignature call; a validator signature is accepted only through ECDSA recovery.
- Ruled out: a closed sale: paused() is false and no phase flag gates the signed mints; the deadline is in the signed data.
- Ruled out: proxy or implementation use: the address holds its own code and state (name, owner, validator), with no proxy slot read by the scaffold; no copies are listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
