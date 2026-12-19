---
id: mintabletoken-60f80121-rotate-signer-before-migrating
format: 2
title: Rarible token minting stops if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can hand the role to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60f80121c31a0d46b5279700f9df786054aa5ee5'
  name: MintableToken
  project: rarible
  label: 'Rarible: RARI Token 2'
  code: verified
  code_url: https://etherscan.io/address/0x60f80121c31a0d46b5279700f9df786054aa5ee5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf03ba06dd459ae597357b491219fcb573f5fe683'
value:
  usd: 663
  basis: held
activity:
  txs_90d: 458
impact: liveness
action: Move ownership with transferOwnership to a key that will sign mints before the owner's account takes real
  code.
evidence_level: executed
checks:
- id: mint
  source: '0x60f80121c31a0d46b5279700f9df786054aa5ee5'
  file: MintableToken.sol
  line: 1384
  has: require(owner() == ecrecover(keccak256(abi.encodePacked(this, tokenId)), v, r, s), "owner should sign tokenId");
  says: mint requires the ECDSA signature over the token id to recover to the owner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x60f80121c31a0d46b5279700f9df786054aa5ee5'
  file: MintableToken.sol
  lines:
  - 91
  - 93
  has: function transferOwnership(address newOwner) public onlyOwner {
  says: the owner can name a new owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x60f80121c31a0d46b5279700f9df786054aa5ee5'
  file: MintableToken.sol
  line: 72
  has: return _msgSender() == _owner;
  says: owner-only functions check the caller, not a signature
  for:
  - notes
- id: owner
  call: '0x60f80121c31a0d46b5279700f9df786054aa5ee5'
  fn: owner()(address)
  is: '0xf03ba06dd459ae597357b491219fcb573f5fe683'
  says: the owner whose signature mint requires
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xf03ba06dd459ae597357b491219fcb573f5fe683'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xf03ba06dd459ae597357b491219fcb573f5fe683'
  is: 4
  says: the owner's key has sent transactions
  for:
  - notes
- id: replay
  replay: '0x3238b6918f3f9a46eed71e84e0ce4e8813ba6ba51b916d8cdf1e4e863eea3b62'
  run: eip8151_signer_code
  ok: false
  says: a real mint, a direct call to this contract, reverts under EIP-8151 with real code at the owner's account
  for:
  - evidence-3
  - what
- id: name
  call: '0x60f80121c31a0d46b5279700f9df786054aa5ee5'
  fn: name()(string)
  is: Rarible
  says: the token names itself Rarible
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-60f80121, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rarible''s MintableToken (verified; its name() is Rarible): mint requires that ecrecover over
    the token id returns owner(), with no ERC-1271 path. An owner that takes real code stops minting (a replay with
    the owner as code reverts at that check); the owner can first, or even after, name a new owner with transferOwnership,
    which checks only the caller: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact
    liveness. In use: 458 transactions in 90 days. The same address''s sender-gas-limit card (PQ-18) is filed separately;
    no gas is fixed in the code. The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (MintableToken.sol:1384) requires ecrecover == owner(); transferOwnership (91-93) is caller-gated; node shows a codeless owner and the cited tx is a direct mint here"
  claims: "ea1b4afcc13ba35244661301dc8b11bce397d8d8518c2cf4bd3308560568c07d"
related: []
---

## What happens

Minting a token here needs the contract owner's ECDSA signature over the token id. If the owner's account takes real code, that check fails and minting stops; an EIP-7702 delegation keeps working. The owner can name another owner with transferOwnership.

## Evidence

- [mint](https://etherscan.io/address/0x60f80121c31a0d46b5279700f9df786054aa5ee5#code) accepts a token only if the signature recovers to the owner.
- The [owner](https://etherscan.io/address/0xf03ba06dd459ae597357b491219fcb573f5fe683) is an account without code; transferOwnership lets it name another owner.
- A [recent mint](https://etherscan.io/tx/0x3238b6918f3f9a46eed71e84e0ce4e8813ba6ba51b916d8cdf1e4e863eea3b62) reverts when replayed with real code at the owner's account.

## Reviewer notes

### Mechanism

mint (line 1384) recovers ecrecover(keccak256(abi.encodePacked(this, tokenId)), v, r, s) and requires it to equal owner(), then mints the token to the caller with its fees and URI. Under EIP-8151 a recovery of an account with real code returns zero, so once the owner's account takes real code every mint reverts. transferOwnership (lines 91-93) is onlyOwner, which compares the caller with the owner (line 72), not a signature, so the owner can name a new signing owner before or even after it takes code. The owner at the block, 0xf03b...e683, has no code and nonce 4; it is the address recovered in 174,012 of the 174,016 recoveries the public table holds, and in the one recovery of the study's two-week window.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: mint compares the recovered address with owner() only (line 1384).
- Ruled out: a direct path: the owner calling mint itself still needs its own signature; no owner-only mint exists in the source.
- Ruled out: a key that is unset or already code: owner() is 0xf03b...e683, an account with no code and nonce 4 at the block.
- Ruled out: copies: the dossier lists no other address running this code.
- Ruled out: something that breaks by itself: the replay of tx 0x3238b691... under EIP-8151 alone runs out of gas at the sender's own limit of 299,952 gas (it used all 299,952 today); the recovery forwards all gas (no constant gas in the code). That is a separate sender-gas-limit issue on this contract, not folded into this notice; the reader can link the two findings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
