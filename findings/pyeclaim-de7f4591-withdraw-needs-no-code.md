---
id: pyeclaim-de7f4591-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot claim their PYE tokens'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then claimTokens, the only payout, refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xde7f4591b69cfcffd014ded0df1440861f27a046"
  name: "PyeClaim"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xde7f4591b69cfcffd014ded0df1440861f27a046#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x454a800f197c8f9d0fa9dec0e604bb29b4f6beb3"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Claim before the account moves to code; a delegated account can clear its delegation first and then claim.'
evidence_level: onchain
checks:
- id: gate
  source: '0xde7f4591b69cfcffd014ded0df1440861f27a046'
  file: PyeClaim.sol
  line: 871
  has: require(!_isContract(msg.sender), "Contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xde7f4591b69cfcffd014ded0df1440861f27a046'
  file: PyeClaim.sol
  line: 273
  has: return account.code.length > 0;
  says: the check reads the caller's code
  for:
  - what
  - evidence-1
- id: pay
  source: '0xde7f4591b69cfcffd014ded0df1440861f27a046'
  file: PyeClaim.sol
  line: 1013
  has: checkThenTransfer(withdrawablePYE, withdrawableApple, withdrawableCherry, available);
  says: claimTokens pays the caller
  for:
  - what
  - notes
- id: plain-amount
  call: '0xde7f4591b69cfcffd014ded0df1440861f27a046'
  data: '0x48c54b9d'
  from: '0x2e9012cee533a78d822ed3cdb0fe5c6f3a76092f'
  override:
    '0x5b232991854c790b29d3f7a145a7efd660c9896c':
      code: '0x5f3560e01c8063a9059cbb1461004957806323b872dd1461004957806342842e0e14610049578063b88d4fde1461004957806340c10f1914610049576501cf553e3c005f5260205ff35b365f5f37365ffd'
  reverts_with: '0xa9059cbb0000000000000000000000002e9012cee533a78d822ed3cdb0fe5c6f3a76092f000000000000000000000000000000000000000000000000000000e8d4a51000'
  says: 'claimTokens sends 0x2e9012ce 1,000 PYE: a token that echoes its call returns that transfer'
  for:
  - what
  - notes
  - evidence-2
- id: plain
  call: '0xde7f4591b69cfcffd014ded0df1440861f27a046'
  data: '0x48c54b9d'
  from: '0x2e9012cee533a78d822ed3cdb0fe5c6f3a76092f'
  is: 0x
  says: an account without code can take its tokens out
  for: &id001
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0xde7f4591b69cfcffd014ded0df1440861f27a046'
  data: '0x48c54b9d'
  from: '0x2e9012cee533a78d822ed3cdb0fe5c6f3a76092f'
  override:
    '0x2e9012cee533a78d822ed3cdb0fe5c6f3a76092f':
      code: '0x00'
  reverts_with: Contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x5b232991854c790b29d3f7a145a7efd660c9896c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde7f4591b69cfcffd014ded0df1440861f27a046'
  is: 1990000000000
  says: the contract holds 1,990 PYE
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a133-3ce0-702e-9113-65d748d47982, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimTokens refuses a coded caller and pays an uncoded one; Allotments for the two addresses the owner allotted hold 1,090 PYE still claimable."
  claims: "2a14663d479371e2de67eba8a17ace61b377215035588db798f7de09bce863bf"
related: []
---

## What happens

This contract holds PYE and two related tokens that its owner set aside for 2 users. It pays them only in claimTokens, which refuses a caller that has code. A user whose account moves to code can no longer claim its tokens.

## Evidence

- [claimTokens](https://etherscan.io/address/0xde7f4591b69cfcffd014ded0df1440861f27a046#code) refuses a caller that has code, with "Contract not allowed".
- [A user](https://etherscan.io/address/0x2e9012cee533a78d822ed3cdb0fe5c6f3a76092f) that is owed 1,000 PYE can take it out today, but not once its account has code.

## Reviewer notes

### Mechanism

claimTokens carries notContract, which reads the caller's code size and compares the caller with tx.origin. It pays the caller what is left of its PYE allotment and its share of APPLEPYE and CHERRYPYE. The owner can change an allotment with setAllotment; nothing obliges it to move a refused user's to another account.

At the block, 2 users can still claim 1,090 PYE in all; none of them has code. The contract holds 1,990 PYE. PYE has no price source here, so the value on this card leaves it out. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x2e9012ce, which has no code, can call claimTokens, and is refused once it has one byte of code.
- What each user is owed is its allotment less what it has claimed, read from Allotments at the block for both addresses in the owner's setAllotment calls. claimTokens was run for both with the token's code replaced by one that echoes its transfer, and each asked for exactly that amount.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; none has code at 26,699,774.
