---
id: uniqdrop-9293fdc3-rotate-signer-before-migrating
format: 2
title: UniqDrop owner must hand ownership over before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Burning works until the owner's account takes real code; the owner can hand ownership to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9293fdc3132608e68bd008f0d45a0c91bc2ad23f'
  name: UniqDrop
  code: verified
  code_url: https://etherscan.io/address/0x9293fdc3132608e68bd008f0d45a0c91bc2ad23f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x25cc669bbb52f36f723c35cf84b6e6e4364e9edc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Hand ownership to a plain-key account with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x9293fdc3132608e68bd008f0d45a0c91bc2ad23f'
  file: contracts/UniqDrop.sol
  line: 197
  has: return recoverSigner(ethSignedMessageHash, _signature) == owner();
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9293fdc3132608e68bd008f0d45a0c91bc2ad23f'
  file: contracts/UniqDrop.sol
  line: 213
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with the ecrecover builtin and no ERC-1271 path exists
  for:
  - evidence-1
  - justification
  - what
- id: burn
  source: '0x9293fdc3132608e68bd008f0d45a0c91bc2ad23f'
  file: contracts/UniqDrop.sol
  lines:
  - 241
  - 246
  has: verifySignature(msg.sender, _tokenId, _claimersName, _signature)
  says: burn requires the signature before it burns the holder's token
  for:
  - evidence-2
  - what
- id: transfer
  source: '0x9293fdc3132608e68bd008f0d45a0c91bc2ad23f'
  file: contracts/utils/Ownable.sol
  lines:
  - 66
  - 73
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can hand ownership to another address
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x9293fdc3132608e68bd008f0d45a0c91bc2ad23f'
  fn: owner()(address)
  is: '0x25cC669bbb52F36f723c35CF84b6E6E4364E9EDc'
  says: the owner is this account, so it can call transferOwnership
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x25cc669bbb52f36f723c35cf84b6e6e4364e9edc'
  is: empty
  says: the owner's account holds no code at the block, so its signatures count today
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9293fdc3, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UniqDrop owner must hand ownership over before moving to real code. UniqDrop lets a holder burn a
    token only with a signature from the collection owner''s key. If that owner moves its account to real code,
    no signature counts and burning stops for every holder; an EIP-7702 delegation keeps working. The owner can
    hand ownership to another key. Hand ownership to a plain-key account with transferOwnership before moving the
    owner''s account to real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader
    (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

UniqDrop lets a holder burn a token only with a signature from the collection owner's key. If that owner moves its account to real code, no signature counts and burning stops for every holder; an EIP-7702 delegation keeps working. The owner can hand ownership to another key.

## Evidence

- [verifySignature](https://etherscan.io/address/0x9293fdc3132608e68bd008f0d45a0c91bc2ad23f#code) recovers the signer with ecrecover and requires it to equal owner().
- [burn](https://etherscan.io/address/0x9293fdc3132608e68bd008f0d45a0c91bc2ad23f#code) requires that signature before it burns the holder's token.

## Reviewer notes

### Mechanism

burn (UniqDrop.sol 235-248) requires the caller to own the token and verifySignature to hold. verifySignature (188-198) rebuilds the signed message hash and compares ecrecover's result (recoverSigner, 200-214) with owner(). The owner is the Ownable constructor argument and can be replaced by transferOwnership (Ownable.sol 66-73) or cleared by renounceOwnership. At the block the owner is a plain account (no code, nonce 187). Under EIP-8151 ecrecover returns nothing for an account with real code, so the comparison fails for every signature. The owner's own onlyOwner calls still work from such an account, since they test msg.sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: verifySignature has none (lines 188-198).
- Ruled out: a burn without a signature: burn has no other path (lines 235-248).
- Ruled out: a gas amount fixed in the code: the recovery is the plain ecrecover builtin, no fixed gas is given.
- Ruled out: copies: the dossier lists none; the code is not a proxy and the address is in use (2 calls in the 90 days to the block).
- Ruled out: the dossier shows no recovery by this address in the latest transactions traced; the two calls read were not burns, so how often burn is used is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
