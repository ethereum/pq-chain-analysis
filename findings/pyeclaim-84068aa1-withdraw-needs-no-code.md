---
id: pyeclaim-84068aa1-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot claim their PYE tokens'
status: confirmed
severity: INFORMATIONAL
justification: 'claimTokens, the only payout, refuses an account with code; 35 users already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x84068aa1a904ff5403efc980e8a8342568ed2844"
  name: "PyeClaim"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x84068aa1a904ff5403efc980e8a8342568ed2844#code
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
  source: '0x84068aa1a904ff5403efc980e8a8342568ed2844'
  file: PyeClaim/PyeClaim.sol
  line: 58
  has: require(!_isContract(msg.sender), "Contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x84068aa1a904ff5403efc980e8a8342568ed2844'
  file: PyeClaim/PyeClaim.sol
  line: 270
  has: size := extcodesize(_addr)
  says: the check reads the caller's code
  for:
  - what
  - evidence-1
- id: pay
  source: '0x84068aa1a904ff5403efc980e8a8342568ed2844'
  file: PyeClaim/PyeClaim.sol
  line: 200
  has: checkThenTransfer(withdrawablePYE, withdrawableApple, withdrawableCherry, available);
  says: claimTokens pays the caller
  for:
  - what
  - notes
- id: plain-amount
  call: '0x84068aa1a904ff5403efc980e8a8342568ed2844'
  data: '0x48c54b9d'
  from: '0x64a597e7c13e47f071e2117b4f1e6eb8eda8e20f'
  override:
    '0x5b232991854c790b29d3f7a145a7efd660c9896c':
      code: '0x5f3560e01c8063a9059cbb1461004b57806323b872dd1461004b57806342842e0e1461004b578063b88d4fde1461004b57806340c10f191461004b5767144c8c5fd36bc4d55f5260205ff35b365f5f37365ffd'
  reverts_with: '0xa9059cbb00000000000000000000000064a597e7c13e47f071e2117b4f1e6eb8eda8e20f00000000000000000000000000000000000000000000000000b22af7caea80cc'
  says: 'claimTokens sends 0x64a597e7 50,149,789.6 PYE: a token that echoes its call returns that transfer'
  for:
  - what
  - notes
- id: plain
  call: '0x84068aa1a904ff5403efc980e8a8342568ed2844'
  data: '0x48c54b9d'
  from: '0x64a597e7c13e47f071e2117b4f1e6eb8eda8e20f'
  is: 0x
  says: an account without code can take its tokens out
  for: &id001
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x84068aa1a904ff5403efc980e8a8342568ed2844'
  data: '0x48c54b9d'
  from: '0x64a597e7c13e47f071e2117b4f1e6eb8eda8e20f'
  override:
    '0x64a597e7c13e47f071e2117b4f1e6eb8eda8e20f':
      code: '0x00'
  reverts_with: Contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: their-code
  code: '0x5f624425c9f8a461b38797e60a32fb70dd723c3f'
  is: delegation
  says: another account's code is an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: their-amount
  call: '0x84068aa1a904ff5403efc980e8a8342568ed2844'
  data: '0x48c54b9d'
  from: '0x5f624425c9f8a461b38797e60a32fb70dd723c3f'
  override:
    '0x5b232991854c790b29d3f7a145a7efd660c9896c':
      code: '0x5f3560e01c8063a9059cbb1461004b57806323b872dd1461004b57806342842e0e1461004b578063b88d4fde1461004b57806340c10f191461004b5767144c8c5fd36bc4d55f5260205ff35b365f5f37365ffd'
    '0x5f624425c9f8a461b38797e60a32fb70dd723c3f': &id002
      code: 0x
  reverts_with: '0xa9059cbb0000000000000000000000005f624425c9f8a461b38797e60a32fb70dd723c3f000000000000000000000000000000000000000000000000002970ccec490388'
  says: 'claimTokens sends 0x5f624425 11,664,499.48 PYE: a token that echoes its call returns that transfer'
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x84068aa1a904ff5403efc980e8a8342568ed2844'
  data: '0x48c54b9d'
  from: '0x5f624425c9f8a461b38797e60a32fb70dd723c3f'
  reverts_with: Contract not allowed
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x84068aa1a904ff5403efc980e8a8342568ed2844'
  data: '0x48c54b9d'
  from: '0x5f624425c9f8a461b38797e60a32fb70dd723c3f'
  override:
    '0x5f624425c9f8a461b38797e60a32fb70dd723c3f': *id002
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x5b232991854c790b29d3f7a145a7efd660c9896c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84068aa1a904ff5403efc980e8a8342568ed2844'
  is: 1462698322185405653
  says: the contract holds 1,462,698,322.19 PYE
  for:
  - whose
  - notes
- id: head-code
  code: '0x5f624425c9f8a461b38797e60a32fb70dd723c3f'
  is: delegation
  at: 26691755
  says: at the head the user with code still has an EIP-7702 delegation
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: claimTokens refuses a coded caller and pays an uncoded one; Allotments for the 2,153 allotted addresses give 1,785 users owed 1,462,698,322.19 PYE, 35 with code."
  claims: "fd2fbefabe6b103a032b69fbffa5fc4227e1b31c57d705d8e90a84f8a6838964"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "80655e77391628ef5a2d4a6c888d4c8f7ebfc0b5fdacfc8468781dd9dde1093d"
related: []
---

## What happens

This contract holds PYE and two related tokens that its owner set aside for 1,785 users. It pays them only in claimTokens, which refuses a caller that has code. A user whose account moves to code can no longer claim its tokens.

## Evidence

- [claimTokens](https://etherscan.io/address/0x84068aa1a904ff5403efc980e8a8342568ed2844#code) refuses a caller that has code, with "Contract not allowed".
- [A user](https://etherscan.io/address/0x5f624425c9f8a461b38797e60a32fb70dd723c3f) that is owed 11,664,499.48 PYE already has code, a delegation. Its call is refused today.

## Reviewer notes

### Mechanism

claimTokens carries notContract, which reads the caller's code size and compares the caller with tx.origin. It pays the caller what is left of its PYE allotment and its share of APPLEPYE and CHERRYPYE. The owner can change an allotment with setAllotment; nothing obliges it to move a refused user's to another account.

At the block, 1,785 users can still claim 1,462,698,322.19 PYE in all; 35 of them have code. The contract holds 1,462,698,322.19 PYE. PYE has no price source here, so the value on this card leaves it out. A delegated account can clear its delegation with its key and then call again; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the 35 still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x64a597e7, which has no code, can call claimTokens, and is refused once it has one byte of code. 0x5f624425 is refused as it is.
- What each user is owed is its allotment less what it has claimed, read from Allotments at the block for every address in the owner's setBatchAllotment and setAllotment calls (2,153 addresses, 1,785 with a balance left). claimTokens was run for all 1,785 with the token's code replaced by one that echoes its transfer, and each asked for exactly that amount.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the users with code are EIP-7702 delegations.
