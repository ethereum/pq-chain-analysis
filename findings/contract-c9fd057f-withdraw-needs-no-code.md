---
id: contract-c9fd057f-withdraw-needs-no-code
format: 2
title: 'A lottery winner whose account has code cannot claim the prize'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a winner moves its account to code; then the call that pays its prize refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x41eea5acae700cfc89468a8ab8b0b6af603024e4"
value:
  usd: 67
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Claim the prize before the account moves to code; a delegated account can clear its delegation first and then claim.'
evidence_level: onchain
checks:
- id: sel-claim
  selector: '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  fn: claimRewards(uint256,uint256[])
  says: the code has claimRewards
  for:
  - what
  - evidence-1
- id: plain
  call: '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  data: '0xb0ee5e280000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0x3f75084223c5341b044b77671ae8503a3a98811e'
  is: 0x
  says: an account without code can claim the prize of its ticket 2
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  data: '0xb0ee5e280000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0x3f75084223c5341b044b77671ae8503a3a98811e'
  override:
    '0x3f75084223c5341b044b77671ae8503a3a98811e':
      code: '0x00'
  reverts_with: 'DCT-Machine: contract not allowed'
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: share
  storage: '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  slot: '0x5'
  is: '0x000000000000000000000000000000000000000000000000001ff973cafa8000'
  says: the prize share per ticket is 0.009 ETH
  for:
  - what
  - evidence-2
  - notes
- id: prize-max
  call: '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  data: '0xb0ee5e280000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0x3f75084223c5341b044b77671ae8503a3a98811e'
  override:
    '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000027f7d0bdb92000'
  is: 0x
  says: with a share of 0.01125 ETH, whose fourfold is the 0.045 ETH held, the claim succeeds
  for:
  - what
  - evidence-2
  - notes
- id: prize-over
  call: '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  data: '0xb0ee5e280000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0x3f75084223c5341b044b77671ae8503a3a98811e'
  override:
    '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000028254a45f64000'
  reverts: true
  says: with 0.0113 ETH it fails, so the prize is four shares, 0.036 ETH today
  for:
  - what
  - evidence-2
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  is: 45000000000000000
  says: the contract holds 0.045 ETH
  for:
  - whose
  - evidence-2
  - notes
- id: em-owner
  call: '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3f75084223c5341b044b77671ae8503a3a98811e'
  reverts_with: 'Ownable: caller is not the owner'
  says: emergencyWithdraw answers only the owner
  for:
  - notes
- id: owner
  call: '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  fn: owner()(address)
  args: []
  is: '0x41eea5acae700cfc89468a8ab8b0b6af603024e4'
  says: the owner is 0x41eea5ac
  for:
  - notes
- id: owner-code
  code: '0x41eea5acae700cfc89468a8ab8b0b6af603024e4'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x41eea5acae700cfc89468a8ab8b0b6af603024e4'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: sel-em
  selector: '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  fn: emergencyWithdraw(uint256)
  says: the code has emergencyWithdraw
  for:
  - notes
- id: winner-code
  code: '0x3f75084223c5341b044b77671ae8503a3a98811e'
  is: empty
  says: the ticket holder has no code
  for:
  - notes
  - evidence-2
- id: winner-nonce
  nonce: '0x3f75084223c5341b044b77671ae8503a3a98811e'
  min: 1
  says: the ticket holder has sent transactions
  for:
  - notes
- id: buyer-2-code
  code: '0x3c2773995730ac8449d54b71577e75b88d4335a0'
  is: empty
  says: the second buyer has no code
  for:
  - notes
- id: buyer-2-nonce
  nonce: '0x3c2773995730ac8449d54b71577e75b88d4335a0'
  min: 1
  says: the second buyer has sent transactions
  for:
  - notes
- id: buyer-3-code
  code: '0x335405a48eb5197efc6aea7276b7be427d0e27cc'
  is: empty
  says: the third buyer has no code
  for:
  - notes
