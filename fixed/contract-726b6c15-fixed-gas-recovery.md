---
id: contract-726b6c15-fixed-gas-recovery
format: 2
title: Wallet gives signature recovery a fixed 3,072 gas; it cannot act after EIP-8151
status: confirmed
severity: CRITICAL
justification: The precompile gets a fixed 3,072 gas; no upgrade path exists, so no fix comes without a new wallet.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  code: bytecode
  code_url: https://etherscan.io/address/0x726b6c15aff8e6e73b0f4188443568651d3dbcc3#code
  copies: 17653
  family: 4e0bed60b029b2cb243e9ccaed797d6d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Send nothing more to this wallet and move to a new wallet before EIP-8151 activates; this code has no upgrade
  path.
evidence_level: executed
checks:
- id: gas
  bytecode: '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  has: 60206000608060006001610c00fa15156100d057fe
  says: STATICCALL to 0x01 with gas 0x0c00 (3,072); a failed call jumps to INVALID
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  has: 608060405260e060020a6000350463f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists seven functions and otherwise stops, accepting ETH
  for:
  - justification
  - what
- id: selfonly
  bytecode: '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  has: 6004356000815414153033141517156101aa57fe5b60018155005b6004356001815414153033141517156101c557fe5b60008155005b600435602435600081541415600383541415303314151717156101ea57fe
  says: the three key-changing functions require msg.sender to be the wallet itself
  for:
  - action
  - justification
- id: nodelegate
  code: '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  is: contract
  bytes: 1041
  says: the wallet runs its own 1,041-byte code, not a proxy
  for:
  - justification
- id: k1
  storage: '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  slot: '0x000000000000000000000000e05d433d0957d10e58772e3ecbd4bdeb04ba2a43'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0xe05d433d... is a stored key at level 3
  for:
  - action
  - evidence-2
  - what
  - whose
- id: k2
  storage: '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  slot: '0x0000000000000000000000003579db0ab0f1016189eae466e7e4e5264d46de29'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x3579db0a... is a stored key at level 3
  for:
  - action
  - evidence-2
  - what
  - whose
- id: k3
  storage: '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  slot: '0x000000000000000000000000d17938983d0326b0215115ec692ee4d08f6a5479'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xd1793898..., added by the last signed call, is a stored key at level 1
  for:
  - evidence-2
  - whose
- id: c1
  code: '0xe05d433d0957d10e58772e3ecbd4bdeb04ba2a43'
  is: empty
  says: key 1 has no code
  for:
  - action
- id: c2
  code: '0x3579db0ab0f1016189eae466e7e4e5264d46de29'
  is: empty
  says: key 2 has no code
  for:
  - action
- id: lasttx
  tx: '0xf62bf58234948126cd763727d119b06b6344da78854c30ac55c65b0630134674'
  to: '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  ok: true
  says: the wallet's last signed call (0x9d55b53f, a self-call adding a key) succeeded
  for:
  - evidence-2
  - what
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0x98efb6477e3516dfaebbfc251c9eb270e1e737cf940f0353da8dd84f871f8774000000000000000000000000000000000000000000000000000000000000001c77c409f80a792948548ab247d47239e11934c0f2048890489896aea796137a5960caf36073d374832138aa2029a67f12d6e13fe89b60606314c3bdb5d0e0c810'
  is: '0x000000000000000000000000e05d433d0957d10e58772e3ecbd4bdeb04ba2a43'
  says: the first signature of the last signed call recovers 0xe05d433d...
  for:
  - evidence-2
  - what
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0x98efb6477e3516dfaebbfc251c9eb270e1e737cf940f0353da8dd84f871f8774000000000000000000000000000000000000000000000000000000000000001cea02515b6eba9035e94285032977cffb9195d25e786c29438386666f3daa6f37119c22b1118a3f77314c21d6a6947dc7d45274e2bade637ef53fcbc8f3b28be7'
  is: '0x0000000000000000000000003579db0ab0f1016189eae466e7e4e5264d46de29'
  says: the second signature of the last signed call recovers 0x3579db0a...
  for:
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: copy-code
  code: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  is: contract
  bytes: 1041
  says: the replayed wallet runs 1,041 bytes of code too
  for:
  - evidence-3
- id: copy-gas
  bytecode: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  has: 60206000608060006001610c00fa15156100d057fe
  says: the copy has the same 3,072-gas precompile call
  for:
  - evidence-3
- id: copy-tx
  tx: '0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba'
  to: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  ok: true
  says: the replayed transaction calls the copy directly and succeeded
  for:
  - evidence-3
- id: replay
  ref: https://github.com/ethereum/pq-chain-analysis/blob/64447d1e475d990e158f5f1a64b108de30e360d5/studies/eip-8151-impact/results/replays.tsv#L399-L404
  says: 'the study''s replay record: the copy''s transfer passes today and fails under EIP-8151 with no signer migrated'
  for:
  - evidence-3
  - what
- id: no-owner
  selector: '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: no-pause
  selector: '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - action
  - justification
- id: tel
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  is: '136274385'
  says: the wallet holds 1,362,743.85 TEL (2 decimals)
  for:
  - what
  - evidence-2
- id: tok-85e07636
  call: '0x85e076361cc813a908ff672f9bad1541474402b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  is: '136274385'
  says: the wallet holds 1,362,743.85 of the earlier TEL token
  for:
  - what
  - notes
