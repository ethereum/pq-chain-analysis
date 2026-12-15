---
id: ayninftclaim-52a30c0a-rotate-signer-before-migrating
format: 2
title: Claim signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A claim signer that moves to real code stops counting; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52a30c0af0780019635b31a5833e8a8bdab1e927'
  name: AyniNFTClaim
  code: verified
  code_url: https://etherscan.io/address/0x874f227039042691abae4b51c0f1bbc325b89409#code
  proxy_of: '0x874f227039042691abae4b51c0f1bbc325b89409'
  copies: 2
  family: 835295988a5b0e5fb6258d8e462c4571
  upgradeable: 'yes'
  admin: '0x26ad6124c0e8cad7a1425d01d9e4f56790cb042a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer with setSigner and remove the old one before the old signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x874f227039042691abae4b51c0f1bbc325b89409'
  file: project/contracts/AyniNFTClaim.sol
  line: 20
  has: contract AyniNFTClaim is
  says: the contract is named AyniNFTClaim
  for:
  - name
- id: impl
  storage: '0x52a30c0af0780019635b31a5833e8a8bdab1e927'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000874f227039042691abae4b51c0f1bbc325b89409'
  says: the proxy's implementation slot names the verified code
  for:
  - proxy_of
- id: recover
  source: '0x874f227039042691abae4b51c0f1bbc325b89409'
  file: project/contracts/AyniNFTClaim.sol
  line: 148
  has: ECDSA.recover(authorizationHash, signature)
  says: claim recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: issignersrc
  source: '0x874f227039042691abae4b51c0f1bbc325b89409'
  file: project/contracts/AyniNFTClaim.sol
  line: 149
  has: if (!isSigner[recoveredSigner]) revert UnauthorizedSigner
  says: the recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: claimfn
  source: '0x874f227039042691abae4b51c0f1bbc325b89409'
  file: project/contracts/AyniNFTClaim.sol
  lines:
  - 139
  - 196
  has: ECDSA.recover(authorizationHash, signature)
  says: the whole claim function recovers with ECDSA
  for:
  - notes
- id: setter
  source: '0x874f227039042691abae4b51c0f1bbc325b89409'
  file: project/contracts/AyniNFTClaim.sol
  line: 257
  has: function setSigner(address signer, bool allowed) external onlyOwner
  says: setSigner adds or removes a signer and only the owner may call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x52a30c0af0780019635b31a5833e8a8bdab1e927'
  fn: owner()(address)
  is: '0x26aD6124C0e8cAD7A1425d01D9e4f56790Cb042A'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x26ad6124c0e8cad7a1425d01d9e4f56790cb042a'
  is: empty
  says: the owner's account holds no code
  for:
  - action
  - justification
  - what
- id: issigner
  call: '0x52a30c0af0780019635b31a5833e8a8bdab1e927'
  fn: isSigner(address)(bool)
  args:
  - '0x7499aa42969fce8f64cd1da2f800dfdcb2d10e4a'
  is: true
  says: this address is a stored signer at the block
  for:
  - what
- id: sigcode
  code: '0x7499aa42969fce8f64cd1da2f800dfdcb2d10e4a'
  is: empty
  says: the signer's account holds no code
  for:
  - what
- id: signonce
  nonce: '0x7499aa42969fce8f64cd1da2f800dfdcb2d10e4a'
  is: 15
  says: the signer's account has sent 15 transactions
  for:
  - what
- id: siglog
  logs: '0x52a30c0af0780019635b31a5833e8a8bdab1e927'
  topic: '0x1b182da692adff2b625f674f2d0f6878773627a24d3300cfa551ee1a1bd7451b'
  topics:
  - '0x0000000000000000000000007499aa42969fce8f64cd1da2f800dfdcb2d10e4a'
  from: 25693197
  to: 25693197
  count: 1
  says: the signer was set in the block the contract was created
  for:
  - notes
- id: pausedsrc
  source: '0x874f227039042691abae4b51c0f1bbc325b89409'
  file: project/contracts/AyniNFTClaim.sol
  line: 142
  has: whenNotPaused
  says: claim requires the contract not to be paused
  for:
  - what
- id: paused
  call: '0x52a30c0af0780019635b31a5833e8a8bdab1e927'
  fn: paused()(bool)
  is: false
  says: paused() returns false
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
- who: r-0x52a30c0a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A claim signer that moves to real code stops counting; the owner can replace
    it first.; the refuter was agree, with no objections.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (AyniNFTClaim.sol:139-196) recovers only via ECDSA.recover and requires isSigner (149); setSigner is onlyOwner (257); signer/owner codeless, not paused, all read."
  claims: "a25b2c9926fb7a362c83424d47a97f15f540ac22a857a435726b7b05949ebc68"
related: []
---

## What happens

A claim pays out only if its signature recovers with ECDSA to an address marked as a signer. The signer read has no code and has sent 15 transactions; the owner, also without code, can change signers. A signer that moves to real code stops counting. The contract is not paused.

## Evidence

- [claim](https://etherscan.io/address/0x874f227039042691abae4b51c0f1bbc325b89409#code) recovers the signature with ECDSA and requires the result to be a stored signer.
- [setSigner](https://etherscan.io/address/0x874f227039042691abae4b51c0f1bbc325b89409#code) lets the owner add or remove a signer.

## Reviewer notes

### Mechanism

recover and issignersrc: claim recovers the signer with ECDSA and requires isSigner. setter and owner: setSigner is onlyOwner and owner() reads an account without code (ownercode). isSigner, sigcode and signonce read the signer set at deployment (logs check siglog).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the whole claim function (claimfn) has none; pausedsrc and paused show the path is not paused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
