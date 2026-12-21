---
id: bvgs-d73b17da-rotate-signer-before-migrating
format: 2
title: BVGS bag keys must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a bag key moves to real code; its holder can first rotate it with rotateBvgsKey.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd73b17da437ef27dd3890774a8a250e89c5a6221'
  name: BVGS
  code: verified
  code_url: https://etherscan.io/address/0xd73b17da437ef27dd3890774a8a250e89c5a6221#code
  copies: 2
  family: 88d3d2c18a667791b9bf6f2a8ce4db61
  admin: '0x2231d21e3d378bc2c0e7f34929d7f8a30c5cdd03'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell bag holders to rotate their bag key with rotateBvgsKey before that key's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd73b17da437ef27dd3890774a8a250e89c5a6221'
  file: contracts/SignatureVerification.sol
  line: 140
  has: address signer = expectedHash.recover(signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd73b17da437ef27dd3890774a8a250e89c5a6221'
  file: contracts/SignatureVerification.sol
  line: 141
  has: if (signer != tokenAuth.activeBvgsPublicKey) {
  says: the recovered signer must be the bag's active key
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xd73b17da437ef27dd3890774a8a250e89c5a6221'
  file: contracts/SignatureVerification.sol
  line: 151
  has: tokenAuth.activeBvgsPublicKey = newBvgsPublicKey;
  says: a signed ROTATE_KEY operation replaces the bag's key
  for:
  - action
  - evidence-2
  - justification
- id: init
  source: '0xd73b17da437ef27dd3890774a8a250e89c5a6221'
  file: contracts/SignatureVerification.sol
  line: 85
  has: _tokenAuth[tokenId].activeBvgsPublicKey = bvgsPublicKey;
  says: each bag gets its own key at mint
  for:
  - what
- id: rotatefn
  source: '0xd73b17da437ef27dd3890774a8a250e89c5a6221'
  file: contracts/Withdrawals.sol
  lines:
  - 285
  - 302
  has: OperationType.ROTATE_KEY
  says: rotateBvgsKey verifies a ROTATE_KEY signature with the new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unbag
  source: '0xd73b17da437ef27dd3890774a8a250e89c5a6221'
  file: contracts/Withdrawals.sol
  line: 67
  has: verifySignature(tokenId, messageHash, signature, address(0), OperationType.UNBAG_ETH, data);
  says: withdrawing ETH needs the key's signature
  for:
  - what
- id: burn
  source: '0xd73b17da437ef27dd3890774a8a250e89c5a6221'
  file: contracts/Withdrawals.sol
  line: 339
  has: OperationType.BURN_BAG
  says: burning a bag needs the key's signature
  for:
  - what
- id: owns
  source: '0xd73b17da437ef27dd3890774a8a250e89c5a6221'
  file: contracts/Deposits.sol
  line: 48
  has: if (_erc721.ownerOf(tokenId) != msg.sender) revert NotOwner();
  says: the caller must own the bag NFT
  for:
  - action
  - what
- id: bagfn
  source: '0xd73b17da437ef27dd3890774a8a250e89c5a6221'
  file: contracts/BVGS.sol
  lines:
  - 86
  - 107
  has: _depositETH(tokenId, msg.value);
  says: bagETH mints a bag to the depositor's chosen owner and deposits the sent ETH
  for:
  - what
  - whose
- id: owner0
  call: '0xd73b17da437ef27dd3890774a8a250e89c5a6221'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0xA7a45B3a135eFeF1C1160eC18433FdAa1B74ed64'
  says: bag 0 belongs to a user account
  for:
  - whose
- id: owner1
  call: '0xd73b17da437ef27dd3890774a8a250e89c5a6221'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x993bde7214f7428Adce225B18709873f1B82a19F'
  says: bag 1 belongs to a user account
  for:
  - whose
- id: admin
  call: '0xd73b17da437ef27dd3890774a8a250e89c5a6221'
  fn: owner()(address)
  is: '0x2231d21e3D378Bc2C0e7f34929D7f8a30c5Cdd03'
  says: the contract owner is neither bag owner
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d73b17da-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BVGS: each soulbound bag has its own signing key, and withdrawing, burning or rotating needs
    the bag owner''s call and an ECDSA signature by that key; a key whose account takes real code can no longer
    sign, and the key''s holder can rotate it first with rotateBvgsKey. Re-rated from LOW to INFORMATIONAL PQ-17.
    The card verifier found two sentences in the Reviewer notes that no check carried (the bag owners'' and keys''
    state, and the contract owner''s limit); they were removed.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms ECDSA recovery compared with a stored, owner-plus-current-key-rotatable bag key, with no ERC-1271 path; PQ-17 INFORMATIONAL migration-notice and the rotate-first action match the rules."
  claims: "de56650c23b2d656f6f681eec8a5fc1cb2461894df31a1f7a67ec063f4e2d467"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the holder loses; it sends the transaction itself (checked as the token's owner) and first calls the key's wallet, which vouches for its signature; a signed rotation can also set a new key."
related: []
---

## What happens

BVGS keeps assets in soulbound bags, and each bag has its own signing key. Withdrawing, burning or rotating needs the bag owner's call and an ECDSA signature by that key. A key whose account takes real code can no longer sign; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignature](https://etherscan.io/address/0xd73b17da437ef27dd3890774a8a250e89c5a6221#code) recovers the signer with ECDSA and requires the bag's active key.
- [rotateBvgsKey](https://etherscan.io/address/0xd73b17da437ef27dd3890774a8a250e89c5a6221#code) replaces the bag's key when the current key signs.

## Reviewer notes

### Mechanism

verifySignature (SignatureVerification.sol 120-153) rebuilds the EIP-712 digest, recovers the signer with ECDSA (line 140) and requires it to equal the bag's activeBvgsPublicKey (141). unbagETH, unbagERC20, unbagERC721, batchUnbag, burnBag, setTokenMetadataURI and rotateBvgsKey all call it after _requireOwnsBag checks that the caller owns the bag NFT. ROTATE_KEY sets the new key (151). At the block, bags 0 and 1 exist.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a key with code: verifySignature has none (line 140-141).
- Ruled out: fixed gas: the recovery is the library's ECDSA, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
