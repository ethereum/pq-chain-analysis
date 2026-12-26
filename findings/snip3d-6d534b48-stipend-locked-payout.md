---
id: snip3d-6d534b48-stipend-locked-payout
format: 2
title: 'One killed soldier''s code blocks the refund line of Snip3D'
status: confirmed
severity: INFORMATIONAL
justification: 'Refunds leave one by one by transfer; a coded player at the head can''t be paid and blocks everyone behind it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6d534b48835701312ebc904d4b37e54d4f7d039f"
  name: "Snip3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6d534b48835701312ebc904d4b37e54d4f7d039f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0b0efad4ae088a88ffdc50bce5fb63c6936b9220"
value:
  usd: 19440
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Before a player in line takes code that refuses 2,300 gas, get its refund paid; the line has no way to skip a player.'
evidence_level: source
checks:
- id: record
  source: '0x6d534b48835701312ebc904d4b37e54d4f7d039f'
  file: Snip3D.sol
  line: 292
  has: 'RefundWaitingLine[NextAtLineEnd] = killed;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x6d534b48835701312ebc904d4b37e54d4f7d039f'
  file: Snip3D.sol
  line: 352
  has: 'RefundWaitingLine[NextInLine].transfer(0.1 ether);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b73c87c3c98158517d8e0f6107954aa1c8d81f8916431611fe0527f61df829800000000000000000000000000000000000000000000000000000000610000527f0000002000000000000000000000000000000000000000000000000000000000610020527f0000000178000000000000000000000000000000000000000000000000000000610040527f0000000000000000000000000000000000000000000000000000000000000000610060526000600061006460007f00000000000000000000000000000000000000000000000000470de4df820000736d534b48835701312ebc904d4b37e54d4f7d039f5af1612000527fd988a0f900000000000000000000000000000000000000000000000000000000610000526000600061000460007f0000000000000000000000000000000000000000000000000000000000000000736d534b48835701312ebc904d4b37e54d4f7d039f5af161200052611fe05173c87c3c98158517d8e0f6107954aa1c8d81f891643103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016345785d8a0000'
  says: 'after a 0.02 ETH top-up, a third party''s Payoutnextrefund pays the head of the line 0.1 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b73c87c3c98158517d8e0f6107954aa1c8d81f8916431611fe0527f61df829800000000000000000000000000000000000000000000000000000000610000527f0000002000000000000000000000000000000000000000000000000000000000610020527f0000000178000000000000000000000000000000000000000000000000000000610040527f0000000000000000000000000000000000000000000000000000000000000000610060526000600061006460007f00000000000000000000000000000000000000000000000000470de4df820000736d534b48835701312ebc904d4b37e54d4f7d039f5af1612000527fd988a0f900000000000000000000000000000000000000000000000000000000610000526000600061000460007f0000000000000000000000000000000000000000000000000000000000000000736d534b48835701312ebc904d4b37e54d4f7d039f5af161200052611fe05173c87c3c98158517d8e0f6107954aa1c8d81f891643103612020526040612000f3'
    '0xc87c3c98158517d8e0f6107954aa1c8d81f89164':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: next
  call: '0x6d534b48835701312ebc904d4b37e54d4f7d039f'
  fn: NextInLine()(uint256)
  is: 165
  says: 'entry 165 is next in line'
  for: [evidence-2, notes]
- id: end
  call: '0x6d534b48835701312ebc904d4b37e54d4f7d039f'
  fn: NextAtLineEnd()(uint256)
  is: 2826
  says: 'the line ends at entry 2826, so 2,661 refunds wait'
  for: [what, evidence-2, whose, notes]
- id: head
  call: '0x6d534b48835701312ebc904d4b37e54d4f7d039f'
  fn: RefundWaitingLine(uint256)(address)
  args: [165]
  is: '0xc87c3c98158517d8e0f6107954aa1c8d81f89164'
  says: 'the head is 0xc87c3c98'
  for: [evidence-2, notes]
- id: pot
  call: '0x6d534b48835701312ebc904d4b37e54d4f7d039f'
  fn: Refundpot()(uint256)
  is: 89409603458050510
  says: 'the refund pot'
  for: [notes]
- id: head-code
  code: '0xc87c3c98158517d8e0f6107954aa1c8d81f89164'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x6d534b48835701312ebc904d4b37e54d4f7d039f']
  is: 12965456673561055140
  says: 'the contract holds 12.9655 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Payoutnextrefund pays the head by transfer (352) once the pot passes 0.1 ETH, which anyone can top up; push runs back it; 2,661 wait"
  claims: "e85286acf5107dcec4cfbd604cef61f9447e193323e7285a026d7c474bae9eb5"
related: []
---

## What happens

Snip3D puts each player who is shot in a refund line, and anyone can pay 0.1 ETH to the player at its head, with transfer. If that player's account has code that can't take the 2,300-gas stipend, the call reverts and the line stops: nobody behind it can be refunded.

## Evidence

- [Payoutnextrefund](https://etherscan.io/address/0x6d534b48835701312ebc904d4b37e54d4f7d039f#code) is open to anyone; it pays the head of the line with transfer and moves on only if that succeeds.
- [The contract](https://etherscan.io/address/0x6d534b48835701312ebc904d4b37e54d4f7d039f#code) holds 12.9655 ETH. 2,661 refunds are waiting, and 0xc87c3c98 is next.

## Reviewer notes

### Mechanism

shootSemiRandom and shootTarget append the player they remove to RefundWaitingLine (line 292). Payoutnextrefund pays RefundWaitingLine[NextInLine] 0.1 ETH (line 352) and then raises NextInLine; a refusal reverts the call, and no function skips an entry. The payee can still send the payout itself as long as its account's code takes a 2,300-gas transfer once warm; code that refuses it even warm, such as a receive that writes storage, fails whoever sends it (the lead on #4338, 2026-12-22 04:48: this does not take the contract out). The players' dividends are separate: each withdraws its own. The contract was read for #4209 or the 1 to 10 ETH tier and left out because anyone can send the payout; the ruling of 2026-12-22 04:48 on #4338 puts it back in.

At the block: NextInLine 165, NextAtLineEnd 2826, refund pot 0.0894 ETH, just under the 0.1 ETH a refund needs, balance 12.9655 ETH; most of the rest is players' dividends. Anyone can top the pot up: the simulated call first pays 0.02 ETH to changevanity. The head is 0xc87c3c98 (no code).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: an owner rescue: no function moves the line or pays it another way.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4460: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
