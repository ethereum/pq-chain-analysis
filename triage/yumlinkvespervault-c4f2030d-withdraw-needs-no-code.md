---
id: yumlinkvespervault-c4f2030d-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their LINK back'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its deposit refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc4f2030ded976f45fbb23b702ba725d6f88ef142"
  name: "YumLinkVesperVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc4f2030ded976f45fbb23b702ba725d6f88ef142#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  file: contracts/vault.sol
  line: 3355
  has: '"Sorry we do not accept contract!"'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  file: contracts/vault.sol
  line: 134
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  file: contracts/vault.sol
  line: 3151
  has: function withdraw(uint256 _amount) external nonReentrant noContractAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  file: contracts/vault.sol
  line: 3168
  has: _withdrawFundsTo(msg.sender
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  data: '0x415f124000000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x0536875720bb7cf9fe9a93caae834ff281beaf7c'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: an account without code can call liquidate for 0.001 LINK
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  data: '0x415f124000000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x0536875720bb7cf9fe9a93caae834ff281beaf7c'
  override:
    '0x0536875720bb7cf9fe9a93caae834ff281beaf7c':
      code: '0x00'
  reverts_with: Sorry we do not accept contract!
  says: the same call is refused once that account has one byte of code
  for: *id001
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

YumLinkVesperVault keeps the LINK that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its LINK back.

## Evidence

- [withdraw](https://etherscan.io/address/0xc4f2030ded976f45fbb23b702ba725d6f88ef142#code) refuses any caller that has code. No other function returns a deposit to its owner.
- [The contract](https://etherscan.io/address/0xc4f2030ded976f45fbb23b702ba725d6f88ef142#code) lets 0x05368757 take out 0.001 LINK today, but not once that account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. Governance can change the oracle, the limits and the vault adapter, but no function pays one account's deposit for it.

At the block, 6 accounts have a deposit, 31.529 LINK in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. The executed call is liquidate for 0.001 LINK; for a user without a loan it changes nothing. Most depositors have a loan against the deposit. repay and liquidate, which pay it down, refuse an account with code too, so such an account can neither close its loan nor withdraw. The deposits sit in a strategy, not in this contract.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x05368757, which has no code, can call liquidate, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
