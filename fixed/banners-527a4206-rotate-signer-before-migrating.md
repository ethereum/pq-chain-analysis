---
id: banners-527a4206-rotate-signer-before-migrating
format: 2
title: Banners claim signer must rotate its key before taking real code
status: confirmed
severity: INFORMATIONAL
justification: A stored signer key is checked with plain ECDSA; the owner can replace it before that key takes real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x527a4206ac04c2017295cf32f1fc2f9e034a7c40'
  name: Banners
  code: verified
  code_url: https://etherscan.io/address/0xbab2c45c5ade0d04a23016309ab9d3875d55be8b#code
  proxy_of: '0xbab2c45c5ade0d04a23016309ab9d3875d55be8b'
  copies: 2
  family: 8acec4b7370b3ed0db695bed4e197692
  upgradeable: 'yes'
  admin: '0x588f67b73fb5dba3d9f1b797b8651bb11dd5cf3f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Have the owner call setMintConfig with a new signer before the signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xbab2c45c5ade0d04a23016309ab9d3875d55be8b'
  file: contracts/Banners.sol
  line: 28
  has: contract Banners is ERC721AUpgradeable
  says: the contract is named Banners
  for:
  - name
- id: claim
  source: '0xbab2c45c5ade0d04a23016309ab9d3875d55be8b'
  file: contracts/Banners.sol
  line: 60
  has: if (store._mintConfig.signer != hash.recover(signature)) revert InvalidSignature();
  says: a legacy claim recovers the signature with ECDSA and compares it with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: claimgate
  source: '0xbab2c45c5ade0d04a23016309ab9d3875d55be8b'
  file: contracts/Banners.sol
  line: 58
  has: store._mintConfig.claimEpoch == 0 || block.timestamp < store._mintConfig.claimEpoch) revert ClaimingDisabled();
  says: the claim runs only once the claim time is set and has passed
  for:
  - what
- id: allow
  source: '0xbab2c45c5ade0d04a23016309ab9d3875d55be8b'
  file: contracts/Banners.sol
  line: 79
  has: if (store._mintConfig.signer != hash.recover(signature)) revert InvalidSignature();
  says: the allowlist mint compares the same stored signer with an ECDSA recovery
  for:
  - notes
- id: allowgate
  source: '0xbab2c45c5ade0d04a23016309ab9d3875d55be8b'
  file: contracts/Banners.sol
  line: 74
  has: block.timestamp >= store._mintConfig.publicEpoch) revert AllowMintingDisabled();
  says: the allowlist mint reverts once the public mint time has been reached
  for:
  - what
- id: setter
  source: '0xbab2c45c5ade0d04a23016309ab9d3875d55be8b'
  file: contracts/Banners.sol
  line: 122
  has: function setMintConfig(BannersStorage.MintConfig calldata _mintConfig) external onlyOwner {
  says: setMintConfig, restricted to the owner, replaces the mint settings that hold the signer
  for:
  - action
  - justification
- id: setter2
  source: '0xbab2c45c5ade0d04a23016309ab9d3875d55be8b'
  file: contracts/Banners.sol
  line: 123
  has: BannersStorage.layout()._mintConfig = _mintConfig;
  says: setMintConfig writes the whole mint settings, signer included
  for:
  - notes
- id: ownable
  source: '0xbab2c45c5ade0d04a23016309ab9d3875d55be8b'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 40
  has: modifier onlyOwner() {
  says: onlyOwner is the Ownable modifier
  for:
  - notes
- id: ecdsa-lib
  source: '0xbab2c45c5ade0d04a23016309ab9d3875d55be8b'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 88
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) {
  says: the recover used is the plain ECDSA one, which has no ERC-1271 branch
  for:
  - what
- id: owner
  call: '0x527a4206ac04c2017295cf32f1fc2f9e034a7c40'
  fn: owner()(address)
  is: '0xA938aa1b390accB1EA2A5F672A66974B3c7096AA'
  says: the owner is this account
  for:
  - action
  - justification
- id: ownercode
  code: '0xa938aa1b390accb1ea2a5f672a66974b3c7096aa'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: ownernonce
  nonce: '0xa938aa1b390accb1ea2a5f672a66974b3c7096aa'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: signer
  storage: '0x527a4206ac04c2017295cf32f1fc2f9e034a7c40'
  slot: '0xa03b44dc51eb5c3db8e56ba80734273071799ee210737b8b2097d162e7efcb91'
  is: '0x000000000000000000000000275600fd7d2f33c07c4a78e76779eb501b3e5eb7'
  says: the stored signer is this address
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x275600fd7d2f33c07c4a78e76779eb501b3e5eb7'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0x275600fd7d2f33c07c4a78e76779eb501b3e5eb7'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
- id: claimepoch
  storage: '0x527a4206ac04c2017295cf32f1fc2f9e034a7c40'
  slot: '0xa03b44dc51eb5c3db8e56ba80734273071799ee210737b8b2097d162e7efcb89'
  is: '0x0000000000000000000000000000000000000000000000000000000063568c50'
  says: the claim time is set to 1666616400
  for:
  - what
- id: publicepoch
  storage: '0x527a4206ac04c2017295cf32f1fc2f9e034a7c40'
  slot: '0xa03b44dc51eb5c3db8e56ba80734273071799ee210737b8b2097d162e7efcb8d'
  is: '0x00000000000000000000000000000000000000000000000000000000635aab00'
  says: the public mint time is set to 1666886400
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block time is 1794969479, after both times
  for:
  - what
- id: impl
  storage: '0x527a4206ac04c2017295cf32f1fc2f9e034a7c40'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bab2c45c5ade0d04a23016309ab9d3875d55be8b'
  says: the proxy runs the implementation whose source is read
  for:
  - proxy_of
- id: admin
  storage: '0x527a4206ac04c2017295cf32f1fc2f9e034a7c40'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000588f67b73fb5dba3d9f1b797b8651bb11dd5cf3f'
  says: the proxy's admin slot holds this address
  for:
  - admin
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x527a4206, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled after the lead''s correction (#2282): whose describes value.usd by its basis; this
    address holds nothing, so whose is empty and the supply read no longer backs it; the text and the other checks
    are as the earlier accepted draft; a new reviewer verdict is recorded.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (Banners.sol:60) compares stored signer to plain ECDSA recover; claim time passed (claimepoch<now), allowlist closed (publicepoch<now); setMintConfig onlyOwner replaces signer."
  claims: "471912a4625ff8dc48d1f5f90d6a40ef82fd0a3249ad0ff7954745772c8ecebf"
related: []
---

## What happens

Banners checks legacy claims with an ECDSA signature compared with one stored signer. The claim time has passed, so claims run; the allowlist mint is closed. If the signer's account takes real code, its signatures stop counting.

## Evidence

- [Claim check](https://etherscan.io/address/0xbab2c45c5ade0d04a23016309ab9d3875d55be8b#code) compares the stored signer with the ECDSA recovery.

## Reviewer notes

### Mechanism

claim and allow compare the stored signer with a plain ECDSA recovery (ecdsa-lib shows no ERC-1271 branch). setter and setter2 replace the mint settings, signer included, for the owner (ownable, owner). The signer account has no code and no transactions (signercode, signernonce); the owner account has no code and has sent transactions (ownercode, ownernonce). Claims run (claimgate, claimepoch, now); the allowlist mint is closed (allowgate, publicepoch, now).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: ecdsa-lib shows plain ECDSA recovery and claim has no other branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
