---
id: fairbank-b8f93e49-stipend-locked-payout
format: 2
title: "FairBank drops a card seller's ETH when the seller's code refuses it"
status: confirmed
severity: INFORMATIONAL
justification: "A buyer's call pays the seller by unchecked send; a coded seller loses the card, and its ETH stays in the contract."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-28
block: 26726393
contract:
  address: "0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7"
  name: "FairBank"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 793
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Card holders: move the card to an account that can take a 2,300-gas transfer before this one takes real code."
evidence_level: source
checks:
- id: send
  source: '0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7'
  file: FairBank.sol
  line: 252
  has: 'cardList[_cId].playerAddress.send('
  says: 'the sale pays the stored holder with send and does not check the result'
  for: [what, evidence-1, justification, action]
- id: share
  source: '0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7'
  file: FairBank.sol
  line: 253
  has: 'cardList[_cId].amount.mul(105) / 100'
  says: 'the holder is due 105% of the card price'
  for: [what, evidence-1, notes]
- id: price
  source: '0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7'
  file: FairBank.sol
  line: 237
  has: 'cardList[_cId].amount.mul(110) / 100'
  says: 'the buyer pays at least 110% of the card price'
  for: [what, notes]
- id: taken
  source: '0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7'
  file: FairBank.sol
  line: 261
  has: 'cardList[_cId].playerAddress = _player;'
  says: 'the buyer becomes the holder whether or not the send worked'
  for: [what, evidence-1, justification]
- id: move
  source: '0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7'
  file: FairBank.sol
  line: 1024
  has: 'cardList[_tokenId].playerAddress = _to;'
  says: 'a holder can give its card to another account'
  for: [action, notes]
- id: earn
  source: '0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7'
  file: FairBank.sol
  lines: [312, 346]
  has: '_player.transfer(_totalAmount);'
  says: 'players take their own earnings out in their own call'
  for: [whose, notes]
- id: sale-plain
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  data: '0x00000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      code: '0x36600557005b73d94ff29ee4ee9b9d0256774bff65b2ddd08ea05931611fe0527fa54447aa000000000000000000000000000000000000000000000000000000006000527f00000003000000000000000000000000000000000000000000000000000000006020526000600060246000676fc0678f8e12600073b8f93e49a3278bb92f643ca2491cf80bfa0a01b75af161200052611fe05173d94ff29ee4ee9b9d0256774bff65b2ddd08ea0593103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000006aac05c33628d000'
  says: 'a stranger buys card 3 and its holder receives 7.686525 ETH'
  for: [what, evidence-2, justification, action]
- id: sale-coded
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  data: '0x00000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      code: '0x36600557005b73d94ff29ee4ee9b9d0256774bff65b2ddd08ea05931611fe0527fa54447aa000000000000000000000000000000000000000000000000000000006000527f00000003000000000000000000000000000000000000000000000000000000006020526000600060246000676fc0678f8e12600073b8f93e49a3278bb92f643ca2491cf80bfa0a01b75af161200052611fe05173d94ff29ee4ee9b9d0256774bff65b2ddd08ea0593103612020526040612000f3'
    '0xd94ff29ee4ee9b9d0256774bff65b2ddd08ea059':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same purchase with code at the holder that needs more than 2,300 gas: it still succeeds and the holder receives nothing'
  for: [what, evidence-2, justification, action]
- id: holder-0
  call: '0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7'
  fn: ownerOf(uint256)(address)
  args: [0]
  is: '0x8bcdaeeb1dd2f7b8fa6f0939051c70cc2a4a7553'
  says: 'the holder of card 0'
  for: [notes]
- id: code-0
  code: '0x8bcdaeeb1dd2f7b8fa6f0939051c70cc2a4a7553'
  is: empty
  says: 'that holder has no code at the block'
  for: [notes]
- id: holder-1
  call: '0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7'
  fn: ownerOf(uint256)(address)
  args: [1]
  is: '0x76ac8e3a23e5ebc7f9d6cf5a05395d06c37de12a'
  says: 'the holder of card 1'
  for: [notes]
- id: code-1
  code: '0x76ac8e3a23e5ebc7f9d6cf5a05395d06c37de12a'
  is: empty
  says: 'that holder has no code at the block'
  for: [notes]
- id: holder-2
  call: '0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7'
  fn: ownerOf(uint256)(address)
  args: [2]
  is: '0xec3a34f79ead6e4a994e88452f68590a2e421faf'
  says: 'the holder of card 2'
  for: [notes]
