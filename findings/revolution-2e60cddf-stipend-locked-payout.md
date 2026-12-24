---
id: revolution-2e60cddf-stipend-locked-payout
format: 2
title: 'Revolution pays investors only by sends its operator makes'
status: confirmed
severity: INFORMATIONAL
justification: 'While payouts are pushed, only the operator pays, by unchecked send; a coded investor''s share is skipped for good.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2e60cddf69ff99bee7e01e51b8b529dcd15c219a"
  name: "Revolution"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2e60cddf69ff99bee7e01e51b8b529dcd15c219a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 449
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep an investor''s account free of code that can''t take 2,300 gas while payouts are pushed; none can claim then.'
evidence_level: source
checks:
- id: record
  source: '0x2e60cddf69ff99bee7e01e51b8b529dcd15c219a'
  file: Revolution.sol
  line: 487
  has: 'assert(m_investors.insert(msg.sender, value));'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x2e60cddf69ff99bee7e01e51b8b529dcd15c219a'
  file: Revolution.sol
  line: 576
  has: 'if (addr.send(value+refBonus)) {'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: mode
  call: '0x2e60cddf69ff99bee7e01e51b8b529dcd15c219a'
  fn: paymode()(uint8)
  is: 0
  says: 'payouts are pushed'
  for: [what, evidence-2, justification, action, notes]
- id: count
  call: '0x2e60cddf69ff99bee7e01e51b8b529dcd15c219a'
  fn: investorsNumber()(uint256)
  is: 4
  says: 'four investors are stored'
  for: [evidence-2, whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x2e60cddf69ff99bee7e01e51b8b529dcd15c219a']
  is: 299630000000000000
  says: 'the contract holds 0.2996 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: payout is for the payout role in push mode and pays by unchecked send (576); getMyDividends is pull-only; mode switch named; dormant"
  claims: "3d2cef7d0c35a3fa491e5977a57294e69bd3d0d9c359aa5dc6b2dda4969ce9d8"
related: []
---

## What happens

Revolution pays investors daily dividends. In its current mode only the operator's payout call sends them, with send, and investors can't withdraw. If an investor's account has code that can't take the 2,300-gas stipend, its dividend and referral bonus are cleared and stay in the contract.

## Evidence

- [payout](https://etherscan.io/address/0x2e60cddf69ff99bee7e01e51b8b529dcd15c219a#code) is for the operator's accounts alone; it pays each stored investor with an unchecked send and moves on either way.
- [The contract](https://etherscan.io/address/0x2e60cddf69ff99bee7e01e51b8b529dcd15c219a#code) holds 0.2996 ETH for four investors. Investors can withdraw only in the other payment mode, which is off.

## Reviewer notes

### Mechanism

doInvest stores msg.sender (line 487). payout(), only for accounts with the payout role and only in push mode, walks the investors, clears the referral bonus and sends both amounts (line 576), without looking at the result. getMyDividends works only in pull mode; setPullPaymode, for accounts with that role, switches to it, after which an investor can claim new dividends itself, not one that a failed push has cleared.

At the block: paymode 0 (push), four investors, balance 0.2996 ETH. Dormant: the operator has to run payout. No payout to an investor is on record.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: the payout was read in the source, not run.
- Ruled out: a claim only the investor can make: getMyDividends is closed in push mode; the mode can be changed, which is named above.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4469: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 4 accounts are owed or hold value; no refused account is established at 26,699,774.
