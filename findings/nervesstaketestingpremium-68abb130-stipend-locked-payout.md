---
id: nervesstaketestingpremium-68abb130-stipend-locked-payout
format: 2
title: 'Nerves staking pays its ETH bonus only by a transfer its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner pays the bonus, by transfer; one coded staker makes the run revert for everyone behind it too.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x68abb13046027b64fdf5a9dde00f783df7e697ec"
  name: "NervesStakeTestingPremium"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x68abb13046027b64fdf5a9dde00f783df7e697ec#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 750
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or let stakers claim; until then the owner can withdraw the ETH and pay the stakers by hand.'
evidence_level: source
checks:
- id: record
  source: '0x68abb13046027b64fdf5a9dde00f783df7e697ec'
  file: NervesStakeTestingPremium.sol
  line: 151
  has: 'usersList.push(msg.sender);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x68abb13046027b64fdf5a9dde00f783df7e697ec'
  file: NervesStakeTestingPremium.sol
  line: 232
  has: 'currentUser.user.transfer(EthToSend);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x1763607f391032b9716197e8472c8eabb6871d4e0addc05fcea41f496481adcc'
  to: '0x68abb13046027b64fdf5a9dde00f783df7e697ec'
  ok: true
  says: 'the real payout, in block 6,570,398'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x48f86e4990874ddea47b26c24e4c06dedc55fd3b'
  data: '0x00000000'
  from: '0x48f86e4990874ddea47b26c24e4c06dedc55fd3b'
  at: 6570397
  override:
    '0x48f86e4990874ddea47b26c24e4c06dedc55fd3b':
      code: '0x3415600657005b73d7ed8035886466818e7b03623d000ee087682cde31611fe0527f433a60d800000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000000000000000007368abb13046027b64fdf5a9dde00f783df7e697ec5af161200052611fe05173d7ed8035886466818e7b03623d000ee087682cde3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000002c68af0bb140000'
  says: 'the owner''s MultiSendEth pays a stored staker 0.2 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x48f86e4990874ddea47b26c24e4c06dedc55fd3b'
  data: '0x00000000'
  from: '0x48f86e4990874ddea47b26c24e4c06dedc55fd3b'
  at: 6570397
  override:
    '0x48f86e4990874ddea47b26c24e4c06dedc55fd3b':
      code: '0x3415600657005b73d7ed8035886466818e7b03623d000ee087682cde31611fe0527f433a60d800000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000000000000000007368abb13046027b64fdf5a9dde00f783df7e697ec5af161200052611fe05173d7ed8035886466818e7b03623d000ee087682cde3103612020526040612000f3'
    '0xd7ed8035886466818e7b03623d000ee087682cde':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x68abb13046027b64fdf5a9dde00f783df7e697ec']
  is: 500000000000000000
  says: 'the contract holds 0.5 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiSendEth is owner-only and pays stakers by transfer; push pays 0.2 ETH and one coded staker reverts the run; 0.5 ETH held; owner can withdraw."
  claims: "1e2da8369fa1c2d7ecb267a0991b3b705c1190a9d81fb627cbd5e763d37faf81"
related: []
---

## What happens

Holders stake tokens here, and the owner's MultiSendEth call pays them an ETH bonus one after another with transfer. If one staker's account has code that can't take the 2,300-gas stipend, the run reverts at that staker, and nobody after it can be paid.

## Evidence

- [MultiSendEth](https://etherscan.io/address/0x68abb13046027b64fdf5a9dde00f783df7e697ec#code) is for the owner alone; it pays the stored stakers in order with transfer, so one refusal reverts the run.
- [The contract](https://etherscan.io/address/0x68abb13046027b64fdf5a9dde00f783df7e697ec#code) holds 0.5 ETH. Its owner can withdraw ETH to itself and pay by hand, but nothing obliges it.

## Reviewer notes

### Mechanism

Deposit stores msg.sender in usersList (line 151). SetEthBonus sets the bonus; MultiSendEth, only for the owner, walks the list from indexOfEthSent and sends each eligible staker its share (line 232). A refusal reverts the run, and since the list has no way to skip an entry, the stakers behind it are blocked as well. Staked tokens are withdrawn by their holders and are not affected.

The owner's path: WithdrawETH(amount), whole ETH to the owner. Nothing obliges the owner, so this does not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 0.5 ETH. The last run was in block 6,570,398 (October 2018). Dormant: the owner has to run it again.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 6,570,398), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the staker can make: none for the ETH bonus.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
