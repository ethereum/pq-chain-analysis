---
id: bmbytoken-f97187f5-old-holder-payment-blocks-buyer
format: 2
title: "Nobody can buy a token once its owner's account takes real code"
status: candidate
severity: INFORMATIONAL
justification: "The buyer's call pays the old owner by a 2,300-gas transfer; if that fails, the token can't change hands here."
category: migration-notice
pattern: PQ-42
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xf97187f566ec6374cb08470cce593ff0dd36d8a9"
  name: "BMBYToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf97187f566ec6374cb08470cce593ff0dd36d8a9#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xbc4b141e66cb41a2f28df5cecc4b1253d98d1b09"
value:
  usd: 405
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Credit the old owner and the creator for them to collect, in a new version; until then owners keep plain accounts."
evidence_level: source
checks:
- id: "pay"
  source: "0xf97187f566ec6374cb08470cce593ff0dd36d8a9"
  file: "BMBYToken.sol"
  line: 1057
  has: "holder.transfer(currentOwnerFee);"
  says: "the present owner is paid by a transfer, which passes 2,300 gas and reverts when it fails"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "creator"
  source: "0xf97187f566ec6374cb08470cce593ff0dd36d8a9"
  file: "BMBYToken.sol"
  line: 1063
  has: "creator.transfer(creatorFee);"
  says: "the creator is paid the same way"
  for:
  - what
  - evidence-1
- id: "owner"
  call: "0xf97187f566ec6374cb08470cce593ff0dd36d8a9"
  fn: "ownerOf(uint256)(address)"
  args: [0]
  is: "0xf2bc5074f17e8a48cafb8a827186338b0b32bce4"
  says: "the present owner of token 0"
  for:
  - evidence-2
- id: "take-plain"
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0xefef39a10000000000000000000000000000000000000000000000000000000000000000"
  override: {"0x00000000219ab540356cbb839cbe05303d7705fa": {"code": "0x366000600037600060003660007f00000000000000000000000000000000000000000000000001aa535d3d0c000073f97187f566ec6374cb08470cce593ff0dd36d8a95af115605357600160005260206000f35b60006000fd"}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a stand-in buyer can buy token 0 for 0.12 ETH at the block"
  for:
  - what
  - evidence-2
  - justification
- id: "take-coded"
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0xefef39a10000000000000000000000000000000000000000000000000000000000000000"
  override: {"0x00000000219ab540356cbb839cbe05303d7705fa": {"code": "0x366000600037600060003660007f00000000000000000000000000000000000000000000000001aa535d3d0c000073f97187f566ec6374cb08470cce593ff0dd36d8a95af115605357600160005260206000f35b60006000fd"}, "0xf2bc5074f17e8a48cafb8a827186338b0b32bce4": {"code": "0x60005460005560006000f3"}}
  reverts: true
  says: "the same purchase reverts once the owner's account has code that needs more than 2,300 gas"
  for:
  - what
  - evidence-2
  - justification
- id: "holder-code"
  code: "0xf2bc5074f17e8a48cafb8a827186338b0b32bce4"
  is: "empty"
  says: "the owner has no code at the block"
  for:
  - notes
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xf97187f566ec6374cb08470cce593ff0dd36d8a9"]
  is: 267000000000000000
  says: "the contract holds 0.27 ETH"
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

Anyone can buy a token here at its set price, and the same call pays its present owner and its creator with 2,300-gas transfers. If either account has taken code that needs more gas, the purchase reverts for everyone. The buyer keeps its ETH, but the token can't be bought.

## Evidence

- [purchase](https://etherscan.io/address/0xf97187f566ec6374cb08470cce593ff0dd36d8a9#code) pays the present owner, then the creator, with transfer before it moves the token.
- [Token 0](https://etherscan.io/address/0xf97187f566ec6374cb08470cce593ff0dd36d8a9) can be bought for 0.12 ETH at the block; the same purchase reverts once its owner has code that needs more than 2,300 gas.
- [The contract](https://etherscan.io/address/0xf97187f566ec6374cb08470cce593ff0dd36d8a9) holds 0.27 ETH, which only its administrator can pay out.

## Reviewer notes

### Mechanism

purchase (line 1019) checks the price, then sends 85% to the owner with holder.transfer (line 1057) and, when the owner is not the creator, 5% to the creator with creator.transfer (line 1063). Then it moves the token and raises the price. The owner can still move the token with the usual ERC-721 calls. A caller who warms the owner or the creator's account with an access list gets through when its receive then fits the stipend; code that refuses the transfer even warm stops everyone. No function changes the owner or the creator or skips the payment.

At the block: 0.27 ETH, the contract's own share of sales, which payout sends out for its chief administrator.

### Checks

- eth_getCode at block 26,690,000: 10,087 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,690,000: 0xbc4b141e66cb41a2f28df5cecc4b1253d98d1b09
- Sourcify for 0xf97187f566ec6374cb08470cce593ff0dd36d8a9: verified, name BMBYToken
- value at block 26,690,000: 0.27 ETH + 0 priced tokens = $405
- Ruled out: PQ-40: the payment is not the old holder's only way to ETH the contract owes it; the one shut out is the next holder.
- Ruled out: a break at activation: the call succeeds while the old holder's account is plain.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #4338: filed as a candidate, from the contracts that showed the pattern when it was proposed.
