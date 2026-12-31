---
id: jackpot-5650109f-stipend-locked-payout
format: 2
title: 'Jackpot pays its winners only by a transfer in the oracle''s callback'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the oracle''s callback pays, by transfer, once; a coded winner''s prize stays for later winners.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5650109f079bfd6bbf13c638045e864b51c39d44"
  name: "Jackpot"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5650109f079bfd6bbf13c638045e864b51c39d44#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6e4668eabba3095d64fe302d8d480d2af39092f2"
value:
  usd: 1135
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: source
checks:
- id: record
  source: '0x5650109f079bfd6bbf13c638045e864b51c39d44'
  file: contracts/Jackpot.sol
  line: 71
  has: 'reqIdToFromAddress[s_requestId] = payable(ownerOf(0));'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x5650109f079bfd6bbf13c638045e864b51c39d44'
  file: contracts/Jackpot.sol
  line: 104
  has: 'reqIdToFromAddress[requestId].transfer(winAmount);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0xf3004af050314f925e9457a1213ddad84a9dcd2e4ef90ad429189b14379e9f14'
  to: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  ok: true
  says: 'the real payout, in block 14,817,860'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x119bded2b517c58f4b6d22b91610ca57d1a02fb0'
  data: '0x00000000'
  from: '0x119bded2b517c58f4b6d22b91610ca57d1a02fb0'
  at: 14817859
  override:
    '0x119bded2b517c58f4b6d22b91610ca57d1a02fb0':
      code: '0x3415600657005b73b528377be30ae47925ede70bf2de0fb997a9a87931611fe0527faf198b9780669c08119feabc584750f30c95437c6fb3d5d3938390b47b4f673e610000527fb1a1f98eabbef34cdaf65298ae1b1ee7ffc77093e3ceb770a5b81ce73c8f20a1610020527ff02951729455f3eaaf9e87fcad6f80d5f090b49e16efbe5007e3ac03bbd308db610040527fd86cb5e4b3b891a8d0966f6fcac9443d5295b1f9a6239ed19cb0632e72329cd5610060527f2e68cc988878b78bdc5dd21844bf039b8bfffe5496ece85420cde8eafdcc268e610080527fa00b97414ee59184244ec08a5f60fe2bbcf4e7c0875239e695c42aa8cb1b477c6100a0527fd9284803c376a89d05fda513b452d6fbb56d22879c8c340f11854ae3dc40aaa36100c0527f687c9c15000000000000000000000000b8c9739a5f7d97e218e69a778ecce54b6100e0527fc80b142eb5b4013a843feafcd5842450a875b3908ba5667cb40892bb88a89354610100527f835d1f97f855251b1eb29eabf3b3081a85d8818fc2160677643bb5c23ca99da2610120527fb1955e36d9692a3a3691d115269e858ffff15e10582b4d8de75aaa8e44aae2f0610140527f0097d4d6fb4f31a736721f067335921917e323c7925107dc7b5bf60dd3c60f0f610160527f64c29853c18ab0da4df08753efdaa6203f8dfccd3a1d21e184b6e74cc75c841f610180527f0a9988e6000000000000000000000000000000000000000000000000000000006101a0527f00e215ef000000000000000000000000000000000000000000000000000000006101c0527f0000007a000000000000000000000000000000000000000000000000000000006101e0527f000249f000000000000000000000000000000000000000000000000000000000610200527f000000010000000000000000000000005650109f079bfd6bbf13c638045e864b610220527f51c39d4400000000000000000000000000000000000000000000000000000000610240526000600061024460007f000000000000000000000000000000000000000000000000000000000000000073271682deb8c4e0901d1a1550ad2e64d568e699095af161200052611fe05173b528377be30ae47925ede70bf2de0fb997a9a8793103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000006a94d74f430000'
  says: 'Chainlink''s callback pays the stored holder 0.03 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x119bded2b517c58f4b6d22b91610ca57d1a02fb0'
  data: '0x00000000'
  from: '0x119bded2b517c58f4b6d22b91610ca57d1a02fb0'
  at: 14817859
  override:
    '0x119bded2b517c58f4b6d22b91610ca57d1a02fb0':
      code: '0x3415600657005b73b528377be30ae47925ede70bf2de0fb997a9a87931611fe0527faf198b9780669c08119feabc584750f30c95437c6fb3d5d3938390b47b4f673e610000527fb1a1f98eabbef34cdaf65298ae1b1ee7ffc77093e3ceb770a5b81ce73c8f20a1610020527ff02951729455f3eaaf9e87fcad6f80d5f090b49e16efbe5007e3ac03bbd308db610040527fd86cb5e4b3b891a8d0966f6fcac9443d5295b1f9a6239ed19cb0632e72329cd5610060527f2e68cc988878b78bdc5dd21844bf039b8bfffe5496ece85420cde8eafdcc268e610080527fa00b97414ee59184244ec08a5f60fe2bbcf4e7c0875239e695c42aa8cb1b477c6100a0527fd9284803c376a89d05fda513b452d6fbb56d22879c8c340f11854ae3dc40aaa36100c0527f687c9c15000000000000000000000000b8c9739a5f7d97e218e69a778ecce54b6100e0527fc80b142eb5b4013a843feafcd5842450a875b3908ba5667cb40892bb88a89354610100527f835d1f97f855251b1eb29eabf3b3081a85d8818fc2160677643bb5c23ca99da2610120527fb1955e36d9692a3a3691d115269e858ffff15e10582b4d8de75aaa8e44aae2f0610140527f0097d4d6fb4f31a736721f067335921917e323c7925107dc7b5bf60dd3c60f0f610160527f64c29853c18ab0da4df08753efdaa6203f8dfccd3a1d21e184b6e74cc75c841f610180527f0a9988e6000000000000000000000000000000000000000000000000000000006101a0527f00e215ef000000000000000000000000000000000000000000000000000000006101c0527f0000007a000000000000000000000000000000000000000000000000000000006101e0527f000249f000000000000000000000000000000000000000000000000000000000610200527f000000010000000000000000000000005650109f079bfd6bbf13c638045e864b610220527f51c39d4400000000000000000000000000000000000000000000000000000000610240526000600061024460007f000000000000000000000000000000000000000000000000000000000000000073271682deb8c4e0901d1a1550ad2e64d568e699095af161200052611fe05173b528377be30ae47925ede70bf2de0fb997a9a8793103612020526040612000f3'
    '0xb528377be30ae47925ede70bf2de0fb997a9a879':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: subscription
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  fn: getSubscription(uint64)(uint96,uint64,address,address[])
  args: [122]
  is: [13457080037524830452, 25, '0x6e4668eabba3095d64fe302d8d480d2af39092f2', ['0x5650109f079bfd6bbf13c638045e864b51c39d44']]
  says: 'the subscription holds 13.46 LINK and serves this contract'
  for: [evidence-2, notes]
