---
id: cyanprivatesales-2b98c994-rotate-signer-before-migrating
format: 2
title: Cyan private sales stop if the collection signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b98c994213ceed5745ef18a775d69398a08da23'
  name: CyanPrivateSales
  project: cyan
  code: verified
  code_url: https://etherscan.io/address/0xa300c891157803e72370d15a30ccedffc7153142#code
  proxy_of: '0xa300c891157803e72370d15a30ccedffc7153142'
  copies: 2
  family: 998edc169ec6e4b0d6339ade5455150a
  upgradeable: 'yes'
  admin: '0x891222addfaf54ab043152e651d7908433941374'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the collection signer with updateCyanSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa300c891157803e72370d15a30ccedffc7153142'
  file: contracts/main/CyanPrivateSales.sol
  line: 301
  has: if (collectionSignedHash.recover(item.collectionSignature) != cyanSigner) {
  says: the collection signature is recovered with ECDSA and must equal the stored cyanSigner
  for:
  - evidence-1
  - justification
  - what
- id: buy-gate
  source: '0xa300c891157803e72370d15a30ccedffc7153142'
  file: contracts/main/CyanPrivateSales.sol
  line: 128
  has: verifySellerSignature(item, signature);
  says: buy checks the signatures before moving the item
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa300c891157803e72370d15a30ccedffc7153142'
  file: contracts/main/CyanPrivateSales.sol
  lines:
  - 224
  - 228
  has: function updateCyanSigner(address signer) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin role holder replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0x2b98c994213ceed5745ef18a775d69398a08da23'
  slot: '0xcc'
  is: '0x0000000000000000000000004477332adc9545c48a4e5a10e1a202cf224fae93'
  says: the stored cyanSigner (slot 204) is 0x4477332adc9545c48a4e5a10e1a202cf224fae93
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x4477332adc9545c48a4e5a10e1a202cf224fae93'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-3
- id: admin-safe
  call: '0x2b98c994213ceed5745ef18a775d69398a08da23'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x59d0cf44afc131db06420b1cf1583286ae7631f9'
  is: true
  says: the Safe 0x59d0…31f9 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x59d0cf44afc131db06420b1cf1583286ae7631f9'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin is a Safe that needs 2 signatures
  for:
  - what
- id: no-1271
  bytecode: '0xa300c891157803e72370d15a30ccedffc7153142'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xa300c891157803e72370d15a30ccedffc7153142'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: eth-open
  call: '0x2b98c994213ceed5745ef18a775d69398a08da23'
  fn: supportedCurrency(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: true
  says: ETH is a supported currency at the block
  for:
  - what
- id: team
  source: '0xa300c891157803e72370d15a30ccedffc7153142'
  file: contracts/main/CyanPrivateSales.sol
  line: 28
  has: /// @author Bulgantamir Gankhuyag - <bulgaa@usecyan.com>
  says: the author line names the Cyan team's own domain, usecyan.com
  for:
  - project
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
- who: r-2b98c994, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: Cyan private sales, each buy needs an ECDSA collection signature from the stored
    cyanSigner; the 2-of-3 admin Safe can replace it with updateCyanSigner; INFORMATIONAL notice. Correction: dropped
    the author''s open question on recent use, since the card claims nothing about use. The seller''s own signature
    is a separate row'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySellerSignature (CyanPrivateSales.sol:301) requires the stored cyanSigner 0x4477\u2026ae93, called by buy (128); updateCyanSigner (224) is held by the 2-of-3 admin Safe at the block."
  claims: "2463e35270e630c8f7758bd241d0e4b65cff4775a24083e293258437c5e536a8"
related: []
---

## What happens

Cyan's private sales contract completes a sale only with an ECDSA signature approving the collection from the Cyan signer it stores. If that signer's account takes real code, sales are refused; an EIP-7702 delegation keeps working. A 2-of-3 Safe holds the admin role and can replace the signer.

## Evidence

- [verifySellerSignature](https://etherscan.io/address/0xa300c891157803e72370d15a30ccedffc7153142#code) recovers the collection signature with ECDSA and requires it to be the stored Cyan signer.
- [updateCyanSigner](https://etherscan.io/address/0xa300c891157803e72370d15a30ccedffc7153142#code) replaces the signer; the [admin Safe](https://etherscan.io/address/0x59d0cf44afc131db06420b1cf1583286ae7631f9) holds the role that calls it.
- The stored signer is [0x4477…ae93](https://etherscan.io/address/0x4477332adc9545c48a4e5a10e1a202cf224fae93), an account without code.

## Reviewer notes

### Mechanism

buy (CyanPrivateSales.sol 97-151) calls verifySellerSignature on line 128 before moving the item. verifySellerSignature (274-304) recovers the seller's signature and then, on line 301, recovers item.collectionSignature over (contractAddress, chainid, collectionVersion) with OpenZeppelin ECDSA and reverts unless it equals cyanSigner (storage slot 204, read at the block as 0x4477332adc9545c48a4e5a10e1a202cf224fae93). Under EIP-8151 the recovery yields no address for an account with real code, so OpenZeppelin's recover reverts and no sale can complete; cancelSignature also calls verifySellerSignature. updateCyanSigner (224-228), onlyRole(DEFAULT_ADMIN_ROLE), writes a new signer. At the block the admin role is held by the Safe 0x59d0cf44afc131db06420b1cf1583286ae7631f9 (threshold 2, 3 owners); the deployer EOA 0xdf57686394c637e38c05e595df31c58d25d8e50c no longer holds it. The proxy is upgradeable through its ProxyAdmin. The signer 0x4477…ae93 has no code and nonce 0 (a signing key that never sent a transaction, presumed live). ETH and WETH are supported currencies, so the sale path is open at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's bytecode.
- Ruled out: a sale without the collection signature: buy always calls verifySellerSignature (line 128), and CYAN_ROLE only lifts the buyer check (lines 119-126), not the signature check.
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA calls the precompile with all gas forwarded; no fixed gas amount.
- Ruled out: the path being closed: supportedCurrency is true for ETH (address 0) and WETH at the block, walletFactory is set, the contract is initialized.
- Ruled out: the seller's own ECDSA signature on each sale (line 293) is a separate signed-order notice for sellers, not this signer notice.
- Ruled out: copies: the study's copy table lists no other proxy running this implementation; the row's family count of 2 was not confirmed here.
- Ruled out: holdings: the proxy holds 0 ETH at the block; it escrows nothing between calls (items and payment move seller to buyer in one call).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
