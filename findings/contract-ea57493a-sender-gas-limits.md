---
id: contract-ea57493a-sender-gas-limits
format: 2
title: OIK airdrop claims fail when the sender's gas limit leaves no margin
status: candidate
severity: LOW
justification: A real claim transaction already fails at its sender's gas limit under the change; the senders can
  fix it by resending.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  code: decompiled
  code_url: code/0xe03416e7b5fdd40b17560084d4fb944981b9f43795e3593d17085bc6431b6f0c.sol
  copies: 1
  admin: '0x2bde30a81c7706325fac20a1028fb9c4f5648eb6'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Re-estimate the claim transaction's gas limit under the change and resend it.
evidence_level: executed
checks:
- id: tx-claim
  tx: '0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd'
  to: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  ok: true
  says: the claim transaction called this contract and succeeded as sent
  for:
  - evidence-1
  - whose
- id: replay-today
  replay: '0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd'
  run: today
  ok: true
  says: the replay of the transaction as sent reproduced today's receipt
  for:
  - evidence-3
  - justification
  - what
- id: replay-eip8151
  replay: '0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd'
  run: eip8151
  ok: false
  says: under the change, replayed with the same sender gas limit, the transaction runs out of gas
  for:
  - action
  - evidence-3
  - justification
  - what
- id: replay-signer-code
  replay: '0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signing key the same replay reverts early, a different failure from running out of
    gas
  for:
  - notes
- id: signer-set
  call: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  data: '0x736c0d5b00000000000000000000000007d1ef355eb2c394743c2e57c8f11f252f5341e0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the contract's signer read returns true for the address the real claim's signature recovers
  for:
  - what
- id: signer-absent
  call: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  data: '0x736c0d5b0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same read returns false for an unrelated address, so the signer set is selective
  for:
  - what
- id: round-wallet
  call: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  data: '0x733f28a80000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000036fb921386c0e7c503757e337374dc9654d35457'
  says: the round read returns the wallet the real claim's OIK transfer came from, for round 0
  for:
  - evidence-1
- id: logs-claim
  logs: '0x6e7f11641c1ec71591828e531334192d622703f7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26433489
  to: 26433489
  has: 7f0e10af47c1c7000000
  says: the block holds the claim's OIK transfer of 600,000 OIK to the transaction's caller
  for:
  - evidence-1
  - what
  - whose
- id: logs-event
  logs: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  topic: '0x1a19252f37869e6d1042bf5be00270c5e2bab7f81707282000d8932dfffe23e6'
  from: 26433489
  to: 26433489
  count: 1
  says: in the claim's block this contract emitted its claim event once
  for:
  - notes
- id: pool-balance
  call: '0x6e7f11641c1ec71591828e531334192d622703f7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x36fb921386c0e7c503757e337374dc9654d35457'
  is: '63615000000000000000000000'
  says: the round-0 wallet held 63,615,000 OIK at the pinned block
  for:
  - notes
- id: symbol-oik
  call: '0x6e7f11641c1ec71591828e531334192d622703f7'
  fn: symbol()(string)
  is: OIK
  says: the token the claims pay is OIK
  for:
  - what
- id: code-signer
  code: '0x07d1ef355eb2c394743c2e57c8f11f252f5341e0'
  is: empty
  says: the signing key holds no code at the pinned block
  for:
  - notes
- id: nonce-signer
  nonce: '0x07d1ef355eb2c394743c2e57c8f11f252f5341e0'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - notes
- id: gasfwd-addr
  bytecode: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  has: '600187878787'
  says: the code pushes the signature precompile address 0x01 and pulls four 32-byte values, the signed hash and
    v, r and s, as that call's input
  for:
  - evidence-2
  - what
- id: gasfwd-gas
  bytecode: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  has: 602081039080840390855afa
  says: that call is a staticcall whose gas operand is the GAS opcode, the transaction's remaining gas, not a fixed
    amount
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ea57493a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: OIK airdrop claim (unverified, 63,615,000 OIK held by the round-0 wallet 0x36fb9213 which approves
    this contract): a claimant calls the contract with a signature from the allowed signing key; the claim''s ecrecover-shaped
    STATICCALL hands the precompile all remaining gas (no constant, disassembled). The row''s claim holds: real
    claim 0xfb3673ed (block 26,334,89) succeeded using 127,482 of its sender''s 128,571 gas (1,089 spare), and the
    published replay runs out of gas under EIP-8151 at that same limit (also with a 7702 delegation at the signer).
    PQ-18, LOW: whoever sends the claim fixes it by re-estimating; the card stays a candidate because no eip8151_more_gas
    run is published, so ''a higher limit succeeds'' rests on the all-remaining-gas operand. The signer-key failure
    mode (real code at the allowed key) is a separate signer notice on this address, named in ruled_out. whose=users:
    the claim pays its caller. Refuter agreed with no objections; reader re-read the receipt (127,482/128,571) and
    the replay record.'
