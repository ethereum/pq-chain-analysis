---
id: genericpfp-a7367c89-rotate-signer-before-migrating
format: 2
title: genericPfp minting stops if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7367c89434ac03c8410306936106e31a91346fe'
  name: genericPfp
  code: verified
  code_url: https://etherscan.io/address/0xa7367c89434ac03c8410306936106e31a91346fe#code
  copies: 3
  family: 1775ce77f7ce93c8a70af1e25fcafed4
  upgradeable: 'no'
  admin: '0x2ab4dd403864509b85e59aef060a9e59f28bfaae'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Rotate validSigner with setValidSigner before the signer account takes real code; an EIP-7702 delegation
  still works.
evidence_level: source
checks:
- id: ecrecover
  source: '0xa7367c89434ac03c8410306936106e31a91346fe'
  file: src/GenericPfp.sol
  line: 116
  has: address actualSigner = ecrecover(messageHash, v, r, s);
  says: mintWithSignature recovers the signer address with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: signer-eq
  source: '0xa7367c89434ac03c8410306936106e31a91346fe'
  file: src/GenericPfp.sol
  line: 120
  has: require(actualSigner == validSigner, "Invalid signer");
  says: the recovered address must equal the stored validSigner
  for:
  - evidence-1
  - what
- id: signer-zero
  source: '0xa7367c89434ac03c8410306936106e31a91346fe'
  file: src/GenericPfp.sol
  line: 119
  has: 'require(actualSigner != address(0), "ECDSA: invalid signature");'
  says: an empty recovery makes the mint revert
  for:
  - what
- id: set-signer
  source: '0xa7367c89434ac03c8410306936106e31a91346fe'
  file: src/GenericPfp.sol
  lines:
  - 51
  - 52
  has: function setValidSigner(address _validSigner) external onlyOwner { validSigner = _validSigner;
  says: setValidSigner, onlyOwner, replaces the stored validSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0xa7367c89434ac03c8410306936106e31a91346fe'
  file: lib/openzeppelin-contracts/contracts/access/Ownable.sol
  line: 51
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner restricts the call to the current owner
  for:
  - action
  - evidence-2
  - what
- id: valid-signer
  call: '0xa7367c89434ac03c8410306936106e31a91346fe'
  fn: validSigner()(address)
  is: '0xf04284f4470230b4f19c1dca4fc9cd0f93170ba6'
  says: the stored signer at the block is 0xf042…0ba6
  for:
  - evidence-3
  - what
- id: owner
  call: '0xa7367c89434ac03c8410306936106e31a91346fe'
  fn: owner()(address)
  is: '0x2ab4dd403864509b85e59aef060a9e59f28bfaae'
  says: the owner that can call setValidSigner is 0x2ab4…faae
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x2ab4dd403864509b85e59aef060a9e59f28bfaae'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x2ab4dd403864509b85e59aef060a9e59f28bfaae'
  is: 19
  says: the owner account has sent transactions, so it is live
  for:
  - action
  - evidence-2
  - justification
- id: mint-active
  call: '0xa7367c89434ac03c8410306936106e31a91346fe'
  fn: mintActive()(bool)
  is: true
  says: minting is active at the block
  for:
  - evidence-3
  - justification
  - what
- id: minted
  call: '0xa7367c89434ac03c8410306936106e31a91346fe'
  fn: mintedCount()(uint256)
  is: 148
  says: 148 tokens are minted at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf04284f4470230b4f19c1dca4fc9cd0f93170ba6'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0xf04284f4470230b4f19c1dca4fc9cd0f93170ba6'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: no-1271
  bytecode: '0xa7367c89434ac03c8410306936106e31a91346fe'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: mint-reverts
  call: '0xa7367c89434ac03c8410306936106e31a91346fe'
  fn: mintWithSignature(address,uint8,bytes32,bytes32)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a mint whose signature recovers no address reverts with ECDSA: invalid signature'
  for:
  - what
- id: mints-per
  call: '0xa7367c89434ac03c8410306936106e31a91346fe'
  fn: mintsPerAddress()(uint256)
  is: 1
  says: each address may mint once at the block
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
- who: r-a7367c89, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): genericPfp mints with an ECDSA signature recovering
    to the stored validSigner, which setValidSigner (onlyOwner) replaces. At block 26,438,999 the mint is live (mintActive
    true, 148 tokens minted), validSigner and owner are code-less live accounts, and neither ERC-1271 selector is
    in the code; a signer account taking real code stops recovering until replaced, a 7702 delegation keeps working.
    Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: mintWithSignature recovers ecrecover and compares with stored validSigner replaceable by onlyOwner; minting live with 148 tokens; signer and owner code-less; no ERC-1271."
  claims: "aab8cf16b1e1e9178b18cfabb8ec3a95fd778dceb09854d65f1894b683af631a"
related: []
---

## What happens

genericPfp's mintWithSignature recovers the signer with ECDSA and requires it to equal validSigner; the owner can replace it with setValidSigner. Minting is live; 148 tokens exist. If the signer account takes real code, ecrecover returns nothing and mints revert; an EIP-7702 delegation works.

## Evidence

- The [verified source](https://etherscan.io/address/0xa7367c89434ac03c8410306936106e31a91346fe#code) recovers the mint signer with ecrecover and requires it to equal validSigner.
- The [owner](https://etherscan.io/address/0x2AB4dd403864509b85e59aeF060a9E59f28bFAae) can replace validSigner with setValidSigner; the owner account is live.
- At the block [minting is active](https://etherscan.io/address/0xa7367c89434ac03c8410306936106e31a91346fe) with 148 tokens minted, and the signer account has no code.

## Reviewer notes

### Mechanism

mintWithSignature (src/GenericPfp.sol, lines 96-130) requires mintActive, minter == msg.sender and minted[msg.sender] < mintsPerAddress, then recovers the signer with ecrecover (line 116) and requires the result to be non-zero (line 119) and equal validSigner (line 120) before minting. validSigner is a stored address (line 17) that setValidSigner replaces (lines 51-52, onlyOwner; Ownable._checkOwner requires owner() == msg.sender, Ownable.sol line 51). At block 26,438,999: owner() is 0x2ab4dd403864509b85e59aef060a9e59f28bfaae (no code, nonce 19), validSigner() is 0xf04284f4470230b4f19c1dca4fc9cd0f93170ba6 (no code, nonce 0), mintActive() is true, mintsPerAddress() is 1 (mints-per) and mintedCount() is 148. Under EIP-8151, ecrecover returns nothing when the recovered account has real code, so line 119 reverts for every mint; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 path: the runtime code has no 1626ba7e selector and mintWithSignature calls ecrecover directly (no-1271, ecrecover).
- Ruled out: Signer unset or path closed: validSigner() is 0xf042…0ba6, mintActive() is true, and 148 tokens are minted at the block (valid-signer, mint-active, minted).
- Ruled out: Owner unable to replace the key: owner() is 0x2ab4…faae, a code-free account with nonce 19, and setValidSigner is onlyOwner (owner, owner-code, owner-nonce, only-owner).
- Ruled out: Unused implementation: this address is the deployed contract in use, with minting active and 148 tokens minted; the row lists 3 addresses running this code and this card covers this address alone (mint-active, minted).
- Ruled out: Path works today: the signer account has empty code and nonce 0 at the block, so the mint path is live until that account takes real code (signer-code, signer-nonce).
- Ruled out: Dossier has no scan, use or replay leads for this row; the finding rests on the verified source and state read at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
