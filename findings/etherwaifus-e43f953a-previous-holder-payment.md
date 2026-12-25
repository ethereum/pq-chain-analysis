---
id: etherwaifus-e43f953a-previous-holder-payment
format: 2
title: "Nobody can buy a token once its owner's account refuses ETH transfers"
status: confirmed
severity: INFORMATIONAL
justification: 'A purchase pays the token''s owner by transfer; once that account refuses it, nobody can buy that token.'
category: migration-notice
pattern: PQ-42
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xe43f953a39a4681ac36f72977ec6998adc3d9f6a"
  name: "EtherWaifus"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe43f953a39a4681ac36f72977ec6998adc3d9f6a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Credit the previous owner for a later withdrawal in a new deployment; this one can''t change how it pays.'
evidence_level: source
checks:
- id: entry
  selector: '0xe43f953a39a4681ac36f72977ec6998adc3d9f6a'
  fn: purchase(uint256)
  says: 'the code has purchase(uint256)'
  for: [what, evidence-1]
- id: src-set
  source: '0xe43f953a39a4681ac36f72977ec6998adc3d9f6a'
  file: EtherWaifus.sol
  line: 206
  has: '_transfer(oldOwner, newOwner, _tokenId);'
  says: 'purchase moves the token to the caller'
  for: [what, evidence-1, justification]
- id: src-pay
  source: '0xe43f953a39a4681ac36f72977ec6998adc3d9f6a'
  file: EtherWaifus.sol
  line: 210
  has: 'oldOwner.transfer(payment);'
  says: 'then pays the old owner with transfer'
  for: [what, evidence-1, justification]
- id: payout
  source: '0xe43f953a39a4681ac36f72977ec6998adc3d9f6a'
  file: EtherWaifus.sol
  line: 171
  has: 'function payout(address _to) public onlyCLevel {'
  says: 'management withdraws what the contract holds'
  for: [whose, notes]
- id: holder
  call: '0xe43f953a39a4681ac36f72977ec6998adc3d9f6a'
  fn: ownerOf(uint256)(address)
  args:
  - 31
  is: '0x305ce3ca65d9b84b8561b0055ecaefeba2217fc8'
  says: 'the owner of token 31 at the block is 0x305ce3ca'
  for: [evidence-2, notes]
- id: price
  call: '0xe43f953a39a4681ac36f72977ec6998adc3d9f6a'
  fn: priceOf(uint256)(uint256)
  args:
  - 31
  is: 171274369539087504
  says: 'token 31 costs 0.171274 ETH'
  for: [evidence-2, notes]
- id: holder-code
  code: '0x305ce3ca65d9b84b8561b0055ecaefeba2217fc8'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: handover
  selector: '0xe43f953a39a4681ac36f72977ec6998adc3d9f6a'
  fn: transfer(address,uint256)
  says: 'the code has transfer(address,uint256), so the owner can hand the token over'
  for: [what, notes]
- id: real-tx
  tx: '0xfa671cc26fc71c8f451126fe9022de79b74839efb7deefa84cfa2bf33c1f6fe6'
  to: '0xe43f953a39a4681ac36f72977ec6998adc3d9f6a'
  ok: true
  says: 'the takeover replayed below, in block 5,167,659'
  for: [evidence-2, notes]
- id: now-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73305ce3ca65d9b84b8561b0055ecaefeba2217fc831611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f0000001f0000000000000000000000000000000000000000000000000000000060205260006000602460006702607d21b3819c9073e43f953a39a4681ac36f72977ec6998adc3d9f6a5af161200052611fe05173305ce3ca65d9b84b8561b0055ecaefeba2217fc83103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000022fcf47f710d7b7'
  says: 'at the block a purchase of token 31 that pays 0.171274 ETH succeeds and pays the current holder 0.157572 ETH'
  for: [what, evidence-1, justification, action]
- id: now-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  from: '0x00000000219ab540356cbb839cbe05303d7705fa'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b73305ce3ca65d9b84b8561b0055ecaefeba2217fc831611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f0000001f0000000000000000000000000000000000000000000000000000000060205260006000602460006702607d21b3819c9073e43f953a39a4681ac36f72977ec6998adc3d9f6a5af161200052611fe05173305ce3ca65d9b84b8561b0055ecaefeba2217fc83103612020526040612000f3'
    '0x305ce3ca65d9b84b8561b0055ecaefeba2217fc8':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at the current holder that needs more than 2,300 gas: the call fails and nobody takes over'
  for: [what, evidence-1, justification, action]
