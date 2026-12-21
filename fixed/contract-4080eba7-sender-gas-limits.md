---
id: contract-4080eba7-sender-gas-limits
format: 2
title: EisaLifeBonusClaimVault claims sent with tight gas limits can run out of gas
status: candidate
severity: LOW
justification: A real two-claim batch had at most 2,832 gas spare, below the 3,300 EIP-8151 adds; the claimant sets
  the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d'
  code: decompiled
  code_url: code/0xe591129947d99a860a4866e8140128eca6a1a1102a9ff704dcc941f048d9995b.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x88f2d3031de86b8c09ea7209e32cc04eba5d88b8'
value:
  usd: 48385
  basis: held
activity:
  txs_90d: 755
impact: liveness
action: Tell claimants, and any app that sets their gas limit, to re-estimate claim gas limits after EIP-8151 activates.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d'
  has: 855afa158015611b9d57
  says: the signature recovery is a STATICCALL given all but 1/64 of the gas; a failed call reverts
  for:
  - action
  - evidence-3
  - what
- id: signer-map
  bytecode: '0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d'
  has: 6007602052604090205460ff16
  says: the recovered address must be marked true in the authorizedSigner map, slot 7
  for:
  - what
- id: caller
  bytecode: '0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d'
  has: 3373ffffffffffffffffffffffffffffffffffffffff1614610d5457
  says: a claim reverts unless the caller is the user named in it, so the claimant sets the gas limit
  for:
  - action
  - evidence-1
  - justification
- id: name
  bytecode: '0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d'
  has: 456973614c696665426f6e7573436c61696d5661756c74
  says: the code's EIP-712 domain name is EisaLifeBonusClaimVault
  for:
  - what
- id: tight-tx
  tx: '0x66f1ca7fbd7ec18f4ae141f93cad35df18e8cd694779b7197d087d8d788628e0'
  to: '0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d'
  ok: true
  says: a real two-claim batch to this vault, limit 152,390, used 146,758 gas and succeeded
  for:
  - evidence-1
  - justification
  - what
- id: sender-nonce
  nonce: '0x5eb39ed44170da2d58b47a0e4c1400cf0d5d34fc'
  is: 145
  says: the claimant who sent that batch has nonce 145
  for:
  - evidence-1
- id: other-tx
  tx: '0xfd19381b3f3f160f88a0131d4d970c84958843e5339686bb2c7ea0d047d364d8'
  to: '0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d'
  ok: true
  says: the replayed two-claim batch was sent to this vault and succeeded
  for:
  - evidence-2
