---
id: worldbyeth-fc1b3b5f-old-holder-payment-blocks-buyer
format: 2
title: "Nobody can buy a country once its owner's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "The buyer's call pays the old owner by a 2,300-gas transfer; if that fails, the country can't change hands."
category: migration-notice
pattern: PQ-42
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c"
  name: "WorldByEth"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 279
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Credit the owner for it to collect, in a new version; until then owners keep plain accounts."
evidence_level: source
checks:
- id: "pay"
  source: "0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c"
  file: "WorldByEth.sol"
  line: 98
  has: "ctry_[rID_][id].owner.transfer((msg.value).mul(86).div(100));"
  says: "the country's owner is paid by a transfer, which passes 2,300 gas and reverts when it fails"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "round"
  source: "0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c"
  file: "WorldByEth.sol"
  line: 124
  has: "lastplayer.transfer(win);"
  says: "a purchase after a round has run out pays the last buyer the same way"
  for:
  - notes
- id: "rid"
  call: "0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c"
  fn: "rID_()(uint256)"
  is: 2
  says: "round 2 is open at the block"
  for:
  - what
  - evidence-3
  - notes
- id: "players"
  call: "0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c"
  fn: "getvalid()(uint256[])"
  is: [12]
  says: "round 2 has one country played, 12"
  for:
  - what
  - notes
