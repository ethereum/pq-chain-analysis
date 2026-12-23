---
id: omnichainfactoryproxy-a875a2ea-signed-shortcut-lost
format: 2
title: UnVault factory consent and redirect stop for accounts with real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code without ERC-1271; direct calls still vault and
  claim.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa875a2ea052454886530919b78270d81e2532966'
  name: OmnichainFactoryProxy
  project: unvault
  code: verified
  code_url: https://etherscan.io/address/0xa875a2ea052454886530919b78270d81e2532966#code
  copies: 2
  family: 41a78f5ec2c6f34aa401e5c2def7c22b
  admin: '0x58d36cec908c95943537a14f99d7a7874700c0ce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 49
impact: liveness
action: Tell holders and stranded claimants whose accounts take real code to answer ERC-1271, or use vaultExistingNFT
  and claimStrandedToken.
evidence_level: source
checks:
- id: proxy-code
  code: '0xa875a2ea052454886530919b78270d81e2532966'
  is: contract
  bytes: 2208
  says: this address runs its own 2,208-byte proxy code
  for:
  - evidence-3
- id: views-slot
  storage: '0xa875a2ea052454886530919b78270d81e2532966'
  slot: '0xd1501c77696fcbfb85b83d2c306aa157f55afade0cf1ec80d2f4d28e97c2c5c1'
  is: '0xf03ac3473ce156da855c004401fafb92316a79cd'
  says: the views slot holds FactoryViews 0xf03ac3
  for:
  - evidence-3
- id: core-slot
  storage: '0xa875a2ea052454886530919b78270d81e2532966'
  slot: '0x789edde0928d765ffed36e39a4e57ccb9be377138fee03d6f8e911ffa5ea0b16'
  is: '0xad83afc76d0213ebfbe0f78a759162b0a9774ed9'
  says: the core slot holds FactoryCore 0xad83af
  for:
  - evidence-3
- id: lz-slot
  storage: '0xa875a2ea052454886530919b78270d81e2532966'
  slot: '0xac77fd88da70a0cd2cc3c863256ea06fbfc9914746f8158dbd394ffc58b7c672'
  is: '0x48f8644f0188e831a91ea90ec385055525c7a653'
  says: the lz slot holds FactoryLZReceive 0x48f8644f
  for:
  - notes
- id: route-move
  source: '0xa875a2ea052454886530919b78270d81e2532966'
  file: ethereum/OmnichainFactoryProxy.sol
  line: 271
  has: sel == SEL_VAULT_EXISTING_FOR_MOVE ||
  says: the proxy routes vaultExistingForMove to the views slot
  for:
  - evidence-3
  - what
- id: route-claim
  source: '0xa875a2ea052454886530919b78270d81e2532966'
  file: ethereum/OmnichainFactoryProxy.sol
  line: 273
  has: sel == SEL_CLAIM_STRANDED_TOKEN_TO ||
  says: the proxy routes claimStrandedTokenTo to the views slot
  for:
  - evidence-3
  - what
- id: delegate
  source: '0xa875a2ea052454886530919b78270d81e2532966'
  file: ethereum/OmnichainFactoryProxy.sol
  line: 313
  has: let result := delegatecall(gas(), impl, 0, calldatasize(), 0, 0)
  says: the proxy runs the routed code by delegatecall with all gas
  for:
  - evidence-3
- id: team
  source: '0xa875a2ea052454886530919b78270d81e2532966'
  file: ethereum/OmnichainFactoryProxy.sol
  line: 131
  has: keccak256("unvault.factory-core.v1")
  says: the verified source names the UnVault protocol
  for:
  - project
- id: consent
  source: '0xf03ac3473ce156da855c004401fafb92316a79cd'
  file: ethereum/FactoryViews.sol
  line: 754
  has: if (!SignatureChecker.isValidSignatureNow(holder, digest, signature)) revert InvalidSignature();
  says: the holder's custody consent is checked with SignatureChecker
  for:
  - evidence-1
  - what
- id: stranded
  source: '0xf03ac3473ce156da855c004401fafb92316a79cd'
  file: ethereum/FactoryViews.sol
  line: 845
  has: if (!SignatureChecker.isValidSignatureNow(claimant, digest, signature)) revert InvalidSignature();
  says: the recorded claimant's redirect is checked with SignatureChecker
  for:
  - evidence-1
  - what
