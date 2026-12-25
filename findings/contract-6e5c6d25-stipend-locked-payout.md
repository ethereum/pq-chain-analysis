---
id: contract-6e5c6d25-stipend-locked-payout
format: 2
title: 'Second spot game pays commissions only by a transfer its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner pays commissions, by transfer; a coded participant can''t be paid, and nothing obliges the owner to.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6e5c6d257ea6ccdbbaf9706dcf500d814d7d0ade"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6e5c6d257ea6ccdbbaf9706dcf500d814d7d0ade#code
  proxy_of:
  copies: 12
  family: "0x8e638c4ef5995fc7aa6f7feae7b61dfbcd60e70aa6391df3235de60abbbfdd1e"
  upgradeable: "no"
  admin: "0xb3b10ac72780b248b3164df9e8936c4c9e842282"
value:
  usd: 552
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or keep a failed commission owed; until then the owner can withdraw and pay a participant by hand.'
evidence_level: bytecode
checks:
- id: fn-d37c5755
  bytecode: '0x6e5c6d257ea6ccdbbaf9706dcf500d814d7d0ade'
  has: '0x63d37c5755'
  says: 'the owner''s processing function 0xd37c5755'
  for: [what, evidence-1, justification]
- id: fn-withdraw
  selector: '0x6e5c6d257ea6ccdbbaf9706dcf500d814d7d0ade'
  fn: withdraw(address)
  says: 'the owner''s withdraw(address)'
  for: [evidence-2, action, notes]
- id: real
  tx: '0xb20bbfae6c5abd48766d528698cc1baba2ef6f9cc4babce512faa34f86ab2ec8'
  to: '0x6e5c6d257ea6ccdbbaf9706dcf500d814d7d0ade'
  ok: true
  says: 'the real payout, in block 5,330,342'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xb3b10ac72780b248b3164df9e8936c4c9e842282'
  data: '0x00000000'
  from: '0xb3b10ac72780b248b3164df9e8936c4c9e842282'
  at: 5330341
  override:
    '0xb3b10ac72780b248b3164df9e8936c4c9e842282':
      code: '0x3415600657005b73da975c529027b7e97364bcb8c140ef1f2e4243b431611fe0527fd37c575500000000000000000000000000000000000000000000000000000000610000527f0000005a000000000000000000000000da975c529027b7e97364bcb8c140ef1f610020527f2e4243b400000000000000000000000000000000000000000000000000000000610040527f0000000d000000000000000000000000753f65e3019092f7810de5cd402aa6e3610060527f546ce3e400000000000000000000000000000000000000000000000000000000610080527f00000045000000000000000000000000000000000000000000000000000000006100a0527f00000001000000000000000000000000000000000000000000000000000000006100c0527f00000003000000000000000000000000000000000000000000000000000000006100e052600060006100e460007f0000000000000000000000000000000000000000000000000000000000000000736e5c6d257ea6ccdbbaf9706dcf500d814d7d0ade5af161200052611fe05173da975c529027b7e97364bcb8c140ef1f2e4243b43103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000001c6bf526340000'
  says: 'the owner''s processing call pays a stored participant 0.008 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xb3b10ac72780b248b3164df9e8936c4c9e842282'
  data: '0x00000000'
  from: '0xb3b10ac72780b248b3164df9e8936c4c9e842282'
  at: 5330341
  override:
    '0xb3b10ac72780b248b3164df9e8936c4c9e842282':
      code: '0x3415600657005b73da975c529027b7e97364bcb8c140ef1f2e4243b431611fe0527fd37c575500000000000000000000000000000000000000000000000000000000610000527f0000005a000000000000000000000000da975c529027b7e97364bcb8c140ef1f610020527f2e4243b400000000000000000000000000000000000000000000000000000000610040527f0000000d000000000000000000000000753f65e3019092f7810de5cd402aa6e3610060527f546ce3e400000000000000000000000000000000000000000000000000000000610080527f00000045000000000000000000000000000000000000000000000000000000006100a0527f00000001000000000000000000000000000000000000000000000000000000006100c0527f00000003000000000000000000000000000000000000000000000000000000006100e052600060006100e460007f0000000000000000000000000000000000000000000000000000000000000000736e5c6d257ea6ccdbbaf9706dcf500d814d7d0ade5af161200052611fe05173da975c529027b7e97364bcb8c140ef1f2e4243b43103612020526040612000f3'
    '0xda975c529027b7e97364bcb8c140ef1f2e4243b4':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0x6e5c6d257ea6ccdbbaf9706dcf500d814d7d0ade'
  slot: '0x0'
  is: '0x000000000000000000000000b3b10ac72780b248b3164df9e8936c4c9e842282'
  says: 'the owner is 0xb3b10ac7'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x6e5c6d257ea6ccdbbaf9706dcf500d814d7d0ade']
  is: 368000000000000000
  says: 'the contract holds 0.368 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner-only 0xd37c5755 pays stored participants by transfer; push pays 0.008 ETH and coded participant reverts; owner can withdraw; 0.368 ETH held."
  claims: "96f79fb16dc50a3521fce6f43730b1111b2c06d2f0461d2774df1d01eea4367e"
- who: "skylenet:T-01a29927-80e9-73f3-b219-9289c9a0691b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block and the header facts match the node: 0xd37c5755 is the owner's processing function that pays a stored participant by transfer; the owner's run pays 0.008 ETH, the same with code at the participant fails; withdraw(address) is present; the owner slot reads 0xb3b10ac7; balance 0.368 ETH. The only change is the header copies 1 -> 6 with family 0x8e638c4e and the matching Reviewer-notes line and History entry."
  claims: "502006510df50568db0f535a050e129194ba27f89efee4d1f17306db60f26e4e"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "65436198e4478cbae37bc8c67d1565fa9c52abc77488505c11598435d68cee72"
related: []
---

## What happens

Participants buy spots in this contract, and its owner then processes each purchase and pays commissions to earlier participants with transfer. If such a participant's account has code that can't take the 2,300-gas stipend, the payment reverts and the ETH stays. Participants can't claim.

## Evidence

- [The processing function](https://etherscan.io/address/0x6e5c6d257ea6ccdbbaf9706dcf500d814d7d0ade#code) is for the owner alone and pays a stored participant with transfer; a refusal reverts the whole call.
- [The contract](https://etherscan.io/address/0x6e5c6d257ea6ccdbbaf9706dcf500d814d7d0ade#code) holds 0.368 ETH. Its owner, 0xb3b10ac7, can also withdraw to any address, but nothing obliges it to pay.

## Reviewer notes

### Mechanism

The fallback takes a participant's ETH. 0xd37c5755 is owner-only: it records the purchase, takes a commission off the counted balance and pays it to the participant stored for the spot it is given, with a CALL that carries the 2,300-gas stipend. A failure reverts. No function lets a participant take ETH. Contract 0x1f772db7 has the same processing function and a card of its own.

The owner's path: withdraw(address), only the owner 0xb3b10ac7. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.368 ETH. The last payout was in block 5,330,342 (March 2018). Dormant: only the owner's call pays.

### Checks

- Header facts: this address alone, at block 26,660,000; 6 addresses run this code.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call on the state before a real payout (block 5,330,342), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the participant can make: none in the code.

- Copies (#4478): 6 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 1, was the card's own address.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: copies 1 -> 6, the in-use accounts, with their list (#4478, skylenet:T-01a29927-80e9-73f3-b219-9289c9a0691b).
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
