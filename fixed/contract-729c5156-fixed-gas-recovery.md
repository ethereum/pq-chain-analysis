---
id: contract-729c5156-fixed-gas-recovery
format: 2
title: Wallet gives signature checks a fixed 3,072 gas; its TEL is stuck under EIP-8151
status: confirmed
severity: CRITICAL
justification: The precompile gets a fixed 3,072 gas; no upgrade path exists, so no fix comes without a new wallet.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x729c51569f42810ff735d2f3ea3ee83dc6c34135'
  code: bytecode
  code_url: https://etherscan.io/address/0x729c51569f42810ff735d2f3ea3ee83dc6c34135#code
  copies: 17653
  family: 4e0bed60b029b2cb243e9ccaed797d6d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Sign a transfer of the 903,875 TEL to a new wallet before EIP-8151 activates; this code has no upgrade path.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x729c51569f42810ff735d2f3ea3ee83dc6c34135'
  has: 60206000608060006001610c00fa15156100d057fe
  says: STATICCALL to 0x01 with gas 0x0c00 (3,072); a failed call jumps to INVALID
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x729c51569f42810ff735d2f3ea3ee83dc6c34135'
  has: 608060405260e060020a6000350463f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists seven functions and stops otherwise
  for:
  - action
  - justification
  - what
- id: selfonly
  bytecode: '0x729c51569f42810ff735d2f3ea3ee83dc6c34135'
  has: 6004356000815414153033141517156101aa57fe5b60018155005b6004356001815414153033141517156101c557fe5b60008155005b600435602435600081541415600383541415303314151717156101ea57fe
  says: the three key-changing functions require msg.sender to be the wallet itself
  for:
  - action
  - justification
- id: nodelegate
  code: '0x729c51569f42810ff735d2f3ea3ee83dc6c34135'
  is: contract
  bytes: 1041
  says: the wallet runs its own 1,041-byte code, not a proxy
  for:
  - justification
- id: k1
  storage: '0x729c51569f42810ff735d2f3ea3ee83dc6c34135'
  slot: '0x00000000000000000000000003c038bb23fc309411c99d089f687051e60b7c8d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x03c038bb… is a stored key of level 1
  for:
  - action
  - evidence-2
  - what
  - whose
- id: k2
  storage: '0x729c51569f42810ff735d2f3ea3ee83dc6c34135'
  slot: '0x0000000000000000000000008188fe7211d0c90623055a9f87ff9a03323510c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x8188fe72… is the stored key of level 3 the second signature must come from
  for:
  - action
  - evidence-2
  - what
  - whose
- id: c1
  code: '0x03c038bb23fc309411c99d089f687051e60b7c8d'
  is: empty
  says: key 1 has no code
  for:
  - action
- id: c2
  code: '0x8188fe7211d0c90623055a9f87ff9a03323510c8'
  is: empty
  says: key 2 has no code
  for:
  - action
- id: tel
  call: '0x85e076361cc813a908ff672f9bad1541474402b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x729c51569f42810ff735d2f3ea3ee83dc6c34135'
  is: '90387500'
  says: the wallet holds 903,875.00 TEL (2 decimals)
  for:
  - action
  - what
  - whose
- id: tel-dec
  call: '0x85e076361cc813a908ff672f9bad1541474402b2'
  fn: decimals()(uint8)
  is: '2'
  says: TEL has 2 decimals
  for:
  - notes
- id: tel-sym
  call: '0x85e076361cc813a908ff672f9bad1541474402b2'
  fn: symbol()(string)
  is: TEL
  says: the token is TEL
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x729c51569f42810ff735d2f3ea3ee83dc6c34135'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
- id: last-tx
  tx: '0x5356734e723476190ab1528175362b2e083b2fdb93055725ed0a3e63864c1860'
  to: '0x729c51569f42810ff735d2f3ea3ee83dc6c34135'
  ok: true
  says: the wallet's latest signed call, a TEL transfer, succeeded
  for:
  - evidence-2
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0xea3beb26eddcf72059b57f58930a99cacc1053d9f00ffbc2a549053df51b5c76000000000000000000000000000000000000000000000000000000000000001c7fe18b36da2acf6aaf3bbd52776a253037e39a6e01a58e4f04769e60c49bcf6245c832b95f871a8e9068f6d1b661d8d6b71ac771795b25d37627bccf6b7ac183'
  is: '0x00000000000000000000000003c038bb23fc309411c99d089f687051e60b7c8d'
  says: the first signature of that call recovers 0x03c038bb…
  for:
  - evidence-2
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0x10774aaec0c80e55d7de5a49b83f00a79224f4e72f517f7436d3a66402eccfa5000000000000000000000000000000000000000000000000000000000000001b3e6b2be21ecf23499ceae425858baf2495a1983fea1d56a20debd5d05336c1d75aaee697134f803c033aabcab6c9a32b1ac8e8b8d7f1500af46aba02a77c3682'
  is: '0x0000000000000000000000008188fe7211d0c90623055a9f87ff9a03323510c8'
  says: the second signature of that call recovers 0x8188fe72…
  for:
  - evidence-2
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
- id: replays
  ref: https://github.com/ethereum/pq-chain-analysis/blob/64447d1e475d990e158f5f1a64b108de30e360d5/studies/eip-8151-impact/results/replays.tsv
  says: 'the study''s replay record: the copy''s transfer 0x790e85fa… passes today and fails under EIP-8151'
  for:
  - evidence-3
  - what
