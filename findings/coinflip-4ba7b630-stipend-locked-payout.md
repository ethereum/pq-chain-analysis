---
id: coinflip-4ba7b630-stipend-locked-payout
format: 2
title: 'Coinflip pays wins only by a transfer in the oracle''s callback'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the oracle''s callback pays a win, by transfer, and it runs once; a coded winner loses its win and its stake.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4ba7b6308f79e9574f93bc8a3788e57ad71e0493"
  name: "Coinflip"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4ba7b6308f79e9574f93bc8a3788e57ad71e0493#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3fef05b96f9ac44532a080ed63b29166522b93a2"
value:
  usd: 150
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
  source: '0x4ba7b6308f79e9574f93bc8a3788e57ad71e0493'
  file: contracts/Coinflip.sol
  line: 78
  has: 'requestIdToBet[requestId] = Bet(msg.sender, msg.value, bet);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x4ba7b6308f79e9574f93bc8a3788e57ad71e0493'
  file: contracts/Coinflip.sol
  line: 92
  has: 'payable(playerBet.player).transfer(betAmountWithoutFees * 2);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x69380091fabd86297cee87ef9a3c40c38859c2ebf386b0b9bfc847dd3f04b06d'
  to: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  ok: true
  says: 'the real payout, in block 15,341,505'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x7420f4822aec6ef7599a1d36833f594d92242f6d'
  data: '0x00000000'
  from: '0x7420f4822aec6ef7599a1d36833f594d92242f6d'
  at: 15341504
  override:
    '0x7420f4822aec6ef7599a1d36833f594d92242f6d':
      code: '0x36600557005b73b328c8105f5603fc18c5797255e4fead975d5cfd31611fe0527faf198b97205fd9881382b34e2377efe1bb17d17da31765a7532f900d6019f52f610000527fc41bafe171d628425b111f7dd72c6d90be447d5e729be8ce2c39efd74a57d5f0610020527f350455cbfa25516fac1e9d0c33d1e3c76901dbdc1b2317273b8a7b43377230c3610040527f5f59d0b3774f587cb6fc3370e0335122e469c2adff9a63acb53fe8c729b90a9c610060527f70087b5bd2908afcc2a889c09b83304f09d701ba017b404865638ea898fd1c04610080527f1a71a7f7df50deb98fd6f6a2b8fbcbaa8950457e2668c3e29c79ab6d363218246100a0527fab44fd8ebdbe79d735f0b5b431374dc1d094cb59fc57cc78aa282359836140886100c0527f84fa4b3f00000000000000000000000079fee308994edb3fb96b728ff02d67b86100e0527f4f4bcbd7410302ae5e635aaaa872ba9d421e7477fffe0a4910ba0d861c9de0a3610100527f09c259defbf89a67cf192de9072cdc581cb115487b8428ac617c9824bbb236e4610120527fdee3f7415244aaf6b5d591ee2e336a50315bdd32a81c7258272d8d948e6e0574610140527f2db5f0a80c138a82dfc8ddff9f44f4dc55f7a92fa03ddd5d6edb909fed36e29b610160527f827b9d9c152ca71be59f2a358e2342d579c4667e1a5a021e51750fc5175a19c0610180527fd05e02d3000000000000000000000000000000000000000000000000000000006101a0527f00ea17bd000000000000000000000000000000000000000000000000000000006101c0527f000000f2000000000000000000000000000000000000000000000000000000006101e0527f000186a000000000000000000000000000000000000000000000000000000000610200527f000000010000000000000000000000004ba7b6308f79e9574f93bc8a3788e57a610220527fd71e049300000000000000000000000000000000000000000000000000000000610240526000600061024460007f000000000000000000000000000000000000000000000000000000000000000073271682deb8c4e0901d1a1550ad2e64d568e699095af161200052611fe05173b328c8105f5603fc18c5797255e4fead975d5cfd3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000041ae488648f80000'
  says: 'Chainlink''s callback pays the stored player 4.7328 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x7420f4822aec6ef7599a1d36833f594d92242f6d'
  data: '0x00000000'
  from: '0x7420f4822aec6ef7599a1d36833f594d92242f6d'
  at: 15341504
  override:
    '0x7420f4822aec6ef7599a1d36833f594d92242f6d':
      code: '0x36600557005b73b328c8105f5603fc18c5797255e4fead975d5cfd31611fe0527faf198b97205fd9881382b34e2377efe1bb17d17da31765a7532f900d6019f52f610000527fc41bafe171d628425b111f7dd72c6d90be447d5e729be8ce2c39efd74a57d5f0610020527f350455cbfa25516fac1e9d0c33d1e3c76901dbdc1b2317273b8a7b43377230c3610040527f5f59d0b3774f587cb6fc3370e0335122e469c2adff9a63acb53fe8c729b90a9c610060527f70087b5bd2908afcc2a889c09b83304f09d701ba017b404865638ea898fd1c04610080527f1a71a7f7df50deb98fd6f6a2b8fbcbaa8950457e2668c3e29c79ab6d363218246100a0527fab44fd8ebdbe79d735f0b5b431374dc1d094cb59fc57cc78aa282359836140886100c0527f84fa4b3f00000000000000000000000079fee308994edb3fb96b728ff02d67b86100e0527f4f4bcbd7410302ae5e635aaaa872ba9d421e7477fffe0a4910ba0d861c9de0a3610100527f09c259defbf89a67cf192de9072cdc581cb115487b8428ac617c9824bbb236e4610120527fdee3f7415244aaf6b5d591ee2e336a50315bdd32a81c7258272d8d948e6e0574610140527f2db5f0a80c138a82dfc8ddff9f44f4dc55f7a92fa03ddd5d6edb909fed36e29b610160527f827b9d9c152ca71be59f2a358e2342d579c4667e1a5a021e51750fc5175a19c0610180527fd05e02d3000000000000000000000000000000000000000000000000000000006101a0527f00ea17bd000000000000000000000000000000000000000000000000000000006101c0527f000000f2000000000000000000000000000000000000000000000000000000006101e0527f000186a000000000000000000000000000000000000000000000000000000000610200527f000000010000000000000000000000004ba7b6308f79e9574f93bc8a3788e57a610220527fd71e049300000000000000000000000000000000000000000000000000000000610240526000600061024460007f000000000000000000000000000000000000000000000000000000000000000073271682deb8c4e0901d1a1550ad2e64d568e699095af161200052611fe05173b328c8105f5603fc18c5797255e4fead975d5cfd3103612020526040612000f3'
    '0xb328c8105f5603fc18c5797255e4fead975d5cfd':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: subscription
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  fn: getSubscription(uint64)(uint96,uint64,address,address[])
  args: [242]
  is: [53413123835283174845, 31, '0x3fef05b96f9ac44532a080ed63b29166522b93a2', ['0x6607eb516b2c0baee69cd34983c89661cd69c56e', '0x4ba7b6308f79e9574f93bc8a3788e57ad71e0493']]
  says: 'the subscription holds 53.4131 LINK and serves this contract'
  for: [evidence-2, notes]
