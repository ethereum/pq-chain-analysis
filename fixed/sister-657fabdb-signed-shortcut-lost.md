---
id: sister-657fabdb-signed-shortcut-lost
format: 2
title: Sisters NFT holders must use direct calls before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A holder's signed relay stops working once the account takes real code; the same act stays open by
  a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x657fabdb226abc59227e02e94089afbc67a597fe'
  name: Sister
  code: verified
  code_url: https://etherscan.io/address/0x657fabdb226abc59227e02e94089afbc67a597fe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x861004bc782813d97942de806ed3118e1ad3e3d5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 38
impact: liveness
action: Tell holders to send transfers and approvals from their own account instead of signing them for a relayer.
evidence_level: source
checks:
- id: ecrecover
  source: '0x657fabdb226abc59227e02e94089afbc67a597fe'
  file: /contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 105
  has: ecrecover(
  says: the relayed call is accepted only if ecrecover returns the user address
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x657fabdb226abc59227e02e94089afbc67a597fe'
  file: /contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 34
  has: function executeMetaTransaction(
  says: anyone can submit a user's signed call
  for:
  - what
- id: sender
  source: '0x657fabdb226abc59227e02e94089afbc67a597fe'
  file: /contracts/common/meta-transactions/ContentMixin.sol
  line: 18
  has: sender = payable(msg.sender);
  says: a direct call acts as its own caller
  for:
  - what
- id: direct
  source: '0x657fabdb226abc59227e02e94089afbc67a597fe'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 153
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom works for the holder's own direct call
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
- who: r-657fabdb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed. Afterwards the action was reworded to start with a verb (it began with a noun);
    its check is unchanged.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction verifies only signer == ecrecover (NativeMetaTransaction.sol:98-105), no ERC-1271 or pause; transferFrom/approve work directly via _msgSender (ERC721.sol:111,151)."
  claims: "14e0ce7d1b1612347f75e82341cd78adffb2d3b71eef74b3b46748d6cc9e21c6"
related: []
---

## What happens

The NFT lets a holder sign a relayed call, checked with ecrecover against the holder's address. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working. Transfers and approvals stay open by a direct call.

## Evidence

- [verify](https://etherscan.io/address/0x657fabdb226abc59227e02e94089afbc67a597fe#code) accepts a relayed call only if ecrecover returns the holder's address.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol) checks signer == ecrecover(typed hash) with no ERC-1271 path, then calls the contract itself with the user address appended; _msgSender reads it back. Under EIP-8151 ecrecover returns nothing for a holder with real code, so that path fails. transferFrom and approve use _msgSender, and the holder can call them directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify has none (lines 96-106).
- Ruled out: a stored signer: the signer is the holder, passed as an argument.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
