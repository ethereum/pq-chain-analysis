---
id: alturalazyminter-55a81417-rotate-signer-before-migrating
format: 2
title: Lazy minter signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mints need the stored signer's ECDSA signature; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55a8141733d4d792f599003309374f23dd60d414'
  name: AlturaLazyMinter
  code: verified
  code_url: https://etherscan.io/address/0xba23d8c6af1bbcece107cd97cdc0fcf8bc16328e#code
  proxy_of: '0xba23d8c6af1bbcece107cd97cdc0fcf8bc16328e'
  copies: 2
  family: 08f5984121dd941d36fc6688184772ce
  upgradeable: 'yes'
  admin: '0xaeaf8fcc925d254fc62051a12ff13da1affa5ed4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setAllowedSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0xba23d8c6af1bbcece107cd97cdc0fcf8bc16328e'
  file: contracts/V3/AlturaLazyMinter.sol
  has: contract AlturaLazyMinter is
  says: the contract is named AlturaLazyMinter
  line: 12
  for:
  - name
- id: ecdsa
  source: '0xba23d8c6af1bbcece107cd97cdc0fcf8bc16328e'
  file: contracts/V3/AlturaLazyMinter.sol
  has: require(ECDSA.recover(digest, signature) == allowedSigner, "Unauthorized");
  says: the signature is recovered with ECDSA and must equal allowedSigner
  line: 102
  for:
  - evidence-1
  - justification
  - what
- id: modifier
  source: '0xba23d8c6af1bbcece107cd97cdc0fcf8bc16328e'
  file: contracts/V3/AlturaLazyMinter.sol
  has: modifier isAuthorized(
  says: the whole modifier recovers and compares the signer and also requires the request not to be expired
  lines:
  - 98
  - 104
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xba23d8c6af1bbcece107cd97cdc0fcf8bc16328e'
  file: contracts/V3/AlturaLazyMinter.sol
  has: isAuthorized(mintRequest, signature)
  says: mint runs the isAuthorized modifier
  lines:
  - 53
  - 56
  for:
  - what
- id: setter
  source: '0xba23d8c6af1bbcece107cd97cdc0fcf8bc16328e'
  file: contracts/V3/AlturaLazyMinter.sol
  has: function setAllowedSigner(address signerAddress) external onlyOwner {
  says: the owner replaces allowedSigner
  lines:
  - 94
  - 96
  for:
  - action
  - justification
  - what
- id: upg
  source: '0xba23d8c6af1bbcece107cd97cdc0fcf8bc16328e'
  file: contracts/V3/AlturaLazyMinter.sol
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: upgrades are owner-only
  line: 129
  for:
  - upgradeable
- id: impl
  storage: '0x55a8141733d4d792f599003309374f23dd60d414'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ba23d8c6af1bbcece107cd97cdc0fcf8bc16328e'
  says: the proxy runs the implementation's code
  for:
  - proxy_of
- id: signer
  call: '0x55a8141733d4d792f599003309374f23dd60d414'
  fn: allowedSigner()(address)
  is: '0x18bDe6Dda5528E3eb4EF239d26Eda94567E4d24c'
  says: the stored signer
  for:
  - what
- id: signer-code
  code: '0x18bde6dda5528e3eb4ef239d26eda94567e4d24c'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x18bde6dda5528e3eb4ef239d26eda94567e4d24c'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: owner
  call: '0x55a8141733d4d792f599003309374f23dd60d414'
  fn: owner()(address)
  is: '0xAeAF8FcC925d254fC62051a12fF13da1aFfa5ed4'
  says: the owner
  for:
  - action
  - admin
  - justification
  - upgradeable
  - what
- id: owner-code
  code: '0xaeaf8fcc925d254fc62051a12ff13da1affa5ed4'
  is: empty
  says: the owner account has no code
  for:
  - action
  - admin
  - justification
  - what
- id: owner-nonce
  nonce: '0xaeaf8fcc925d254fc62051a12ff13da1affa5ed4'
  min: 1
  says: the owner account has sent transactions
  for:
  - action
  - justification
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
- who: r-0x55a81417, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Mints need the stored signer''s ECDSA signature; the owner can replace that
    signer first.; the refuter was agree, with no objections.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isAuthorized (AlturaLazyMinter.sol:98-104) requires ECDSA.recover == allowedSigner; signer read 0x18bd..., no code, nonce 0; setAllowedSigner onlyOwner (94-96); owner read."
  claims: "c88c85b87ee0f25e5631b26c98adfc3cc2013b32e71bff3262c199924ca170e8"
related: []
---

## What happens

Mint recovers a signature with ECDSA and requires it to equal the stored signer, which is an account with no code that has sent no transaction. A signer whose account takes real code stops counting; the owner can replace it with setAllowedSigner.

## Evidence

- [isAuthorized](https://etherscan.io/address/0xba23d8c6af1bbcece107cd97cdc0fcf8bc16328e#code) requires the recovered signer to equal allowedSigner.

## Reviewer notes

### Mechanism

ecdsa and modifier: mint runs isAuthorized, which recovers with ECDSA and compares with allowedSigner; signer, signer-code and signer-nonce read that signer. setter, owner, owner-code and owner-nonce show the owner-only replacement.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the whole modifier (check modifier) recovers with ECDSA and compares directly; it asks no signer with code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