- id: active
  call: '0x4ba7b6308f79e9574f93bc8a3788e57ad71e0493'
  fn: _isGameActive()(bool)
  is: true
  says: 'the game takes bets'
  for: [evidence-2, notes]
- id: minbet
  call: '0x4ba7b6308f79e9574f93bc8a3788e57ad71e0493'
  fn: minBetAmount()(uint256)
  is: 10000000000000000
  says: 'the smallest bet is 0.01 ETH'
  for: [evidence-2]
- id: vault
  call: '0x4ba7b6308f79e9574f93bc8a3788e57ad71e0493'
  fn: VAULT()(address)
  is: '0xb328c8105f5603fc18c5797255e4fead975d5cfd'
  says: 'the fee goes to VAULT'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x4ba7b6308f79e9574f93bc8a3788e57ad71e0493']
  is: 99747199402539274
  says: 'the contract holds 0.0997 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: push-plain/push-coded show the VRF v2 callback pays the stored player 4.7328 ETH by transfer and pays nothing once it has code; subscription 242 is funded and the coordinator still answers."
  claims: "fb40e835ef9743f671c6b95736ebb86adb834b83b6a0165a75fbd184d0268fd5"
related: []
---

## What happens

Coinflip takes bets in ETH and doubles a winning one. Only Chainlink's callback pays the win, with transfer. If the player's account has code that can't take the 2,300-gas stipend, the callback fails and is not repeated. The bet stays in the contract, and the player can't bet again.

## Evidence

- [fulfillRandomWords](https://etherscan.io/address/0x4ba7b6308f79e9574f93bc8a3788e57ad71e0493#code) can be sent only by Chainlink's coordinator and pays the player stored for the bet with transfer.
- [The contract](https://etherscan.io/address/0x4ba7b6308f79e9574f93bc8a3788e57ad71e0493#code) holds 0.0997 ETH, bets are open from 0.01 ETH, and its Chainlink subscription is funded.

## Reviewer notes

### Mechanism

requestCoinflip, open to anyone while the game is active, asks Chainlink VRF v2 for a number and stores the player, the bet and its side (line 78). The callback pays a win (line 92), then a fee to VAULT, clears the bet and frees the player for the next one. The coordinator only records whether the callback succeeded, so after a refusal the bet stays stored for good, coinFlipsInProgress keeps the player out, and pendingPayouts keeps the win reserved.

The code has no withdrawal for the owner, so nothing else moves the ETH. At the block: balance 0.0997 ETH, game active, subscription 242 funded. The VRF v2 coordinator still answers (its last fulfilment was in block 26,428,818). The replayed win was in block 15,341,505; its player is also the VAULT account, so the call pays it twice. Dormant: a bet brings the next payout.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 15,341,505), with a stand-in at its sender's address: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim or refund by the player: none.
- Ruled out: an owner rescue: the owner can only change settings.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4547: filed as a candidate under PQ-40 from a scan of games whose payout runs only in an oracle's callback.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
