---
id: arttoken-653cdb21-rotate-signer-before-migrating
format: 2
title: DigitalOriginal mint signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mint permits stop working only if the signer moves to real code; the main multisig can replace that
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x653cdb21a83b59374c194002da332d683f5678aa'
  name: ArtToken
  code: verified
  code_url: https://etherscan.io/address/0x12d97fd76aa23df603306e0a469bb30e36a2e9a4#code
  proxy_of: '0x12d97fd76aa23df603306e0a469bb30e36a2e9a4'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6c54061ac5c758b12453558c846c570842b82a13'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Move the signer role to a new key with transferUniqueRole before the current signer's account takes real
  code.
evidence_level: source
checks:
- id: mintline
  source: '0x12d97fd76aa23df603306e0a469bb30e36a2e9a4'
  file: contracts/art-token/ArtToken.sol
  lines:
  - 85
  - 86
  has: _requireAuthorizedAction(permit.hash(), permit.deadline, permitSignature);
  says: mint requires a permit authorized by signature
  for:
  - what
- id: recover
  source: '0x12d97fd76aa23df603306e0a469bb30e36a2e9a4'
  file: contracts/utils/EIP712Signature.sol
  line: 30
  has: signer = ECDSA.recover(digest, signature);
  says: the permit signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x12d97fd76aa23df603306e0a469bb30e36a2e9a4'
  file: contracts/utils/Authorization.sol
  lines:
  - 38
  - 41
  has: if (_uniqueRoleOwner(Roles.SIGNER_ROLE) != signer) {
  says: the recovered address must equal the single signer role holder, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x12d97fd76aa23df603306e0a469bb30e36a2e9a4'
  file: contracts/art-token/ArtToken.sol
  line: 106
  has: _receiveCurrency(permit.currency, msg.sender, permit.price + permit.fee);
  says: buyers pay the price and fee when they mint
  for:
  - whose
- id: rotate
  source: '0x12d97fd76aa23df603306e0a469bb30e36a2e9a4'
  file: contracts/utils/role-system/RoleSystem.sol
  lines:
  - 95
  - 104
  has: $.uniqueRoleOwner[uniqueRole] = newOwner;
  says: transferUniqueRole, guarded by onlyMain, replaces the holder of a unique role such as the signer
  for:
  - action
  - evidence-2
  - justification
- id: onlymain
  source: '0x12d97fd76aa23df603306e0a469bb30e36a2e9a4'
  file: contracts/utils/role-system/RoleSystem.sol
  line: 21
  has: if (msg.sender != MAIN) {
  says: only MAIN can call onlyMain functions
  for:
  - action
  - evidence-2
  - justification
- id: main
  call: '0x653cdb21a83b59374c194002da332d683f5678aa'
  fn: MAIN()(address)
  is: '0x445458607007b26dB4f80DcF0f26bd6e1A4af8A5'
  says: MAIN at the block
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
  fn: getThreshold()(uint256)
  is: '2'
  says: MAIN is a Safe needing two signatures
  for:
  - evidence-2
- id: owners
  call: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
  fn: getOwners()(address[])
  is:
  - '0x11aeb2f71da312fc538df8edd26834500747d17e'
  - '0x1faffb49be6edbaeb5a83e7ee783e14241f4544d'
  - '0xd0d79b245de9130a46d3f6a20af5d8b3fac9d848'
  says: the Safe has three owners
  for:
  - notes
- id: signer
  call: '0x653cdb21a83b59374c194002da332d683f5678aa'
  fn: uniqueRoleOwner(bytes32)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0xFFe3f7f57d2564A4Bbd43Ba48154414F39499ff5'
  says: the signer role holder at the block
  for:
  - action
- id: signercode
  code: '0xffe3f7f57d2564a4bbd43ba48154414f39499ff5'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: name
  call: '0x653cdb21a83b59374c194002da332d683f5678aa'
  fn: name()(string)
  is: DigitalOriginal
  says: the token's name is DigitalOriginal
  for:
  - what
- id: supply
  call: '0x653cdb21a83b59374c194002da332d683f5678aa'
  fn: totalSupply()(uint256)
  is: '28'
  says: 28 tokens exist at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-653cdb21, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: a migration notice; the refuter agreed (plain ecrecover, MAIN Safe can
    replace the key)'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: mint accepts a permit only when ECDSA.recover returns the single signer role holder, the signer has no code, and MAIN, a 2-of-3 Safe, alone can replace it with transferUniqueRole. INFORMATIONAL fits a key holder's migration with a live rotation path."
  claims: "50df12a9b88dbad2691350614fd731cc0abc1a6ef330db64bfa62f6f64ef93ec"
related: []
---

## What happens

This DigitalOriginal art token sells new tokens through mint, which accepts a permit only if its ECDSA signature recovers to the one signer role holder. If that signer's account takes real code, every new permit fails and direct sales stop; an EIP-7702 delegation keeps working.

## Evidence

- [Authorization](https://etherscan.io/address/0x12d97fd76aa23df603306e0a469bb30e36a2e9a4#code) recovers the permit signer with ECDSA and requires it to equal the signer role holder.
- [transferUniqueRole](https://etherscan.io/address/0x12d97fd76aa23df603306e0a469bb30e36a2e9a4#code) lets only MAIN, a 2-of-3 Safe, replace the signer key.

## Reviewer notes

### Mechanism

mint (ArtToken.sol line 86) calls _requireAuthorizedAction (Authorization.sol lines 29-43): it checks the deadline, recovers the EIP-712 digest with OpenZeppelin ECDSA.recover (EIP712Signature.sol line 30) and reverts unless the result equals _uniqueRoleOwner(SIGNER_ROLE) (line 40). The buyer then pays price plus fee (line 106) and the token is minted. The signer role is a unique role stored in RoleSystemStorage; transferUniqueRole (RoleSystem.sol lines 95-107) replaces it and is guarded by onlyMain (line 21), MAIN being an immutable set in the implementation's constructor. At the block MAIN is 0x4454...f8a5, a Safe with threshold 2 and three owners; the signer role holder is 0xffe3...9ff5, an account with no code and nonce 0 (never sent a transaction, presumed live). The proxy admin is a ProxyAdmin owned by the same Safe.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _requireAuthorizedAction uses ECDSA.recover only (Authorization.sol lines 38-40).
- Ruled out: a dormant or unset key: the signer role holder is set at the block, and totalSupply is 28, so the collection is in use.
- Ruled out: a fixed or tight gas amount: recovery goes through the precompile via OpenZeppelin ECDSA with all gas, so nothing breaks under the change with nobody migrating.
- Ruled out: the other mint path, safeMintFromAuctionHouse (ArtToken.sol lines 67-78), is callable only by the AuctionHouse contract 0x7bb8...4e36; whether that contract checks its own signatures was not read and belongs to its own row.
- Ruled out: the _accountCompliant code-length check (ArtToken.sol line 180) gates regulated transfers to contracts, not a signature; it is not an EIP-8151 effect.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
