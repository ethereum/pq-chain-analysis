---
id: irl-e80201a8-signed-shortcut-lost
format: 2
title: IRL NFT holders lose gasless signed transfers if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay path stops; the holder's own direct calls to transfer and approve still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe80201a8e706a7ac353124c004960201c8b99f4b'
  name: IRL
  code: verified
  code_url: https://etherscan.io/address/0xe80201a8e706a7ac353124c004960201c8b99f4b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x91fdc1fcfe9a0e1cd8fd3654a82809c6df0061ca'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: 'Holders: before moving your account to real code, send any transfer or approval from the account itself,
  not by relayed signature.'
evidence_level: source
checks:
- id: ecrec
  source: '0xe80201a8e706a7ac353124c004960201c8b99f4b'
  file: NativeMetaTransaction.sol
  lines:
  - 98
  - 105
  has: ecrecover(
  says: the relay accepts the call only when ecrecover returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0xe80201a8e706a7ac353124c004960201c8b99f4b'
  file: NativeMetaTransaction.sol
  lines:
  - 62
  - 64
  has: address(this).call(
  says: after the check, the contract calls itself with the user's address appended
  for:
  - what
- id: xfer
  source: '0xe80201a8e706a7ac353124c004960201c8b99f4b'
  file: ERC721.sol
  line: 183
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transfers act for _msgSender(), which is the signer on the relay path and the caller on a direct call
  for:
  - action
  - justification
  - what
  - whose
- id: appr
  source: '0xe80201a8e706a7ac353124c004960201c8b99f4b'
  file: ERC721.sol
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for _msgSender()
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
- who: r-e80201a8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IRL NFT holders lose gasless signed transfers if their account takes real code. A signed shortcut
    (permit or signed relay) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19 INFORMATIONAL
    (a migration notice: it breaks only when a holder moves its own account to code), was LOW. Filed as confirmed.
    Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover must equal the named user (NativeMetaTransaction.sol:98-105); no ERC-1271 or pause in source; direct transfer/approve remain, matching PQ-19."
  claims: "953f1ae07e17da2e1f4dc7c9cd3c6cfcb5737d8820f874d7e2e42086cdb74cbe"
related: []
---

## What happens

IRL lets a holder relay an NFT transfer or approval by ECDSA signature through executeMetaTransaction. A holder whose account takes real code stops being recognised on that signed path; an EIP-7702 delegation keeps working. Direct calls from the holder's own account still work.

## Evidence

- [verify](https://etherscan.io/address/0xe80201a8e706a7ac353124c004960201c8b99f4b#code) accepts the relay only if ecrecover returns the named user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 34-68) calls verify, which requires signer == ecrecover(typed hash, v, r, s) (lines 90-106), then calls the contract itself with the user address appended. ContextMixin.msgSender (lines 11-23) reads that appended address when msg.sender is the contract, so ERC721 transferFrom, safeTransferFrom and setApprovalForAll act for the signer. The same functions accept the holder's direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The contract's ETH balance at the block is zero; withdraw() is owner-only and pays dev and far (IRL.sol 321-324). No claim is made about other assets.
- Ruled out: No ERC-1271 path exists in verify (lines 90-106).
- Ruled out: mintNonInfiniteOwner and mintInfiniteOwner use msg.sender, which is the contract itself on the relay path, so the relay does not mint for a user.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
