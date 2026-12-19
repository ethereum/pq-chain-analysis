---
id: redshillizdropsimplerc721-6cceacd1-rotate-signer-before-migrating
format: 2
title: Drop mint stops if its signer account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cceacd14ec6ea79c53c325d765521514e9c49bf'
  name: RedShillizDropsImplERC721
  code: verified
  code_url: https://etherscan.io/address/0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de#code
  proxy_of: '0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de'
  copies: 3
  family: bb7447d070e535e483409c6535a27fa1
  upgradeable: 'no'
  admin: '0x8c1e7077f5e0c4fc70a70d3170b8002499255cf5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the designated signer with setDesignatedSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: clone-code
  code: '0x6cceacd14ec6ea79c53c325d765521514e9c49bf'
  is: contract
  bytes: 45
  says: this address is a 45-byte proxy contract
  for:
  - notes
- id: clone-target
  bytecode: '0x6cceacd14ec6ea79c53c325d765521514e9c49bf'
  has: f64f27a9ee91844bc85d19b3eb6257bc0fce41de
  says: the proxy runtime embeds implementation 0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de
  for:
  - notes
- id: mint-entry
  source: '0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 237
  - 247
  has: _validateCall(mintInfo, false);
  says: mintTokens runs every batch entry through the signature check
  for:
  - evidence-1
  - what
