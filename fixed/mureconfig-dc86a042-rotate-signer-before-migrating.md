---
id: mureconfig-dc86a042-rotate-signer-before-migrating
format: 2
title: Mure config refuses a signer whose account takes real code until it is swapped
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code, and the owner can swap that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc86a042e7a49b60ec1022ec2169b62cc2750457'
  name: MureConfig
  project: mure
  code: verified
  code_url: https://etherscan.io/address/0x8b69f1cd6b36e98e3df50417e5c08ab66bdbb19c#code
  proxy_of: '0x8b69f1cd6b36e98e3df50417e5c08ab66bdbb19c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x80922fd8cdc39ad594c1dac15f36d0aaafe6d47f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace a whitelisted signer with toggleWhitelistedSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8b69f1cd6b36e98e3df50417e5c08ab66bdbb19c'
  file: src/MureConfig.sol
  line: 106
  has: ECDSA.tryRecover(_hashTypedDataV4(structHash), signature)
  says: the signer is recovered with ECDSA from the typed-data hash
  for:
  - evidence-1
  - what
- id: whitelist
  source: '0x8b69f1cd6b36e98e3df50417e5c08ab66bdbb19c'
  file: src/MureConfig.sol
  line: 108
  has: isWhitelistedSigner(recoveredAddress)
  says: the call reverts unless the recovered address is whitelisted
  for:
  - evidence-1
  - what
- id: toggle
  source: '0x8b69f1cd6b36e98e3df50417e5c08ab66bdbb19c'
  file: src/MureConfig.sol
  line: 66
  has: function toggleWhitelistedSigner(address signer_) external onlyOwner
  says: the owner flips a signer's whitelisting on or off
  for:
  - action
  - justification
  - what
- id: author
  source: '0x8b69f1cd6b36e98e3df50417e5c08ab66bdbb19c'
  file: src/MureConfig.sol
  line: 18
  has: '@author Mure'
  says: the source names Mure as its author
  for:
  - notes
  - project
- id: owner
  call: '0xdc86a042e7a49b60ec1022ec2169b62cc2750457'
  fn: owner()(address)
  is: '0x80922Fd8cDc39aD594C1DAc15f36D0aaAFE6D47f'
  says: the owner is this address
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x80922fd8cdc39ad594c1dac15f36d0aaafe6d47f'
  min: 1
  says: the owner has sent transactions, so it is a live account
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-dc86a042, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: 'agree: none: every part holds and every attempt is tried-holds or does-not-apply'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Mure config refuses a signer whose account takes real code until it is swapped. Mure''s config contract
    accepts a signature only if ECDSA recovers a whitelisted signer address. A signer whose account takes real code
    stops counting; an EIP-7702 delegation keeps working. The owner can replace a signer with toggleWhitelistedSigner.
    Replace a whitelisted signer with toggleWhitelistedSigner before that signer''s account takes real code. INFORMATIONAL
    PQ-17 (confirmed), moved from the old entry. Refuter agree.'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 18 of src/MureConfig.sol in the verified source reads \"@author Mure\"."
  claims: "589945f856ab2b44312eb8e9b650a10e838c4c12f57cd3f24597935fbe120c05"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mure: MureConfig.sol:18 reads \"@author Mure\"; all 6 checks and the header facts hold on the node"
  claims: "54cb82997819a4757ff500a291d54391db2e4ad06b3b45a7034e18e5901264df"
related: []
---

## What happens

Mure's config contract accepts a signature only if ECDSA recovers a whitelisted signer address. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace a signer with toggleWhitelistedSigner.

## Evidence

- [verifyMureSignature](https://etherscan.io/address/0x8b69f1cd6b36e98e3df50417e5c08ab66bdbb19c#code) recovers the signer with ECDSA and rejects any address that is not whitelisted.

## Reviewer notes

### Mechanism

verifyMureSignature (MureConfig.sol, lines 105-111) recovers the signer with ECDSA.tryRecover over the EIP-712 hash and reverts unless the recovered address has signers[address] == 1. The set is changed by toggleWhitelistedSigner (line 66, onlyOwner), which flips one address on or off. The owner at the block is an account with no code and 69 transactions. The proxy's EIP-1967 admin slot is empty; upgrades also go through the owner (_authorizeUpgrade, line 165).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for signers with real code: verifyMureSignature has none (lines 105-111).
- Ruled out: Upgrade-only key (the old claim): toggleWhitelistedSigner replaces signers without an upgrade.
- Ruled out: The implementation behind the proxy is not used alone: its owner() is the zero address, so it was never initialized; this address is the proxy in use.
- Ruled out: Signer list: whitelisted addresses are known only from event logs, which I cannot read; the card does not say how many signers there are or who holds them.
- Ruled out: Rated issues: no fixed gas amount (the call is ECDSA.tryRecover in a library, no gas argument), and no stored signature is rechecked later.
- Team: line 18 of src/MureConfig.sol in the verified source reads "@author Mure".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
