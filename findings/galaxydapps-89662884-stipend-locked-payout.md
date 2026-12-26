---
id: galaxydapps-89662884-stipend-locked-payout
format: 2
title: 'A referrer''s code blocks its referrals'' withdrawals from GALAXYDAPPS'
status: confirmed
severity: INFORMATIONAL
justification: 'Each withdrawal pays up to 20 referrers and reverts if one refuses; a coded referrer locks its referrals'' ETH.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x89662884c475ba871bb6bd74db9335c358a99926"
  name: "GALAXYDAPPS"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x89662884c475ba871bb6bd74db9335c358a99926#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Before a referrer''s account takes code that can''t take 2,300 gas, its referrals should withdraw what they are owed.'
evidence_level: source
checks:
- id: record
  source: '0x89662884c475ba871bb6bd74db9335c358a99926'
  file: GALAXYDAPPS.sol
  line: 120
  has: 'users[msg.sender].referrerID = _referrerID;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x89662884c475ba871bb6bd74db9335c358a99926'
  file: GALAXYDAPPS.sol
  line: 462
  has: 'sent = address(uint160(referer)).send(level_price_local);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0xdcb0aeadfdb2d389a9e26780044b8dc9b9658cd9e1e86b44394fa4f85e161380'
  to: '0x89662884c475ba871bb6bd74db9335c358a99926'
  ok: true
  says: 'the real payout, in block 26,106,404'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x484d53d8c83bf031aeee91f42ae17583a9124c8d'
  data: '0x00000000'
  from: '0x484d53d8c83bf031aeee91f42ae17583a9124c8d'
  at: 26106403
  override:
    '0x484d53d8c83bf031aeee91f42ae17583a9124c8d':
      code: '0x36600557005b73d642ccf8b4686cd28c51dbefe1b7f779114695bc31611fe0527f6ebd464300000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000000000000000007389662884c475ba871bb6bd74db9335c358a999265af161200052611fe05173d642ccf8b4686cd28c51dbefe1b7f779114695bc3103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000001661d10e15c000'
  says: 'a member''s withdrawal pays its referrer 0.0063 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x484d53d8c83bf031aeee91f42ae17583a9124c8d'
  data: '0x00000000'
  from: '0x484d53d8c83bf031aeee91f42ae17583a9124c8d'
  at: 26106403
  override:
    '0x484d53d8c83bf031aeee91f42ae17583a9124c8d':
      code: '0x36600557005b73d642ccf8b4686cd28c51dbefe1b7f779114695bc31611fe0527f6ebd464300000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000000000000000007389662884c475ba871bb6bd74db9335c358a999265af161200052611fe05173d642ccf8b4686cd28c51dbefe1b7f779114695bc3103612020526040612000f3'
    '0xd642ccf8b4686cd28c51dbefe1b7f779114695bc':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0xd642ccf8b4686cd28c51dbefe1b7f779114695bc'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x89662884c475ba871bb6bd74db9335c358a99926']
  is: 2799092944875864
  says: 'the contract holds 0.0028 ETH'
  for: [evidence-2, whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawROI calls payReferral, which sends to each referrer (462) and reverts on failure (476, corrected); no skip or referrer change; push runs back it"
  claims: "4132f447a1494e74c576f2f19ebfde592e3966e1783f5d0681b22baf9a2dcab1"
related: []
---

## What happens

GALAXYDAPPS pays its members daily returns on what they put in. A member's withdrawal also pays a commission to the referrers above it with send, and reverts if one fails. If a referrer's account has code that can't take the 2,300-gas stipend, none of the members below it can withdraw.

## Evidence

- [payReferral](https://etherscan.io/address/0x89662884c475ba871bb6bd74db9335c358a99926#code) sends each referrer its commission and reverts the member's whole withdrawal when a send fails.
- [The contract](https://etherscan.io/address/0x89662884c475ba871bb6bd74db9335c358a99926#code) holds 0.0028 ETH. A member's withdrawal last paid referrers in block 26,106,404.

## Reviewer notes

### Mechanism

join stores each member's referrer, which can't be changed. withdrawROI pays the member and then calls payReferral, which sends a commission to the referrer (line 462) and calls itself for the referrer above, up to 20 levels. When a send fails it reverts the withdrawal (line 476). A member can't skip a referrer, so its earnings stay in the contract until the referrer's account accepts the payment.

At the block: balance 0.0028 ETH; the replayed withdrawal was in block 26,106,404. 

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 26,106,404), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a withdrawal without the commission: none.
- Ruled out: a function that changes a member's referrer: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes in the 90 days to the block and hold less than 0.1 ETH.
- 2026-12-22: #4529: reworded: the revert is at line 476.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