- who: "reader-80"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the real claim transaction called this address, succeeded as sent using 127,482 of its sender's 128,571 gas (receipt re-read), and moved 600,000 OIK from the round-0 wallet to the claimant (Transfer log with the exact amount, 63,615,000 OIK left at the wallet, symbol OIK at 18 decimals re-read); the code's recovery is a staticcall to 0x01 whose gas operand is GAS (bytecode patterns re-read: 600187878787 input push, 602081039080840390855afa call), and the signer set is selective (read returns true for the recovered signer, false for an unrelated address); the study's replay of the same transaction under EIP-8151 consumes the whole limit and runs out of gas, and also fails with a 7702 delegation at the signer, while with real code at the signing key it reverts early - a distinct failure the card correctly separates into a different issue. LOW and liveness fit: the sender fixes it by re-estimating and resending; nothing is locked. whose=users is right: the claim pays the caller from the airdrop pool. The one open question (no published more-gas run, so 'a higher limit succeeds' rests on the all-remaining-gas operand and on the fact that a capped call would have reverted at the check long before the limit) is stated in the card and keeps it a candidate. The replay checks are marked not re-run here because the published table has no run for this transaction; the dossier record lists the runs and the refuter read them. Code is decompiled (unverified), which the header states; the disassembly checks make the gas claim re-runnable, and no other card covers this address."
  claims: "b58b0d7837c815c0e62ac1f8cc4eca0d3665f0418d0de4ae78fc9ffca7872c28"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all node checks re-read as stated; the out-of-gas claim follows from the receipt's 1,089 spare gas against the recovery's cold 3,100 price, and the skips are runs the published record lacks"
  claims: "b58b0d7837c815c0e62ac1f8cc4eca0d3665f0418d0de4ae78fc9ffca7872c28"
related: []
---

## What happens

The contract pays OIK airdrop claims to callers with a signature from its signer list. The claim call recovers the signature and hands the precompile the remaining gas. Under the change the recovery costs more: a claim at its sender's gas limit runs out of gas; a higher limit succeeds.

## Evidence

- [The claim transaction](https://etherscan.io/tx/fb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd) paid its caller 600,000 OIK from the round's wallet and succeeded as sent.
- [The contract's code](https://etherscan.io/address/ea57493a08100a749dc97bb49aedf01265a02e14#code) recovers signatures through a call that hands the precompile the transaction's remaining gas.
- Replayed under the change with the sender's gas limit, the same [transaction](https://etherscan.io/tx/fb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd) runs out of gas.

## Reviewer notes

### Mechanism

The claim function (selector 0xaa184adf) takes a round index, an amount and a 65-byte signature. The code pushes the signature precompile address 0x01, pulls four 32-byte values (the signed hash, v, r and s) as its input, and recovers through a staticcall whose gas operand is the GAS opcode: the transaction's remaining gas, not a fixed amount. The recovered address must be in the signer set the contract keeps: its public read returns true for 0x07d1ef355eb2c394743c2e57c8f11f252f5341e0, the signer the real claim recovers, and false for an unrelated address. The call then pays OIK from the round's wallet to the caller: the real transaction (block 26,433,489) moved 600,000 OIK from 0x36fb921386c0e7c503757e337374dc9654d35457, the round read's round-0 wallet, to its sender. The sender gave the transaction 128,571 gas and it used 127,482 as sent; replayed under the change with the same limit it consumed the whole 128,571 and ran out of gas, the cold recovery costing 3,100 more. The signing key holds no code (it has never sent a transaction), so the recovery still returns it under the change; with real code at that key the same replay reverts early instead (43,865 gas), a different issue on this contract. The published record has no more-gas run, so 'a higher limit is enough' rests on the code: the recovery's call takes the remaining gas, and a capped call would have failed at the check, a quick revert, before reaching the limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the recovery's staticcall takes the GAS opcode as its gas operand, and under the change the replay reached the transaction's limit instead of failing at the check.
- Ruled out: Not the signing key's code: it holds no code and has never sent a transaction, so the recovery still returns it; with real code there the replay fails differently, a revert instead of out of gas.
- Ruled out: Not another contract's check: the transaction's only destination is this contract, and its receipt holds the claim's OIK transfer and this contract's claim event.
- Ruled out: The transaction is a single claim with no other signed steps: the same calldata and gas limit reproduce the receipt as sent today, so the replay's failure is this contract's own.

### Questions

- No more-gas run of this transaction is in the published replay record: confirm a resend with a higher gas limit succeeds, as the code reading says it should because the recovery's call takes the transaction's remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
