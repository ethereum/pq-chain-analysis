---
id: yaskers-6d05d3c5-signed-shortcut-lost
format: 2
title: Yaskers NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path stops for a holder with real code; the same acts stay open by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d05d3c53e5c4e579d1e9b5818893f339e447e13'
  name: Yaskers
  code: verified
  code_url: https://etherscan.io/address/0x6d05d3c53e5c4e579d1e9b5818893f339e447e13#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6ea510655844382838fa38f1a34373d83cbfc825'
value:
  usd: 108
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the token directly, not through a relayed signed call, once your account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x6d05d3c53e5c4e579d1e9b5818893f339e447e13'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 100
  has: ecrecover(
  says: verify compares the user named in the call with the ECDSA-recovered address
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0x6d05d3c53e5c4e579d1e9b5818893f339e447e13'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 47
  - 50
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires that comparison to hold
  for:
  - evidence-1
- id: relay
  source: '0x6d05d3c53e5c4e579d1e9b5818893f339e447e13'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 62
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract then calls itself on the user's behalf
  for:
  - what
- id: direct
  source: '0x6d05d3c53e5c4e579d1e9b5818893f339e447e13'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 7
  - 19
  has: sender = payable(msg.sender);
  says: a direct caller acts as itself, so the same functions stay open by a direct call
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
- who: r-6d05d3c5-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: executeMetaTransaction (NativeMetaTransaction.sol, lines 34-68) requires verify() to hold, where
    verify (lines 90-106) compares the user named in the call with ecrecover over the EIP-712 hash, then calls the
    contract itself with the user''s address appended. msgSender (ContentMixin.sol, lines 6-21) reads that appended
    address when the caller is the contract itself, and msg.sender otherwise, so every function a relayed call reaches
    can also be called directly by the user. INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter
    agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes and matches the source: verify() compares the named user only with ecrecover (no ERC-1271), and _msgSender falls back to msg.sender, so direct calls stay open. PQ-19 migration notice at INFORMATIONAL with liveness impact follows the rules."
  claims: "11641fb42b6e63347986b9d6bbc6610b360eabeeaf1b093b514aac0065a9a599"
related: []
---

## What happens

The Yaskers NFT contract runs a call for a user when a relayer brings that user's ECDSA signature. A user whose account takes real code can no longer sign it; an EIP-7702 delegation keeps working, and the user can still make the same call directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x6d05d3c53e5c4e579d1e9b5818893f339e447e13#code) requires the ECDSA-recovered address to equal the user it acts for.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 34-68) requires verify() to hold, where verify (lines 90-106) compares the user named in the call with ecrecover over the EIP-712 hash, then calls the contract itself with the user's address appended. msgSender (ContentMixin.sol, lines 6-21) reads that appended address when the caller is the contract itself, and msg.sender otherwise, so every function a relayed call reaches can also be called directly by the user.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify has none (lines 90-106).
- Ruled out: a fixed gas for the recovery: ecrecover is called as a Solidity builtin with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