- id: replay-plain
  call: '0x305ce3ca65d9b84b8561b0055ecaefeba2217fc8'
  data: '0x00000000'
  from: '0x305ce3ca65d9b84b8561b0055ecaefeba2217fc8'
  at: 5167658
  override:
    '0x305ce3ca65d9b84b8561b0055ecaefeba2217fc8':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b7305f2c11996d73288abe8a31d8b593a693ff2e5d831611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f0000001f0000000000000000000000000000000000000000000000000000000060205260006000602460006701c85dd946a15c7e73e43f953a39a4681ac36f72977ec6998adc3d9f6a5af161200052611fe0517305f2c11996d73288abe8a31d8b593a693ff2e5d83103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000001a3db75f94ca1c9'
  says: 'the real takeover of block 5,167,659, sent again on the state before it, succeeds and pays the previous holder 0.118179 ETH'
  for: [evidence-2, notes]
- id: replay-coded
  call: '0x305ce3ca65d9b84b8561b0055ecaefeba2217fc8'
  data: '0x00000000'
  from: '0x305ce3ca65d9b84b8561b0055ecaefeba2217fc8'
  at: 5167658
  override:
    '0x305ce3ca65d9b84b8561b0055ecaefeba2217fc8':
      code: '0x333014602f577f150b7a020000000000000000000000000000000000000000000000000000000060005260206000f35b7305f2c11996d73288abe8a31d8b593a693ff2e5d831611fe0527fefef39a1000000000000000000000000000000000000000000000000000000006000527f0000001f0000000000000000000000000000000000000000000000000000000060205260006000602460006701c85dd946a15c7e73e43f953a39a4681ac36f72977ec6998adc3d9f6a5af161200052611fe0517305f2c11996d73288abe8a31d8b593a693ff2e5d83103612020526040612000f3'
    '0x05f2c11996d73288abe8a31d8b593a693ff2e5d8':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same takeover with code at the previous holder that needs more than 2,300 gas fails'
  for: [evidence-2, notes]
sources:
- who: "skylenet:T-01a2a502-fdf1-75b6-903a-d02b474e4f69, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: I sent the takeover again from a plain account: it passes at the block and reverts with code at the holder that needs over 2,300 gas; the source lines show who is paid and stored"
  claims: "caae6375bf0a8031cfe5bbbede2965c4e9556457eef16c0ef440a59225368111"
related: []
---

## What happens

EtherWaifus sells waifu tokens whose price rises with each sale. Buying one sends its owner 92% of the price with transfer. Once that owner's account has code that can't take the 2,300-gas stipend, every purchase of that token reverts unless the owner hands it over first.

## Evidence

- [purchase](https://etherscan.io/address/0xe43f953a39a4681ac36f72977ec6998adc3d9f6a#code) moves the token to the buyer and pays the old owner with transfer; a refused payment reverts the purchase.
- [Token 31](https://etherscan.io/address/0xe43f953a39a4681ac36f72977ec6998adc3d9f6a#code) is for sale at the block: a 0.171274 ETH purchase pays 0x305ce3ca, and fails once that account has code needing more than 2,300 gas.

## Reviewer notes

### Mechanism

purchase(31) reads the token's owner and price, requires a payment of at least the price, raises the price, moves the token to the caller (line 206), then sends the old owner its share of the price with transfer (line 210) and returns any excess. A refused transfer reverts the whole purchase, the buyer's payment included, so nothing is lost; the next buyers are shut out. The owner can hand the token to another account with transfer before its own account takes code. No upgrade path.

At the block: the owner of token 31, 0x305ce3ca, has no code; the token costs 0.171274 ETH.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Executed as read-only calls through a stand-in contract that sends the takeover with its price and reports whether it succeeded and what the previous holder gained: at the block, and the real takeover of block 5,167,659 on the state before it. Each succeeds and pays the previous holder, and fails once that account has code that writes storage (over 2,300 gas).
- Ruled out: a credit the holder withdraws later: the payment is a direct transfer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-24: #4929: filed as a candidate under PQ-42 from a scan of 2,300-gas pushes to the sender of a contract's previous pushing transaction.
- 2026-12-24: confirmed by a second reader (#5053), who sent the takeover again from a plain account at the block, with and without code at the holder.
- 2026-12-24: #5097: at 26,690,000, 1 account holds the position, 0x305ce3ca65d9b84b8561b0055ecaefeba2217fc8; none has code at 26,699,774.