- id: compare
  source: '0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 91
  - 93
  has: if (getSigner(signedData) != designatedSigner) {
  says: the recovered address is compared with the stored designated signer and reverts InvalidSigner on mismatch
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 429
  - 434
  has: return ECDSA.recover(digest, _signer.signature);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover-zero
  source: '0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: if (signer == address(0)) {
  says: a recovery that returns no address is rejected
  for:
  - what
- id: ecdsa-revert
  source: '0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: a rejected recovery reverts the call
  for:
  - what
- id: rotate
  source: '0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de'
  file: utils/RedShillizDropsImplERC721.sol
  lines:
  - 298
  - 300
  has: function setDesignatedSigner(address _designatedSigner) external onlyOwner {
  says: the owner alone can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-signer
  source: '0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de'
  file: utils/RedShillizDropsImplERC721.sol
  line: 76
  has: designatedSigner = _designatedSigner;
  says: init stores the designated signer
  for:
  - evidence-2
- id: owner-state
  call: '0x6cceacd14ec6ea79c53c325d765521514e9c49bf'
  fn: owner()(address)
  is: '0x8c1e7077f5e0c4fc70a70d3170b8002499255cf5'
  says: the owner at the block is 0x8c1e7077f5e0c4fc70a70d3170b8002499255cf5
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0x8c1e7077f5e0c4fc70a70d3170b8002499255cf5'
  min: 1
  says: the owner account has sent transactions and is live
  for:
  - action
  - justification
  - what
- id: signer-state
  call: '0x6cceacd14ec6ea79c53c325d765521514e9c49bf'
  fn: designatedSigner()(address)
  is: '0x3f290fb559a27e67b20a6ab12a64d87a913bac59'
  says: the stored designated signer at the block is 0x3f290fb559a27e67b20a6ab12a64d87a913bac59
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x3f290fb559a27e67b20a6ab12a64d87a913bac59'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: group-state
  call: '0x6cceacd14ec6ea79c53c325d765521514e9c49bf'
  fn: groupId()(uint8)
  is: 0
  says: no sale condition has been created
  for:
  - evidence-3
  - what
- id: supply-state
  call: '0x6cceacd14ec6ea79c53c325d765521514e9c49bf'
  fn: supplySettings()((uint32,uint32,uint32))
  is:
  - 0
  - 0
  - 0
  says: no supply is set
  for:
  - evidence-3
  - what
- id: minted-state
  call: '0x6cceacd14ec6ea79c53c325d765521514e9c49bf'
  fn: getCurrentTokenId()(uint256)
  is: 0
  says: no token has been minted
  for:
  - evidence-3
  - what
- id: paused-state
  call: '0x6cceacd14ec6ea79c53c325d765521514e9c49bf'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: no-1271
  selector: '0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 entry point
  for:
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
- who: r-6cceacd1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RedShillizDropsImplERC721 clone: mintTokens checks each entry''s ECDSA signature against the stored
    designatedSigner; a signer account with real code is refused until the owner calls setDesignatedSigner; INFORMATIONAL
    migration notice, PQ-17, nothing breaks until the holder moves its account to code. Fix: call setDesignatedSigner
    before the signer takes real code. No corrections: the author''s draft and the refuter''s agreement stand.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: _validateCall reverts InvalidSigner unless ECDSA recovery equals stored designatedSigner (lines 91-93, 429-434); setDesignatedSigner is onlyOwner (298-300); owner live, signer code-less, no sale set."
  claims: "6ba137eed6acac88fbf49f8b3a54ecd1fe995cc7dcb1178096352c8cba3d7bfb"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: _validateCall reverts InvalidSigner unless ECDSA recovery equals stored designatedSigner (lines 91-93, 429-434); setDesignatedSigner is onlyOwner (298-300); owner live, signer code-less, no sale set."
  claims: "6ba137eed6acac88fbf49f8b3a54ecd1fe995cc7dcb1178096352c8cba3d7bfb"
related: []
---

## What happens

The mint accepts entries signed by the stored designated signer and checks each signature with ECDSA. If that signer's account takes real code, recovery reverts and minting stops until the owner replaces it; an EIP-7702 delegation keeps working. No sale is set up yet, but the owner is live.

## Evidence

- [Source](https://etherscan.io/address/0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de#code): _validateCall recovers each signature with ECDSA and reverts InvalidSigner when it is not designatedSigner.
- [Source](https://etherscan.io/address/0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de#code): setDesignatedSigner is onlyOwner and stores a new signer.
- This address has an owner and a designated signer set, but no sale condition, supply or minted token: [address](https://etherscan.io/address/0x6cceacd14ec6ea79c53c325d765521514e9c49bf#code).

## Reviewer notes

### Mechanism

0x6cceacd14ec6ea79c53c325d765521514e9c49bf is a 45-byte EIP-1167 clone delegating to 0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de (RedShillizDropsImplERC721). mintTokens (utils/RedShillizDropsImplERC721.sol lines 237-247) loops over Signer.signer entries and calls _validateCall(mintInfo, false). _validateCall (lines 81-93) computes getSigner(signedData) (lines 403-407) through _verify (lines 429-434): an EIP-712 digest over groupId, tokenAmount, timestamp, userAddress and tokenURI, then ECDSA.recover(digest, signature). ECDSA.tryRecover calls ecrecover (ECDSA.sol lines 139-142) and treats address(0) as InvalidSignature, which _throwError reverts (lines 26-27). _validateCall compares the recovered address with designatedSigner and reverts InvalidSigner on mismatch (lines 91-93). designatedSigner is set in init (line 76) and replaced only by the owner through setDesignatedSigner (lines 298-300). At block 26,438,999 the clone is initialized: owner 0x8c1e7077f5e0c4fc70a70d3170b8002499255cf5 (EOA, nonce 368), designatedSigner 0x3f290fb559a27e67b20a6ab12a64d87a913bac59 (no code, nonce 0), paused false, groupId 0, supplySettings (0,0,0), next token id 0. Under EIP-8151, once the designated signer's account has real code, ecrecover returns nothing and the mint reverts until the owner sets another signer; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: No ERC-1271 fallback: the implementation has no isValidSignature selector and getSigner calls ECDSA.recover only (lines 403-407, 429-434).
- Ruled out: No direct mint beside the signed one: mintTokens is the only mint entry point and every entry goes through _validateCall; ERC721A's _mint is internal.
- Ruled out: This address is in use: it is initialized (name 'oktavouch', marketplaceFee 10, owner and designatedSigner set); the implementation 0xf64f27a9ee91844bc85d19b3eb6257bc0fce41de itself has designatedSigner zero and name empty, and is not the row's address.
- Ruled out: Other patterns: the signature is checked in the same call that mints, so no party acted on a rechecked signature; no user signature is checked against the user's own address; no fixed gas stipend is given to ecrecover.
- Ruled out: Two other addresses run the same code (header copies 3); this card covers 0x6cceacd14ec6ea79c53c325d765521514e9c49bf only.
- Ruled out: No real transaction replay is available in the dossier (scan and use are empty); evidence is the verified source and reads at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
