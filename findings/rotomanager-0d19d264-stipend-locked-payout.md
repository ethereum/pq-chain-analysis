---
id: rotomanager-0d19d264-stipend-locked-payout
format: 2
title: 'RotoManager pays tournament prizes only by a transfer its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner releases a stake with its prize, by transfer; a coded player''s release reverts and nothing is paid.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0d19d264207a3afad4094f26b693ff5590361b0d"
  name: "RotoManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0d19d264207a3afad4094f26b693ff5590361b0d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 150
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or let players claim; a player should keep its account free of code that can''t take 2,300 gas until it is paid.'
evidence_level: source
checks:
- id: record
  source: '0x0d19d264207a3afad4094f26b693ff5590361b0d'
  file: RotoManager.sol
  line: 567
  has: 'function stake(uint256 _value, bytes32 _tournamentID) external stopInEmergency returns(bool successful) {'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x0d19d264207a3afad4094f26b693ff5590361b0d'
  file: RotoManager.sol
  line: 497
  has: '_user.transfer(_etherReward);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0xda2adec5e36971206166cec76434092ed35c00c11aa0cacb21994c642a0c8b50'
  to: '0x0d19d264207a3afad4094f26b693ff5590361b0d'
  ok: true
  says: 'the real payout, in block 8,678,932'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x37bf5fa7f48b9d3e19d57d2edd49d528a90c74ff'
  data: '0x00000000'
  from: '0x37bf5fa7f48b9d3e19d57d2edd49d528a90c74ff'
  at: 8678931
  override:
    '0x37bf5fa7f48b9d3e19d57d2edd49d528a90c74ff':
      code: '0x3415600657005b73b3ed5342191b302a209a1427ba2b2bee02752f7431611fe0527f7515b84a000000000000000000000000b3ed5342191b302a209a1427ba2b2bee610000527f02752f741caff20013b417e07559e679fe744b541bc06f24674cfee96f3ac129610020527fc75843de00000000000000000000000000000000000000000000000029a2241a610040527ff62c000000000000000000000000000000000000000000000000000000000000610060526000600061006460007f0000000000000000000000000000000000000000000000000000000000000000730d19d264207a3afad4094f26b693ff5590361b0d5af161200052611fe05173b3ed5342191b302a209a1427ba2b2bee02752f743103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000029a2241af62c0000'
  says: 'the owner''s releaseRoto pays the player 3 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x37bf5fa7f48b9d3e19d57d2edd49d528a90c74ff'
  data: '0x00000000'
  from: '0x37bf5fa7f48b9d3e19d57d2edd49d528a90c74ff'
  at: 8678931
  override:
    '0x37bf5fa7f48b9d3e19d57d2edd49d528a90c74ff':
      code: '0x3415600657005b73b3ed5342191b302a209a1427ba2b2bee02752f7431611fe0527f7515b84a000000000000000000000000b3ed5342191b302a209a1427ba2b2bee610000527f02752f741caff20013b417e07559e679fe744b541bc06f24674cfee96f3ac129610020527fc75843de00000000000000000000000000000000000000000000000029a2241a610040527ff62c000000000000000000000000000000000000000000000000000000000000610060526000600061006460007f0000000000000000000000000000000000000000000000000000000000000000730d19d264207a3afad4094f26b693ff5590361b0d5af161200052611fe05173b3ed5342191b302a209a1427ba2b2bee02752f743103612020526040612000f3'
    '0xb3ed5342191b302a209a1427ba2b2bee02752f74':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0x0d19d264207a3afad4094f26b693ff5590361b0d'
  slot: '0x3'
  is: '0x00000000000000000000000037bf5fa7f48b9d3e19d57d2edd49d528a90c74ff'
  says: 'the owner is 0x37bf5fa7'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x0d19d264207a3afad4094f26b693ff5590361b0d']
  is: 100000000000000013
  says: 'the contract holds 0.1 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: releaseRoto is owner-only and pays the player's prize by transfer; push pays 3 ETH and coded player reverts; 0.1 ETH held; no function returns it to the owner."
  claims: "a91e86c014917bac97aa1380fa1a832b47a92b169a9f7e96bbe94095780145cf"
related: []
---

## What happens

Players stake tokens on fantasy-sports tournaments here, and the owner's releaseRoto call returns a stake and sends the player its ETH prize with transfer. If the player's account has code that can't take the 2,300-gas stipend, the release reverts and the prize stays in the contract.

## Evidence

- [releaseRoto](https://etherscan.io/address/0x0d19d264207a3afad4094f26b693ff5590361b0d#code) is for the owner alone; it pays the player's ETH prize with transfer, so a refusal undoes the whole release.
- [The contract](https://etherscan.io/address/0x0d19d264207a3afad4094f26b693ff5590361b0d#code) holds 0.1 ETH. A tournament can close only after its whole ETH prize has been paid out.

## Reviewer notes

### Mechanism

stake records msg.sender's stake in a tournament (line 567). releaseRoto(user, tournament, reward), only for the owner and only for a user with an open stake there, releases the staked tokens and sends the reward (line 497). A refusal reverts all of it. The owner can release the same stake with no ETH, so the player gets its tokens back and loses the prize. closeTournament requires that no prize ETH is left, and no function returns the ETH to the owner.

At the block: balance 0.1 ETH, owner 0x37bf5fa7. The last release was in block 8,678,932 (October 2019). Dormant: only the owner opens tournaments and pays them.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 8,678,932), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the player can make: none.
- Ruled out: an owner rescue by hand: no function withdraws the ETH.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
