---
id: cryptoflipcar-7e2adafc-old-holder-payment-blocks-buyer
format: 2
title: "Nobody can buy a card once its owner's account takes real code"
status: candidate
severity: INFORMATIONAL
justification: "The buyer's call pays the old owner by a 2,300-gas transfer; if that fails, the card can't change hands."
category: migration-notice
pattern: PQ-42
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x7e2adafce6033c1272708b58aeab1164017417d2"
  name: "CryptoflipCar"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7e2adafce6033c1272708b58aeab1164017417d2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 202
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Credit owners for them to collect, in a new version; until then card owners keep plain accounts."
evidence_level: source
checks:
- id: "pay"
  source: "0x7e2adafce6033c1272708b58aeab1164017417d2"
  file: "CryptoflipCar.sol"
  line: 168
  has: "companies[_cardId].ownerAddress.transfer(commissionOwner);"
  says: "the present owner is paid by a transfer, which passes 2,300 gas and reverts when it fails"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "whale"
  source: "0x7e2adafce6033c1272708b58aeab1164017417d2"
  file: "CryptoflipCar.sol"
  line: 157
  has: "whalecard.ownerAddress.transfer(commission1percent);"
  says: "every card sale also pays the whale card's owner"
  for:
  - what
  - evidence-1
  - evidence-3
- id: "take-plain"
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x68fcb6ee00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  override: {"0x00000000219ab540356cbb839cbe05303d7705fa": {"code": "0x366000600037600060003660007f00000000000000000000000000000000000000000000000008380ff5038a0000737e2adafce6033c1272708b58aeab1164017417d25af115605357600160005260206000f35b60006000fd"}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a stand-in buyer can buy company card 0 for 0.59 ETH at the block"
  for:
  - what
  - evidence-2
  - justification
- id: "take-coded"
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x68fcb6ee00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  override: {"0x00000000219ab540356cbb839cbe05303d7705fa": {"code": "0x366000600037600060003660007f00000000000000000000000000000000000000000000000008380ff5038a0000737e2adafce6033c1272708b58aeab1164017417d25af115605357600160005260206000f35b60006000fd"}, "0xe7eca2a94e9d59848f3c1e1ffaacd881d4c3a4f2": {"code": "0x60005460005560006000f3"}}
  reverts: true
  says: "the same purchase reverts once the card's owner has code that needs more than 2,300 gas"
  for:
  - what
  - evidence-2
  - justification
- id: "whale-coded"
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x68fcb6ee00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  override: {"0x00000000219ab540356cbb839cbe05303d7705fa": {"code": "0x366000600037600060003660007f00000000000000000000000000000000000000000000000008380ff5038a0000737e2adafce6033c1272708b58aeab1164017417d25af115605357600160005260206000f35b60006000fd"}, "0xa2381223639181689cd6c46d38a1a4884bb6d83c": {"code": "0x60005460005560006000f3"}}
  reverts: true
  says: "and it reverts once the whale card's owner has such code, whichever card is bought"
  for:
  - what
  - evidence-3
  - justification
- id: "holder-code"
  code: "0xe7eca2a94e9d59848f3c1e1ffaacd881d4c3a4f2"
  is: "empty"
  says: "the card's owner has no code at the block"
  for:
  - notes
- id: "whale-code"
  code: "0xa2381223639181689cd6c46d38a1a4884bb6d83c"
  is: "empty"
  says: "the whale card's owner has no code at the block"
  for:
  - notes
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7e2adafce6033c1272708b58aeab1164017417d2"]
  is: 132861265008917170
  says: "the contract holds 0.13 ETH"
  for:
  - evidence-3
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Anyone can buy a card in this game at its set price, and the same call pays its present owner with a 2,300-gas transfer. If that account has taken code that needs more gas, nobody can buy the card. Every sale also pays the whale card's owner the same way, so that one account can stop them all.

## Evidence

- [purchaseCard](https://etherscan.io/address/0x7e2adafce6033c1272708b58aeab1164017417d2#code) pays the card's present owner, and the whale card's owner, with transfer before it records the buyer.
- [Company card 0](https://etherscan.io/address/0x7e2adafce6033c1272708b58aeab1164017417d2) can be bought for 0.59 ETH at the block; the same purchase reverts once its owner has code that needs more than 2,300 gas.
- [The same purchase](https://etherscan.io/address/0x7e2adafce6033c1272708b58aeab1164017417d2) also reverts once [the whale card's owner](https://etherscan.io/address/0xa2381223639181689cd6c46d38a1a4884bb6d83c) has such code.

## Reviewer notes

### Mechanism

purchaseCard (line 127) pays 1% to the whale card's owner (line 157), 5% to the team wallet (line 162) and the rest to the card's owner (line 168 for a company, 175 for a make, with 2% to its company's owner at line 173), all with transfer, then records the buyer. purchaseWhaleCard pays the old whale owner the same way (line 122). No function lets an owner give up a card. Car cards can't be bought today at all: the two I tried run out of gas in a loop, with everyone plain. A caller who warms the old holder's account with an access list gets through when its receive then fits the stipend; code that refuses the transfer even warm stops everyone. No function changes the old holder or skips the payment.

At the block: 0.13 ETH. The team wallet, 0x30a38029, is fixed in the code and is a third account every sale depends on. The game is not paused.

### Checks

- eth_getCode at block 26,690,000: 15,166 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify for 0x7e2adafce6033c1272708b58aeab1164017417d2: verified, name CryptoflipCar
- value at block 26,690,000: 0.13 ETH + 0 priced tokens = $202
- Ruled out: PQ-40: the payment is not the old holder's only way to ETH the contract owes it; the one shut out is the next holder.
- Ruled out: a break at activation: the call succeeds while the old holder's account is plain.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #4338: filed as a candidate, from the contracts that showed the pattern when it was proposed.
