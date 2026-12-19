---
id: sporesregistry-836fe329-rotate-signer-before-migrating
format: 2
title: Spores registry verifier must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier key's account takes real code; the owner can replace the verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x836fe32900bd5c34151d209dfbb38d44cd6ad3b3'
  name: SporesRegistry
  project: spores-network
  code: verified
  code_url: https://etherscan.io/address/0xd7c241cc3c97716fdf1f22ac6382fc645093c65e#code
  proxy_of: '0xd7c241cc3c97716fdf1f22ac6382fc645093c65e'
  copies: 2
  family: d7555dddded5c9af2b27d3a181d5d83c
  upgradeable: 'yes'
  admin: '0x71cf1f375392d29c0741ac28337a57a2b7745aa3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new verifier with updateVerifier before the current verifier's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd7c241cc3c97716fdf1f22ac6382fc645093c65e'
  file: contracts/SporesRegistry.sol
  line: 210
  has: address _verifier = ECDSA.recover(_msgHash, _signature);
  says: the signer of a collection request is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xd7c241cc3c97716fdf1f22ac6382fc645093c65e'
  file: contracts/SporesRegistry.sol
  line: 348
  has: 'require(_verifier == verifier, "SporesRegistry: Invalid verifier");'
  says: the recovered address must equal the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: ozzero
  source: '0xd7c241cc3c97716fdf1f22ac6382fc645093c65e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 80
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that returns nothing reverts
  for:
  - what
- id: authorizer
  source: '0xd7c241cc3c97716fdf1f22ac6382fc645093c65e'
  file: contracts/SporesRegistry.sol
  lines:
  - 73
  - 79
  has: _msgSender() == minter ||
  says: checkAuthorization is open to the minter, the market and registered collections
  for:
  - what
- id: setter
  source: '0xd7c241cc3c97716fdf1f22ac6382fc645093c65e'
  file: contracts/SporesRegistry.sol
  lines:
  - 109
  - 113
  has: verifier = _newVerifier;
  says: updateVerifier, owner-only, replaces the verifier
  for:
  - action
  - evidence-2
  - justification
- id: verifier
  call: '0x836fe32900bd5c34151d209dfbb38d44cd6ad3b3'
  fn: verifier()(address)
  is: '0x39a3ddEFB47752a78a1d4Eb45945Ce628006c4C1'
  says: the verifier is set at the block
  for:
  - what
- id: verifier-eoa
  code: '0x39a3ddefb47752a78a1d4eb45945ce628006c4c1'
  is: empty
  says: the verifier account has no code
  for:
  - what
- id: owner
  call: '0x836fe32900bd5c34151d209dfbb38d44cd6ad3b3'
  fn: owner()(address)
  is: '0x04e58f623E6f3e98FE6dbC44bF7c2783bad0E8d5'
  says: the registry's owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  nonce: '0x04e58f623e6f3e98fe6dbc44bf7c2783bad0e8d5'
  is: 29
  says: the owner is a live account that has sent 29 transactions
  for:
  - action
  - justification
- id: minter
  call: '0x836fe32900bd5c34151d209dfbb38d44cd6ad3b3'
  fn: minter()(address)
  is: '0x9C9A98a25E47ccf42d4c9ABF85197eE6Fe3479CD'
  says: a minter contract is registered
  for:
  - what
- id: market
  call: '0x836fe32900bd5c34151d209dfbb38d44cd6ad3b3'
  fn: market()(address)
  is: '0x065f006c9494541a92cB957d2cE77095F486B080'
  says: a market contract is registered
  for:
  - what
- id: team
  source: '0xd7c241cc3c97716fdf1f22ac6382fc645093c65e'
  file: contracts/SporesRegistry.sol
  line: 44
  has: Spores Network
  says: the verified source names Spores Network as the team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-836fe329, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: the SporesRegistry proxy accepts signed requests (also for its minter and
    market through checkAuthorization) only if ECDSA recovers the stored verifier, with no ERC-1271; the owner (live,
    nonce 29) can replace it with updateVerifier. Refuter agreed on the final text.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SporesRegistry.sol:210 recovers the signer and :348 requires it to equal verifier; owner-only updateVerifier (:109-113) and a live owner EOA (nonce 29) allow rotating first"
  claims: "d48a7f4a99cdf8943c133313e639e41fc80fa1d0ccc3ea74168d16cd1c47bc7e"
related: []
---

## What happens

Spores' registry accepts a request only when it is signed by the stored verifier key, recovered with ECDSA. Its minter and market contracts check that verifier through it too. If the verifier's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [_checkAuthorization](https://etherscan.io/address/0xd7c241cc3c97716fdf1f22ac6382fc645093c65e#code) requires the recovered address to equal the stored verifier.
- [updateVerifier](https://etherscan.io/address/0xd7c241cc3c97716fdf1f22ac6382fc645093c65e#code) lets the owner replace the verifier.

## Reviewer notes

### Mechanism

addCollectionByConstructor (lines 193-213) hashes the request, recovers the signer with OpenZeppelin ECDSA.recover, which reverts when ecrecover returns zero (ECDSA.sol line 80), and passes it to _checkAuthorization (lines 347-351), which requires it to equal the stored verifier and marks the signature used. checkAuthorization (lines 340-345) exposes the same comparison to the minter, the market and registered collections (onlyAuthorizer, lines 73-81), which recover the signer themselves. At the block the verifier is 0x39a3...c4c1, an account with no code and nonce 0. updateVerifier (lines 109-113) is onlyOwner; the owner is 0x04e5...e8d5, an account with no code and nonce 29, which is also the owner of the proxy admin.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a verifier with code: _checkAuthorization only compares the recovered address (lines 347-351).
- Ruled out: a closed path: the verifier is set (not zero) and the owner is a live account with 29 transactions, so updateVerifier can be called.
- Ruled out: a fixed gas amount: recovery goes through Solidity's ecrecover, which forwards the gas it needs.
- Ruled out: an unused implementation: this address is the proxy; its implementation slot points at 0xd7c241cc3c97716fdf1f22ac6382fc645093c65e.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
