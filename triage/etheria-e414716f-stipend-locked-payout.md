---
id: etheria-e414716f-stipend-locked-payout
format: 2
title: 'Etheria returns offers by unchecked sends that drop a coded bidder''s ETH'
status: candidate
severity: INFORMATIONAL
justification: 'Tile owners return bids by unchecked send; a coded bidder''s ETH stays and its offer is deleted.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xe414716f017b5c1457bf98e985bccb135dff81f2"
  name: "etheria"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe414716f017b5c1457bf98e985bccb135dff81f2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 6236
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Retract an open offer before your account takes code that can''t take 2,300 gas; a failed return is not recorded.'
evidence_level: source
checks:
- id: push-plain
  call: '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2'
  data: '0x00000000'
  from: '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2'
  override:
    '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2':
      code: '0x3415600657005b731327bd31578e52307b9a2a09122d2e6662d4051331611fe0527f7f40458a00000000000000000000000000000000000000000000000000000000610000527f0000001000000000000000000000000000000000000000000000000000000000610020527f0000001000000000000000000000000000000000000000000000000000000000610040527f000000000000000000000000000000000000000000000000000000001bc16d67610060527f4ec8000000000000000000000000000000000000000000000000000000000000610080525f5f6100845f7f000000000000000000000000000000000000000000000000000000000000000073e414716f017b5c1457bf98e985bccb135dff81f25af161200052611fe051731327bd31578e52307b9a2a09122d2e6662d405133103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000001bc16d674ec80000'
  says: 'the owner of tile (16, 16) rejects the open bid there, and its bidder gets 2 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2'
  data: '0x00000000'
  from: '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2'
  override:
    '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2':
      code: '0x3415600657005b731327bd31578e52307b9a2a09122d2e6662d4051331611fe0527f7f40458a00000000000000000000000000000000000000000000000000000000610000527f0000001000000000000000000000000000000000000000000000000000000000610020527f0000001000000000000000000000000000000000000000000000000000000000610040527f000000000000000000000000000000000000000000000000000000001bc16d67610060527f4ec8000000000000000000000000000000000000000000000000000000000000610080525f5f6100845f7f000000000000000000000000000000000000000000000000000000000000000073e414716f017b5c1457bf98e985bccb135dff81f25af161200052611fe051731327bd31578e52307b9a2a09122d2e6662d405133103612020526040612000f3'
    '0x1327bd31578e52307b9a2a09122d2e6662d40513':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: gone
  call: '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2'
  data: '0x00000000'
  from: '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2'
  override:
    '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2':
      code: '0x7f7f40458a00000000000000000000000000000000000000000000000000000000610000527f0000001000000000000000000000000000000000000000000000000000000000610020527f0000001000000000000000000000000000000000000000000000000000000000610040527f000000000000000000000000000000000000000000000000000000001bc16d67610060527f4ec8000000000000000000000000000000000000000000000000000000000000610080525f5f60845f5f73e414716f017b5c1457bf98e985bccb135dff81f25af1507fc7dafc7800000000000000000000000000000000000000000000000000000000610000527f0000001000000000000000000000000000000000000000000000000000000000610020527f00000010000000000000000000000000000000000000000000000000000000006100405260405f60445f5f73e414716f017b5c1457bf98e985bccb135dff81f25af15060405ff3'
    '0x1327bd31578e52307b9a2a09122d2e6662d40513':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'after that rejection, with code at the bidder as above, tile (16, 16) lists no bid: the unpaid one is deleted'
  for: [what, evidence-1, justification, action, notes]
- id: reject-send
  source: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  file: etheria.sol
  line: 387
  has: 'tile.offerers[i].send(tile.offers[i]);'
  says: 'deleteOffer sends the bid back and drops the send''s result'
  for: [what, evidence-1, notes]
- id: accept-send
  source: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  file: etheria.sol
  line: 444
  has: 'tile.offerers[j].send(tile.offers[j]);'
  says: 'acceptOffer sends the other bids back and drops the result'
  for: [what, evidence-1, notes]
