---
id: contract-1f772db7-stipend-locked-payout
format: 2
title: 'Spot game pays commissions only by a transfer its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner pays commissions, by transfer; a coded participant can''t be paid, and nothing obliges the owner to.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1f772db718238d8413bad9b309950a9c5286fd71"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1f772db718238d8413bad9b309950a9c5286fd71#code
  proxy_of:
  copies: 3
  family: "0x12d08bd609d0cef725357d5afef6d143da01e883aa4b45ae106340530e2e726a"
  upgradeable:
  admin: "0x2c4c97388c10667d904a012539ca5759dd2b6ef2"
value:
  usd: 1641
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or keep a failed commission owed; until then the owner can withdraw and pay a participant by hand.'
evidence_level: bytecode
checks:
- id: fn-buyspot
  selector: '0x1f772db718238d8413bad9b309950a9c5286fd71'
  fn: buySpot()
  says: 'the code has buySpot()'
  for: [what]
- id: fn-d37c5755
  bytecode: '0x1f772db718238d8413bad9b309950a9c5286fd71'
  has: '0x63d37c5755'
  says: 'the code has the processing function 0xd37c5755'
  for: [what, evidence-1, justification]
- id: fn-withdraw
  selector: '0x1f772db718238d8413bad9b309950a9c5286fd71'
  fn: withdraw(address)
  says: 'the code has withdraw(address)'
  for: [evidence-2, notes]
- id: real
  tx: '0x5359feca77330c0b3d25479cbef3177d19464e1e5bbfb2538f647e8dc4d31c37'
  to: '0x1f772db718238d8413bad9b309950a9c5286fd71'
  ok: true
  says: 'the real payout, in block 7,837,591'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x2c4c97388c10667d904a012539ca5759dd2b6ef2'
  data: '0x00000000'
  from: '0x2c4c97388c10667d904a012539ca5759dd2b6ef2'
  at: 7837590
  override:
    '0x2c4c97388c10667d904a012539ca5759dd2b6ef2':
      code: '0x73d2a222d29844d83e212f5f2a15ac2ccec583343031611fe0527fd37c575500000000000000000000000000000000000000000000000000000000610000527f00000000000000000000000000000000699d53cd35d253faee82985019f54bc2610020527f59860eae00000000000000000000000000000000000000000000000000000000610040527f7735940100000000000000000000000000000000000000000000000000000000610060527f0000000000000000000000000000000000000000000000000000000000000000610080527f0000077e000000000000000000000000000000000000000000000000000000006100a0527f00000003000000000000000000000000000000000000000000000000000000006100c0527f00000003000000000000000000000000000000000000000000000000000000006100e052600060006100e460007f0000000000000000000000000000000000000000000000000000000000000000731f772db718238d8413bad9b309950a9c5286fd715af161200052611fe05173d2a222d29844d83e212f5f2a15ac2ccec58334303103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000001c6bf526340000'
  says: 'the owner''s processing call pays a stored participant 0.008 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x2c4c97388c10667d904a012539ca5759dd2b6ef2'
  data: '0x00000000'
  from: '0x2c4c97388c10667d904a012539ca5759dd2b6ef2'
  at: 7837590
  override:
    '0x2c4c97388c10667d904a012539ca5759dd2b6ef2':
      code: '0x73d2a222d29844d83e212f5f2a15ac2ccec583343031611fe0527fd37c575500000000000000000000000000000000000000000000000000000000610000527f00000000000000000000000000000000699d53cd35d253faee82985019f54bc2610020527f59860eae00000000000000000000000000000000000000000000000000000000610040527f7735940100000000000000000000000000000000000000000000000000000000610060527f0000000000000000000000000000000000000000000000000000000000000000610080527f0000077e000000000000000000000000000000000000000000000000000000006100a0527f00000003000000000000000000000000000000000000000000000000000000006100c0527f00000003000000000000000000000000000000000000000000000000000000006100e052600060006100e460007f0000000000000000000000000000000000000000000000000000000000000000731f772db718238d8413bad9b309950a9c5286fd715af161200052611fe05173d2a222d29844d83e212f5f2a15ac2ccec58334303103612020526040612000f3'
    '0xd2a222d29844d83e212f5f2a15ac2ccec5833430':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  call: '0x1f772db718238d8413bad9b309950a9c5286fd71'
  fn: owner()(address)
  is: '0x2c4c97388c10667d904a012539ca5759dd2b6ef2'
  says: 'the owner is 0x2c4c9738'
  for: [evidence-2, notes]
