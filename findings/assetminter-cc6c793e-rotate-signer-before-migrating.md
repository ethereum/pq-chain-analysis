---
id: assetminter-cc6c793e-rotate-signer-before-migrating
format: 2
title: Mint signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Minting by signature needs the stored signer key; the owner can replace it before that account takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc6c793e6116081a1e8941a09d49e44f56efcca7'
  name: AssetMinter
  code: verified
  code_url: https://etherscan.io/address/0xcc6c793e6116081a1e8941a09d49e44f56efcca7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8b50b3b19c3d8f66293339f7cfe473c76174612b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xcc6c793e6116081a1e8941a09d49e44f56efcca7'
  file: contracts/AssetMinter.sol
  line: 16
  has: contract AssetMinter is
  says: the contract is declared AssetMinter
  for:
  - name
- id: mintfn
  source: '0xcc6c793e6116081a1e8941a09d49e44f56efcca7'
  file: contracts/AssetMinter.sol
  lines:
  - 41
  - 63
  has: IWolfGameAssetNew(_asset).mint(_to, _tokenIds);
  says: the whole mint function checks the signature, then calls the asset's mint
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xcc6c793e6116081a1e8941a09d49e44f56efcca7'
  file: contracts/AssetMinter.sol
  line: 57
  has: if (ECDSA.recover(_encoded, _signature) != signer)
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - what
- id: signer
  call: '0xcc6c793e6116081a1e8941a09d49e44f56efcca7'
  fn: signer()(address)
  is: '0x3A61de98E1cd5291860Fdbb2123bAd1Fde58022c'
  says: the stored signer address
  for:
  - justification
  - what
- id: signercode
  code: '0x3a61de98e1cd5291860fdbb2123bad1fde58022c'
  is: empty
  says: the signer address has no code
  for:
  - what
- id: signernonce
  nonce: '0x3a61de98e1cd5291860fdbb2123bad1fde58022c'
  is: 0
  says: the signer address has sent no transactions
  for:
  - what
- id: setter
  source: '0xcc6c793e6116081a1e8941a09d49e44f56efcca7'
  file: contracts/AssetMinter.sol
  line: 75
  has: function setSigner(address _signer) external onlyOwner {
  says: setSigner is restricted to the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setterguard
  source: '0xcc6c793e6116081a1e8941a09d49e44f56efcca7'
  file: contracts/AssetMinter.sol
  line: 76
  has: signer = _signer;
  says: setSigner writes the stored signer
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xcc6c793e6116081a1e8941a09d49e44f56efcca7'
  fn: owner()(address)
  is: '0x8B50b3B19C3d8f66293339f7cfE473C76174612b'
  says: the owner address
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x8b50b3b19c3d8f66293339f7cfe473c76174612b'
  is: empty
  says: the owner address has no code
  for:
  - action
  - what
- id: admin
  source: '0xcc6c793e6116081a1e8941a09d49e44f56efcca7'
  file: contracts/AssetMinter.sol
  line: 65
  has: function mintAdmin(
  says: mintAdmin exists
  for:
  - what
- id: adminguard
  source: '0xcc6c793e6116081a1e8941a09d49e44f56efcca7'
  file: contracts/AssetMinter.sol
  line: 69
  has: onlyOwnerOrRoles(ADMIN_ROLE)
  says: mintAdmin is restricted to the owner or a role holder
  for:
  - what
- id: adminfn
  source: '0xcc6c793e6116081a1e8941a09d49e44f56efcca7'
  file: contracts/AssetMinter.sol
  lines:
  - 65
  - 73
  has: onlyOwnerOrRoles(ADMIN_ROLE)
  says: the whole mintAdmin function takes no signature argument, is restricted to the owner or admin role, and
    calls the asset's mint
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
- who: r-0xcc6c793e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Minting by signature needs the stored signer key; the owner can replace
    it before that account takes real code.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintfn (AssetMinter.sol:41-63) shows mint has no pause or window and compares ECDSA recovery to signer; signer, setSigner, owner and mintAdmin checks back every sentence."
  claims: "67628655a12eab953f8b9920d7699323ed5c25c2ce6701e9700688bafb9c43b1"
related: []
---

## What happens

Mint calls mint assets for a recipient when the request's signature recovers to the stored signer. The signer address reads with no code and has sent no transactions. The owner can replace it with setSigner. The owner can also mint with mintAdmin, no signature.

## Evidence

- [mint](https://etherscan.io/address/0xcc6c793e6116081a1e8941a09d49e44f56efcca7#code) compares the recovered signature with the stored signer.
- [setSigner](https://etherscan.io/address/0xcc6c793e6116081a1e8941a09d49e44f56efcca7#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

mintfn shows the whole mint function: it hashes the request, compares the ECDSA recovery with the stored signer (recover) and then calls the asset's mint. The signer reads via signer, with code and nonce in signercode and signernonce. setter and setterguard show setSigner restricted to the owner read in owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: mintfn covers the whole mint function and shows the ECDSA comparison with no other signature check.
- Ruled out: a signature-free route: admin and adminguard show mintAdmin for the owner or a role holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
