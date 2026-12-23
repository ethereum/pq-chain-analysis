---
id: onchaincitizens-f0eedcbe-rotate-signer-before-migrating
format: 2
title: OnChain Citizens mint signer must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: ETH mints fail once the signer key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  name: OnChainCitizens
  code: verified
  code_url: https://etherscan.io/address/0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09#code
  copies: 3
  family: b93d792ba82a0ffa5e7448256d934fd1
  upgradeable: 'no'
  admin: '0x23c00817507274c17007a7410c7f4c2ba22ddf35'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the mint signer with setEthMintSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: name
  source: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  file: contracts/OnChainCitizens.sol
  line: 37
  has: contract OnChainCitizens is
  says: the verified source declares the contract OnChainCitizens
  for:
  - name
- id: mint-fn
  source: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  file: contracts/OnChainCitizens.sol
  lines:
  - 313
  - 319
  has: if (ethMintSigner == address(0)) revert OCC_EthMintSignerNotSet();
  says: mintWithETH is payable and needs minting on and a signer set
  for:
  - evidence-1
  - what
- id: recover
  source: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  file: contracts/OnChainCitizens.sol
  line: 329
  has: address recovered = ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: the permit's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  file: contracts/OnChainCitizens.sol
  line: 330
  has: if (recovered != ethMintSigner) revert OCC_InvalidSignature();
  says: the mint reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  file: contracts/OnChainCitizens.sol
  lines:
  - 617
  - 618
  has: function setEthMintSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: setactive
  source: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  file: contracts/OnChainCitizens.sol
  lines:
  - 571
  - 572
  has: function setMintingActive(bool active) external onlyOwner {
  says: the owner switches minting on or off
  for:
  - what
- id: occt-fn
  source: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  file: contracts/OnChainCitizens.sol
  line: 279
  has: function mintWithOCCT(uint256 quantity) external nonReentrant whenNotPaused {
  says: the token-paid mint takes no signature
  for:
  - what
- id: raffle-mint
  source: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  file: contracts/OnChainCitizens.sol
  lines:
  - 367
  - 369
  has: if (allocation == 0) revert OCC_NotApprovedPoolDeployer();
  says: the raffle mint takes no signature and serves only pools with an allocation
  for:
  - what
- id: no1271
  bytecode: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271-shifted
  bytecode: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  has: 0b135d3f
  absent: true
  says: nor the shifted form of the ERC-1271 selector
  for:
  - what
- id: allgas
  bytecode: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  has: 60015afa
  says: the ecrecover precompile is called with all remaining gas
  for:
  - what
- id: signer
  call: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  fn: ethMintSigner()(address)
  is: '0xb79b1676725162e70f3c7af664fa0e1add5abe98'
  says: one signer key is stored
  for:
  - what
- id: signer-code
  code: '0xb79b1676725162e70f3c7af664fa0e1add5abe98'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: active
  call: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  fn: mintingActive()(bool)
  is: false
  says: minting is switched off at the block
  for:
  - what
- id: minted
  call: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  fn: totalMinted()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
- id: owner
  call: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  fn: owner()(address)
  is: '0x23c00817507274c17007a7410c7f4c2ba22ddf35'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x23c00817507274c17007a7410c7f4c2ba22ddf35'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x23c00817507274c17007a7410c7f4c2ba22ddf35'
  min: 24
  says: the owner key has sent transactions
  for:
  - action
- id: setsigner-owner
  call: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  fn: setEthMintSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x23c00817507274c17007a7410c7f4c2ba22ddf35'
  is: []
  says: the owner can call setEthMintSigner at the block
  for:
  - action
  - evidence-2
  - justification
- id: setsigner-other
  call: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  fn: setEthMintSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused as unauthorized
  for:
  - action
  - evidence-2
- id: setactive-owner
  call: '0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09'
  fn: setMintingActive(bool)()
  args:
  - true
  from: '0x23c00817507274c17007a7410c7f4c2ba22ddf35'
  is: []
  says: the owner can switch minting on at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f0eedcbe, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OnChainCitizens (verified): mintWithETH accepts a buyer only with a permit that ECDSA-recovers to
    the stored ethMintSigner (no ERC-1271); the owner, a live account, can replace it with setEthMintSigner and
    switch minting on. Token-paid mints need no signature. PQ-17, INFORMATIONAL, from source. The dossier was rebuilt
    after the code was verified and the card redone from source; the fresh refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithETH requires ECDSA recovery == ethMintSigner (OnChainCitizens.sol:329-330); owner-only setEthMintSigner/setMintingActive succeed from owner; minting off read"
  claims: "ac3fe2cb5d0083d48b8a99afd583965b865ebf29a62c79340a52e561041708b3"
related: []
---

## What happens

OnChain Citizens sells NFT mints for ETH only with a permit that one stored signer key signs with ECDSA. Minting is switched off and nothing is minted yet; the owner can switch it on. If the signer's account takes real code, ETH mints fail until the key is replaced; token-paid mints need no permit.

## Evidence

- [mintWithETH](https://etherscan.io/address/0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09#code) recovers the permit's signer with ECDSA and reverts unless it is the stored ethMintSigner.
- [setEthMintSigner](https://etherscan.io/address/0xf0eedcbe96e76ea4739b2edc951fff1fbfd6bd09#code) lets the owner, an account without code, replace the signer.

## Reviewer notes

### Mechanism

mintWithETH (OnChainCitizens.sol, lines 313-347) reverts when mintingActive is false (line 318) or ethMintSigner is zero (line 319), checks quantity, bucket, price and deadline, builds an EIP-712 digest of the buyer, quantity and deadline, recovers it with OpenZeppelin ECDSA.recover, which calls the ecrecover precompile, and reverts with OCC_InvalidSignature unless the result equals ethMintSigner (lines 329-330). setEthMintSigner (lines 617-620) and setMintingActive (lines 571-574) are onlyOwner; an eth_call of setEthMintSigner from the owner succeeds and from another address reverts with OwnableUnauthorizedAccount. At the block minting is off, totalMinted is 0, the signer has no code and nonce 0, and the owner has no code and nonce 24. Under EIP-8151 a signer that moves to real code stops recovering, so ETH mints revert until the owner installs a new signer; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: mintWithETH compares the ECDSA result only (line 330); neither 1626ba7e nor its shifted form 0b135d3f is in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (60015afa in the runtime code).
- Ruled out: a signature another party holds and the contract rechecks later: the permit is used once at mint time by the buyer who sends it.
- Ruled out: other mint paths: mintWithOCCT and mintWithOCMD take payment in tokens with no permit, and the raffle mint(address,uint256) (lines 367-386) needs no signature and serves only pools given an allocation (line 369), so none of them depends on the signer.
- Ruled out: an unusable setter: the owner is an account without code with nonce 24, and setEthMintSigner from it succeeds at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
