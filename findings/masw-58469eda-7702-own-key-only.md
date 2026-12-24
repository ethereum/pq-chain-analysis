---
id: masw-58469eda-7702-own-key-only
format: 2
title: Account's funds lock if it takes its MASW logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58469eda6d9e4863d5006c1ab78c813c3846d576'
  name: MASW
  code: verified
  code_url: https://etherscan.io/address/0x50055dc4c85b0c1f6ec8fe34b16aa059ec297896#code
  copies: 199
  family: '0xa717056ec8ad3e9799394a201286eb1fe1e7ebb2357dda8844d1e430c79261df'
value:
  usd: 2018
  whose: users
  basis: held
activity:
  txs_90d: 1002
impact: funds-locked
action: Tell MASW holders to keep the EIP-7702 delegation, or move to logic with another key, before taking real
  code.
evidence_level: source
checks:
- id: name
  bytecode: '0x50055dc4c85b0c1f6ec8fe34b16aa059ec297896'
  has: 7f4d415357
  says: the code hashes MASW as its EIP-712 domain name
  for:
  - action
  - name
  - what
- id: deleg
  code: '0x58469eda6d9e4863d5006c1ab78c813c3846d576'
  is: delegation
  target: '0x50055dc4c85b0c1f6ec8fe34b16aa059ec297896'
  says: the account's code is an EIP-7702 delegation to MASW
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x58469eda6d9e4863d5006c1ab78c813c3846d576'
  is: 1008
  says: 'the account has nonce 1008: an EOA in use'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x58469eda6d9e4863d5006c1ab78c813c3846d576'
  is: '76552372770659410'
  says: the account holds 0.08 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x58469eda6d9e4863d5006c1ab78c813c3846d576'
  is: '1880117886'
  says: the account holds 1,880.12 USDC
  for:
  - evidence-3
- id: only
  selector: '0x50055dc4c85b0c1f6ec8fe34b16aa059ec297896'
  fn: executeBatch(address[],uint256[],bytes[],address,address,uint256,uint256,bytes)
  says: executeBatch, MASW's only function that makes calls, is in the code
  for:
  - action
  - what
- id: caller
  bytecode: '0x50055dc4c85b0c1f6ec8fe34b16aa059ec297896'
  has: 8c33036104dd57
  says: the batch reverts UnauthorizedRelayer unless the caller is the relayer named in it
  for:
  - evidence-2
  - what
- id: rec
  bytecode: '0x50055dc4c85b0c1f6ec8fe34b16aa059ec297896'
  has: 60015afa
  says: the batch signature is recovered by a call to the ecrecover precompile
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x50055dc4c85b0c1f6ec8fe34b16aa059ec297896'
  has: 30906001600160a01b03160361042157
  says: the recovered address must equal the account's own address, else it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: no1271
  selector: '0x50055dc4c85b0c1f6ec8fe34b16aa059ec297896'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - action
  - evidence-2
  - what
- id: notsender
  call: '0x58469eda6d9e4863d5006c1ab78c813c3846d576'
  data: '0xe5bbd10e00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000058469eda6d9e4863d5006c1ab78c813c3846d57600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afd1d9700000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000d985f2570b4f03eeae6eab1352a33f804d90bf30000000000000000000000000000000000000000000000000000000001dcd646f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411ac9f941ac5ebdba46e644d622337a55f7ba7803a988375eb09da289541d1c9519b9ef654cad95c3d37958ed2aec5171d8e86f044205119c4a75868d1a0f32331b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x3c20627b'
  says: a batch sent by a caller other than its named relayer reverts UnauthorizedRelayer
  for:
  - evidence-2
  - what
- id: badsig
  call: '0x58469eda6d9e4863d5006c1ab78c813c3846d576'
  data: '0xe5bbd10e000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afd1d9700000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000d985f2570b4f03eeae6eab1352a33f804d90bf30000000000000000000000000000000000000000000000000000000001dcd646f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411ac9f941ac5ebdba46e644d622337a55f7ba7803a988375eb09da289541d1c9519b9ef654cad95c3d37958ed2aec5171d8e86f044205119c4a75868d1a0f32331b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x8baa579f'
  says: 'a caller naming itself as relayer still needs the account''s signature: InvalidSignature'
  for:
  - evidence-1
  - what
- id: selfbad
  call: '0x58469eda6d9e4863d5006c1ab78c813c3846d576'
  data: '0xe5bbd10e00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000058469eda6d9e4863d5006c1ab78c813c3846d57600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afd1d9700000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000d985f2570b4f03eeae6eab1352a33f804d90bf30000000000000000000000000000000000000000000000000000000001dcd646f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411ac9f941ac5ebdba46e644d622337a55f7ba7803a988375eb09da289541d1c9519b9ef654cad95c3d37958ed2aec5171d8e86f044205119c4a75868d1a0f32331b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x58469eda6d9e4863d5006c1ab78c813c3846d576'
  reverts_with: '0x8baa579f'
  says: the account itself is refused with a signature that recovers another address
  for:
  - evidence-1
  - what
- id: btx
  tx: '0x0e723960198659b004efca648bd9d5d5401e2cd9b7e176731bebe948cc42ba76'
  to: '0x58469eda6d9e4863d5006c1ab78c813c3846d576'
  ok: true
  says: the account's own signed batch to itself, as its own relayer, succeeded
  for:
  - evidence-3
