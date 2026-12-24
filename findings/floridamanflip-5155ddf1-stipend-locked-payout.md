---
id: floridamanflip-5155ddf1-stipend-locked-payout
format: 2
title: 'FloridaManFlip pays ETH wins only by a transfer in the oracle''s callback'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the oracle''s callback pays a win, by transfer, and it runs once; a coded winner loses its win and its stake.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5155ddf109c239dac6122365080dfc63e6d16d86"
  name: "FloridaManFlip"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5155ddf109c239dac6122365080dfc63e6d16d86#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc780e679b4ca9c9cc72b50a39e5ee06316af6d52"
value:
  usd: 7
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
  source: '0x5155ddf109c239dac6122365080dfc63e6d16d86'
  file: src/FloridaManFlip.sol
  line: 341
  has: 'player: payable(msg.sender),'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x5155ddf109c239dac6122365080dfc63e6d16d86'
  file: src/FloridaManFlip.sol
  line: 264
  has: 'payable(gameMapping[_gameId].player).transfer(gameMapping[_gameId].bet * 2);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0xee6c6dcdfa115a6843a6738325237adeae84bacb6f090e3384310e8b7f67394c'
  to: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  ok: true
  says: 'the real payout, in block 18,302,674'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xd13b46290f61db3e6638be2746e88f0c04ab883f'
  data: '0x00000000'
  from: '0xd13b46290f61db3e6638be2746e88f0c04ab883f'
  at: 18302673
  override:
    '0xd13b46290f61db3e6638be2746e88f0c04ab883f':
      code: '0x36600557005b73ada8ea7e37df676a2aa23132c56db49ffb27340c31611fe0527faf198b9780669c08119feabc584750f30c95437c6fb3d5d3938390b47b4f673e610000527fb1a1f98eabbef34cdaf65298ae1b1ee7ffc77093e3ceb770a5b81ce73c8f20a1610020527ff0295172d3f50552ef790e30693bf2e7b89a515c8c4f721b61c529657e87a3be610040527f9baf9a835729bb0fa7f88142b654a3d1a8baea275297d46d519c1387c78abbfb610060527fc358f60b25a525fec3e983b5187ad04f9772462da37012492ae3838fc0af7f48610080527fb7e27d630d184202e114f96e4600df3f4098210117eef25ac61adead886ecc0d6100a0527f9a0f1d84ab0173a964934e9c30a18df9c354315ca4a6953e4c3f87a5555606846100c0527ff3a415f8000000000000000000000000e3f9dddb29c95d75104e7e3eee9284c66100e0527f97767a554723d7a19a512938227d12a2c5767132b4678bfc4e2455274f67eb91610100527f9777cfa2c85306e52e81760f0e2739324fd2956d938e9d89b4d14bb524dd2499610120527f82bc14fddbeabaa39035a31a8b3c5d18d708d9696d034ee5bf870bf84d16732d610140527f5926ed37bb0de3c2594a07112c197eecbf723306b992f827270a3a6733720cb5610160527f987f15875c3fbd215929231d2a5593b71b1cf5b5832c4c453ca74c1365dbf5a8610180527f245fc0be000000000000000000000000000000000000000000000000000000006101a0527f011746ce000000000000000000000000000000000000000000000000000000006101c0527f0000034e000000000000000000000000000000000000000000000000000000006101e0527f00030d4000000000000000000000000000000000000000000000000000000000610200527f000000010000000000000000000000005155ddf109c239dac6122365080dfc63610220527fe6d16d8600000000000000000000000000000000000000000000000000000000610240526000600061024460007f000000000000000000000000000000000000000000000000000000000000000073271682deb8c4e0901d1a1550ad2e64d568e699095af161200052611fe05173ada8ea7e37df676a2aa23132c56db49ffb27340c3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000008a7d4fbac9a1a'
  says: 'Chainlink''s callback pays the stored player 0.0024 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xd13b46290f61db3e6638be2746e88f0c04ab883f'
  data: '0x00000000'
  from: '0xd13b46290f61db3e6638be2746e88f0c04ab883f'
  at: 18302673
  override:
    '0xd13b46290f61db3e6638be2746e88f0c04ab883f':
      code: '0x36600557005b73ada8ea7e37df676a2aa23132c56db49ffb27340c31611fe0527faf198b9780669c08119feabc584750f30c95437c6fb3d5d3938390b47b4f673e610000527fb1a1f98eabbef34cdaf65298ae1b1ee7ffc77093e3ceb770a5b81ce73c8f20a1610020527ff0295172d3f50552ef790e30693bf2e7b89a515c8c4f721b61c529657e87a3be610040527f9baf9a835729bb0fa7f88142b654a3d1a8baea275297d46d519c1387c78abbfb610060527fc358f60b25a525fec3e983b5187ad04f9772462da37012492ae3838fc0af7f48610080527fb7e27d630d184202e114f96e4600df3f4098210117eef25ac61adead886ecc0d6100a0527f9a0f1d84ab0173a964934e9c30a18df9c354315ca4a6953e4c3f87a5555606846100c0527ff3a415f8000000000000000000000000e3f9dddb29c95d75104e7e3eee9284c66100e0527f97767a554723d7a19a512938227d12a2c5767132b4678bfc4e2455274f67eb91610100527f9777cfa2c85306e52e81760f0e2739324fd2956d938e9d89b4d14bb524dd2499610120527f82bc14fddbeabaa39035a31a8b3c5d18d708d9696d034ee5bf870bf84d16732d610140527f5926ed37bb0de3c2594a07112c197eecbf723306b992f827270a3a6733720cb5610160527f987f15875c3fbd215929231d2a5593b71b1cf5b5832c4c453ca74c1365dbf5a8610180527f245fc0be000000000000000000000000000000000000000000000000000000006101a0527f011746ce000000000000000000000000000000000000000000000000000000006101c0527f0000034e000000000000000000000000000000000000000000000000000000006101e0527f00030d4000000000000000000000000000000000000000000000000000000000610200527f000000010000000000000000000000005155ddf109c239dac6122365080dfc63610220527fe6d16d8600000000000000000000000000000000000000000000000000000000610240526000600061024460007f000000000000000000000000000000000000000000000000000000000000000073271682deb8c4e0901d1a1550ad2e64d568e699095af161200052611fe05173ada8ea7e37df676a2aa23132c56db49ffb27340c3103612020526040612000f3'
    '0xada8ea7e37df676a2aa23132c56db49ffb27340c':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: subscription
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  fn: getSubscription(uint64)(uint96,uint64,address,address[])
  args: [846]
  is: [8566974472557687328, 4, '0xc780e679b4ca9c9cc72b50a39e5ee06316af6d52', ['0x900d669bc82d4ad79d1d00244ff6309323914ca5', '0x5155ddf109c239dac6122365080dfc63e6d16d86', '0x9f2170aaafa7242f3987978d70a4eadc32730e6e', '0x5ada779d7afd59989b34b9ec76dde75d3868a232']]
  says: 'the subscription holds 8.567 LINK and serves this contract'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x5155ddf109c239dac6122365080dfc63e6d16d86']
  is: 4875610799418661
  says: 'the contract holds 0.0049 ETH'
  for: [evidence-2, whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: push-plain/push-coded show the callback pays the stored player by transfer and pays nothing once it has code; subscription 846 is funded, the coordinator answers, and 4 of 7 requests were fulfilled."
  claims: "043b5c656bd449f0638ec2d3a31404d5697f1820f291d2eaf0577f22628b29ea"
related: []
---

## What happens

FloridaManFlip lets card holders bet ETH on a coin flip. Only Chainlink's callback pays a win, with transfer. If the player's account has code that can't take the 2,300-gas stipend, the callback fails and is not repeated, so the game never finishes and the stake stays in the contract.

## Evidence

- [fulfillRandomWords](https://etherscan.io/address/0x5155ddf109c239dac6122365080dfc63e6d16d86#code) can be sent only by Chainlink's coordinator and pays the stored player double its bet with transfer.
- [The contract](https://etherscan.io/address/0x5155ddf109c239dac6122365080dfc63e6d16d86#code) holds 0.0049 ETH, and its Chainlink subscription exists. The last ETH win was paid in block 18,302,674.

## Reviewer notes

### Mechanism

play, open to any account that hands in one of the game's cards, stores the player and the bet (line 341) and asks Chainlink VRF v2 for a number. The callback pays an ETH win (line 264) before it marks the game as finished. The coordinator only records whether the callback succeeded, so a refused win is never paid.

The owner's path: withdrawETH sends the whole balance to the developer and the owner. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.0049 ETH. Dormant: the last bet was in block 18,303,361 (October 2023). Subscription 846 holds 8.57 LINK and serves this contract; the VRF v2 coordinator still answers (its last fulfilment was in block 26,428,818). Of the 7 requests, 4 were fulfilled (three losses and a win in block 18,302,674) and 3 got no answer: one in block 18,302,474 before the win, and two after (blocks 18,303,297 and 18,303,361).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 18,302,674), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim or refund by the player: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4547: filed as a candidate under PQ-40 from a scan of games whose payout runs only in an oracle's callback.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
