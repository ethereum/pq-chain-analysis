---
id: gamblxjackpot-d2e3df81-stipend-locked-payout
format: 2
title: 'GamblxJackpot pays its winner only by a transfer its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner''s call pays the winner, by transfer; a coded winner makes it revert and the jackpot stays inside.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd2e3df81ecd72a935897831cb6f4a819c90c5e66"
  name: "GamblxJackpot"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd2e3df81ecd72a935897831cb6f4a819c90c5e66#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 965
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: source
checks:
- id: record
  source: '0xd2e3df81ecd72a935897831cb6f4a819c90c5e66'
  file: GamblxJackpot.sol
  line: 280
  has: 'bets[game][newtotalstr].addr = address(msg.sender);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xd2e3df81ecd72a935897831cb6f4a819c90c5e66'
  file: GamblxJackpot.sol
  line: 341
  has: 'payable(ticketwinner).transfer(toPlayer); //send prize to winner'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x60ee0b1139a9b2478df80dddf80b3fe14732cff06122ea984c639fed07ea0ad8'
  to: '0xd2e3df81ecd72a935897831cb6f4a819c90c5e66'
  ok: true
  says: 'the real payout, in block 17,830,235'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x54557f6873e31d4fb45562c93753936eb298c1cb'
  data: '0x00000000'
  from: '0x54557f6873e31d4fb45562c93753936eb298c1cb'
  at: 17830234
  override:
    '0x54557f6873e31d4fb45562c93753936eb298c1cb':
      code: '0x3415600657005b7371b0e047a904b6b0263d76a10fd2c7698d5eafe731611fe0527fbe9a655500000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073d2e3df81ecd72a935897831cb6f4a819c90c5e665af161200052611fe0517371b0e047a904b6b0263d76a10fd2c7698d5eafe73103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000f7447335585775b'
  says: 'the owner''s start pays the winner 1.1136 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x54557f6873e31d4fb45562c93753936eb298c1cb'
  data: '0x00000000'
  from: '0x54557f6873e31d4fb45562c93753936eb298c1cb'
  at: 17830234
  override:
    '0x54557f6873e31d4fb45562c93753936eb298c1cb':
      code: '0x3415600657005b7371b0e047a904b6b0263d76a10fd2c7698d5eafe731611fe0527fbe9a655500000000000000000000000000000000000000000000000000000000610000526000600061000460007f000000000000000000000000000000000000000000000000000000000000000073d2e3df81ecd72a935897831cb6f4a819c90c5e665af161200052611fe0517371b0e047a904b6b0263d76a10fd2c7698d5eafe73103612020526040612000f3'
    '0x71b0e047a904b6b0263d76a10fd2c7698d5eafe7':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: game
  call: '0xd2e3df81ecd72a935897831cb6f4a819c90c5e66'
  fn: game()(uint256)
  is: 92
  says: 'game 92 is running'
  for: [notes]
- id: open
  call: '0xd2e3df81ecd72a935897831cb6f4a819c90c5e66'
  fn: gamestatus()(uint256)
  is: 0
  says: 'the game takes entries'
  for: [evidence-2, notes]
- id: tickets
  call: '0xd2e3df81ecd72a935897831cb6f4a819c90c5e66'
  fn: totalBets(uint256)(uint256)
  args: [92]
  is: 0
  says: 'it has no entries yet'
  for: [evidence-2, whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xd2e3df81ecd72a935897831cb6f4a819c90c5e66']
  is: 643402690450355730
  says: 'the contract holds 0.6434 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: start is owner-only and pays the drawn winner by transfer; push pays 1.1136 ETH and coded winner reverts; game 92 open with no tickets, 0.6434 ETH held."
  claims: "a70869d56afd93cbf71a13d9c542db6a3ca9a43be90a089e74936f613aa82347"
related: []
---

## What happens

GamblxJackpot sells tickets, and its owner's start call draws the winner and sends it the jackpot with transfer. If the winner's account has code that can't take the 2,300-gas stipend, the draw reverts, and the winner can't claim the jackpot itself.

## Evidence

- [start](https://etherscan.io/address/0xd2e3df81ecd72a935897831cb6f4a819c90c5e66#code) is for the owner alone; it draws a ticket and pays the winner's stored address with transfer, so a refusal reverts the draw.
- [The contract](https://etherscan.io/address/0xd2e3df81ecd72a935897831cb6f4a819c90c5e66#code) holds 0.6434 ETH. The open game has no tickets yet at the block, and any account can enter it.

## Reviewer notes

### Mechanism

enterJackpot stores msg.sender for each entry (line 280). start(), only for the owner, calls pickTheWinner, which draws a ticket from the block and pays the fee and then the winner with transfer (line 341; a lone player is paid on its own line). A refusal reverts the draw. The owner can draw again in another block and may hit another ticket, but a coded lone player blocks the game for good.

At the block: game 92, open (gamestatus 0), balance 0.6434 ETH, which no function pays out except as a jackpot. Dormant until someone buys a ticket, which is open to anyone, and the owner draws. The last draw was in block 17,830,235, by 0x54557f68.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 17,830,235), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the winner can make: none.
- Ruled out: an owner rescue: no function withdraws the ETH.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
