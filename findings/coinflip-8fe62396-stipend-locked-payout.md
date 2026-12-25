---
id: coinflip-8fe62396-stipend-locked-payout
format: 2
title: 'CoinFlip pays wins only by a send in the oracle''s callback'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the oracle''s callback pays a win, and it needs the send to succeed; a coded winner loses its win and its stake.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8fe623962f78d21647d6b21d171b6192edf04e93"
  name: "CoinFlip"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8fe623962f78d21647d6b21d171b6192edf04e93#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7ad29662bd61ec1637bc81409e3b8ff19fa0c5fc"
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the account you play with free of code that can''t take 2,300 gas until you are paid; no function lets you claim.'
evidence_level: source
checks:
- id: record
  source: '0x8fe623962f78d21647d6b21d171b6192edf04e93'
  file: CoinFlip.sol
  line: 490
  has: 'data[requestId] = Data({'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x8fe623962f78d21647d6b21d171b6192edf04e93'
  file: CoinFlip.sol
  line: 521
  has: 'require(payable(obj.playerAddress).send( (obj.betAmount * 2) - betCommission ));'
  says: 'the payout is a send inside a require, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x0ae4511c94c0a4d6d99c5de521298b171d0fa13b95dd04e2b5358ded60235303'
  to: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  ok: true
  says: 'the real payout, in block 16,471,323'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xd13b46290f61db3e6638be2746e88f0c04ab883f'
  data: '0x00000000'
  from: '0xd13b46290f61db3e6638be2746e88f0c04ab883f'
  at: 16471322
  override:
    '0xd13b46290f61db3e6638be2746e88f0c04ab883f':
      code: '0x36600557005b73715bcf849e9612f69a8ae75db25a7cff387acc6131611fe0527faf198b9780669c08119feabc584750f30c95437c6fb3d5d3938390b47b4f673e610000527fb1a1f98eabbef34cdaf65298ae1b1ee7ffc77093e3ceb770a5b81ce73c8f20a1610020527ff0295172012cf5bbef8db3d592b6b35aee34f2e46e911cfecdc4a36f8560cc96610040527fcc4ae5d135b9cf769e1403f11c8f54287c5f15e16a828962a24ad2aad1383045610060527f6c0934ab7d6996f2ad92bf4b27affc8220c1fce3c7add456b7803407f63af946610080527f7877d9e1387c10c123aeb89a2e33f2b85e3f52b197add62d0f5e6ec8300df1a06100a0527f9dd326dd8f8f1293b8f530c15df49c75a3041dc7664bac65df07b9b0f66e06896100c0527fa627a8cd000000000000000000000000dc6ace692c847a6328d27048a4285b1a6100e0527fced2a66fa16e02dd557e8e99d1019637be44fa42fd59725696ec7cbbc8e47d29610100527f37ae72297a95356f297d6862bbe713efefe15a6bbf7587dacf97c8e2f6b5f55d610120527fb6d822d17fda4124b07443275cf4c0c7a344565aea96583647606a7090363e1a610140527fb2a025bd01a48ec596da52d788d89450d811ebe05b6f6faecd6a5ba1d863b464610160527f8b2a7dbb1b2e1c57fe2e2540baba670bc7497f31e577261f7e960a2bb1bc2d4b610180527fb97e5576000000000000000000000000000000000000000000000000000000006101a0527f00fb5517000000000000000000000000000000000000000000000000000000006101c0527f00000253000000000000000000000000000000000000000000000000000000006101e0527f0001d4c000000000000000000000000000000000000000000000000000000000610200527f000000010000000000000000000000008fe623962f78d21647d6b21d171b6192610220527fedf04e9300000000000000000000000000000000000000000000000000000000610240526000600061024460007f000000000000000000000000000000000000000000000000000000000000000073271682deb8c4e0901d1a1550ad2e64d568e699095af161200052611fe05173715bcf849e9612f69a8ae75db25a7cff387acc613103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000002ba1bb57a5d4000'
  says: 'Chainlink''s callback pays the stored player 0.1965 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xd13b46290f61db3e6638be2746e88f0c04ab883f'
  data: '0x00000000'
  from: '0xd13b46290f61db3e6638be2746e88f0c04ab883f'
  at: 16471322
  override:
    '0xd13b46290f61db3e6638be2746e88f0c04ab883f':
      code: '0x36600557005b73715bcf849e9612f69a8ae75db25a7cff387acc6131611fe0527faf198b9780669c08119feabc584750f30c95437c6fb3d5d3938390b47b4f673e610000527fb1a1f98eabbef34cdaf65298ae1b1ee7ffc77093e3ceb770a5b81ce73c8f20a1610020527ff0295172012cf5bbef8db3d592b6b35aee34f2e46e911cfecdc4a36f8560cc96610040527fcc4ae5d135b9cf769e1403f11c8f54287c5f15e16a828962a24ad2aad1383045610060527f6c0934ab7d6996f2ad92bf4b27affc8220c1fce3c7add456b7803407f63af946610080527f7877d9e1387c10c123aeb89a2e33f2b85e3f52b197add62d0f5e6ec8300df1a06100a0527f9dd326dd8f8f1293b8f530c15df49c75a3041dc7664bac65df07b9b0f66e06896100c0527fa627a8cd000000000000000000000000dc6ace692c847a6328d27048a4285b1a6100e0527fced2a66fa16e02dd557e8e99d1019637be44fa42fd59725696ec7cbbc8e47d29610100527f37ae72297a95356f297d6862bbe713efefe15a6bbf7587dacf97c8e2f6b5f55d610120527fb6d822d17fda4124b07443275cf4c0c7a344565aea96583647606a7090363e1a610140527fb2a025bd01a48ec596da52d788d89450d811ebe05b6f6faecd6a5ba1d863b464610160527f8b2a7dbb1b2e1c57fe2e2540baba670bc7497f31e577261f7e960a2bb1bc2d4b610180527fb97e5576000000000000000000000000000000000000000000000000000000006101a0527f00fb5517000000000000000000000000000000000000000000000000000000006101c0527f00000253000000000000000000000000000000000000000000000000000000006101e0527f0001d4c000000000000000000000000000000000000000000000000000000000610200527f000000010000000000000000000000008fe623962f78d21647d6b21d171b6192610220527fedf04e9300000000000000000000000000000000000000000000000000000000610240526000600061024460007f000000000000000000000000000000000000000000000000000000000000000073271682deb8c4e0901d1a1550ad2e64d568e699095af161200052611fe05173715bcf849e9612f69a8ae75db25a7cff387acc613103612020526040612000f3'
    '0x715bcf849e9612f69a8ae75db25a7cff387acc61':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: settings
  storage: '0x8fe623962f78d21647d6b21d171b6192edf04e93'
  slot: '0x2'
  is: '0x00000000000002530001d4c0514910771af9ca656af840dff83e8264ecf986ca'
  says: 'subscription id 595 (0x253) is stored beside the LINK address'
  for: [evidence-2, notes]