- id: reject-fn
  selector: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  fn: deleteOffer(uint8,uint8,uint8,uint256)
  says: 'the code has deleteOffer, which returns one bid'
  for: [what, evidence-1, notes]
- id: accept-fn
  selector: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  fn: acceptOffer(uint8,uint8,uint8,uint256)
  says: 'the code has acceptOffer, which returns the bids it does not take'
  for: [notes]
- id: bid
  call: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  fn: getOffers(uint8,uint8)(uint256[])
  args: [16, 16]
  is: [2000000000000000000]
  says: 'one open bid of 2 ETH on tile (16, 16)'
  for: [evidence-2, whose, notes]
- id: bidder
  call: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  fn: getOfferers(uint8,uint8)(address[])
  args: [16, 16]
  is: ['0x1327bd31578e52307b9a2a09122d2e6662d40513']
  says: 'the bidder is 0x1327bd31'
  for: [evidence-2, notes]
- id: bid2
  call: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  fn: getOffers(uint8,uint8)(uint256[])
  args: [13, 26]
  is: [10000000000000000]
  says: 'the other open bid is 0.01 ETH'
  for: [notes]
- id: locked
  call: '0xe414716f017b5c1457bf98e985bccb135dff81f2'
  fn: getLocked()(bool)
  is: true
  says: 'the contract is locked: its creator can no longer kill it'
  for: [upgradeable, whose, notes]
- id: bidder-code
  code: '0x1327bd31578e52307b9a2a09122d2e6662d40513'
  is: empty
  says: 'the bidder has no code at the block'
  for: [notes]
- id: owner-code
  code: '0xc0bd5afc3dbd7affef40a8d6a7921bbefb3bcdb2'
  is: empty
  says: 'the tile''s owner has no code at the block, so its transaction can send the bid back'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xe414716f017b5c1457bf98e985bccb135dff81f2']
  is: 4110000000000000000
  says: 'the contract holds 4.11 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Etheria holds ETH bids on map tiles. The tile's owner returns them, by rejecting one or by accepting another, with sends whose failure is ignored. If a bidder's account has code that can't take the 2,300-gas stipend, its bid is deleted and its ETH stays in the contract.

## Evidence

- [deleteOffer](https://etherscan.io/address/0xe414716f017b5c1457bf98e985bccb135dff81f2#code) lets a tile's owner return a bid: it sends the ETH, ignores the result and deletes the offer. acceptOffer does the same for every bid it does not take.
- [The contract](https://etherscan.io/address/0xe414716f017b5c1457bf98e985bccb135dff81f2) holds 4.11 ETH at the block; 2 ETH of it is an account's open bid on tile (16, 16).

## Reviewer notes

### Mechanism

makeOffer stores a bid and its sender. deleteOffer (line 365) lets the tile's owner or the bidder return one bid: tile.offerers[i].send at line 387, whose result is dropped, then the entry is deleted. acceptOffer (line 412) sends every other bid back the same way at line 444. A send forwards 2,300 gas; when the bidder's code needs more, the call goes on, the entry is gone and the ETH stays. No other function pays a bidder. The creator's kill() works only while the contract is unlocked, and it is locked.

A bidder that retracts its own bid sends the transaction itself, so its code is warm; only code that can't take 2,300 gas warm fails there. The other open bid, 0.01 ETH on tile (13, 26), is a contract's.

### Checks

- Header facts: this address alone, at block 26,690,000.
- All 1,089 tiles read at the block (getOffers, getOfferers): two have an open bid, 2 ETH and 0.01 ETH. The rest of the balance belongs to no open bid; earlier refunds did fail (1 ETH and 0.2 ETH in the traces).
- Executed as read-only calls at the block, with a stand-in for the sender: the send pays the account while it has no code, and the call succeeds without paying it once it has code that writes storage (over 2,300 gas).
- Ruled out: a rescue: no function sends the balance elsewhere while the contract is locked.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #5094: filed as a candidate under PQ-40 from a scan of failed sends whose result the code ignores.