- id: total
  call: '0x1f772db718238d8413bad9b309950a9c5286fd71'
  fn: totalBalance()(uint256)
  is: 1094320000000000000
  says: 'totalBalance equals the balance'
  for: [evidence-2, whose, notes]
- id: owner-nonce
  nonce: '0x2c4c97388c10667d904a012539ca5759dd2b6ef2'
  is: 219263
  says: 'the owner has sent 219,263 transactions'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x1f772db718238d8413bad9b309950a9c5286fd71']
  is: 1094320000000000000
  says: 'the contract holds 1.0943 ETH'
  for: [evidence-2, whose, notes]
- id: push-other
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73d2a222d29844d83e212f5f2a15ac2ccec583343031611fe0527fd37c575500000000000000000000000000000000000000000000000000000000610000527f00000000000000000000000000000000699d53cd35d253faee82985019f54bc2610020527f59860eae00000000000000000000000000000000000000000000000000000000610040527f7735940100000000000000000000000000000000000000000000000000000000610060527f0000000000000000000000000000000000000000000000000000000000000000610080527f0000077e000000000000000000000000000000000000000000000000000000006100a0527f00000003000000000000000000000000000000000000000000000000000000006100c0527f00000003000000000000000000000000000000000000000000000000000000006100e052600060006100e460007f0000000000000000000000000000000000000000000000000000000000000000731f772db718238d8413bad9b309950a9c5286fd715af161200052611fe05173d2a222d29844d83e212f5f2a15ac2ccec58334303103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same processing call from another account fails and pays nothing: only the owner can send it'
  for: [what, evidence-1, justification]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0xd37c5755 pays a stored participant by transfer; the owner's run pays, the same with code fails, and from another account it fails: owner-only; owner withdraw is not an obligation"
  claims: "91079b6a401481b6a7f047416be3b8cfdcdb313ff7acf3dc7664542b0fdac16d"
- who: "skylenet:T-01a29927-80e9-73f3-b219-9289c9a0691b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block and the header facts match the node: 0xd37c5755 is owner-only and pays a stored participant by transfer; the owner's run pays 0.008 ETH, the same with code at the participant fails, and from another account it fails; owner withdraw is not an obligation; balance and totalBalance are 1.0943 ETH. The only change is the header copies 1 -> 2 with family 0x12d08bd6 and the matching Reviewer-notes line and History entry."
  claims: "366868416392173c379f897167b01e8cf9e9327df263c6b78d1e02be45a4e752"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "355c73b1700d5c54bbd9523f6c45b435d9fe96ce5b73a961cab24ca5e5bb1340"
related: []
---

## What happens

Participants buy spots in this contract, and its owner then processes each purchase and pays commissions to earlier participants with transfer. If such a participant's account has code that can't take the 2,300-gas stipend, the payment reverts and the ETH stays. Participants can't claim.

## Evidence

- [The processing function](https://etherscan.io/address/0x1f772db718238d8413bad9b309950a9c5286fd71#code) is for the owner alone and pays a stored participant with transfer; a refusal reverts the whole call.
- [The contract](https://etherscan.io/address/0x1f772db718238d8413bad9b309950a9c5286fd71#code) holds 1.0943 ETH. Its owner, 0x2c4c9738, can also withdraw all of it to any address, but nothing obliges it to pay.

## Reviewer notes

### Mechanism

buySpot() (also the fallback) takes a participant's ETH. 0xd37c5755 is owner-only: it records the purchase, takes a commission off totalBalance and pays it to the participant stored for the spot it is given, with a CALL that carries the 2,300-gas stipend. A failure reverts. No function lets a participant take ETH.

The owner's path: withdraw(address), only the owner 0x2c4c9738, sends totalBalance to any address. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance and totalBalance 1.0943 ETH. The last payout was in block 7,837,591 (May 2019); five payments came in after it, the last in block 11,915,806. The owner's nonce is 219,263 at the block and at block 20,000,000: quiet, presumed live.

### Checks

- Header facts: this address alone, at block 26,660,000; 2 addresses run this code.
- Source: none verified. Read from the runtime code.
- Executed as a read-only call on the state before a real payout, with a stand-in for its sender: the push pays the account while it has no code, and the call fails once it has code that writes storage (over 2,300 gas).
- Not established: which part of the balance is owed as commissions. The code keeps no per-user debt.

- Copies (#4478): 2 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 1, was the card's own address.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4422 (second reader): confirmed; a run from another account shows only the owner can send the paying call.
- 2026-12-22: copies 1 -> 2, the in-use accounts, with their list (#4478, skylenet:T-01a29927-80e9-73f3-b219-9289c9a0691b).
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
