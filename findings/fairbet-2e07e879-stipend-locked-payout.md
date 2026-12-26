---
id: fairbet-2e07e879-stipend-locked-payout
format: 2
title: 'Fairbet pays returns only by a transfer its owner sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the owner pays returns, by transfer; a coded investor''s run reverts and its return is never paid.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2e07e87940f7ada5d49fe31c641fb57ae7b0a0c4"
  name: "Fairbet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2e07e87940f7ada5d49fe31c641fb57ae7b0a0c4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 440
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or let investors claim; an investor should keep its account free of code that can''t take 2,300 gas.'
evidence_level: source
checks:
- id: record
  source: '0x2e07e87940f7ada5d49fe31c641fb57ae7b0a0c4'
  file: Fairbet.sol
  line: 113
  has: 'userAddress = msg.sender;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x2e07e87940f7ada5d49fe31c641fb57ae7b0a0c4'
  file: Fairbet.sol
  line: 404
  has: 'address(uint160(userAddress)).transfer(_eth);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0xba987af4fda43d4dccfc95afaf10982a0053b4d4cde4145aafe7bca9b1dc3ccb'
  to: '0x2e07e87940f7ada5d49fe31c641fb57ae7b0a0c4'
  ok: true
  says: 'the real payout, in block 9,159,098'
  for: [evidence-1, notes]
- id: push-plain
  call: '0xf85cb8ab165a451896debdd8759e269278aff94d'
  data: '0x00000000'
  from: '0xf85cb8ab165a451896debdd8759e269278aff94d'
  at: 9159097
  override:
    '0xf85cb8ab165a451896debdd8759e269278aff94d':
      code: '0x3415600657005b73f9f1089ea3e2333f1e62195eefc4094b4094bec131611fe0527f51a8f1aa00000000000000000000000000000000000000000000000000000000610000527f0000000100000000000000000000000000000000000000000000000000000000610020527f0000000300000000000000000000000000000000000000000000000000000000610040527f0000000000000000000000000000000000000000000000000000000000000000610060526000600061006460007f0000000000000000000000000000000000000000000000000000000000000000732e07e87940f7ada5d49fe31c641fb57ae7b0a0c45af161200052611fe05173f9f1089ea3e2333f1e62195eefc4094b4094bec13103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000033602562ce7f0000'
  says: 'the owner''s sendAward pays a stored investor 3.702 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xf85cb8ab165a451896debdd8759e269278aff94d'
  data: '0x00000000'
  from: '0xf85cb8ab165a451896debdd8759e269278aff94d'
  at: 9159097
  override:
    '0xf85cb8ab165a451896debdd8759e269278aff94d':
      code: '0x3415600657005b73f9f1089ea3e2333f1e62195eefc4094b4094bec131611fe0527f51a8f1aa00000000000000000000000000000000000000000000000000000000610000527f0000000100000000000000000000000000000000000000000000000000000000610020527f0000000300000000000000000000000000000000000000000000000000000000610040527f0000000000000000000000000000000000000000000000000000000000000000610060526000600061006460007f0000000000000000000000000000000000000000000000000000000000000000732e07e87940f7ada5d49fe31c641fb57ae7b0a0c45af161200052611fe05173f9f1089ea3e2333f1e62195eefc4094b4094bec13103612020526040612000f3'
    '0xf9f1089ea3e2333f1e62195eefc4094b4094bec1':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x2e07e87940f7ada5d49fe31c641fb57ae7b0a0c4']
  is: 293747064635047806
  says: 'the contract holds 0.2937 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: sendAward is owner-only and pays stored investors by transfer; push pays and coded investor reverts; last payout 9,159,098; 0.2937 ETH held."
  claims: "dd186803bfb590bafee47844aea62153018b6bab896ee8bb9875b34da2c9441d"
related: []
---

## What happens

Fairbet, a 2019 scheme, credits investors with daily returns, and only its owner's sendAward call pays them out, with transfer. If an investor's account has code that can't take the 2,300-gas stipend, the run reverts, and the investor can't claim its return itself.

## Evidence

- [sendAward](https://etherscan.io/address/0x2e07e87940f7ada5d49fe31c641fb57ae7b0a0c4#code) is for the owner alone; it pays each stored investor with transfer, so a refusal reverts the whole run.
- [The contract](https://etherscan.io/address/0x2e07e87940f7ada5d49fe31c641fb57ae7b0a0c4#code) holds 0.2937 ETH. Its last payout was in block 9,159,098.

## Reviewer notes

### Mechanism

invest stores msg.sender as the user (line 113). countShareAndRecommendedAward adds up returns; sendAward(start, end, times), only for the owner, walks the stored users and pays each through a transfer (line 404). A refusal reverts the run; the owner can run the ranges around that user, whose return then stays unpaid.

At the block: balance 0.2937 ETH. The last payout, in block 9,159,098 (December 2019), was sent by 0xf85cb8ab. Dormant: the owner has to run it again.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 9,159,098), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim only the investor can make: none.
- Ruled out: an owner rescue by hand: sendMoneyToUser2 pays any address, but only within five days of the start.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
