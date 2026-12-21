---
id: photochromiccore-2db95905-rotate-signer-before-migrating
format: 2
title: PhotochromicCore's signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the stored signer key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2db959050b1c2859746b95af5a1f4a0cab809a37'
  name: PhotochromicCore
  label: 'deployed by PhotoChromic: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x2db959050b1c2859746b95af5a1f4a0cab809a37#code
  copies: 1
  admin: '0x3483f57cfb0984f7fce75f9b245fb32c8a28ccfc'
value:
  usd: 2562
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before the signer account moves to real code.
evidence_level: source
checks:
- id: ecdsa-mint
  source: '0x2db959050b1c2859746b95af5a1f4a0cab809a37'
  file: contracts/PhotochromicCore.sol
  lines:
  - 454
  - 455
  has: return signer == photochromicSignerAddress;
  says: mint's record signature is recovered with ecrecover and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-live
  source: '0x2db959050b1c2859746b95af5a1f4a0cab809a37'
  file: contracts/PhotochromicCore.sol
  lines:
  - 116
  - 117
  has: require(signer == photochromicSignerAddress, "liveness signature does not match contents");
  says: updateLiveness recovers the signature with ecrecover and requires the stored signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2db959050b1c2859746b95af5a1f4a0cab809a37'
  file: contracts/PhotochromicCore.sol
  lines:
  - 131
  - 133
  has: function updateSignerAddress(address newPhotochromicSignerAddress) external onlyOwner {
  says: the owner can replace the signer address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2db959050b1c2859746b95af5a1f4a0cab809a37'
  fn: owner()(address)
  is: '0x3483f57cfb0984f7fce75f9b245fb32c8a28ccfc'
  says: the owner that can replace the signer is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x3483f57cfb0984f7fce75f9b245fb32c8a28ccfc'
  is: 22
  says: the owner account has sent transactions
  for:
  - notes
- id: signer
  call: '0x2db959050b1c2859746b95af5a1f4a0cab809a37'
  fn: photochromicSignerAddress()(address)
  is: '0xbd38ee4dc75d393afd7a2226999e19646c8b4f06'
  says: the stored signer key at the block
  for:
  - action
  - what
- id: signer-code
  code: '0xbd38ee4dc75d393afd7a2226999e19646c8b4f06'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: controller
  call: '0xce752a490024066771acd1c520faf890a31300ac'
  fn: controllers(address)(bool)
  args:
  - '0x2db959050b1c2859746b95af5a1f4a0cab809a37'
  is: true
  says: the registrar still accepts this contract as a controller
  for:
  - notes
- id: resolver-owner
  call: '0xfa6eaae48ae6c10062fd3ac85b9e422654c1cd2a'
  fn: owner()(address)
  is: '0x2db959050b1c2859746b95af5a1f4a0cab809a37'
  says: this contract owns the resolver it writes to
  for:
  - notes
- id: withdraw
  source: '0x2db959050b1c2859746b95af5a1f4a0cab809a37'
  file: contracts/PhotochromicCore.sol
  lines:
  - 361
  - 365
  has: function transferBalance(uint256 amount) external onlyOwner {
  says: the ETH paid in leaves only to the owner
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2db959050b1c2859746b95af5a1f4a0cab809a37'
  is: 1420000000000000000
  says: the contract holds 1.42 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2db95905, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PhotochromicCore (verified): mint and updateLiveness accept only an ECDSA signature from the
    stored signer; the owner, a live EOA, can replace it with updateSignerAddress: migration notice, INFORMATIONAL
    (PQ-17), down from the study''s LOW. Still a registrar controller and owner of its resolver, so open; the 1.42
    ETH is the owner''s. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint and updateLiveness compare ecrecover with photochromicSignerAddress (lines 116-117, 454-455); owner (nonce 22) can updateSignerAddress; still wired to registrar"
  claims: "ec989a21d554e63c8ff5779c35cbdf8212d28d4e3d39ef02dad73eee61d34a15"
related: []
---

## What happens

PhotochromicCore mints identity names and updates their liveness only with a signature from one stored signer key, checked with ECDSA. If that key's account moves to real code, both stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [mint and updateLiveness](https://etherscan.io/address/0x2db959050b1c2859746b95af5a1f4a0cab809a37#code) recover the signature with ECDSA and require it to match the stored signer address.
- [updateSignerAddress](https://etherscan.io/address/0x2db959050b1c2859746b95af5a1f4a0cab809a37#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

mint (lines 409-450) requires validPhotoChromicRecord (lines 452-456): ecrecover over the sender, liveness time, KYC contents, user id and IPFS hash must return photochromicSignerAddress; then it registers the name at the registrar and writes the resolver records. updateLiveness (lines 109-119) recovers a signature over the sender, node and liveness time and requires the same signer. Solidity's ecrecover forwards all gas, so no fixed gas amount is involved. updateSignerAddress (lines 131-133) is onlyOwner and replaces the signer; the owner at the block is an account without code with nonce 22. The signer at the block has no code and nonce 0, so it is presumed live. The contract is still wired in: it owns the resolver and is a controller of the registrar at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: validPhotoChromicRecord and updateLiveness compare only the ecrecover result (lines 116-117, 454-455).
- Ruled out: a direct path without the signature: mint and updateLiveness have none, and no owner function mints a name or sets liveness for a user.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: a retired contract: it is the resolver's owner and a registrar controller at the block, so its paths are live.
- Ruled out: the 1.42 ETH it holds leaves only through transferBalance (lines 361-365), an owner-only 2,300-gas transfer to the owner; that concerns the owner's own account, not this signer, and is not part of this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
