---
id: cybeedao-9b812c65-fixed-signer
format: 2
title: CybeeDAO claims stop if its fixed claim signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the claim key's account takes real code; claimants cannot make it vouch, and no function
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  name: CybeeDAO
  code: verified
  code_url: https://etherscan.io/address/0x9b812c65529ec7d20ab630235ae20fde022c8ad3#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the claim signer's account free of real code; only a new deployment can replace the signer.
evidence_level: source
checks:
- id: recover
  source: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  file: CybeeDAO.sol
  line: 853
  has: ECDSA.recover(digest, signature) == cSigner,
  says: claim recovers the signer with ECDSA and compares it with cSigner
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  file: CybeeDAO.sol
  line: 854
  has: '"CybeeDAO: Invalid signature"'
  says: claim reverts when the recovered address is not cSigner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  file: CybeeDAO.sol
  line: 803
  has: address public immutable cSigner;
  says: the claim signer is an immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  file: CybeeDAO.sol
  line: 834
  has: cSigner = _signer;
  says: the claim signer is set in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: digest
  source: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  file: CybeeDAO.sol
  lines:
  - 846
  - 849
  has: msg.sender,
  says: the signed claim names msg.sender as receiver, so the claimant sends the transaction
  for:
  - justification
  - what
- id: mintcaller
  source: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  file: CybeeDAO.sol
  line: 860
  has: _mint(msg.sender, amount);
  says: a passing claim mints the amount to the caller
  for:
  - evidence-1
  - what
- id: cap
  source: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  file: CybeeDAO.sol
  line: 810
  has: uint256 public constant MAX_SUPPLY = 10_000_000_000e18;
  says: the supply cap is 10,000,000,000 tokens of 18 decimals
  for:
  - evidence-2
  - what
- id: capcheck
  source: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  file: CybeeDAO.sol
  line: 840
  has: 'require(total <= MAX_SUPPLY, "CybeeDAO: Exceed max supply");'
  says: claim's only guard besides the signature is the supply cap
  for:
  - evidence-2
- id: ozrecover
  source: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  file: CybeeDAO.sol
  line: 606
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: ozzero
  source: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  file: CybeeDAO.sol
  lines:
  - 607
  - 608
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero result from ecrecover is an error, which recover turns into a revert
  for:
  - what
- id: supply
  call: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  fn: totalSupply()(uint256)
  is: '7010003743220000000022000000'
  says: total supply at the block is 7,010,003,743.22 tokens
  for:
  - evidence-2
- id: signer
  call: '0x9b812c65529ec7d20ab630235ae20fde022c8ad3'
  fn: cSigner()(address)
  is: '0x0c137144f6d0ab5a6213596b75dcd7fb1ad4fc1e'
  says: the claim signer at the block
  for:
  - action
  - evidence-2
- id: signercode
  code: '0x0c137144f6d0ab5a6213596b75dcd7fb1ad4fc1e'
  is: empty
  says: the claim signer's account has no code at the block
  for:
  - action
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9b812c65, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty on a card shown as confirmed; it should say what the team does first, e.g. ''Keep
    the claim signer''s account free of real code, or have it vouch for each claim; only a new deployment replaces
    it.'' (the card was edited after this answer)'
- who: reader-197, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CybeeDAO mints a claim only when the EIP-712 signature recovers to cSigner, set once in the constructor;
    supply is below the cap, so the path is open. Kept as PQ-17 fixed-signer, INFORMATIONAL, impact liveness, unfixed
    third-party: claimants send the claims and cannot make the key vouch (PQ-17 rulings of 2026-12-19). Corrected
    by the reader on the refuter''s one objection: the author left the action empty; it now says to keep the claim
    signer''s account free of real code, since only a new deployment replaces the key.'
- who: "reader-197"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers against immutable cSigner set only in the constructor (CybeeDAO.sol:803,834,853); supply below cap, signer code empty and nonce 0 at the block"
  claims: "92b402dc751eb39a66b142b9b9886ed3c9e828fcfb848a0823335ae0bd3256c6"
related: []
---

## What happens

CybeeDAO mints tokens to a caller who shows a claim signed by one ECDSA key fixed at deployment, up to a 10 billion supply cap. If that key's account takes real code, claims fail: nothing replaces the key, and claimants cannot make it vouch.

## Evidence

- [claim](https://etherscan.io/address/0x9b812c65529ec7d20ab630235ae20fde022c8ad3#code) recovers the signer with ECDSA and mints only if it is the signer fixed in the constructor.
- Supply is 7,010,003,743.22 of a 10,000,000,000 [cap](https://etherscan.io/address/0x9b812c65529ec7d20ab630235ae20fde022c8ad3#code), so claims stay open; the signer's account has no code.

## Reviewer notes

### Mechanism

claim (lines 838-862) requires totalSupply + amount <= MAX_SUPPLY (line 840), builds an EIP-712 digest of claim(receiver = msg.sender, amount, the caller's nonce), recovers it with OpenZeppelin ECDSA.recover, which calls ecrecover and reverts on a zero result (lines 525-533, 606-609), and requires the recovered address to equal the immutable cSigner (line 853), set only in the constructor (line 834). It then raises the caller's nonce and mints amount to msg.sender (line 860). The contract is not a proxy and has no function that writes cSigner. Under EIP-8151, once the signer's account has real code ecrecover returns nothing for its signatures (an EIP-7702 delegation still recovers), so every claim reverts. Under the amended text the signer's code could vouch for each claim, but only in a transaction that runs its code first; claimants send claim and cannot make it vouch, so the amended text does not cover them. At the block the signer 0x0c13...fc1e has no code and nonce 0 (presumed live), and total supply is 7,010,003,743.22 CBD, below the 10,000,000,000 cap, so the path is open. Nothing is held for anyone: a failed claim mints nothing, so the impact is liveness.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the source has no isValidSignature call, and ECDSA.recover only calls ecrecover and reverts on a zero result (lines 525-533, 606-609).
- Ruled out: a way to replace the key: cSigner is immutable (line 803) and written only in the constructor (line 834); the source has no delegatecall and the dossier reads no proxy slot.
- Ruled out: a direct path for claimants: the only other minting function, mint (lines 868-882), is open only to the minter, 0x3d3f...8c2a at the block, once a year and up to 2% of supply; it does not serve claimants.
- Ruled out: a closed path: total supply at the block is below MAX_SUPPLY, the signer has no code, and claim has no other guard.
- Ruled out: a signature checked after others relied on it: the source shows nothing a claimant gives for a claim, so this is a notice, not a rated finding.
- Ruled out: a break with nobody migrating: ecrecover is reached through ECDSA.recover with all remaining gas; the dossier lists no replay of this address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
