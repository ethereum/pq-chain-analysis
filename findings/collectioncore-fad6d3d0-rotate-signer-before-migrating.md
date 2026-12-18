---
id: collectioncore-fad6d3d0-rotate-signer-before-migrating
format: 2
title: Paused NFT mint signer must be rotated before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a future signer moves its account to real code; an approved operator can replace that
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  name: CollectionCore
  code: verified
  code_url: https://etherscan.io/address/0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before its account moves to real code, if signed minting reopens.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  file: CollectionCore.sol
  lines:
  - 1930
  - 1931
  has: require(addressWhoSigned == signerAddress, "sig error");
  says: mintTokens recovers the request signature with ECDSA and requires it to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ext-line
  source: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  file: CollectionCore.sol
  lines:
  - 1920
  - 1921
  has: require(enableExternalMinting == true, "minting disabled");
  says: signed minting needs the contract unpaused and external minting enabled
  for:
  - evidence-1
- id: set
  source: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  file: CollectionCore.sol
  lines:
  - 1878
  - 1882
  has: signerAddress = _signerAddress;
  says: an approved OBO address replaces the signer and the external-minting flag while unpaused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpause
  source: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  file: CollectionCore.sol
  lines:
  - 1974
  - 1975
  has: function unpause() external onlyOwner {
  says: the owner can unpause
  for:
  - action
  - what
- id: oboadd
  source: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  file: CollectionCore.sol
  lines:
  - 539
  - 541
  has: addApprovedOBOImmediately(_oboAddress);
  says: the owner can approve an OBO address for immediate use while canAddOBOImmediately is true
  for:
  - action
  - what
- id: oboimm
  call: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  fn: canAddOBOImmediately()(bool)
  args: []
  is: true
  says: immediate OBO approval is still enabled
  for:
  - what
- id: paused
  call: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  fn: paused()(bool)
  args: []
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: ext
  call: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  fn: enableExternalMinting()(bool)
  args: []
  is: false
  says: signed minting is off at the block
  for:
  - what
- id: signer
  call: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  fn: signerAddress()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - what
- id: owner
  call: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  fn: owner()(address)
  args: []
  is: '0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806'
  says: the owner at the block
  for:
  - what
- id: owner-code
  code: '0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0xc03fa0fae82b7076b45c7179b3f08a9b5d2ba806'
  is: 1
  says: the owner has sent a transaction
  for:
  - what
- id: name
  call: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  fn: name()(string)
  args: []
  is: Pixelated Heroes
  says: the collection's on-chain name
  for:
  - what
- id: supply
  call: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  fn: totalSupply()(uint256)
  args: []
  is: 1280
  says: 1,280 tokens minted
  for:
  - notes
- id: cap
  call: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  fn: totalMediaSupply()(uint256)
  args: []
  is: 5555
  says: the cap is 5,555, so supply remains
  for:
  - notes
- id: nofixedgas
  source: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  file: CollectionCore.sol
  line: 302
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery forwards all gas
  for:
  - notes
- id: obomint
  source: '0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496'
  file: CollectionCore.sol
  line: 1936
  has: function oboMintTokens(OBOCreateRequest[] calldata requests) external isApprovedOBO {
  says: approved operators mint without a signature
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
- who: r-fad6d3d0, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CollectionCore (Pixelated Heroes NFT): signed minting counts only a stored signer''s ECDSA signature;
    it is dormant at the block (paused, signed minting off, no signer set), but the live owner can unpause and approve
    an operator who sets a signer, so the path is not closed: PQ-17, INFORMATIONAL, liveness. whose empty ($0).
    Refuter agreed (noting only loose wording on ''buyer''); no corrections.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintTokens compares the ECDSA-recovered address only with signerAddress (CollectionCore.sol:1930-1931); setSignerAddress (1878-1882) and the node reads (paused, flag off, no signer) back every claim"
  claims: "3b9a1ab988e49c5610c3233ebb7485291873e9e4099efa1115103e4224c5c5c1"
related: []
---

## What happens

This Pixelated Heroes NFT contract lets a buyer mint when a stored signer key signs with ECDSA. Today it is paused, signed minting is off and no signer is set; its owner can restart it and set one. That signer stops counting once its account takes real code; an EIP-7702 delegation keeps working.

## Evidence

- [mintTokens](https://etherscan.io/address/0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496#code) recovers the request's signature with ECDSA and requires it to equal the stored signer.
- [setSignerAddress](https://etherscan.io/address/0xfad6d3d0c097d9afeaaac5cc387b25ceeec03496#code) lets an approved operator replace the signer and turn signed minting on while unpaused.

## Reviewer notes

### Mechanism

mintTokens (lines 1920-1934) requires the contract unpaused and enableExternalMinting true, then for each request hashes (tokenId, owner, this contract), recovers the signature with OpenZeppelin ECDSA (ecrecover, all gas forwarded) and requires the result to equal signerAddress. There is no ERC-1271 path. setSignerAddress (lines 1878-1884) is callable by an approved on-behalf (OBO) address while unpaused and sets signerAddress and enableExternalMinting. At block 26,438,999 the contract is paused, enableExternalMinting is false and signerAddress is zero, so signed minting is dormant. The owner (an EOA with nonce 1) can unpause (line 1974) and, since canAddOBOImmediately is true, approve an OBO address at once with addApprovedOBOAfterDeploy (lines 539-542), which can then set a signer. 1,280 of 5,555 tokens are minted, so supply remains.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with real code: mintTokens only compares the recovered address with signerAddress (lines 1930-1931).
- Ruled out: path closed for good: the owner EOA is live (no code, nonce 1) and can unpause and approve an operator that sets a signer, so the path is dormant, not closed.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover with all gas forwarded (line 302); nothing fails under the change with nobody migrating.
- Ruled out: a direct path for buyers: oboMintTokens (line 1936) mints without a signature, but only for approved operators, not for buyers themselves.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
