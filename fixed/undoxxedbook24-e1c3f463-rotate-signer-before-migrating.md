---
id: undoxxedbook24-e1c3f463-rotate-signer-before-migrating
format: 2
title: Mint signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1c3f463e2f57752de04a1333aa55970819bdc4e'
  name: UNDOXXEDBOOK24
  code: verified
  code_url: https://etherscan.io/address/0xe1c3f463e2f57752de04a1333aa55970819bdc4e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcb195a6748b85e1e62afe0c838a24f55c2ab649e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call setSigner with a new key before the signer's account moves to real code.
evidence_level: source
checks:
- id: cmp
  source: '0xe1c3f463e2f57752de04a1333aa55970819bdc4e'
  file: src/ERC721/verification/Verification.sol
  line: 33
  has: return recoverSigner(ethSignedMessageHash, _signature) == _signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xe1c3f463e2f57752de04a1333aa55970819bdc4e'
  file: src/ERC721/verification/Verification.sol
  line: 53
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: mods
  source: '0xe1c3f463e2f57752de04a1333aa55970819bdc4e'
  file: src/ERC721/UNDOXXED.sol
  line: 60
  has: Verification.verifySignature(signer, _to,
  says: the verify modifier checks the signature against the stored signer
  for:
  - what
- id: slot
  storage: '0xe1c3f463e2f57752de04a1333aa55970819bdc4e'
  slot: '0x19'
  is: '0x00000000000000000000000090d41fa17a8df96e7dff80227b4fc7d208dfd026'
  says: the stored signer is 0x90d4...d026
  for:
  - what
- id: signereoa
  code: '0x90d41fa17a8df96e7dff80227b4fc7d208dfd026'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: setter
  source: '0xe1c3f463e2f57752de04a1333aa55970819bdc4e'
  file: src/ERC721/UNDOXXED.sol
  lines:
  - 299
  - 301
  has: function setSigner(address _newSigner) external onlyOwner {
  says: setSigner replaces the signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe1c3f463e2f57752de04a1333aa55970819bdc4e'
  fn: owner()(address)
  is: '0xCB195A6748b85e1e62Afe0c838A24F55C2AB649E'
  says: the owner is 0xCB19...649E
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  code: '0xcb195a6748b85e1e62afe0c838a24f55c2ab649e'
  is: empty
  says: the owner is a key-held account with no code
  for:
  - action
  - justification
  - what
- id: pubopen
  call: '0xe1c3f463e2f57752de04a1333aa55970819bdc4e'
  fn: isPublic()(bool)
  is: 'true'
  says: public minting is open at the block
  for:
  - what
- id: pubsrc
  source: '0xe1c3f463e2f57752de04a1333aa55970819bdc4e'
  file: src/ERC721/UNDOXXED.sol
  line: 228
  has: if (!isPublic) revert PublicSaleNotStarted();
  says: mint needs no signature, only isPublic
  for:
  - what
- id: pubprice
  call: '0xe1c3f463e2f57752de04a1333aa55970819bdc4e'
  fn: getPublicPrice()(uint256)
  is: '64000000000000000'
  says: public price is 0.064 ETH
  for:
  - what
- id: wlprice
  call: '0xe1c3f463e2f57752de04a1333aa55970819bdc4e'
  fn: getWhitelistPrice()(uint256)
  is: '74000000000000000'
  says: whitelist price is 0.074 ETH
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
- who: r-e1c3f463, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-1 (non-blocking): privateWhitelistMint is a third signed path not named, and allowlistMint/privateWhitelistMint
    revert for nonzero amounts now (reserves 0); only whitelistMint is live (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mint signer key must be replaced before its account takes real code. Whitelist and allowlist mints
    need a signature from one stored key, checked with ecrecover. If that key''s account moves to real code, those
    mints revert; an EIP-7702 delegation keeps working. The owner can replace the key. Public minting is open and
    cheaper. Call setSigner with a new key before the signer''s account moves to real code. INFORMATIONAL PQ-17
    (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check shows
    whose money it is).'
related: []
---

## What happens

Whitelist and allowlist mints need a signature from one stored key, checked with ecrecover. If that key's account moves to real code, those mints revert; an EIP-7702 delegation keeps working. The owner can replace the key. Public minting is open and cheaper.

## Evidence

- [verifySignature](https://etherscan.io/address/0xe1c3f463e2f57752de04a1333aa55970819bdc4e#code) compares the ecrecover result with the stored signer; there is no ERC-1271 path.
- [setSigner](https://etherscan.io/address/0xe1c3f463e2f57752de04a1333aa55970819bdc4e#code) lets the owner install a new signer key.

## Reviewer notes

### Mechanism

allowlistMint, whitelistMint and privateWhitelistMint carry the verify modifier, which calls Verification.verifySignature(signer, msg.sender, ...). It recovers the address with ecrecover and requires it to equal the stored signer (slot 25, an account with no code and no transactions at the block). There is no ERC-1271 branch. setSigner(address) is onlyOwner; the owner is a key-held account with no code. If the signer's account took real code, ecrecover would return nothing under EIP-8151 and every signed mint would revert with invalidSignature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed: not closed for good; the owner could refill the free reserve with setReserveToken1/2 (both 0 now), so the allowlist path can reopen.
- Ruled out: direct path: mint() needs no signature, is open (isPublic true) and costs 0.064 ETH against 0.074 for the whitelist, so the signed mints are not the only way to buy.
- Ruled out: breaks by itself: the contract gives ecrecover no fixed gas and the dossier holds no replay; the last two calls (block 25837454) were safeTransferFrom, no recovery.
- Ruled out: copies: none; the dossier lists no other address with this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