- id: owner
  storage: '0x8fe623962f78d21647d6b21d171b6192edf04e93'
  slot: '0x0'
  is: '0x0000000000000000000000007ad29662bd61ec1637bc81409e3b8ff19fa0c5fc'
  says: 'the owner is 0x7ad29662'
  for: [evidence-2, notes]
- id: no-subscription
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  fn: getSubscription(uint64)(uint96,uint64,address,address[])
  args: [595]
  reverts: true
  says: 'subscription 595 no longer exists'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x8fe623962f78d21647d6b21d171b6192edf04e93']
  is: 400000000000000
  says: 'the contract holds 0.0004 ETH'
  for: [evidence-2, whose, notes]
- id: minbet-src
  source: '0x8fe623962f78d21647d6b21d171b6192edf04e93'
  file: CoinFlip.sol
  line: 442
  has: 'uint private minBetAmount = 0.01 ether;'
  says: 'the smallest bet is 0.01 ETH'
  for: [notes]
- id: set-sub
  source: '0x8fe623962f78d21647d6b21d171b6192edf04e93'
  file: CoinFlip.sol
  line: 548
  has: 'subscriptionId = _subscriptionId;'
  says: 'the owner''s setContractSettings sets the subscription'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29e26-699c-76e3-beaf-c64f7d5f23fa, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: push-plain/push-coded show the checked send pays the stored player and reverts once it has code; subscription 595 is gone, the least bet is 0.01 ETH (line 442), and the owner can set a subscription."
  claims: "cb35765e124b7fccb3dd31681e5aef7cb20d00a50d1367a39afc58539037ccd9"
related: []
---

## What happens

CoinFlip takes bets in ETH and pays a winner almost double. Only Chainlink's callback pays, with a send that must succeed. If the player's account has code that can't take the 2,300-gas stipend, the callback fails and is not repeated, and the win and the stake stay with the house.

## Evidence

- [checkResult](https://etherscan.io/address/0x8fe623962f78d21647d6b21d171b6192edf04e93#code) runs only in Chainlink's callback; it pays the player stored for the bet and reverts when the send fails.
- [The contract](https://etherscan.io/address/0x8fe623962f78d21647d6b21d171b6192edf04e93#code) holds 0.0004 ETH; its last win was in block 16,471,323. To reopen it, the owner needs a new Chainlink subscription and ETH.

## Reviewer notes

### Mechanism

bet, open to any account, asks Chainlink VRF v2 for a number and stores the player and its choice (line 490). The callback pays a win (line 521) inside a require. The coordinator only records whether the callback succeeded, so a refused win is never paid.

The owner's path: withdraw sends any amount to the owner. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.0004 ETH. The VRF v2 coordinator still answers (its last fulfilment was in block 26,428,818). Dormant: subscription 595 no longer exists, and a bet needs a balance of twice its size (the least bet is 0.01 ETH). The owner 0x7ad29662 can set a new subscription with setContractSettings (line 548), and the contract can be funded by any account.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 16,471,323), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim or refund by the player: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4547: filed as a candidate under PQ-40 from a scan of games whose payout runs only in an oracle's callback.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