- id: price
  call: '0x5650109f079bfd6bbf13c638045e864b51c39d44'
  fn: transferPrice()(uint256)
  is: 30000000000000000
  says: 'a play costs 0.03 ETH'
  for: [evidence-2, notes]
- id: owner
  call: '0x5650109f079bfd6bbf13c638045e864b51c39d44'
  fn: owner()(address)
  is: '0x6e4668eabba3095d64fe302d8d480d2af39092f2'
  says: 'the owner is 0x6e4668ea'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x5650109f079bfd6bbf13c638045e864b51c39d44']
  is: 756900000000000000
  says: 'the contract holds 0.7569 ETH'
  for: [evidence-2, whose, notes]
- id: from-balance
  source: '0x5650109f079bfd6bbf13c638045e864b51c39d44'
  file: contracts/Jackpot.sol
  line: 96
  has: 'winAmount = address(this).balance / 2;'
  says: 'later prizes are paid from the balance, up to half of it'
  for: [what, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: only the VRF callback pays, by transfer (104), and it is not retried; a refused prize stays in the balance later prizes come from (96): funds-loss per the ruling"
  claims: "3af10409a3171b083897bacca13d07dfed9e12a3256bf2d5e7706d05e0da9f0c"
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Line 104 pays by transfer, which reverts on failure; only the VRF callback pays, and the run shows a coded holder gets nothing. INFORMATIONAL holds."
  claims: "b56188cead14c22be85eaad287f1e51d4c428a98454da4206027b407ec266bc0"
related: []
---

## What happens

Players of Jackpot pass one token around for ETH, and Chainlink's callback pays the token's holder when it wins, with transfer. If that account has code that can't take the 2,300-gas stipend, the callback fails, Chainlink does not repeat it, and the prize stays in the balance for later winners.

## Evidence

- [fulfillRandomWords](https://etherscan.io/address/0x5650109f079bfd6bbf13c638045e864b51c39d44#code) can be sent only by Chainlink's coordinator and pays the holder stored for the request with transfer.
- [The contract](https://etherscan.io/address/0x5650109f079bfd6bbf13c638045e864b51c39d44#code) holds 0.7569 ETH. Its Chainlink subscription is funded, so a new 0.03 ETH play would still be answered.

## Reviewer notes

### Mechanism

transferFrom, open to anyone who pays the price, asks Chainlink VRF v2 for a number and stores the holder for that request (line 71). The coordinator later calls fulfillRandomWords, which works out a prize of 1 to 10 times the price, or half the balance, and pays it (line 104). The coordinator deletes the request first and only records whether the callback succeeded, so a refused prize is never paid. It stays in the balance, which pays later prizes (one of them half the balance, line 96), so it goes to other players.

The owner's path: withdraw(), only the owner 0x6e4668ea, sends the whole balance to the owner. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.7569 ETH, price 0.03 ETH, subscription 122 holds 13.46 LINK and names this contract alone. The coordinator still answers (block 26,428,818). Dormant: a play brings the next payout. The replayed payout was in block 14,817,860.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 14,817,860), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the winner can make: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4469: re-rated funds-loss on the lead's ruling (08:29 on #4469): a prize a coded winner can't take goes to other players.
- 2026-12-22: #4469: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
