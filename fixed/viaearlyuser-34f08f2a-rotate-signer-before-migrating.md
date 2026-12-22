---
id: viaearlyuser-34f08f2a-rotate-signer-before-migrating
format: 2
title: Via Early User mints stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34f08f2a3f4a86531e9c4139fde571a62689afec'
  name: ViaEarlyUser
  code: verified
  code_url: https://etherscan.io/address/0x34f08f2a3f4a86531e9c4139fde571a62689afec#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1a27cdf069f2e8cc5b77b72bea43851086af5d83'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Install a new signer key with setSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: mint
  source: '0x34f08f2a3f4a86531e9c4139fde571a62689afec'
  file: contracts/merged/ViaEarlyUser.sol
  lines:
  - 1519
  - 1521
  has: _checkSignature(signature, expiry);
  says: mint checks the permit signature before minting
  for:
  - evidence-1
  - what
  - whose
- id: tomsg
  source: '0x34f08f2a3f4a86531e9c4139fde571a62689afec'
  file: contracts/merged/ViaEarlyUser.sol
  line: 1525
  has: _mint(msg.sender, tokenId);
  says: the token goes to the caller
  for:
  - what
  - whose
- id: recover
  source: '0x34f08f2a3f4a86531e9c4139fde571a62689afec'
  file: contracts/merged/ViaEarlyUser.sol
  line: 1571
  has: address realSigner = ECDSA.recover(digest, signature);
  says: the permit's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x34f08f2a3f4a86531e9c4139fde571a62689afec'
  file: contracts/merged/ViaEarlyUser.sol
  line: 1573
  has: realSigner == signer || realSigner == oldSigner,
  says: the recovered address must be the stored signer or the previous one
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x34f08f2a3f4a86531e9c4139fde571a62689afec'
  file: contracts/merged/ViaEarlyUser.sol
  lines:
  - 1532
  - 1534
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can set a new signer
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0x34f08f2a3f4a86531e9c4139fde571a62689afec'
  file: contracts/merged/ViaEarlyUser.sol
  line: 1184
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner admits only the owner
  for:
  - evidence-2
- id: owner
  call: '0x34f08f2a3f4a86531e9c4139fde571a62689afec'
  fn: owner()(address)
  is: '0x1a27cdf069f2e8cc5b77b72bea43851086af5d83'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x1a27cdf069f2e8cc5b77b72bea43851086af5d83'
  is: 155
  says: the owner is an account that has sent 155 transactions
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x34f08f2a3f4a86531e9c4139fde571a62689afec'
  fn: signer()(address)
  is: '0xfa00077fdd35858f32861a0d9ea36cc2f374588a'
  says: the stored signer key at the block
  for:
  - notes
- id: signer-code
  code: '0xfa00077fdd35858f32861a0d9ea36cc2f374588a'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: oldsigner
  call: '0x34f08f2a3f4a86531e9c4139fde571a62689afec'
  fn: oldSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no previous signer is set
  for:
  - notes
- id: supply
  call: '0x34f08f2a3f4a86531e9c4139fde571a62689afec'
  fn: lastTokenId()(uint256)
  is: 28233
  says: 28,233 tokens minted by the block
  for:
  - what
- id: supply-2022
  call: '0x34f08f2a3f4a86531e9c4139fde571a62689afec'
  fn: lastTokenId()(uint256)
  is: 28233
  at: 15428822
  says: 'the same count at block 15,428,822 (2022): no mint since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34f08f2a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ViaEarlyUser mints an NFT only on a permit its one stored signer key signs with ECDSA (no ERC-1271
    path, zero recovery rejected); the live owner can replace that key with setSigner. PQ-17, INFORMATIONAL: the
    signer must be rotated before its account takes real code. Minting is dormant since 2022 (lastTokenId unchanged)
    but not closed, as the card says. No project: the source names no team. Kept as the author wrote it; the refuter
    agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires ECDSA.recover == signer or oldSigner (ViaEarlyUser.sol:1571-1573); owner-only setSigner (1532-1534) replaces it; owner live (nonce 155)"
  claims: "151a6fad490cd15cf9956ab3c11535c2381c8e96da51a4e4411bbd622cdfd376"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and compare re-read: mint accepts only the stored signer or oldSigner by ECDSA, the live owner's setSigner replaces it; dormant since 2022 as the card says, all checks matched"
  claims: "151a6fad490cd15cf9956ab3c11535c2381c8e96da51a4e4411bbd622cdfd376"
related: []
---

## What happens

This NFT contract mints one token to a caller who shows a mint permit signed with ECDSA by its stored signer key. If that key's account takes real code, new permits stop working; an EIP-7702 delegation keeps working. It has minted 28,233 tokens, none since 2022.

## Evidence

- [mint](https://etherscan.io/address/0x34f08f2a3f4a86531e9c4139fde571a62689afec#code) recovers the permit's signer with ECDSA and requires it to be the stored signer or the previous one.
- The [owner](https://etherscan.io/address/0x1a27cdf069f2e8cc5b77b72bea43851086af5d83) can replace the signer with setSigner.

## Reviewer notes

### Mechanism

mint(signature, expiry) calls _checkSignature, which requires block.timestamp < expiry, builds the eth-signed hash of (msg.sender, expiry), recovers it with OpenZeppelin ECDSA.recover (ecrecover; a zero result reverts) and requires the result to equal signer or oldSigner. It then requires hasMinted[msg.sender] to be false and mints the next token id to msg.sender. setSigner (onlyOwner) moves signer to oldSigner and stores the new key. At block 26,438,999 signer is 0xfa00077fdd35858f32861a0d9ea36cc2f374588a, an account with no code and nonce 0; oldSigner is zero, which can never match because a zero recovery reverts; owner is 0x1a27cdf069f2e8cc5b77b72bea43851086af5d83, an account with no code and nonce 155. lastTokenId is 28,233 at block 15,428,822 and the same at 26,438,999: no mint since. Under EIP-8151, permits signed by the signer key stop recovering once that account holds real code; the owner restores minting by installing a new key with setSigner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _checkSignature has none (lines 1562-1576).
- Ruled out: a direct mint path without a signature: mint is the only function that calls _mint.
- Ruled out: a path closed for good: permits carry their own expiry, so the signer can still issue new ones, and the owner is a live account that can set a new signer.
- Ruled out: a key already with code: the signer has no code and nonce 0 at the block.
- Ruled out: the recent transactions: the three latest traced calls are setApprovalForAll (0xa22cb465) and recover nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
