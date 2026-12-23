---
id: yureipass-495b01c1-rotate-signer-before-migrating
format: 2
title: YureiPass mint signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer account takes real code; the owner can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x495b01c1bc3b9203fde4362d9913c692fb661f3f'
  name: YureiPass
  code: verified
  code_url: https://etherscan.io/address/0xa378b259d98cacf287f61c8867cb9e22c4b54f54#code
  proxy_of: '0xa378b259d98cacf287f61c8867cb9e22c4b54f54'
  copies: 2
  family: 697c362d11ac961acc9a2cb84b060787
  upgradeable: 'yes'
  admin: '0x2d6ff1fb17beb7c2b1606585113d23191d2a1ed6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 42
impact: liveness
action: Replace a signer with setRegularSigner or setPrivateSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: mint-check
  source: '0xa378b259d98cacf287f61c8867cb9e22c4b54f54'
  file: src/contracts/YureiPass.sol
  line: 177
  has: SignatureCheckerUpgradeable.isValidSignatureNow(signer, hash, sig)
  says: a mint needs a valid signature from the stored signer
  for:
  - evidence-1
  - what
- id: ecdsa-first
  source: '0xa378b259d98cacf287f61c8867cb9e22c4b54f54'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/SignatureCheckerUpgradeable.sol'
  lines:
  - 30
  - 33
  has: ECDSAUpgradeable.tryRecover(hash, signature)
  says: the library recovers with ECDSA first (OpenZeppelin 4.8) and asks the signer only after a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: set-regular
  source: '0xa378b259d98cacf287f61c8867cb9e22c4b54f54'
  file: src/contracts/YureiPass.sol
  lines:
  - 249
  - 251
  has: function setRegularSigner(address _signer) external onlyOwner
  says: the owner replaces the regular signer
  for:
  - action
  - evidence-2
  - justification
- id: set-private
  source: '0xa378b259d98cacf287f61c8867cb9e22c4b54f54'
  file: src/contracts/YureiPass.sol
  lines:
  - 253
  - 255
  has: function setPrivateSigner(address _signer) external onlyOwner
  says: the owner replaces the private signer
  for:
  - action
- id: owner-now
  call: '0x495b01c1bc3b9203fde4362d9913c692fb661f3f'
  fn: owner()(address)
  is: '0x379CA5bc65Aa049edDc44367Fc18c3b3F6bb884E'
  says: the owner is a live account
  for:
  - action
  - evidence-2
  - justification
- id: regular-signer
  call: '0x495b01c1bc3b9203fde4362d9913c692fb661f3f'
  fn: regularSigner()(address)
  is: '0xB3BA692696A60271b2f2D2917c20E14c32cA74d7'
  says: the stored regular signer
  for:
  - what
- id: private-signer
  call: '0x495b01c1bc3b9203fde4362d9913c692fb661f3f'
  fn: privateSigner()(address)
  is: '0xc9c3B4587fcD88E463Cd3c86B4C6594709f22c12'
  says: the stored private signer
  for:
  - what
- id: regular-eoa
  code: '0xb3ba692696a60271b2f2d2917c20e14c32ca74d7'
  is: empty
  says: the regular signer is a plain account
  for:
  - what
- id: private-eoa
  code: '0xc9c3b4587fcd88e463cd3c86b4c6594709f22c12'
  is: empty
  says: the private signer is a plain account
  for:
  - what
- id: public-off
  call: '0x495b01c1bc3b9203fde4362d9913c692fb661f3f'
  fn: publicMintActive()(bool)
  is: 'false'
  says: public minting is off
  for:
  - what
- id: private-off
  call: '0x495b01c1bc3b9203fde4362d9913c692fb661f3f'
  fn: privateMintActive()(bool)
  is: 'false'
  says: private minting is off
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-495b01c1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintingChecks (YureiPass.sol:177) uses OZ isValidSignatureNow against stored signers; setRegularSigner/setPrivateSigner (249-255) onlyOwner; signers are EOAs; minting off stated."
  claims: "0aba63f606ac59e1c518508df4adfd95d0e756053d5ac6e79324e1f5df9679bc"
related: []
---

## What happens

YureiPass mints an NFT to a caller who brings a signature from a stored signer key. Both signers are plain accounts. Minting is off now. A signer whose account takes real code stops being accepted; an EIP-7702 delegation keeps working.

## Evidence

- [mintingChecks](https://etherscan.io/address/0xa378b259d98cacf287f61c8867cb9e22c4b54f54#code) requires a valid signature from the stored signer, checked with ECDSA first.
- [setRegularSigner](https://etherscan.io/address/0xa378b259d98cacf287f61c8867cb9e22c4b54f54#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

mintingChecks (YureiPass.sol, line 177) calls OpenZeppelin upgradeable 4.8 SignatureChecker.isValidSignatureNow(signer, hash, sig) for mint (regularSigner) and privateMint (privateSigner). That library runs ECDSA tryRecover first and asks the signer through ERC-1271 only when the recovery does not match. Under EIP-8151 ecrecover returns nothing for a signer account with real code, and the fallback asks the signer's new code, which a plain account's migration does not give. The owner can replace either key with setRegularSigner or setPrivateSigner. Minting is off at the block: public supply is at its 2,000 limit and private mint is off with 2,000 of 2,100 minted; the owner can switch it on again.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271-first path: SignatureChecker 4.8 recovers with ECDSA first (lines 30-33).
- Ruled out: an owner shortcut that mints without a signature: ownerMint exists, so the owner is not locked out, but a user's signed mint has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