- id: code-2
  code: '0xec3a34f79ead6e4a994e88452f68590a2e421faf'
  is: empty
  says: 'that holder has no code at the block'
  for: [notes]
- id: holder-3
  call: '0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7'
  fn: ownerOf(uint256)(address)
  args: [3]
  is: '0xd94ff29ee4ee9b9d0256774bff65b2ddd08ea059'
  says: 'the holder of card 3'
  for: [notes, evidence-2]
- id: code-3
  code: '0xd94ff29ee4ee9b9d0256774bff65b2ddd08ea059'
  is: empty
  says: 'that holder has no code at the block'
  for: [notes]
- id: holder-4
  call: '0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7'
  fn: ownerOf(uint256)(address)
  args: [4]
  is: '0x6d0acdd986b7589295a43c91b95fd1f26fbc59f6'
  says: 'the holder of card 4'
  for: [notes]
- id: code-4
  code: '0x6d0acdd986b7589295a43c91b95fd1f26fbc59f6'
  is: empty
  says: 'that holder has no code at the block'
  for: [notes]
- id: holder-5
  call: '0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7'
  fn: ownerOf(uint256)(address)
  args: [5]
  is: '0x1dff003e16e93823cdb91e20bfd1d31ad05b6224'
  says: 'the holder of card 5'
  for: [notes]
- id: code-5
  code: '0x1dff003e16e93823cdb91e20bfd1d31ad05b6224'
  is: empty
  says: 'that holder has no code at the block'
  for: [notes]
- id: active
  call: '0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7'
  fn: activated()(bool)
  is: true
  says: 'the contract is activated, and no function turns it off'
  for: [notes]
- id: last-sale
  tx: '0x124668ee5221a67bb6d942993cd52561903e5b9f6cf1511df1b52eae2c322274'
  to: '0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7'
  ok: true
  says: 'the last sale of a card, on 2018-10-06'
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at 26,726,393: send (line 252) is unchecked, a coded seller gets 0, the buyer keeps the card, no function frees the ETH; INFORMATIONAL fits, only the holder loses."
  claims: "8278994aef25fbc3eb2bb067fbdb8a1ea3be91e61c6e8a5f5a8e46bfba7267e3"
related: []
---

## What happens

FairBank has six cards anyone can buy from their holder for 110% of the last price. The purchase sends the holder 105% with a 2,300-gas transfer and ignores a failure. If the holder's account has code that needs more gas, the buyer still gets the card, and the holder's ETH stays in the contract.

## Evidence

- [purchaseCard](https://etherscan.io/address/0xb8f93e49a3278bb92f643ca2491cf80bfa0a01b7#code) sends the holder its share with send, doesn't check the result, and then records the buyer as the new holder.
- [A purchase of card 3](https://etherscan.io/address/0xd94ff29ee4ee9b9d0256774bff65b2ddd08ea059), run at the block, pays its holder 7.69 ETH. With code there that needs more gas, it pays nothing.

## Reviewer notes

### Mechanism

purchaseCard is open to any plain sender (senderVerify, msg.sender == tx.origin). It takes at least 110% of the stored price (line 237), sends the stored holder 105% with send (lines 252 and 253) or, when the holder approved an account for the card, sends that account the money (line 247), and sets the buyer as holder (line 261). No line records a failed send, and no function pays it later. The source has no function that takes the contract's unassigned balance, so the ETH stays there.

The holder can't refuse a sale: someone else sends it, with the holder's account cold. It can move the card first: approve the new account, then transfer (line 1024). Players' own earnings leave in their own call (line 345) and are not affected.

At the block all six cards have holders without code. The last sale was in October 2018. value.usd is what the contract holds, not what a sale would pay.

### Checks

- Header facts: this address alone, at block 26,726,393.
- Executed as a read-only call at the block, with a stand-in for the buyer at an address that holds enough ETH (wrapped ether's); it measures what the holder receives.
- Ruled out: a claim after a failed send, in the whole source: none.
- Ruled out: PQ-42, where the takeover reverts: here it goes through, and the previous holder loses its ETH.
- The same contract sends card holders and referrers a share of each deposit with send, with the same result; those are smaller amounts.

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726393.
- 2026-12-28: #5973: filed as a candidate, from the 2,300-gas pushes in code called from block 26,720,600 on.
