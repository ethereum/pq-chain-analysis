---
id: revolution-3f4c235e-stipend-locked-payout
format: 2
title: 'Second Revolution fund pays investors only by sends its admin triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Only an admin key pays dividends, by unchecked send; a coded investor''s dividend is skipped and not owed later.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3f4c235e368205e6faf631aa93f325f38ef05b58"
  name: "Revolution"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3f4c235e368205e6faf631aa93f325f38ef05b58#code
  proxy_of:
  copies: 2
  family: '0x453c224457ce1d40024884e1d8384bee6ad1261b9a12f1bcd9ddbe1b85b905b8'
  upgradeable: "no"
  admin:
value:
  usd: 37
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Take dividends before an investor''s account takes code that refuses 2,300 gas; only an admin can open the investors'' own claim.'
evidence_level: source
checks:
- id: record
  source: '0x3f4c235e368205e6faf631aa93f325f38ef05b58'
  file: Revolution.sol
  line: 463
  has: 'function doInvest(address[3] refs) public payable notOnPause balanceChanged {'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x3f4c235e368205e6faf631aa93f325f38ef05b58'
  file: Revolution.sol
  line: 581
  has: 'if (addr.send(value)) emit LogPayDividends(addr, now, value);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x4c1e7c2a6a63e547bad28179ab6890a3186f4f13'
  data: '0x00000000'
  from: '0x4c1e7c2a6a63e547bad28179ab6890a3186f4f13'
  override:
    '0x4c1e7c2a6a63e547bad28179ab6890a3186f4f13':
      code: '0x36600557005b730dc0f74b1b92d257539f1baf7363be9175cdb75f31611fe0527f63bd1d4a00000000000000000000000000000000000000000000000000000000610000526000600061000460007f0000000000000000000000000000000000000000000000000000000000000000733f4c235e368205e6faf631aa93f325f38ef05b585af161200052611fe051730dc0f74b1b92d257539f1baf7363be9175cdb75f3103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000012edc9ab5d000'
  says: 'the admin''s payout pays investor 0x0dc0f74b 0.0003 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x4c1e7c2a6a63e547bad28179ab6890a3186f4f13'
  data: '0x00000000'
  from: '0x4c1e7c2a6a63e547bad28179ab6890a3186f4f13'
  override:
    '0x4c1e7c2a6a63e547bad28179ab6890a3186f4f13':
      code: '0x36600557005b730dc0f74b1b92d257539f1baf7363be9175cdb75f31611fe0527f63bd1d4a00000000000000000000000000000000000000000000000000000000610000526000600061000460007f0000000000000000000000000000000000000000000000000000000000000000733f4c235e368205e6faf631aa93f325f38ef05b585af161200052611fe051730dc0f74b1b92d257539f1baf7363be9175cdb75f3103612020526040612000f3'
    '0x0dc0f74b1b92d257539f1baf7363be9175cdb75f':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: mode
  call: '0x3f4c235e368205e6faf631aa93f325f38ef05b58'
  fn: paymode()(uint8)
  is: 0
  says: 'the contract is in push mode'
  for: [what, justification, notes]
- id: no-payout
  call: '0x3f4c235e368205e6faf631aa93f325f38ef05b58'
  fn: latestPayout()(uint256)
  is: 0
  says: 'no payout has run'
  for: [notes]
- id: count
  call: '0x3f4c235e368205e6faf631aa93f325f38ef05b58'
  fn: investorsNumber()(uint256)
  is: 2
  says: 'two investors are stored'
  for: [evidence-2, notes]
- id: inv
  call: '0x3f4c235e368205e6faf631aa93f325f38ef05b58'
  fn: investorInfo(address)(uint256,uint256,uint256,bool)
  args: ['0x0dc0f74b1b92d257539f1baf7363be9175cdb75f']
  is: [10000000000000000, 0, 0, False]
  says: 'investor 0x0dc0f74b has a stake of 0.01 ETH'
  for: [evidence-2, whose, notes]