- id: "country"
  call: "0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c"
  fn: "ctry_(uint256,uint256)(uint256,uint256,bytes32,bytes32,address)"
  args: [2, 12]
  is: [12, 28000000000000000, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000", "0xf0333b94f895eb5aab3822da376f9cbcfce8a19c"]
  says: "country 12 is owned by 0xf0333b94 at 0.028 ETH in round 2"
  for:
  - what
  - evidence-3
  - notes
- id: "pot"
  call: "0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c"
  fn: "pot_(uint256)(uint256)"
  args: [2]
  is: 183742800000000000
  says: "round 2's pot is 0.18 ETH, all the contract holds"
  for:
  - evidence-3
  - notes
- id: "take"
  tx: "0xe5e240af9144e6d8134abefabab3aa2f23ebf475b76e12e9a11ee9b776b7dbc4"
  to: "0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c"
  ok: true
  says: "a real purchase took a country from its owner"
  for:
  - evidence-2
- id: "active"
  call: "0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c"
  fn: "active()(bool)"
  is: true
  says: "the game is open"
  for:
  - what
  - notes
- id: "auto"
  call: "0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c"
  fn: "autobegin()(bool)"
  is: true
  says: "a purchase after the end opens the next round"
  for:
  - what
  - notes
- id: "timeleft"
  call: "0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c"
  fn: "timeleft()(uint256)"
  is: 1540933663
  says: "the stored timer ran out on 2018-10-30"
  for:
  - notes
- id: "last-buyer"
  call: "0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c"
  fn: "lastplayer()(address)"
  is: "0xf0333b94f895eb5aab3822da376f9cbcfce8a19c"
  says: "the last buyer of the stored round"
  for:
  - evidence-3
  - notes
- id: "holder-code"
  code: "0xf0333b94f895eb5aab3822da376f9cbcfce8a19c"
  is: "empty"
  says: "the last buyer has no code at the block"
  for:
  - notes
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c"]
  is: 183742800000000000
  says: "the contract holds 0.18 ETH"
  for:
  - evidence-3
  - whose
  - notes
- id: "buy-plain"
  call: "0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c"
  fn: "buy(uint256,bytes32)()"
  args: [12, "0x0000000000000000000000000000000000000000000000000000000000000000"]
  from: "0x000000000000000000000000000000000000dead"
  value: 28000000000000000
  is: []
  says: "country 12 can be bought for 0.028 ETH while its owner has no code"
  for: [what, evidence-1, justification]
- id: "buy-coded"
  call: "0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c"
  fn: "buy(uint256,bytes32)()"
  args: [12, "0x0000000000000000000000000000000000000000000000000000000000000000"]
  from: "0x000000000000000000000000000000000000dead"
  value: 28000000000000000
  override:
    "0xf0333b94f895eb5aab3822da376f9cbcfce8a19c":
      code: "0x600160005500"
  reverts: true
  says: "the same purchase reverts once the owner's code writes storage, over the 2,300-gas stipend"
  for: [what, evidence-1, justification, action]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy pays the country's owner 86% with transfer before it records the buyer. At the block a purchase of country 12 for 0.028 ETH from a plain account passes, and the same purchase reverts once the owner's account has code that writes storage; with a second country, or with one byte of code at the owner, it still passes. Only that country is stuck, no ETH is lost, and the owner can still sell today, so it is a notice about one holder's migration."
  claims: "35b64c349b1eab76cfd243a002d29f633db52b50f360985efd305268a8c10056"
related: []
---

## What happens

Buying a country here pays its present owner 86% of what the buyer pays with a 2,300-gas transfer, then records the buyer. If that account has taken code that needs more gas, nobody can buy the country. The open round has one country owned, and its owner can still sell it today.

## Evidence

- [buy](https://etherscan.io/address/0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c#code) pays the country's owner with transfer before it records the buyer. Country 12 can be bought at the block, and no longer once its owner has code that writes storage.
- [A real purchase](https://etherscan.io/tx/0xe5e240af9144e6d8134abefabab3aa2f23ebf475b76e12e9a11ee9b776b7dbc4) took a country from its owner, whom the same call paid.
- [The contract](https://etherscan.io/address/0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c) holds 0.18 ETH, the pot of round 2; country 12 is owned by 0xf0333b94 at 0.028 ETH, and active is true.

## Reviewer notes

### Mechanism

buy (line 69) pays 10% into the pot and 86% to the country's owner with transfer (line 98), then records the buyer. At the block round 2 is open (rID_ 2), country 12 is owned by 0xf0333b94 at 0.028 ETH, and active is true; a purchase at the block resets the timer because the round has 50 players or fewer and does not end the round. When a round has run out and more than 50 countries have been played, update pays 60% of the pot to the last buyer with lastplayer.transfer (line 124) and the purchase opens a new round; that path is not reached at the block. A caller who warms the owner's account with an access list gets through when its receive then fits the stipend; code that refuses the transfer even warm stops everyone. No function changes the owner or skips the payment.

At the block a purchase of country 12 for 0.028 ETH passes, and the same purchase reverts once 0xf0333b94 has code that writes storage. The real purchase above does the same on the state before its block.

At the block: 0.18 ETH, all of it the pot. withcom lets the developer take only what is above the pot.

### Checks

- eth_getCode at block 26,690,000: 6,228 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify for 0xfc1b3b5fdae98b30f2d2b4130c9a867f5a733c8c: verified, name WorldByEth
- value at block 26,690,000: 0.18 ETH + 0 priced tokens = $279
- rID_ at block 26,690,000: 2; getvalid(): [12]; ctry_(2,12): owner 0xf0333b94, price 0.028 ETH; pot_(2): 0.1837 ETH.
- Ruled out: PQ-40: the payment is not the old holder's only way to ETH the contract owes it; the one shut out is the next holder.
- Ruled out: a break at activation: the call succeeds while the old holder's account is plain.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #4338: filed as a candidate, from the contracts that showed the pattern when it was proposed.
- 2026-12-24: #4981: corrected the round state (round 2 is open with country 12 owned); the round-opening transfer is not reached at the block; kept a candidate because no check sends ETH from a plain sender.
- 2026-12-24: confirmed: a `call` check can send ETH now, and the two purchases show the block (the last question).
- 2026-12-24: #5097: at 26,690,000, 1 account holds the position, 0xf0333b94f895eb5aab3822da376f9cbcfce8a19c; none has code at 26,699,774.