- id: tok-d3597a23
  call: '0xd3597a23737a48a29f8560525699267213a41af7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x726b6c15aff8e6e73b0f4188443568651d3dbcc3'
  is: '1000000000000000000'
  says: the wallet holds 1000000000000000000 raw units of an unsolicited airdrop token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: STATICCALL to 0x01 with gas 0x0c00 then INVALID is in the bytecode, keys k1/k2 set at 3 with no code (path live), and the copy's transfer replays ok today, false under eip8151"
  claims: "17fee46717c594a347b2024294347c8152b0f3f3f7480b7e524c92bd6655a7f5"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime gives STATICCALL to 0x01 gas 0x0c00 and reverts on failure; the last signed call's signatures recover two stored level-3 keys with no code, and no owner, pause or upgrade exists."
  claims: "39f06085a083e3325e578ba42ab8d0d765a353ba0b48673cbc231b4964ebfbfb"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime gives STATICCALL to 0x01 gas 0x0c00 and reverts on failure; the last signed call's signatures recover two stored level-3 keys with no code, and no owner, pause or upgrade exists."
  claims: "4b5b0776c1bf9d3de9db6bee351b3b84e24fa4cdbbc9cdeb95fcf698ade90745"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime gives STATICCALL to 0x01 gas 0x0c00 and reverts on failure; the last signed call's signatures recover two stored level-3 keys with no code, and no owner, pause or upgrade exists."
  claims: "110e78892fc5a943937542cd7d09c172655ffbf0c344a402c0a961642ba435d1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gas check shows a fixed 3,072-gas recovery call ending in INVALID; dispatch shows no owner or sweep exit; both level-3 keys set, path stated live; tel and tok-85e07636 read"
  claims: "a320f4ee9e2bc1b9d485e1b81841f1856507848da4e7d365f6978cd19188b975"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed 3,072-gas recovery that reverts on failure, with no owner or upgrade path; both stored keys live and both TEL balances read at 2 decimals."
  claims: "c9a631696299dabcbe571c288f0b9a524d7c3742cd054fa319444b48a6c8f1bd"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s key holders, or a relayer they choose, send the signed payout (no caller check); the sender warms both recovered signer addresses with an access list, and the fixed 3,072 gas then covers the 3,000-gas warm recovery.'
related: []
---

## What happens

This wallet runs a call only when two stored keys sign, giving the recovery precompile 3,072 gas per signature; its keys are set. It holds 1,362,744 TEL and as much of the earlier TEL token. Under EIP-8151 a recovery costs at least 3,200 gas, so every signed call fails and the tokens stay.

## Evidence

- [Bytecode](https://etherscan.io/address/0x726b6c15aff8e6e73b0f4188443568651d3dbcc3#code): the precompile call has gas 0x0c00 (3,072), and a failed call hits an invalid opcode. The wallet holds 1,362,743.85 [TEL](https://etherscan.io/token/0x467bccd9d29f223bce8043b84e8c8b282827790f?a=0x726b6c15aff8e6e73b0f4188443568651d3dbcc3), a token without a price in the registry's list, and no ETH.
- [Its last signed call](https://etherscan.io/tx/0xf62bf58234948126cd763727d119b06b6344da78854c30ac55c65b0630134674) succeeded with signatures of two stored keys and added a third key.
- [A transfer](https://etherscan.io/tx/0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba) by a copy of this code succeeds today and fails when replayed under EIP-8151.

## Reviewer notes

### Mechanism

Runtime 1,041 bytes, unverified, same code hash as the filed card's wallet. The subroutine at 0xa2 runs STATICCALL(gas 0x0c00, address 0x01) and hits INVALID if the call fails. 0x9d55b53f hashes 0x1900, the wallet address, the first 0x64 bytes of calldata and the call data, recovers two signatures: the first recovered address needs a non-zero slot (slot = address), the second a slot equal to 3. It then checks slot 0 (a tag in the high bits, per-lane counters, an expiry from the signed word), updates slot 0 and CALLs the target with all gas, value and data. 0xf063042d does the same for a token transfer. Key changes (0x7065cb48, 0x173825d9, 0x7fb372b0) require msg.sender == the wallet, so they run only through a signed call. The fallback is STOP. No DELEGATECALL or SELFDESTRUCT. The last signed call (block 21,337,279) recovered 0xe05d433d... and 0x3579db0a..., both at 3 in storage, and added 0xd1793898... (now 1). No pause flag exists; the expiry and counter are chosen per signed call, so the path stays live until the fork.

### Checks

- Header facts: this address alone, at block 26,438,999; 17,653 addresses run this code.
- Ruled out: an update path: the dispatcher lists seven functions and stops otherwise (no owner, pause or upgrade entry point), key changes need the wallet itself as caller, and the runtime has no DELEGATECALL or SELFDESTRUCT.
- Ruled out: a migration notice: the failure needs nobody to migrate; a copy's real transfer fails under EIP-8151 with no signer code.
- Ruled out: an exit without the signed path: every function that moves value goes through the two recoveries; the three key holders are accounts without code at the block.
- Ruled out: other copies: 17,653 addresses run this code; this card covers this address alone (1,362,743.85 TEL and no ETH at the block, last call at block 21,337,279, none in the 90 days to the block).
- Value: the wallet holds 1,362,743.85 TEL and 1,362,743.85 of the earlier TEL token, which the registry does not price, and 0 ETH, so the card states $0; nothing read here backs the board's earlier $1,996 figure.
- Every token it received has a balanceOf check; the other non-zero ones are unsolicited airdrops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: read and confirmed by a reader of another model family (DeepSeek); the fixed 3,072 gas and the absent update path hold.
- 2026-12-11: corrected after lane reader-66's finding (#1764): the wallet holds 1,362,743.85 TEL at the block, not nothing; the TEL balance check was added and the text fixed. The rating stands.
- 2026-12-11: rule #1764 (lead, #1471): balanceOf checks for every token it received; it also holds 1,362,743.85 of the earlier TEL token, now named; checked again and confirmed by another model family (DeepSeek).
