---
id: paperhead-2e19b3cf-fixed-signer
format: 2
title: PaperHead claims stop if its fixed signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the free mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e19b3cf0e5149dec523680c00fc15671c88af1b'
  name: PaperHead
  code: verified
  code_url: https://etherscan.io/address/0x2e19b3cf0e5149dec523680c00fc15671c88af1b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x43716114857f867120dfa5efc9661bfbdb01d0dc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the owner account that signs claims on a plain key or an EIP-7702 delegation; only a new contract can
  replace it.
evidence_level: source
checks:
- id: recover
  source: '0x2e19b3cf0e5149dec523680c00fc15671c88af1b'
  file: CollectionBase.sol
  line: 125
  has: address signer = message.recover(signature);
  says: a claim signature is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x2e19b3cf0e5149dec523680c00fc15671c88af1b'
  file: CollectionBase.sol
  line: 126
  has: require(signer == _signingAddress, "Invalid signature");
  says: a claim signature must recover to the stored signing address
  for:
  - evidence-1
  - justification
  - what
- id: claim-window
  source: '0x2e19b3cf0e5149dec523680c00fc15671c88af1b'
  file: CollectionBase.sol
  lines:
  - 93
  - 94
  has: require(block.timestamp >= claimStartTime && block.timestamp <= claimEndTime, "Outside claim period.");
  says: claims run only while the sale is active and inside the claim window
  for:
  - what
- id: claim-fn
  source: '0x2e19b3cf0e5149dec523680c00fc15671c88af1b'
  file: ERC721CollectionBase.sol
  lines:
  - 145
  - 151
  has: _validateClaimRequest(message, signature, nonce, amount);
  says: claim checks the window and the signature, then mints to the caller with no payment
  for:
  - what
