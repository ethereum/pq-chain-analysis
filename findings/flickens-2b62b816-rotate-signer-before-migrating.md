---
id: flickens-2b62b816-rotate-signer-before-migrating
format: 2
title: FlickENS presale signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Presale mints stop if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b62b816e89ab6105f16b80cfd269017b79c45e5'
  name: FlickENS
  code: verified
  code_url: https://etherscan.io/address/0x2b62b816e89ab6105f16b80cfd269017b79c45e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f9e155945009828f6d6b10bad350b5e1c128650'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner and remove the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: presale-sig
  source: '0x2b62b816e89ab6105f16b80cfd269017b79c45e5'
  file: contracts/FlickENS.sol
  lines:
  - 140
  - 150
  has: signers.requireValidSignature(
  says: presaleMint checks the signature against the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x2b62b816e89ab6105f16b80cfd269017b79c45e5'
  file: '@divergencetech/ethier/contracts/crypto/SignatureChecker.sol'
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: the signer is recovered with ECDSA and must be in the set; no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: rotate-add
  source: '0x2b62b816e89ab6105f16b80cfd269017b79c45e5'
  file: '@divergencetech/ethier/contracts/crypto/SignerManager.sol'
  lines:
  - 24
  - 26
  has: function addSigner(address signer) external onlyOwner {
  says: the owner can add a signer
  for:
  - action
  - evidence-2
  - justification
- id: rotate-remove
  source: '0x2b62b816e89ab6105f16b80cfd269017b79c45e5'
  file: '@divergencetech/ethier/contracts/crypto/SignerManager.sol'
  lines:
  - 31
  - 33
  has: function removeSigner(address signer) external onlyOwner {
  says: the owner can remove a signer
  for:
  - action
  - evidence-2
  - justification
- id: set-presale
  source: '0x2b62b816e89ab6105f16b80cfd269017b79c45e5'
  file: contracts/FlickENS.sol
  line: 235
  has: function setPresaleActive(bool _newPresaleActive) public onlyOwner {
  says: the owner can switch the presale on
  for:
  - what
- id: owner
  call: '0x2b62b816e89ab6105f16b80cfd269017b79c45e5'
  fn: owner()(address)
  args: []
  is: '0x4f9e155945009828f6d6b10bad350b5e1c128650'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  nonce: '0x4f9e155945009828f6d6b10bad350b5e1c128650'
  is: 48
  says: the owner is an account that has sent 48 transactions
  for:
  - action
  - justification
- id: owner-empty
  code: '0x4f9e155945009828f6d6b10bad350b5e1c128650'
  is: empty
  says: the owner has no code
  for:
  - action
- id: signer-set
  call: '0x2b62b816e89ab6105f16b80cfd269017b79c45e5'
  fn: isSigner(address)(bool)
  args:
  - '0x72a2e5d256744ce6103baaad3e60403ba83581fe'
  is: 'true'
  says: 0x72a2…81fe is a trusted signer
  for:
  - what
- id: signer-len
  storage: '0x2b62b816e89ab6105f16b80cfd269017b79c45e5'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signer set holds one address
  for:
  - what
- id: signer-0
  storage: '0x2b62b816e89ab6105f16b80cfd269017b79c45e5'
  slot: '0x0175b7a638427703f0dbe7bb9bbf987a2551717b34e79f33b5b1008d1fa01db9'
  is: '0x00000000000000000000000072a2e5d256744ce6103baaad3e60403ba83581fe'
  says: the one signer is 0x72a2…81fe
  for:
  - what
- id: signer-code
  code: '0x72a2e5d256744ce6103baaad3e60403ba83581fe'
  is: empty
  says: the signer's account has no code yet
  for:
  - what
- id: supply
  call: '0x2b62b816e89ab6105f16b80cfd269017b79c45e5'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no token is minted
  for:
  - what
- id: presale-off
  call: '0x2b62b816e89ab6105f16b80cfd269017b79c45e5'
  fn: presaleActive()(bool)
  args: []
  is: 'false'
  says: the presale is off
  for:
  - what
- id: public-off
  call: '0x2b62b816e89ab6105f16b80cfd269017b79c45e5'
  fn: publicSaleActive()(bool)
  args: []
  is: 'false'
  says: the public sale is off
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
- who: r-2b62b816, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: FlickENS presale accepts only an ECDSA signature from the one stored signer;
    the live owner can swap it with addSigner and removeSigner and reopen the sale; INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint (FlickENS.sol:146) accepts only ECDSA.recover in the stored set (SignatureChecker.sol:78); owner-only addSigner/removeSigner rotate it; one EOA signer, sales off, supply 0 read."
  claims: "9ce6e90d62eacc85ab926f1556ad88188d825c0633dbd621372b9c30aa0355bf"
related: []
---

## What happens

FlickENS is an NFT sale whose presale mint needs an ECDSA signature from a signer stored in the contract. No token is minted yet and both sales are off; the owner can open them. If the signer's account takes real code, presale signatures fail; an EIP-7702 delegation keeps working.

## Evidence

- [presaleMint](https://etherscan.io/address/0x2b62b816e89ab6105f16b80cfd269017b79c45e5#code) recovers the signature with ECDSA and requires a signer from the stored set.
- [addSigner and removeSigner](https://etherscan.io/address/0x2b62b816e89ab6105f16b80cfd269017b79c45e5#code) let the owner change that set.

## Reviewer notes

### Mechanism

presaleMint (FlickENS.sol lines 140-162) calls signers.requireValidSignature on keccak of (to, nonce) as an eth-signed message, marks the message used, and reverts unless ECDSA.recover returns a member of the stored signers set (SignatureChecker.sol line 78). There is no ERC-1271 branch. The set holds one address at the block, 0x72a2e5d256744ce6103baaad3e60403ba83581fe (set length in slot 11, value at keccak(11); isSigner returns true), an account with no code and nonce 17. addSigner and removeSigner (SignerManager.sol lines 24-31) are onlyOwner; owner() is 0x4f9e155945009828f6d6b10bad350b5e1c128650, an account with no code and nonce 48. totalSupply is 0, presaleActive and publicSaleActive are false; setPresaleActive (onlyOwner) reopens the presale.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: validSignature only compares ECDSA.recover with the set (SignatureChecker.sol line 78).
- Ruled out: A path closed for good: presale is off, but setPresaleActive is onlyOwner and the owner is a live account with no code (nonce 48).
- Ruled out: A direct path for the same act: mint() (lines 167-174) needs no signature but only while the public sale is on and without the presale's per-account allowance; owner gift() mints without a signature. Neither replaces the signed presale for an allowlisted buyer.
- Ruled out: Copies or proxies: copies_at_block lists this address alone and no proxy points at it.
- Ruled out: Something breaking with nobody migrating: the recovery goes through OpenZeppelin ECDSA.recover with all gas forwarded; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
