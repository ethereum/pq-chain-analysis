---
id: sbtfactory-0fd2269c-rotate-signer-before-migrating
format: 2
title: Soulbound badge mint signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Mints stop for a type once its signer moves to real code; the type's creator can name a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0fd2269cd4580de72140f53130be87fbeea7dc61'
  name: SBTFactory
  code: verified
  code_url: https://etherscan.io/address/0x0fd2269cd4580de72140f53130be87fbeea7dc61#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a mint signer with setAuthorizedSigner (or removeGlobalSigner and addGlobalSigner) before its account
  takes real code.
evidence_level: source
checks:
- id: mintsig
  source: '0x0fd2269cd4580de72140f53130be87fbeea7dc61'
  file: src/SBTFactory.sol
  line: 225
  has: 'require(_verifySignature(sbtTypeId, msg.sender, signature), "SBTFactory: Invalid signature");'
  says: minting requires a valid signature for the minter
  for:
  - what
- id: recover
  source: '0x0fd2269cd4580de72140f53130be87fbeea7dc61'
  file: src/SBTFactory.sol
  line: 306
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: global
  source: '0x0fd2269cd4580de72140f53130be87fbeea7dc61'
  file: src/SBTFactory.sol
  line: 309
  has: if (globalAuthorizedSigners[recoveredSigner]) {
  says: a global signer's signature is accepted
  for:
  - evidence-1
  - what
- id: typesigner
  source: '0x0fd2269cd4580de72140f53130be87fbeea7dc61'
  file: src/SBTFactory.sol
  lines:
  - 314
  - 321
  has: return recoveredSigner == sbtTypeSigner;
  says: otherwise the recovered address must equal the type's signer, or its creator when unset
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0fd2269cd4580de72140f53130be87fbeea7dc61'
  file: src/SBTFactory.sol
  lines:
  - 124
  - 125
  has: sbtTypes[sbtTypeId].authorizedSigner = signer;
  says: setAuthorizedSigner replaces a type's signer
  for:
  - action
  - evidence-2
  - justification
- id: creatorcheck
  source: '0x0fd2269cd4580de72140f53130be87fbeea7dc61'
  file: src/SBTFactory.sol
  line: 54
  has: 'require(sbtTypes[sbtTypeId].creator == msg.sender, "SBTFactory: Only creator can call");'
  says: the creator calls the setter directly, without a signature
  for:
  - evidence-2
  - justification
- id: globaladd
  source: '0x0fd2269cd4580de72140f53130be87fbeea7dc61'
  file: src/SBTFactory.sol
  lines:
  - 198
  - 201
  has: globalAuthorizedSigners[signer] = true;
  says: addGlobalSigner adds a global signer, called by the token's owner
  for:
  - action
- id: globalremove
  source: '0x0fd2269cd4580de72140f53130be87fbeea7dc61'
  file: src/SBTFactory.sol
  lines:
  - 208
  - 210
  has: globalAuthorizedSigners[signer] = false;
  says: removeGlobalSigner removes a global signer, called by the token's owner
  for:
  - action
- id: factory
  call: '0x580ce354ad7e23ee75c5bdc9acfd4d7a95579fdb'
  fn: sbtFactory()(address)
  is: '0x0fd2269cd4580de72140f53130be87fbeea7dc61'
  says: the soulbound token takes mints from this factory
  for:
  - what
- id: tokenowner
  call: '0x580ce354ad7e23ee75c5bdc9acfd4d7a95579fdb'
  fn: owner()(address)
  is: '0x15b518ef4cbc7ca14fa9f814fe51b9788098c47e'
  says: the token's owner, who manages global signers
  for:
  - notes
- id: ownercode
  code: '0x15b518ef4cbc7ca14fa9f814fe51b9788098c47e'
  is: empty
  says: the token's owner has no code at the block
  for:
  - notes
- id: ownernotglobal
  call: '0x0fd2269cd4580de72140f53130be87fbeea7dc61'
  fn: isGlobalSigner(address)(bool)
  args:
  - '0x15b518ef4cbc7ca14fa9f814fe51b9788098c47e'
  is: false
  says: the token's owner is not a global signer
  for:
  - notes
- id: counter
  storage: '0x0fd2269cd4580de72140f53130be87fbeea7dc61'
  slot: '0x1'
  is: 0
  says: 'the badge type counter is 0: no type was created'
  for:
  - what
- id: mintable
  call: '0x0fd2269cd4580de72140f53130be87fbeea7dc61'
  fn: isMintable(uint256)(bool)
  args:
  - 1
  is: false
  says: type 1 does not exist or cannot be minted
  for:
  - what
- id: supply
  call: '0x580ce354ad7e23ee75c5bdc9acfd4d7a95579fdb'
  fn: totalSupply()(uint256)
  is: 0
  says: no badge has been minted
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0fd2269c, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SBTFactory. A badge mints only with a signature by its type''s signer or a global signer; the type''s
    creator or the token''s owner can replace them. PQ-17, INFORMATIONAL. No badge type exists yet, but anyone can
    create one, so it is unused rather than closed. The refuter agrees; no correction made.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs a signature by the type's signer or a global signer; the creator replaces the former by a direct call; no type exists yet, anyone can create one."
  claims: "586f24e7f7b1e802594d85e60e6642daeae8371ed1928ca9d109e800ecd8c7af"
related: []
---

## What happens

This factory mints soulbound badges only when a signer approves the minter by ECDSA: the type's signer, its creator by default, or a global signer. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. No badge type exists yet and none is minted.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x0fd2269cd4580de72140f53130be87fbeea7dc61#code) recovers the signer with ECDSA and accepts only a global signer or the type's signer.
- [setAuthorizedSigner](https://etherscan.io/address/0x0fd2269cd4580de72140f53130be87fbeea7dc61#code) lets a type's creator replace its signer by a direct call.

## Reviewer notes

### Mechanism

mintWithSignature (line 225) and mintForWithSignature (line 240) require _verifySignature. _verifySignature (lines 298-322) hashes chainid, type id, user and this address, recovers the signer with OpenZeppelin ECDSA (line 306), returns true if the recovered address is a global signer (line 309), else compares it with the type's authorizedSigner, or the creator when that is zero (lines 314-321). There is no ERC-1271 path. setAuthorizedSigner (lines 124-127) is onlyCreator, a check of msg.sender (lines 52-56), so a creator whose account has real code can still name a new signer directly. Global signers are added and removed by the owner of the SoulBoundToken (lines 198-212), an account with no code at the block. The token's sbtFactory is this address. At the block the type counter (slot 1) is 0, type 1 is not mintable and the token's total supply is 0: the factory is wired but unused, and anyone can create a type with createSBTType.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for signers with real code: _verifySignature has none (lines 298-322).
- Ruled out: a mint without a signature: both mint functions require _verifySignature (lines 225, 240); the token's mint is onlyFactory.
- Ruled out: a closed path: no type exists, but createSBTType is open to anyone (lines 74-119), so the signed path can open again.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which uses the ecrecover builtin with all gas.
- Ruled out: global signers were not enumerated: that needs GlobalSignerUpdated logs; the token owner is not one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
