---
id: contract-89aef982-rotate-signer-before-migrating
format: 2
title: Cross-chain trades stop if a pool's signer account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a pool's signer account moves to real code; the pool's operations account can set
  a new signer first.
category: migration-notice
pattern: PQ-17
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
activity:
  txs_90d: 0
impact: liveness
action: Ask each pool operator to replace its signer with updateSigner before that signer's account moves to real
  code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x89aef982de66fe6df58ed0251e0841ccb2da6e4a'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0x89aef982de66fe6df58ed0251e0841ccb2da6e4a'
  has: 48617368666c6f77547261636b65723a20496e76616c6964207369676e6572
  says: 'the code holds the revert reason ''HashflowTracker: Invalid signer'' for a recovered address that does
    not match'
  for:
  - evidence-1
  - justification
  - what
- id: team
  call: '0x89aef982de66fe6df58ed0251e0841ccb2da6e4a'
  data: '0x35b4fd1c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'HashflowLayerZeroUA: Pool not authorized.'
  says: the contract names itself HashflowLayerZeroUA in its revert reason
  for:
  - project
  - what
- id: trade-tx
  tx: '0x3f11f746725b6436494f13b4635b68420cd9e7c75defd1b30f3fed3008f923f4'
  to: '0x32c85e56a82d66fa3c13e7df900682d63fcbaf89'
  ok: true
  says: a real cross-chain trade through Hashflow's router succeeded
  for:
  - evidence-2
  - what
- id: packet
  logs: '0x5b19bd330a84c049b62d5b0fc2ba120217a18c1c'
  topic: '0xe8d23d927749ec8e512eb885679c2977d57068839d8cca1a85685dbbea0648f6'
  from: 14713402
  to: 14713402
  has: 89aef982de66fe6df58ed0251e0841ccb2da6e4a
  says: in that trade's block LayerZero logged a packet sent by this contract
  for:
  - evidence-2
  - what
- id: pool-name
  call: '0xd0cd2141774c2b0f86858a63e8b83b41bdc77a57'
  fn: getPoolName()(string)
  is: Thyme Street Capital Alpha XChain
  says: the pool in that trade
  for:
  - evidence-2
- id: pool-signer
  call: '0xd0cd2141774c2b0f86858a63e8b83b41bdc77a57'
  fn: getSigner()(address)
  is: '0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  says: the pool's signer key at the block
  for:
  - action
  - what
- id: pool-authorized
  call: '0xcabbac11782722450f436ad733b4f7b9b0562bf4'
  data: '0x4f6b9baf000000000000000000000000d0cd2141774c2b0f86858a63e8b83b41bdc77a57'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: Hashflow's tracker still authorizes that pool at the block
  for:
  - evidence-2
- id: update-signer
  call: '0xd0cd2141774c2b0f86858a63e8b83b41bdc77a57'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xe68ca421f6fc38ebf9643644adde654f5cc59a4c'
  is: 0x
  says: the pool's operations account can call updateSigner to set a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  is: empty
  says: the pool's signer has no code at the block
  for:
  - notes
- id: tracker
  call: '0xd33d83aac02456839400140d3e4c9a80347ac2f8'
  fn: getTracker()(address)
  is: '0xcabbac11782722450f436ad733b4f7b9b0562bf4'
  says: the governance contract this one reads names that tracker
  for:
  - notes
- id: governance
  call: '0x89aef982de66fe6df58ed0251e0841ccb2da6e4a'
  fn: getGovernance()(address)
  is: '0xd33d83aac02456839400140d3e4c9a80347ac2f8'
  says: this contract's governance at the block
  for:
  - notes
- id: rfqm-branch
  bytecode: '0x89aef982de66fe6df58ed0251e0841ccb2da6e4a'
  has: 14610c59578760a00151610c5b565b85
  says: the expected signer is the pool's signer argument for quote type 0, and quote word 0xa0 otherwise
  for:
  - notes
- id: gov-ua
  call: '0xd33d83aac02456839400140d3e4c9a80347ac2f8'
  data: '0x6488470b'
  is: '0x00000000000000000000000089aef982de66fe6df58ed0251e0841ccb2da6e4a'
  says: governance still names this contract as the cross-chain UA that pools call
  for:
  - what
- id: router-live
  code: '0xe2e3441004e7d377a2d97142e75d465e0dd36af9'
  is: contract
  says: the router governance names at the block has code
  for:
  - what
