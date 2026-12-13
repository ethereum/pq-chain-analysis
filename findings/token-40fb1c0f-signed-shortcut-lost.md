---
id: token-40fb1c0f-signed-shortcut-lost
format: 2
title: Tyson NFT holders whose accounts take real code lose the signed relay path
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signature path stops; the same calls stay open to the holder by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40fb1c0f6f73b9fc5a81574ff39d27e0ba06b17b'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x40fb1c0f6f73b9fc5a81574ff39d27e0ba06b17b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x329542c7df6a5a59f278c68bd6318bbc82d93192'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Call the token's functions directly, instead of by signature, before moving the account to real code.
evidence_level: source
checks:
- id: exec
  source: '0x40fb1c0f6f73b9fc5a81574ff39d27e0ba06b17b'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 49
  has: function executeMetaTransaction(
  says: a relayed call is run only after verify accepts the signature
  for:
  - evidence-1
  - what
- id: ecrec
  source: '0x40fb1c0f6f73b9fc5a81574ff39d27e0ba06b17b'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: ecrecover(
  says: the signer must equal the address ecrecover returns, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x40fb1c0f6f73b9fc5a81574ff39d27e0ba06b17b'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 13
  - 25
  has: sender = payable(msg.sender);
  says: a call that does not come from the contract itself uses msg.sender, so the account can act directly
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
- who: r-40fb1c0f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tyson NFT holders whose accounts take real code lose the signed relay path. A signed shortcut
    (permit, signed relay or vote) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19
    INFORMATIONAL (a migration notice: it breaks only when a holder moves its own account to code), was LOW. Filed
    as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (NativeMetaTransaction.sol:33-67) gates on ecrecover only, no pause or ERC-1271 path; ContentMixin msg.sender keeps direct calls open, matching PQ-19."
  claims: "7efdefcb811362c5e0aa8ae2515df0514cb131eefec422b11325c4c33634ea49"
- who: "skylenet:T-01a264c0-4d6e-76d1-84f9-c207fa419123, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol 97-104) is signer==ecrecover; msgSender falls back to msg.sender for direct calls; the only ecrecover; name is the Mike Tyson NFT Collection"
  claims: "7efdefcb811362c5e0aa8ae2515df0514cb131eefec422b11325c4c33634ea49"
related: []
---

## What happens

This NFT collection lets a holder act through a relayer with an ECDSA signature, or by calling the token directly. A holder whose account takes real code can no longer sign for the relay; an EIP-7702 delegation keeps working. Direct calls from that account stay open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x40fb1c0f6f73b9fc5a81574ff39d27e0ba06b17b#code) accepts a relayed call only if ecrecover returns the named user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) verifies the user's signature with ecrecover (verify, lines 97-104), then calls the contract itself with the user address appended; _msgSender (ERC721Tradable.sol 189-196) reads that appended address, so OpenZeppelin's transfer, approval and onlyOwner checks treat the signer as the caller. The same checks accept a direct call from the account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second signature path: the only ecrecover is in verify (lines 97-104).
- Ruled out: a rated issue: ecrecover gets all gas, no fixed amount.
- Ruled out: owner is an EOA (0x3295..., no code at the block), so nobody is locked out by its signature path either.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
