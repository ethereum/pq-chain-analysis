---
id: whoissamot-49fdbfa1-signed-shortcut-lost
format: 2
title: Who Is Samot? NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay stops for a holder whose account takes real code; the same calls stay open
  by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49fdbfa1126638ce7ef2ca1a0f7759109f12595d'
  name: WhoIsSamot
  code: verified
  code_url: https://etherscan.io/address/0x49fdbfa1126638ce7ef2ca1a0f7759109f12595d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd9cc8af4e8ac5cb5e7ddfffd138a58bac49daed5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 15
impact: liveness
evidence_level: source
checks:
- id: exec
  source: '0x49fdbfa1126638ce7ef2ca1a0f7759109f12595d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: a relayer can submit a call for a named user with a signature
  for:
  - what
- id: ecrec
  source: '0x49fdbfa1126638ce7ef2ca1a0f7759109f12595d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the named user must equal the ecrecover result
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: no1271
  source: '0x49fdbfa1126638ce7ef2ca1a0f7759109f12595d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 96
  has: require(signer != address(0)
  says: verify checks only the ecrecover result; no contract-signature path follows
  for:
  - what
- id: direct
  source: '0x49fdbfa1126638ce7ef2ca1a0f7759109f12595d'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: a direct call runs as the caller
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-49fdbfa1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Who Is Samot? NFT holders whose accounts take real code lose relayed calls. A signed shortcut
    (permit or signed relay) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19 INFORMATIONAL
    (a migration notice), was LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires verify, which accepts only signer == ecrecover (NativeMetaTransaction.sol:89-105, no ERC-1271); direct calls run as msg.sender (ContentMixin.sol:22)."
  claims: "4a92d7187d7f09cd67dfc829cf67f28a1e4ae447d3d10ea658d23600e51754bb"
related: []
---

## What happens

Who Is Samot? lets a holder run a call on the NFT contract through a relayer with an ECDSA signature, or directly. A holder whose account takes real code can no longer sign a relayed call; an EIP-7702 delegation keeps working. Direct calls from that account still work.

## Evidence

- [verify](https://etherscan.io/address/0x49fdbfa1126638ce7ef2ca1a0f7759109f12595d#code) accepts a relayed call only if ecrecover returns the named user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds the typed hash for the named user and requires verify to succeed. verify (lines 89-105) compares the user with ecrecover of that hash; there is no ERC-1271 path. The contract then calls itself with the user address appended, and _msgSender (ERC721Tradable.sol, lines 93-100) reads it back, so the relayed call runs as that user. A direct call runs as msg.sender (ContentMixin.sol, line 22).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 89-105).
- Ruled out: holdings and ownership of NFTs were not assessed; no claim is made that the contract holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