- id: blog
  logs: '0x58469eda6d9e4863d5006c1ab78c813c3846d576'
  topic: '0xfd25380fa53b9867466f740cc7f96b7f5ab3483d4e786b1a59d02b20ad944d30'
  from: 26344199
  to: 26344199
  min: 1
  says: in that block the account logged the batch event
  for:
  - evidence-3
- id: replay
  replay: '0x7723ce00d61182503d8624ec86ff0ccec8622b213813507864bb0d31037b6c47'
  run: eip8151
  ok: true
  says: a signed batch of this account succeeds under EIP-8151 with the delegation in place
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-58469eda-2, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 accounts on MASW (0x5005...7896, verified on Etherscan; 200 addresses): executeBatch,
    the only function that makes calls, needs the relayer named in the signed batch as caller and an ECDSA signature
    recovering to the account itself; no ERC-1271. As real code the account''s funds lock (0.08 ETH, 1,880.12 USDC
    here). LOW -> INFORMATIONAL PQ-20, funds-locked, users. Refuter objected that the code is verified (MASW), to
    ''sender'' and to ''neither sign''; the author reworked the card; the same refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode and calls show executeBatch requires caller == named relayer and the recovered signer == the account (badsig, selfbad revert 0x8baa579f); no 1271; node backs balances and the batch"
  claims: "8de7cc02d12783206b46ffbe13426dc4a153e42004aa31e94e8eb4ed86f5dbfe"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 188 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "51caba9a2f50448a26942eb75a85496c90e59aab623552b6cc68924acb5b2791"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 199, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "bb0ba897dc27e3b4153e6b9191a0ffa3faf44677e74934fc0c67a0763c0686d8"
related: []
---

## What happens

This account runs the batch logic MASW through an EIP-7702 delegation, which keeps working. A batch runs only when the relayer named in it submits a signature recovering to the account. As real code its key's signatures would recover nothing and it could not send transactions, so its funds lock.

## Evidence

- [MASW's executeBatch](https://etherscan.io/address/0x50055dc4c85b0c1f6ec8fe34b16aa059ec297896#code) recovers the batch signature with ECDSA and accepts it only when the signer is the account itself (lines 169, 246-247).
- [It](https://etherscan.io/address/0x50055dc4c85b0c1f6ec8fe34b16aa059ec297896#code) reverts UnauthorizedRelayer unless the caller is the relayer named in the batch (line 148); MASW has no ERC-1271 check.
- The [account](https://etherscan.io/address/0x58469eda6d9e4863d5006c1ab78c813c3846d576) holds 0.08 ETH and 1,880.12 USDC, and [sent its own signed batch](https://etherscan.io/tx/0x0e723960198659b004efca648bd9d5d5401e2cd9b7e176731bebe948cc42ba76).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1008) whose code is the EIP-7702 indicator to MASW 0x50055dc4c85b0c1f6ec8fe34b16aa059ec297896 (verified on Etherscan, exact match; no owner, no proxy). executeBatch (MASW.sol lines 126-179) is the only function that makes calls; the rest are view or pure token-receiver callbacks, supportsInterface, DOMAIN_SEPARATOR and metaNonce, and receive (line 343) only accepts ETH. It requires 1 to 15 calls of equal lengths and an expiry within a day (lines 137-147), and msg.sender == relayer, else UnauthorizedRelayer (line 148). It hashes the calls, relayer, fee token, fee, expiry and metaNonce into an EIP-712 digest under a per-account domain named MASW, and _isValidSig (lines 242-248) requires ECDSA.tryRecover of it to equal address(this), else InvalidSignature (line 169). It then bumps metaNonce, runs the calls and pays the relayer's fee (lines 208-234). The account sends these batches itself as its own relayer: transaction 0x0e723960...ba76 moved USDC and logged BatchExecuted. As a delegation the account keeps signing under EIP-8151; as real code its key's signatures recover nothing and EIP-3607 stops its transactions, so no batch runs and the ETH and USDC stay.

### Checks

- Header facts: this address alone, at block 26,438,999; 200 addresses run this code.
- Ruled out: erc1271 or stored key: MASW has no isValidSignature; _isValidSig compares the recovered address with address(this) only (lines 246-247); storage holds only the reentrancy guard and metaNonce.
- Ruled out: direct path: no function runs calls without the signature; a call naming another relayer reverts UnauthorizedRelayer, and a stale signature reverts InvalidSignature for the account and for any named relayer.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA.tryRecover gives the precompile no fixed gas amount; the replay 0x7723ce00...6c47 of this account succeeds under EIP-8151 with the delegation in place, so no gas row.
- Ruled out: unused-implementation: a live EOA (nonce 1008) holding 0.08 ETH and 1,880.12 USDC, not the logic; the dossier counts 200 accounts with this code, of which 0x7f3d30510d4ac3c338328de4bae08d95c0f53493 is the richest; EIP-7702 accounts get no per-copy rows.
- Ruled out: consistency: no other filed card covers MASW.
- Ruled out: old card: filed LOW with impact liveness; an own-key notice is INFORMATIONAL and, with no exit but the own key, funds-locked.
- Copies (#3670): 199 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 200 -> 188, in use (#3670).
- 2026-12-23: family keyed by the delegate (#4933, #3670).
- 2026-12-24: copies 188 -> 199, every account on the delegate at the block (#4188).
