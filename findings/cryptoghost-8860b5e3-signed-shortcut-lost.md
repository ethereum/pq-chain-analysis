---
id: cryptoghost-8860b5e3-signed-shortcut-lost
format: 2
title: CryptoGhost holders lose signed relays if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay stops; the holder can still make the same calls directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8860b5e3ace3d1f131ed2d349f971144b300d062'
  name: CryptoGhost
  code: verified
  code_url: https://etherscan.io/address/0x8860b5e3ace3d1f131ed2d349f971144b300d062#code
  copies: 1
  upgradeable: 'no'
  admin: '0xafeceb4265f690a9a5692d27ff5a42a99a14cf4a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 38
impact: liveness
action: Tell holders to use direct calls, not signed relays, once their account takes real code.
evidence_level: source
checks:
- id: relay
  source: '0x8860b5e3ace3d1f131ed2d349f971144b300d062'
  file: contracts/NativeMetaTransaction.sol
  line: 34
  has: function executeMetaTransaction(
  says: a user can have a function run on their behalf by a relayer
  for:
  - what
- id: ecdsa
  source: '0x8860b5e3ace3d1f131ed2d349f971144b300d062'
  file: contracts/NativeMetaTransaction.sol
  line: 100
  has: ecrecover(
  says: the signature is recovered with ecrecover and compared to the named user
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x8860b5e3ace3d1f131ed2d349f971144b300d062'
  file: contracts/ERC721.sol
  line: 187
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: a holder calling directly sets an approval with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8860b5e3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: re-rated
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (NativeMetaTransaction.sol:34) requires ecrecover==userAddress with no ERC-1271 path, no pause flag; setApprovalForAll/transferFrom use _msgSender directly (ERC721.sol:187,214)."
  claims: "424da64f3f87126130925e3da265d062fa012f2f66e16cf78f0b1d6e3decfc71"
related: []
---

## What happens

CryptoGhost is an NFT contract that also runs relayed calls signed by a holder. It recovers the signature with ECDSA and requires the recovered address to be the holder. A holder whose account takes real code can no longer sign a relay, but can still call directly.

## Evidence

- [verify](https://etherscan.io/address/0x8860b5e3ace3d1f131ed2d349f971144b300d062#code) accepts a relayed call only if ecrecover returns the named user.
- [setApprovalForAll](https://etherscan.io/address/0x8860b5e3ace3d1f131ed2d349f971144b300d062#code) acts for the direct caller, so the holder needs no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 34-68) builds a MetaTransaction for userAddress, calls verify, which requires userAddress == ecrecover(typed hash, v, r, s), then calls itself with userAddress appended; _msgSender in CryptoGhost reads that appended address when msg.sender is the contract. There is no ERC-1271 path. Functions such as transferFrom and setApprovalForAll use _msgSender, so a holder calling directly gets the same result. buy is payable and cannot be relayed (value 0).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 90-106).
- Ruled out: a direct-call alternative missing: transferFrom and setApprovalForAll act for the direct caller (ERC721.sol 214, 187).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