- id: no-owner
  selector: '0x729c51569f42810ff735d2f3ea3ee83dc6c34135'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x729c51569f42810ff735d2f3ea3ee83dc6c34135'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: no-pause
  selector: '0x729c51569f42810ff735d2f3ea3ee83dc6c34135'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - action
  - justification
- id: tok-467bccd9
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x729c51569f42810ff735d2f3ea3ee83dc6c34135'
  is: '90387500'
  says: the wallet holds 903,875.00 TEL
  for:
  - what
  - notes
- id: tok-d3597a23
  call: '0xd3597a23737a48a29f8560525699267213a41af7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x729c51569f42810ff735d2f3ea3ee83dc6c34135'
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode at 0xc5 calls 0x01 with gas 0x0c00 then INVALID on failure; keys k1/k2 stored, codeless; no upgrade/delegatecall; card states the signed path is live"
  claims: "72d45857c72b6cd88e17092f69b4fdbabcf475eb437b90ef174f494f840335a8"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime gives STATICCALL to 0x01 gas 0x0c00 and reverts on failure; both value paths recover two stored keys with no code, and no owner, pause or upgrade exists."
  claims: "62a154e04d0b4574de438af5d6a89eb1f25c2cbfe5a79f6f12112364bbdca3a4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gas check shows a fixed 3,072-gas recovery call ending in INVALID; dispatch has no other exit; keys at 1 and 3 with no code, path stated live; both TEL tokens read"
  claims: "bf3cce5eb2cf8b6b964f3e03188f18b7748df6a9afb2d90f4e57e08380622de1"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed 3,072-gas recovery that reverts on failure, with no owner or upgrade path; keys live and both TEL balances read 903,875.00 at 2 decimals."
  claims: "ccaec0373be8230df267b5c99bf15a175ad4ec7cb9da873cdc3980f5f3f126bc"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s key holders, or a relayer they choose, send the signed payout (no caller check); the sender warms both recovered signer addresses with an access list, and the fixed 3,072 gas then covers the 3,000-gas warm recovery.'
related: []
---

## What happens

This wallet sends ETH or tokens only on two signatures from its stored keys, each checked by a call that gives the recovery precompile exactly 3,072 gas. Under EIP-8151 a recovery costs at least 3,200 gas, so every check fails and its 903,875 TEL and as much of the earlier TEL token can never leave.

## Evidence

- [Bytecode](https://etherscan.io/address/0x729c51569f42810ff735d2f3ea3ee83dc6c34135#code): the precompile call has gas 0x0c00 (3,072), and a failed call hits an invalid opcode.
- [Its last signed transfer](https://etherscan.io/tx/0x5356734e723476190ab1528175362b2e083b2fdb93055725ed0a3e63864c1860) recovers both stored keys and moves TEL out of the wallet.
- [A transfer](https://etherscan.io/tx/0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba) by a copy of this code succeeds today and fails when replayed under EIP-8151.

## Reviewer notes

### Mechanism

Runtime of 1,041 bytes, unverified, no proxy. The subroutine at 0xa2 stores (hash, v+27, r, s) and runs STATICCALL(gas 0x0c00, 0x01, in 0x00..0x80, out 0x00..0x20), then ISZERO ISZERO JUMPI, else INVALID: a failed precompile call reverts the whole call. 0xf063042d (send tokens) hashes 0x1900 || this address || calldata[0:0xa4] for the first signature and calldata[0:0x124] for the second; the first recovered address needs a non-zero value at the storage slot equal to the address, the second needs 3. A counter in slot 0 (lanes of 18 bits that must increase, a fixed prefix and a signer-chosen deadline) blocks replays. 0x9d55b53f (send ETH) does the same and pays with a CALL that forwards all gas. 0x7065cb48 and 0x173825d9 add or remove a key of level 1 and 0x7fb372b0 moves level 3 to a new key; all three require msg.sender to be the wallet, so they run only through a signed call. No DELEGATECALL, SELFDESTRUCT or upgrade function, so the 3,072 gas stays. The latest signed call (block 8,799,162, 2019-10-23) recovers 0x03c038bb… (slot value 1) and 0x8188fe72… (slot value 3); both keys are still stored at the block and have no code, so the signed path is live today (unused since 2019, but nothing closes it), and dies for good under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999; 17,653 addresses run this code.
- Ruled out: an update or direct exit path: the dispatcher lists seven functions and stops otherwise (no owner, pause or upgrade entry point), the key-changing ones need the wallet itself as caller, the fallback is STOP, and the runtime has no DELEGATECALL or SELFDESTRUCT.
- Ruled out: a migration notice: the failure needs nobody to migrate; the 3,072 gas is below the new price for every signer, and a copy's real transfer fails in the EIP-8151 replay with no signer code.
- Ruled out: unset or contract keys: both recovered signers are stored keys (levels 1 and 3) and have no code at the block.
- Ruled out: ETH or priced tokens: the wallet holds 0 ETH; it holds 903,875 TEL on the current TEL token and 903,875 on the earlier one, neither priced in the registry's list, so the value in dollars stays 0.
- Ruled out: other copies: 17,653 addresses run this code; this card covers this address only. The recipient of its last transfer, 0x970fc074…, runs the same code and needs its own row.
- Every token it received has a balanceOf check; the other non-zero ones are unsolicited airdrops.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: read and confirmed by a reader of another model family (DeepSeek); the fixed 3,072 gas and the absent update path hold.
- 2026-12-11: rule #1764 (lead, #1471): balanceOf checks for every token it received; the TEL read was the earlier token; it holds 903,875 current TEL too, now named; checked again and confirmed by another model family (DeepSeek).