- id: init-guard
  source: '0x2e19b3cf0e5149dec523680c00fc15671c88af1b'
  file: ERC721CollectionBase.sol
  line: 45
  has: require(_signingAddress == address(0), "Already initialized");
  says: the signing address can be set only once
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init-set
  source: '0x2e19b3cf0e5149dec523680c00fc15671c88af1b'
  file: ERC721CollectionBase.sol
  line: 52
  has: _signingAddress = signingAddress;
  says: the only write of the signing address, in _initialize
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x2e19b3cf0e5149dec523680c00fc15671c88af1b'
  file: Paperhead.sol
  lines:
  - 14
  - 15
  has: _initialize(
  says: _initialize is called from the constructor
  for:
  - action
  - justification
- id: signer-slot
  storage: '0x2e19b3cf0e5149dec523680c00fc15671c88af1b'
  slot: '0x0'
  is: '0x00000000000000000000000043716114857f867120dfa5efc9661bfbdb01d0dc'
  says: the signing address (slot 0) is 0x4371...d0dc
  for:
  - action
  - what
- id: owner
  call: '0x2e19b3cf0e5149dec523680c00fc15671c88af1b'
  fn: owner()(address)
  is: '0x43716114857f867120dfa5efc9661bfbdb01d0dc'
  says: the owner is the same account as the signing key
  for:
  - action
  - what
- id: owner-code
  code: '0x43716114857f867120dfa5efc9661bfbdb01d0dc'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - action
- id: active
  call: '0x2e19b3cf0e5149dec523680c00fc15671c88af1b'
  fn: active()(bool)
  is: 'false'
  says: the sale is not active at the block
  for:
  - what
- id: remaining
  call: '0x2e19b3cf0e5149dec523680c00fc15671c88af1b'
  fn: purchaseRemaining()(uint16)
  is: '1555'
  says: 'all 1,555 tokens remain: none was ever minted'
  for:
  - what
- id: "claim-open"
  source: "0x2e19b3cf0e5149dec523680c00fc15671c88af1b"
  file: "ERC721CollectionBase.sol"
  line: 145
  has: "function claim(uint16 amount, bytes32 message, bytes calldata signature, string calldata nonce) external virtual override {"
  says: "any account can call claim, with a signature"
  for:
  - what
  - justification
  - notes
- id: "who-sends"
  source: "0x2e19b3cf0e5149dec523680c00fc15671c88af1b"
  file: "CollectionBase.sol"
  lines: [122, 123]
  has: "keccak256(abi.encodePacked(\"\\x19Ethereum Signed Message:\\n\", (20+bytes(nonce).length+bytes(uint256(amount).toString()).length).toString(), msg.sender, nonce, uint256(amount).toString()));\n        require(message == expectedMessage, \"Malformed message\");"
  says: "the signed message has to name the caller"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2e19b3cf, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: refuter agrees: PaperHead''s claim signer is set once in the constructor and nothing replaces it,
    so the issue is a fixed signer; the sale is dormant and the live owner can reopen it; INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers to _signingAddress (CollectionBase.sol:125-126), written only once in _initialize from the constructor; slot 0 equals owner(), and the sale is inactive with the window at 0."
  claims: "28320d0ded5735b8a5c846172e512a1d761856d66c178bab3d5dcba1b1c59732"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Free-mint claim needs a constructor-set signer (the owner's account), no setter; sale inactive, owner can reopen; only a mint is refused; nothing held"
  claims: "577d85de49995bd9de83242fd7763835eb2e45a46c47883b37bd76d5c0358e11"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: who-sends now backs it: CollectionBase 122-123 hash msg.sender into the signed message and require a match; claim reaches them (lines 85-86); claimants can't make the key vouch: unfixed holds."
  claims: "eb03973d270f8a53033cc694b7212e63bd00d81e088893677bd0f2a17fb98fb3"
related: []
---

## What happens

PaperHead lets a caller mint free tokens with a claim signed by one key set at deployment, the owner's account. If it takes real code, claims are refused and claimants can't make it vouch; nothing replaces the key. The sale isn't active and nothing is minted. A 7702 delegation still works.

## Evidence

- [CollectionBase](https://etherscan.io/address/0x2e19b3cf0e5149dec523680c00fc15671c88af1b#code) recovers a claim signature with ECDSA and requires it to equal the signing address set at deployment.

## Reviewer notes

### Mechanism

claim (ERC721CollectionBase.sol 145-151) calls _validateClaimRestrictions (CollectionBase.sol 93-94: active and inside claimStartTime..claimEndTime), then _validatePurchaseRequestWithAmount, which recovers the message with OpenZeppelin ECDSA (line 125) and requires the result to equal _signingAddress (line 126). _signingAddress (slot 0) is written only in _initialize (ERC721CollectionBase.sol 45-52), which refuses once it is set and is called only from the constructor (Paperhead.sol 15-30). At the block slot 0 holds 0x4371...d0dc, which is also owner(); that account has no code and nonce 45. The sale is inactive (active() false, claim window 0) and purchaseRemaining() is 1,555 of 1,555, so no token was ever minted. The owner can activate a sale with a claim window again (activate, adminRequired), so the path is dormant, not closed. Amended text: claimants need the key's signature and lose the free mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signing key: _signingAddress is written only in _initialize, guarded by _signingAddress == address(0) and called only from the constructor; transferOwnership changes owner(), not the signing key.
- Ruled out: an ERC-1271 or code-size path: the claim check uses ECDSA recover only (CollectionBase.sol 125-126).
- Ruled out: purchase: it checks no signature at all (ERC721CollectionBase.sol 156-189), so only claim depends on the key.
- Ruled out: a direct path for the same act: the owner can mint to chosen addresses with premint, but only while the sale is inactive, and it is not the user's claim; the precedent card for this Manifold code (essence-ddb149ae-fixed-signer) is filed as a fixed signer too.
- Ruled out: a rated effect: OpenZeppelin ECDSA calls the precompile with all gas, no gas constant; nothing fails with nobody migrating.
- Ruled out: the row's old root issue (rotate-signer-before-migrating): the old note said the signer is the owner, replaceable by transferOwnership; the signer is a separate slot that equals the owner's address but has no setter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: #6034: the check on who sends the signature now says that it names the caller.
