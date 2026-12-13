---
id: venlyerc1155-042ac137-signed-shortcut-lost
format: 2
title: VenlyERC1155 holders lose signed relayed calls if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay stops for such a holder; the same calls stay open by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x042ac137d5f814163ab06347ca312703bac93f42'
  name: VenlyERC1155
  code: verified
  code_url: https://etherscan.io/address/0x042ac137d5f814163ab06347ca312703bac93f42#code
  copies: 31
  family: 3b12c7e2eb2624b48cf239ae1213d654
  upgradeable: 'no'
  admin: '0xa9098257dbf58ba7978cc505cd28a5b69eb9abf8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send relayed calls yourself, or use a non-recovering path, before moving your account to real code.
evidence_level: source
checks:
- id: exec
  source: '0x042ac137d5f814163ab06347ca312703bac93f42'
  file: contracts/VenlyErc1155.sol
  lines:
  - 759
  - 766
  has: function executeMetaTransaction(
  says: the relay entry takes the user, the call, and the signature
  for:
  - evidence-1
  - what
- id: rec
  source: '0x042ac137d5f814163ab06347ca312703bac93f42'
  file: contracts/VenlyErc1155.sol
  lines:
  - 824
  - 826
  has: ecrecover(
  says: the signer is checked by comparing the named user with the ecrecover result
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: self
  source: '0x042ac137d5f814163ab06347ca312703bac93f42'
  file: contracts/VenlyErc1155.sol
  lines:
  - 787
  - 789
  has: address(this).call(
  says: the signed call runs through a call to this contract with the user appended
  for:
  - what
- id: msgs
  source: '0x042ac137d5f814163ab06347ca312703bac93f42'
  file: contracts/VenlyErc1155.sol
  lines:
  - 1665
  - 1665
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself takes the caller from the appended address
  for:
  - what
  - whose
- id: xfer
  source: '0x042ac137d5f814163ab06347ca312703bac93f42'
  file: contracts/VenlyErc1155.sol
  line: 1411
  has: from == _msgSender() || isApprovedForAll(from, _msgSender())
  says: a transfer is allowed when the holder is the caller, with or without a signature
  for:
  - action
  - justification
  - what
- id: appr
  source: '0x042ac137d5f814163ab06347ca312703bac93f42'
  file: contracts/VenlyErc1155.sol
  line: 1384
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: an approval is recorded for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wd
  source: '0x042ac137d5f814163ab06347ca312703bac93f42'
  file: contracts/VenlyErc1155.sol
  line: 1750
  has: _burn(_msgSender(), id, amount);
  says: a withdrawal burns the caller's own tokens
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-042ac137, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: the signed executeMetaTransaction path has no pause or deadline
    guard and requires signer equal to the ecrecover result; transfers, approvals and withdrawals stay open to the
    holder''s direct call.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (VenlyErc1155.sol:759-800) has no pause/deadline guard and requires signer == ecrecover (824); direct safeTransferFrom/setApprovalForAll/withdrawSingle use _msgSender."
  claims: "475ccdc65c29daf2a539bd50106b55fda233f293bb6a265107545be5ad0b61ae"
related: []
---

## What happens

This token runs a user's call for a relayer when the user signed it, checked with ecrecover. A holder whose account takes real code stops being recognised there; an EIP-7702 delegation keeps working. Transfers, approvals and withdrawals are also open to the holder's direct call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x042ac137d5f814163ab06347ca312703bac93f42#code) accepts a call only if ecrecover returns the named user.
- [setApprovalForAll](https://etherscan.io/address/0x042ac137d5f814163ab06347ca312703bac93f42#code) acts for the caller, so the holder can call it directly.

## Reviewer notes

### Mechanism

exec and rec: executeMetaTransaction requires the user address to equal the ecrecover result. self and msgs: it then calls this contract with the user appended, and the caller lookup reads that address back. xfer, appr, wd: the same acts are open to the user's own call. The function has no other condition in the lines of exec, so the path is live at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 31 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: the lines of rec have none.
- Ruled out: a stored signer or a switch that could be unset: rec compares only with the named user.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