- id: buyer-3-nonce
  nonce: '0x335405a48eb5197efc6aea7276b7be427d0e27cc'
  min: 1
  says: the third buyer has sent transactions
  for:
  - notes
- id: em-owner-ok
  call: '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x41eea5acae700cfc89468a8ab8b0b6af603024e4'
  is: 0x
  says: the owner's emergencyWithdraw succeeds
  for:
  - notes
- id: other-caller
  call: '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  data: '0xb0ee5e280000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'DCT-Machine: Only the owner can claim'
  says: another account cannot claim the ticket
  for:
  - what
  - evidence-1
  - notes
- id: m2-claim
  call: '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  data: '0xb0ee5e280000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003'
  from: '0x335405a48eb5197efc6aea7276b7be427d0e27cc'
  reverts_with: 'DCT-Machine: Winning Numbers not chosen yet'
  says: ticket 3 of match 2 has no result yet
  for:
  - notes
  - evidence-2
- id: t1-claim
  call: '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  data: '0xb0ee5e280000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3f75084223c5341b044b77671ae8503a3a98811e'
  is: 0x
  says: ticket 1 of match 1 pays nothing
  for:
  - notes
- id: t4-claim
  call: '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  data: '0xb0ee5e280000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000004'
  from: '0x3c2773995730ac8449d54b71577e75b88d4335a0'
  is: 0x
  says: ticket 4 of match 1 pays nothing
  for:
  - notes
- id: t5-claim
  call: '0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07'
  data: '0xb0ee5e280000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005'
  from: '0x3c2773995730ac8449d54b71577e75b88d4335a0'
  is: 0x
  says: ticket 5 of match 1 pays nothing
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimRewards, the ticket holder, the other tickets, the 0.045 ETH and 0.036 ETH prize, the share overrides and the owner's emergencyWithdraw re-run at the block."
  claims: "e1b834531f72bfe33394eec7be8bbd01644ddc13462682182d326b9f995bc72d"
related: []
---

## What happens

This lottery pays a prize only to the account that holds the winning ticket, in a call that refuses an account with code. The contract holds 0.045 ETH; one ticket's prize, 0.036 ETH, is unclaimed. If the winner's account moves to code first, it can no longer claim it.

## Evidence

- [claimRewards](https://etherscan.io/address/0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07#code) refuses a caller that has code, and lets the same account through without it; another account cannot claim the ticket.
- [The contract](https://etherscan.io/address/0xc9fd057f3c9eee5f692c0208cdf5f9cd30e29f07#code) holds 0.045 ETH. 0x3f750842 can claim a 0.036 ETH prize today, but not once its account has code.

## Reviewer notes

### Mechanism

claimRewards(match, tickets) answers only the ticket holder and refuses it with "DCT-Machine: contract not allowed" once it has one byte of code. The prize of ticket 2 of match 1 is 0.036 ETH: it is four times the 0.009 ETH share per ticket, shown by raising the share until the claim asks for more than the contract holds. The contract's 0.045 ETH is five shares: four for match 1's tickets and one for match 2's ticket 3, which has no result yet. emergencyWithdraw answers only the owner, who could pay the winner by hand; nothing obliges it to.

Three accounts ever bought tickets, five in all; none has code. The four other tickets are worth nothing at the block: tickets 1, 4 and 5 of match 1 pay 0, and match 2 has no result. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: none is verified; the functions are named from their selectors, and every claim rests on calls and bytecode checks.
- Executed as read-only calls at the block, with and without code at the ticket holder: another account's claim reverts as not the ticket holder, the other three tickets of match 1 pay nothing, ticket 3 of match 2 has no result yet, and emergencyWithdraw succeeds for the owner. Every transaction to the contract was read.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; owner, buyers, other tickets and the emergency withdrawal added.
- 2026-12-24: #5097: at 26,690,000, 3 accounts; none has code at 26,699,774.