- id: stranded-release
  source: '0xf03ac3473ce156da855c004401fafb92316a79cd'
  file: ethereum/FactoryViews.sol
  line: 851
  has: UnVaultCollection(unvaultAddress).unvault(tokenId, to,
  says: the signed redirect releases the token to the chosen address
  for:
  - what
- id: fused-pull
  source: '0xf03ac3473ce156da855c004401fafb92316a79cd'
  file: ethereum/FactoryViews.sol
  line: 689
  has: IERC721(info.existingCollection).safeTransferFrom(depositor, wrapper, tokenId);
  says: the fused path pulls the depositor's token into the wrapper after the consent
  for:
  - what
- id: sigchecker-version
  source: '0xf03ac3473ce156da855c004401fafb92316a79cd'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: last updated v4.8.0
  says: the library is OpenZeppelin 4.8
  for:
  - evidence-1
- id: sigchecker-ecdsa
  source: '0xf03ac3473ce156da855c004401fafb92316a79cd'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 31
  has: ECDSA.tryRecover(hash, signature);
  says: ECDSA is tried first
  for:
  - evidence-1
  - justification
  - what
- id: sigchecker-1271
  source: '0xf03ac3473ce156da855c004401fafb92316a79cd'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 40
  has: IERC1271.isValidSignature.selector, hash, signature
  says: ERC-1271 is asked only when ECDSA did not match
  for:
  - action
  - justification
  - what
- id: direct-vault
  source: '0xad83afc76d0213ebfbe0f78a759162b0a9774ed9'
  file: ethereum/FactoryCore.sol
  line: 462
  has: IERC721(existingCollection).safeTransferFrom(msg.sender, unvaultAddress, tokenId);
  says: vaultExistingNFT pulls the caller's own token into the wrapper without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-claim
  source: '0xad83afc76d0213ebfbe0f78a759162b0a9774ed9'
  file: ethereum/FactoryCore.sol
  line: 592
  has: if (msg.sender != claimant) revert NotStrandedClaimant();
  says: claimStrandedToken lets the claimant claim by calling directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-claim-release
  source: '0xad83afc76d0213ebfbe0f78a759162b0a9774ed9'
  file: ethereum/FactoryCore.sol
  line: 598
  has: UnVaultCollection(unvaultAddress).unvault(tokenId, claimant,
  says: the direct claim releases the token to the claimant
  for:
  - evidence-2
- id: create-open
  source: '0xad83afc76d0213ebfbe0f78a759162b0a9774ed9'
  file: ethereum/FactoryCore.sol
  line: 98
  has: function createCollection(DeploymentParams memory params, uint256 salt) external payable whenNotPaused nonReentrant
  says: anyone can create a collection while the factory is not paused
  for:
  - what
- id: owner-bridge
  source: '0xad83afc76d0213ebfbe0f78a759162b0a9774ed9'
  file: ethereum/FactoryCore.sol
  line: 285
  has: address signer = digest.recover(ownerSignature);
  says: the collection-owner onboarding recovers with ECDSA only
  for:
  - notes
- id: paused
  call: '0xa875a2ea052454886530919b78270d81e2532966'
  fn: paused()(bool)
  is: 'false'
  says: the factory is not paused at the block
  for:
  - evidence-3
  - what
- id: no-collections
  call: '0xa875a2ea052454886530919b78270d81e2532966'
  fn: totalCollections()(uint256)
  is: 0
  says: no collection is registered at the block
  for:
  - evidence-3
  - what
- id: lz-sender
  call: '0xa875a2ea052454886530919b78270d81e2532966'
  fn: lzSender()(address)
  is: '0x9dDC8E4A42dF02A2e22c98d5336246e52cBD3319'
  says: the sender module that may call the fused path is set
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a875a2ea, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Omnichain factory proxy 0xa875a2ea (a three-slice proxy, verified slices): queued as PQ-17, but
    the factory stores no signer key. Its two recoveries are a holder''s EIP-712 custody consent, checked with SignatureChecker
    and consumed in the same call that pulls the NFT (FactoryViews 754, FactoryCore 462), and a recorded claimant''s
    stranded-token redirect (845, FactoryCore 592/598), each beside a direct call for the same act, so it is PQ-19,
    INFORMATIONAL. The paths are open (not paused, createCollection ungated, no collection yet) and the same code
    already has a PQ-19 card at another proxy. Fix: tell holders to use the direct calls once their account has
    code. Open question: which address is the second one the study counts for this code; the card stays a candidate.
    The refuter agreed.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the three proxy slots and their slice types, the source lines for the custody consent and the redirect and their direct counterparts, the SignatureChecker path, paused, totalCollections, lzSender, owner and the deployment fee, the empty ETH balance, and the project line. PQ-19 INFORMATIONAL follows: each signed path is a shortcut beside a direct call, and the consent is checked in the call that consumes it."
  claims: "23c6b2a6b50a820d82c93edf10590060126274bcf14aa9e785520b2cf7a29126"
related: []
---

## What happens

The factory vaults a token on a holder's signed consent and lets a stranded claimant redirect it by signature. No collection is registered yet; anyone can create one. A signer with real code keeps both only with ERC-1271; an EIP-7702 delegation still works, and direct calls still vault and claim.

## Evidence

- [The custody consent and the stranded redirect](https://etherscan.io/address/0xf03ac3473ce156da855c004401fafb92316a79cd#code) check the signer with OpenZeppelin 4.8 SignatureChecker.
- [vaultExistingNFT and claimStrandedToken](https://etherscan.io/address/0xad83afc76d0213ebfbe0f78a759162b0a9774ed9#code) let the holder and the claimant act by a direct call.
- [The factory](https://etherscan.io/address/0xa875a2ea052454886530919b78270d81e2532966#code) runs these slices by delegatecall, is not paused and has no collection registered.

## Reviewer notes

### Mechanism

This is the factory proxy: 2,208 bytes that read three custom slots and delegatecall with all gas. The views slot holds FactoryViews 0xf03ac3, the core slot FactoryCore 0xad83af, the lz slot FactoryLZReceive 0x48f8644f. It routes vaultExistingForMove, consumeCustodyConsent and claimStrandedTokenTo to the views slice (lines 271, 273, 295). vaultExistingForMove (FactoryViews 655, lzSender only) calls _consumeCustodyConsent, which checks the holder's EIP-712 consent with SignatureChecker.isValidSignatureNow (754) and then pulls the token (689); consumeCustodyConsent (764) calls the same check. claimStrandedTokenTo (832) checks the recorded claimant's EIP-712 redirect the same way (845) and releases to the chosen address (851). OpenZeppelin 4.8 SignatureChecker tries ECDSA first and asks ERC-1271 only when that does not match (lines 30-40). Under EIP-8151 a signer with real code recovers nothing, so its signature counts only if its new code answers ERC-1271. Direct paths: FactoryCore.vaultExistingNFT pulls the caller's own token into the wrapper (462); FactoryCore.claimStrandedToken lets the claimant itself claim (592) and releases to the claimant (598), not to another address. At the block the factory is not paused, lzSender is set (0x9dDC8E4A42dF02A2e22c98d5336246e52cBD3319), totalCollections() is 0, and createCollection (FactoryCore 98) has no caller gate beyond whenNotPaused, so the paths are open although no collection exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271-first check: SignatureChecker tries ECDSA first and asks ERC-1271 only on a mismatch (lines 30-40); an account whose new code answers it keeps both paths.
- Ruled out: a gas amount fixed in code: SignatureChecker and ECDSA forward all gas and the proxy delegates with gas(); no replay of this code is in the study's record.
- Ruled out: the paths closed for good: the factory is not paused, lzSender is set, and createCollection is open.
- Ruled out: this address being an unused implementation: it is the proxy itself, with its own 2,208-byte code and three set slots.
- Ruled out: FactoryCore.bridgeExistingCollectionWithOwnerSignature (285) checks a collection owner's ECDSA signature with no ERC-1271: a separate notice for the reader to file beside this one.
- Ruled out: the LZ receive slice 0x48f8644f checking a signature: the scanner counts no recovery in its code and its source has no SignatureChecker call.
- Ruled out: the study's table reading this address's lz slot as 'the implementation': it holds FactoryLZReceive, the transport slice.

### Questions

- Which address is the second one the study's table counts for this FactoryViews code, and is it in use? The dossier lists no copy, and any other proxy that runs this code needs its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
