---
id: altmint-2cedd98d-rotate-signer-before-migrating
format: 2
title: AltMint claims stop if the signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims revert once the signer's account takes real code; the admin role can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cedd98d4ec9bc9cd51fc9ea9091da5664518dd2'
  name: AltMint
  code: verified
  code_url: https://etherscan.io/address/0x2cedd98d4ec9bc9cd51fc9ea9091da5664518dd2#code
  copies: 2
  family: fab8c226dfbec5230bff2ce2afc699be
  upgradeable: 'no'
value:
  usd: 10827
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing address with changeSigningAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: claim
  source: '0x2cedd98d4ec9bc9cd51fc9ea9091da5664518dd2'
  file: src/minters/PackDropBase.sol
  line: 248
  has: require(_hasAccess(caller, _signature)
  says: claimTokens reverts unless the caller's signature passes _hasAccess
  for:
  - evidence-1
  - what
- id: hasaccess
  source: '0x2cedd98d4ec9bc9cd51fc9ea9091da5664518dd2'
  file: src/SignatureAccessControl.sol
  lines:
  - 24
  - 33
  has: signingAddress ==
  says: access is granted when the signature recovers to the stored signingAddress, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x2cedd98d4ec9bc9cd51fc9ea9091da5664518dd2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 172
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover and a zero result is an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x2cedd98d4ec9bc9cd51fc9ea9091da5664518dd2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - justification
  - what
- id: setter
  source: '0x2cedd98d4ec9bc9cd51fc9ea9091da5664518dd2'
  file: src/minters/PackDropBase.sol
  lines:
  - 133
  - 136
  has: function changeSigningAddress(address newSigningAddress) external onlyAdmin {
  says: the minting admin role replaces the signer
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x2cedd98d4ec9bc9cd51fc9ea9091da5664518dd2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa5bb62c9f82135b32d1986c7c295fa8d3d5b54d3330da8cdc1c2eb9f51a29571'
  - '0x7ba31ddb4bc7c082cd3a55fc412934eff9791496'
  is: 'true'
  says: the account 0x7bA3...1496 holds the minting admin role (keccak of MINTING_ADMIN_ROLE)
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x2cedd98d4ec9bc9cd51fc9ea9091da5664518dd2'
  fn: signingAddress()(address)
  is: '0x8b9f2275e958e208099428a8fd16f6b44ec8b7ea'
  says: the stored signer
  for:
  - action
  - what
- id: signer-eoa
  code: '0x8b9f2275e958e208099428a8fd16f6b44ec8b7ea'
  is: empty
  says: the stored signer is an account without code
  for:
  - what
- id: status
  call: '0x2cedd98d4ec9bc9cd51fc9ea9091da5664518dd2'
  fn: saleStatus()(string)
  is: PRESALE
  says: the presale is open and the public sale is not
  for:
  - what
- id: supply-now
  call: '0x2cedd98d4ec9bc9cd51fc9ea9091da5664518dd2'
  fn: remainingSupplyCount()(uint256)
  is: '238'
  says: 238 tokens remain at the block
  for:
  - what
- id: supply-old
  call: '0x2cedd98d4ec9bc9cd51fc9ea9091da5664518dd2'
  fn: remainingSupplyCount()(uint256)
  at: 16178666
  is: '238'
  says: the same 238 tokens remained at block 16,178,666
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2cedd98d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AltMint (verified): claims need an ECDSA signature from the stored allowlist signer; the minting
    admin role replaces it with changeSigningAddress; dormant (presale open, 238 tokens left, unchanged since block
    16,178,666), stated. The second address on this code needs its own row. INFORMATIONAL PQ-17; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PackDropBase.sol:248 and SignatureAccessControl.sol:24-33 need a signature from the stored signer; changeSigningAddress onlyAdmin; all checks ok"
  claims: "231612ae15fe32d817f417f1829a53de76a2f9bc7ae80fab091acff7806e37f9"
related: []
---

## What happens

AltMint lets allowlisted buyers claim NFTs with a signature from one stored signer. That signer has no real code; if it takes real code, every claim reverts (an EIP-7702 delegation keeps working). The presale is open with 238 tokens left, unchanged since block 16,178,666.

## Evidence

- [claimTokens](https://etherscan.io/address/0x2cedd98d4ec9bc9cd51fc9ea9091da5664518dd2#code) requires a signature that recovers to the stored signingAddress.
- [changeSigningAddress](https://etherscan.io/address/0x2cedd98d4ec9bc9cd51fc9ea9091da5664518dd2#code) lets the minting admin role replace that signer.

## Reviewer notes

### Mechanism

claimTokens (PackDropBase.sol line 248) requires _hasAccess(caller, signature). _hasAccess (SignatureAccessControl.sol lines 24-33) recovers the signer of the caller's allowlist hash with OpenZeppelin ECDSA.recover and compares it with the stored signingAddress. ECDSA.tryRecover calls ecrecover and returns InvalidSignature when the result is the zero address, which recover turns into a revert. There is no ERC-1271 path and no direct claim path without the signature (the check at line 248 runs in presale and in public sale). changeSigningAddress (lines 133-136) is onlyAdmin and replaces signingAddress at once; the account holding the minting admin role has code. Under EIP-8151, if the signer's account takes real code, ecrecover returns nothing and every claim reverts until the admin replaces the signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: _hasAccess only compares the ECDSA result (SignatureAccessControl.sol lines 24-33).
- Ruled out: a direct claim without a signature: claimTokens requires _hasAccess in presale and in public sale (PackDropBase.sol lines 248-251).
- Ruled out: a closed path: the presale is open, 238 tokens remain, and the admin can open the public sale; the contract is dormant, not closed.
- Ruled out: a second copy of this code (the row counts 2 addresses): not read here, the reader adds it as its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
