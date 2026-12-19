---
id: erc2612verifier-c39e0302-signed-shortcut-lost
format: 2
title: Cian account owners can no longer grant operators by permit with real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for an owner whose account takes real code; the direct approve call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc39e0302eef1cd9ec05fd9eb27188a6eec1d26fd'
  name: ERC2612Verifier
  label: 'Cian: Flagship ERC2612 Verifier'
  code: verified
  code_url: https://etherscan.io/address/0xc39e0302eef1cd9ec05fd9eb27188a6eec1d26fd#code
  copies: 2
  family: 116359144617b967d50ac73c589107ff
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell account owners to grant operators with a direct approve call once their own account takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xc39e0302eef1cd9ec05fd9eb27188a6eec1d26fd'
  file: contracts/core/verifier/ERC2612Verifier.sol
  lines:
  - 103
  - 108
  has: OwnableUpgradeable(account).owner() == recoveredAddress
  says: permit recovers the signer with ECDSA and requires it to be the account's owner()
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xc39e0302eef1cd9ec05fd9eb27188a6eec1d26fd'
  file: contracts/core/verifier/ERC2612Verifier.sol
  lines:
  - 62
  - 75
  has: OwnableUpgradeable(account).owner() == msg.sender
  says: approve sets the same approval when the account's owner calls it directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-tx
  tx: '0x591ecfd48f136fa44e4e113bd641db46bfe56e42abef0fdb0b0961097a2f35d9'
  to: '0xc39e0302eef1cd9ec05fd9eb27188a6eec1d26fd'
  ok: true
  says: a permit call to this verifier succeeded, sent by 0xa3b6...2aeb for account 0x41ff...a18f
  for:
  - evidence-2
- id: owner-of-account
  call: '0x41ff8be932d3a19d1e2e6da604d67650a669a18f'
  fn: owner()(address)
  is: '0x96c27ce7172bd0a8308239eeb759627549a72c38'
  at: 15995045
  says: the account named in that permit was owned by 0x96c2...2c38, not by the sender of the transaction
  for:
  - evidence-2
- id: cian
  source: '0xc39e0302eef1cd9ec05fd9eb27188a6eec1d26fd'
  file: contracts/core/verifier/ERC2612Verifier.sol
  line: 12
  has: string public constant name = "CIAN.ERC2612Verifier";
  says: the verified source names the verifier CIAN
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c39e0302, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''lose signed operator approvals'' suggests approvals already granted are lost; stored
    approvals stay (lines 109-110, 114-145). Say e.g. ''Cian account owners can no longer grant operators by permit
    after moving to real code'' (the card was edited after this answer)'
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19: permit checks the account''s owner(), and approve does the same by a direct call.
    Refuter objected only to the title implying granted approvals are lost; reworded, and the name Cian backed by
    the verified source line.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: permit recovers with ECDSA and requires the account's owner() (103-108), approve sets the same approval on the owner's direct call (68-73), the cited permit was sent by a third party for an account owned by another key, and the verified source names the verifier CIAN (line 12)."
  claims: "3299588ca6de6217ef7b6065050f90d12e041344469fdb35d647f171e51aae8d"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires OwnableUpgradeable(account).owner() == recovered (ERC2612Verifier.sol:103-108), while approve and revoke write the same approvals from the owner's direct call with no signature (lines 62-75, 53-60); the cited real permit succeeded with a third-party sender and the recovered address equal to the named account's owner at the prior block; the source names CIAN.ERC2612Verifier"
  claims: "3299588ca6de6217ef7b6065050f90d12e041344469fdb35d647f171e51aae8d"
related: []
---

## What happens

Cian's verifier lets an operator act for an account once the account's owner approves it, by an ECDSA-signed permit or by calling approve directly. An owner whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc39e0302eef1cd9ec05fd9eb27188a6eec1d26fd#code) recovers the signer with ECDSA and requires it to be the account's owner(); approve takes the owner's own call.
- A [permit](https://etherscan.io/tx/0x591ecfd48f136fa44e4e113bd641db46bfe56e42abef0fdb0b0961097a2f35d9) sent by a third party set an approval for an account whose owner signed it.

## Reviewer notes

### Mechanism

permit (lines 77-112) builds an EIP-712 digest over account, operator, approvalType, nonce and deadline, recovers it with OpenZeppelin ECDSA (line 103) and requires the recovered address to equal OwnableUpgradeable(account).owner() (lines 104-108), then writes approvals_deadline and approvals_types. approve (lines 62-75) writes the same two mappings when msg.sender is the account's owner(), with no signature. revoke (lines 53-60) also takes the owner's direct call. isTxPermitted only reads the stored approvals. So under EIP-8151 an owner whose account has real code loses permit only and keeps approve and revoke.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the row's old root issue rotate-signer-before-migrating: the recovered address is compared with the owner() of the account named in the call, not with a stored signer of this contract, and the same act is open by approve (lines 62-75).
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 103-108).
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA and the scanner found no gas constant; no replay is listed.
- Ruled out: no proxy and no upgrade: the tool reads upgradeable no; the contract has no owner of its own.
- Ruled out: the second copy of this code is another row and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