- id: replay-today
  replay: '0xfd19381b3f3f160f88a0131d4d970c84958843e5339686bb2c7ea0d047d364d8'
  run: today
  ok: true
  says: the replay reproduces the real receipt, 149,451 gas
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0xfd19381b3f3f160f88a0131d4d970c84958843e5339686bb2c7ea0d047d364d8'
  run: eip8151
  ok: true
  says: under EIP-8151 the batch passes using 152,751 gas, 3,300 more
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: guard
  storage: '0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the reentrancy guard rests at 1, so its reset after a claim earns a refund
  for:
  - evidence-1
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d'
  is: '12558823385605852963'
  says: the vault holds 12.558823385605852963 ETH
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
- who: r-4080eba7, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification (and the reasoning of what-2/evidence-1): by the card''s own numbers the real batch
    survives (146,758 + 3,300 = 150,058 < 152,390). The card should say the real batch would run out: its 146,758
    gas used is after a 2,800-gas refund for resetting the reentrancy guard (slot 5 rests at 1), and that final
    write needs more than 2,300 gas left, so it had only about 660 gas to spare (eth_call of the same calldata from
    0x5eb3...34fc at block 26,438,999, its two claim IDs reset and the time b (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified ''EisaLifeBonusClaimVault'' (bytecode): each claim, sent by the user it names, recovers
    an authorized signer''s ECDSA signature with all but 1/64 of the gas; no fixed gas. Two-claim batch 0x66f1...
    had at most 2,832 gas spare after its 2,800 refund, below the 3,300 EIP-8151 adds (one cold, one warm recovery),
    so it would run out (a refuter''s state-override run: out of gas at 151,723, passes at 151,733); replay 0xfd19...
    shows the +3,300 and passes within its larger limit. LOW PQ-18, liveness, candidate (no replay of 0x66f1). Refuter
    objected that the justification read as surviving; the reader rewrote the margin with the refund counted and
    resubmitted ACCEPTED.'
related: []
---

## What happens

This claim vault pays a claim only when an ECDSA signature recovers to an authorized signer, given all but 1/64 of the remaining gas. A real two-claim batch had at most 2,832 gas spare (counting its 2,800 refund); EIP-8151 adds 3,300 here, so it would run out.

## Evidence

- [A real batch claim](https://etherscan.io/tx/0x66f1ca7fbd7ec18f4ae141f93cad35df18e8cd694779b7197d087d8d788628e0), sent by its claimant to this vault, succeeded with at most 2,832 gas to spare once its 2,800 refund is counted.
- [Another batch](https://etherscan.io/tx/0xfd19381b3f3f160f88a0131d4d970c84958843e5339686bb2c7ea0d047d364d8), replayed, used 149,451 gas today and 152,751 under EIP-8151, within its own limit.
- [Runtime code](https://etherscan.io/address/0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d#code) calls the ecrecover precompile with all but 1/64 of the remaining gas; no gas amount is fixed.

## Reviewer notes

### Mechanism

Unverified code (EIP-712 name EisaLifeBonusClaimVault), read from my own disassembly, the decompiler as a lead. The batch claim 0xf573dd41 takes a reentrancy guard (slot 5: 1, set to 2, reset to 1), requires the caller to be the user named in each claim, then recovers each signature with OpenZeppelin tryRecover (STATICCALL to address 1 with GAS) and requires no error and authorizedSigner[recovered] (slot 7). No ERC-1271 path. Tx 0x66f1ca7f (block 26,374,046) is a direct two-claim batch from its claimant 0x5eb39ed4 (no code), empty access list, limit 152,390, used 146,758. Gas used is after refunds and the guard reset alone refunds 2,800, so it had at most 2,832 spare before refunds. Replay 0xfd19381b (a two-claim batch from its claimant, limit 201,649) used 149,451 today and 152,751 under EIP-8151: 3,300 more, a cold then a warm recovery of the same signer. All 148 recoveries in the study's window returned 0x88f2d3031de86b8c09ea7209e32cc04eba5d88b8.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL to address 1 with all but 1/64 of the remaining gas, and the replayed batch passes under EIP-8151 within its own limit, so this is not a fixed-gas card.
- Ruled out: another signed step in 0x66f1ca7fbd7ec18f4ae141f93cad35df18e8cd694779b7197d087d8d788628e0: it calls this vault directly with the batch claim only; its two claims pay the claimant ETH and USDT, and no other contract checks a signature in it.
- Ruled out: a lasting stop: a limit estimated after activation includes the dearer recovery; only limits set before activation with less than the added cost to spare fail.
- Ruled out: the old card's statement that 0x66f1ca7fbd7ec18f4ae141f93cad35df18e8cd694779b7197d087d8d788628e0 was executed with more gas: no replay of it is in this dossier, so nothing here cites one.
- Ruled out: the signer's migration notice: the eip8151_signer_code run of 0xfd19381b fails, which belongs to the separate rotate-signer-before-migrating card 4080eba7-rotate-signer-before-migrating; not folded here.
- Ruled out: verified source: none on Etherscan or Sourcify.

### Questions

- No replay of 0x66f1ca7fbd7ec18f4ae141f93cad35df18e8cd694779b7197d087d8d788628e0 (block 26,374,046) is in this dossier: scan.families.2425f847fcde0fdfbc620fa29e0f383d.replays lists only 0xfd19381b3f3f160f88a0131d4d970c84958843e5339686bb2c7ea0d047d364d8, which passes under EIP-8151. If the study holds its today, eip8151 and eip8151_more_gas runs, please copy them in; until then that it fails rests on at most 2,832 spare before refunds against the 3,300 the other replay added, that more gas fixes it rests on the code forwarding all but 1/64 of the gas, and the action gives no figure.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