- id: inv-admin
  call: '0x3f4c235e368205e6faf631aa93f325f38ef05b58'
  fn: investorInfo(address)(uint256,uint256,uint256,bool)
  args: ['0x4c1e7c2a6a63e547bad28179ab6890a3186f4f13']
  is: [20000000000000000, 0, 0, False]
  says: 'the admin has a stake of 0.02 ETH'
  for: [evidence-2, notes]
- id: payout-other
  call: '0x3f4c235e368205e6faf631aa93f325f38ef05b58'
  data: '0x63bd1d4a'
  from: '0x0dc0f74b1b92d257539f1baf7363be9175cdb75f'
  reverts_with: 'access denied'
  says: 'an investor cannot run payout itself'
  for: [evidence-1, justification]
- id: claim
  call: '0x3f4c235e368205e6faf631aa93f325f38ef05b58'
  fn: getMyDividends()
  from: '0x0dc0f74b1b92d257539f1baf7363be9175cdb75f'
  reverts: true
  says: 'an investor cannot claim in push mode'
  for: [what, evidence-1, justification, notes]
- id: payee-code
  code: '0x0dc0f74b1b92d257539f1baf7363be9175cdb75f'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x3f4c235e368205e6faf631aa93f325f38ef05b58']
  is: 24900000000000000
  says: 'the contract holds 0.0249 ETH'
  for: [evidence-2, whose, notes]
- id: same-size
  code: '0x3f4c235e368205e6faf631aa93f325f38ef05b58'
  is: contract
  bytes: 12435
  says: 'the runtime code is 12,435 bytes'
  for: [notes]
- id: twin-size
  code: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  is: contract
  bytes: 12435
  says: 'the carded twin 0x311f7138''s runtime code is also 12,435 bytes'
  for: [notes]
- id: twin-run
  bytecode: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  has: '900360840190fd5b426001555b60025460048054604080517f949d225d000000'
  says: 'the twin''s code has this contract''s 32 bytes at offset 6,217'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: same code as confirmed Revolution 0x311f7138 (checked); payout needs an admin rank and pays by unchecked send (581); own claim only in pull mode"
  claims: "47d03ed50c475fdc3f15f37331219e187aafa736704fce117c855c0cce13a3cb"
related: []
---

## What happens

Revolution takes deposits and promises investors 3.33 percent of their stake per payout. In push mode, which it is in, only an admin key pays, by send, and an investor cannot claim. If an investor's account has code that can't take the 2,300-gas stipend, its dividend is skipped and stays.

## Evidence

- [payout](https://etherscan.io/address/0x3f4c235e368205e6faf631aa93f325f38ef05b58#code) needs an admin rank and pays each investor by a send whose failure is ignored; the investor's own claim works only in pull mode.
- [The contract](https://etherscan.io/address/0x3f4c235e368205e6faf631aa93f325f38ef05b58#code) holds 0.0249 ETH for two investors: 0x0dc0f74b, with a stake of 0.01 ETH, and the admin itself, with 0.02 ETH.

## Reviewer notes

### Mechanism

A deposit stores the sender's value. In push mode, payout (from line 507) needs the Payout or Full rank: each round pays every stored investor 3.33 percent of its value by send whose failure is ignored (line 581). A skipped dividend is not owed later. The investor's own claim, getMyDividends, works only in pull mode, and only an admin can switch to it. Contract 0x311f7138 runs the same code and has a card of its own.

At the block: push mode, no payout yet, balance 0.0249 ETH. The admin 0x4c1e7c2a deployed the contract. Dormant since October 2018: the admin has to act.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Same code as 0x311f7138, already carded: both runtimes are 12,435 bytes and share the 32 bytes at offset 6,217; the full code hashes match at the block.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: an investor's own claim: it reverts in push mode.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40; the contract runs the same code as one already carded.
- 2026-12-22: #4529: same-code claim backed by checks: both runtimes' sizes and a 32-byte run of this code in the carded twin's; the full code hashes match at the block.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