- id: remote-110
  call: '0x89aef982de66fe6df58ed0251e0841ccb2da6e4a'
  data: '0x2c7e7c7d000000000000000000000000000000000000000000000000000000000000006e'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000028ed2f78f4ceb26c2e40056fba5468d8aa0e10543889aef982de66fe6df58ed0251e0841ccb2da6e4a000000000000000000000000000000000000000000000000'
  says: the trusted remote for LayerZero chain 110 is set
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-89aef982, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card describes live cross-chain trading but never says the path is dormant (no recovery
    after block 15,721,639, Oct 2022; 0 calls in 90 days); governance can still route trades to it, so it should
    be a notice that states the dormancy.; row issue: for quote type 1 (RFQ-m) the recovered address must equal
    word 0xa0 of the quote, not the pool signer, so a party''s own signature is checked there. That is the root
    issue this row names (entry by own signature). The card does not cover it; i (the card was edited after this
    answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to rotate-signer-before-migrating (PQ-17, INFORMATIONAL, candidate on bytecode). Hashflow''s
    LayerZero cross-chain sender checks a taker''s ECDSA quote signature (type 0) against the signer key the pool
    passes in, and the pool''s operations account can replace that signer with updateSigner. Corrections by the
    reader, on the refuter''s objections: What happens now says the path is dormant (no call in 90 days) but still
    routed by governance, backed by the refuter''s gov-ua, remote-110 and router-live checks; the trader-signed
    type-1 path, which the old row named, is a separate issue and now its own row (signed-shortcut-lost|0x89aef982,
    added by reader-28). Open questions kept: whose the 4.71 ETH are, and which other pools the tracker authorizes.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover vs pool signer with 'Invalid signer' revert is in the bytecode, no ERC-1271; pool 0xd0cd's signer is replaceable by updateSigner from its ops account; trade/packet checks hold"
  claims: "9240b4279f8a97e46163fdcbf83d491a056a73f0e22c2315eb67189bc4e4a7e5"
related: []
---

## What happens

This contract sends Hashflow cross-chain trades over LayerZero and checks a taker's ECDSA quote signature against the pool's signer key. If that key's account takes real code, the pool's cross-chain trades stop until a new signer is set. It saw no call in 90 days; governance still routes to it.

## Evidence

- The [contract code](https://etherscan.io/address/0x89aef982de66fe6df58ed0251e0841ccb2da6e4a#code) recovers the quote signer with ECDSA and reverts with "Invalid signer" when it does not match.
- [A real trade](https://etherscan.io/tx/0x3f11f746725b6436494f13b4635b68420cd9e7c75defd1b30f3fed3008f923f4) of the pool Thyme Street Capital Alpha XChain went out through this contract; that pool can replace its signer.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x0d199e1f takes a 14-field quote and three more arguments (relayer, signer, a fourth). It reads getLzChainId, getLzEndpoint and getTracker from the governance contract in slot 1, requires the caller to be the quote's source pool, the source chain id to match, and a trusted remote for the destination chain. For a quote of type 0 (taker submits) it hashes the quote and requires the ECDSA recovery of the signature (field 0x1a0) to equal the signer argument the pool passes; otherwise ('Invalid signer') it reverts. For type 1 it first requires the relayer to equal that signer ('Relayer must be pool signer') and then requires the recovery to equal quote field 0xa0 (the trader's position in the pool's own log). The recovery is OpenZeppelin ECDSA, a staticcall to address 1 with all gas. Then it calls the tracker and sends the LayerZero message, paying the fee from msg.value. In the cited trade the pool's signer 0x244a...69f7 was recovered and the UA emitted the LayerZero packet. The pool (a clone of 0x6f11...a0) keeps that signer (getSigner) and updateSigner replaces it when called by its operations account 0xe68c...9a4c, an account with 131 transactions. The path is dormant: the dossier records no recovery after block 15,721,639, and no call in the 90 days to the block; governance (0xd33d83aa) still names this contract and the trusted remote for chain 110 is set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Fixed gas: the recovery staticcall forwards all gas (GAS before STATICCALL), so nothing fails on activation day.
- Ruled out: ERC-1271 path for a signer with code: none in the code; the only check is the recovered address.
- Ruled out: The old row's root issue (entry by own signature): the recovered address is the pool's signer key passed by the pool, not an account registering itself.
- Ruled out: Path closed: governance, LayerZero endpoint and trusted remotes are set, and the tracker still authorizes the cited pool at the block.
- Ruled out: Key state: the signer 0x244a...69f7 has no code at the block.
- Ruled out: Trader-signed quotes (type 1) recover the trader's own address from quote word 0xa0 (rfqm-branch): a separate issue on this address, filed as its own row, not part of this card.

### Questions

- Whose are the 4.71 ETH this contract holds (fees left over, or the team's), and can anyone withdraw them? The code shows no withdrawal function.
- Which other pools does the tracker authorize to send through this contract? Only event logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
