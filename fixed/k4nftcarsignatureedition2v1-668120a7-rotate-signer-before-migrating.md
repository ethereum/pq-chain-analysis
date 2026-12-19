---
id: k4nftcarsignatureedition2v1-668120a7-rotate-signer-before-migrating
format: 2
title: Signed mints rely on an owner key that must rotate first
status: confirmed
severity: INFORMATIONAL
justification: Signed mints depend on one stored owner key; transferOwnership replaces it before that account moves
  to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x668120a716deeb053cb9bf4a807240a664451bf2'
  name: K4NftCarSignatureEdition2V1
  code: verified
  code_url: https://etherscan.io/address/0x668120a716deeb053cb9bf4a807240a664451bf2#code
  copies: 2
  family: c5f6a8a70293df05dc063508d904b385
  upgradeable: 'no'
  admin: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call transferOwnership to a new key before the owner's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x668120a716deeb053cb9bf4a807240a664451bf2'
  file: contracts/K4NftCarSignatureEdition2V1.sol
  line: 12
  has: contract K4NftCarSignatureEdition2V1 is ERC721, Ownable
  says: the contract declaration
  for:
  - name
- id: h-direct
  source: '0x668120a716deeb053cb9bf4a807240a664451bf2'
  file: contracts/K4NftCarSignatureEdition2V1.sol
  line: 172
  has: function directMint(
  says: the directMint header
  for:
  - evidence-1
  - what
- id: h-ether
  source: '0x668120a716deeb053cb9bf4a807240a664451bf2'
  file: contracts/K4NftCarSignatureEdition2V1.sol
  line: 54
  has: function safeMintUsingEther(
  says: the safeMintUsingEther header
  for:
  - what
- id: h-token
  source: '0x668120a716deeb053cb9bf4a807240a664451bf2'
  file: contracts/K4NftCarSignatureEdition2V1.sol
  line: 93
  has: function safeMintUsingToken(
  says: the safeMintUsingToken header
  for:
  - what
- id: cmp-direct
  source: '0x668120a716deeb053cb9bf4a807240a664451bf2'
  file: contracts/K4NftCarSignatureEdition2V1.sol
  line: 179
  has: recoverSigner(hash, signature) == owner()
  says: directMint compares the recovered address with owner()
  for:
  - evidence-1
  - justification
  - what
- id: cmp-ether
  source: '0x668120a716deeb053cb9bf4a807240a664451bf2'
  file: contracts/K4NftCarSignatureEdition2V1.sol
  line: 65
  has: recoverSigner(hash, signature) == owner()
  says: safeMintUsingEther compares the recovered address with owner()
  for:
  - what
- id: cmp-token
  source: '0x668120a716deeb053cb9bf4a807240a664451bf2'
  file: contracts/K4NftCarSignatureEdition2V1.sol
  line: 107
  has: recoverSigner(hash, signature) == owner()
  says: safeMintUsingToken compares the recovered address with owner()
  for:
  - what
- id: recover
  source: '0x668120a716deeb053cb9bf4a807240a664451bf2'
  file: contracts/K4NftCarSignatureEdition2V1.sol
  lines:
  - 242
  - 251
  has: return ECDSA.recover(messageDigest, signature);
  says: the helper's whole body ends in ECDSA recovery
  for:
  - what
- id: transfer
  source: '0x668120a716deeb053cb9bf4a807240a664451bf2'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 69
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership carries the onlyOwner guard
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x668120a716deeb053cb9bf4a807240a664451bf2'
  fn: owner()(address)
  is: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  is: empty
  says: the owner address has no code
  for:
  - what
- id: owner-nonce
  nonce: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  is: 3667
  says: the owner's transaction count
  for:
  - notes
- id: sale
  call: '0x668120a716deeb053cb9bf4a807240a664451bf2'
  fn: isSaleActive()(bool)
  is: true
  says: the sale flag reads true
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
- who: r-0x668120a7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signed mints depend on one stored owner key; transferOwnership replaces
    it before that account moves to real code.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: three signed mints compare ECDSA-recovered signer with owner() (lines 65,107,179; recover 242-251), transferOwnership is onlyOwner, owner has no code, isSaleActive true (path live)."
  claims: "cfdecfa68c11e66fb4060996be5c7516faea095281642a86732dab8d1e6ef48c"
related: []
---

## What happens

directMint, safeMintUsingEther and safeMintUsingToken mint when a signature recovers to owner(). The signature is checked by ECDSA recovery. owner() is an address with no code; the sale flag reads true.

## Evidence

- [directMint](https://etherscan.io/address/0x668120a716deeb053cb9bf4a807240a664451bf2#code) compares the recovered address with owner().
- [transferOwnership](https://etherscan.io/address/0x668120a716deeb053cb9bf4a807240a664451bf2#code) is guarded by onlyOwner.

## Reviewer notes

### Mechanism

h-direct, h-ether and h-token show the three signed mint functions; cmp-direct, cmp-ether and cmp-token compare the recovered address with owner(); recover shows the recovery; transfer shows the owner-guarded setter; owner and owner-code read the current owner; sale reads the flag the mints require.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: owner-nonce reads the owner's transaction count at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
