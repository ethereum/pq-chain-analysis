---
id: pzmpostag-c0320b1d-rotate-signer-before-migrating
format: 2
title: Pre-order signer must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Registration needs the stored signer's ECDSA signature; the signer setter refuses non-owners.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0320b1d6475f22b4a151a4395d750f335888a45'
  name: PZMPOSTAG
  code: verified
  code_url: https://etherscan.io/address/0xc0320b1d6475f22b4a151a4395d750f335888a45#code
  copies: 2
  family: e90d9fc4038d65ad8062c15e774ec184
  admin: '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xc0320b1d6475f22b4a151a4395d750f335888a45'
  file: PZMPOSTAG.sol
  line: 9
  has: contract PZMPOSTAG is Ownable, AccessControl {
  says: the contract declaration
  for:
  - name
- id: recover
  source: '0xc0320b1d6475f22b4a151a4395d750f335888a45'
  file: PZMPOSTAG.sol
  lines:
  - 52
  - 55
  has: signerAddress == ECDSA.recover(_messageHash, _signature)
  says: the modifier requires the stored signer to equal the ECDSA recovery of the signature
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xc0320b1d6475f22b4a151a4395d750f335888a45'
  slot: '0x2'
  is: '0x0000000000000000000000007f16518cb6ffc503014e2192bcefa2abaa5c7359'
  says: the stored signer slot holds this account
  for:
  - justification
  - what
- id: signer-code
  code: '0x7f16518cb6ffc503014e2192bcefa2abaa5c7359'
  is: empty
  says: the signer account holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x7f16518cb6ffc503014e2192bcefa2abaa5c7359'
  is: 0
  says: the signer account has sent no transaction by the block
  for:
  - what
- id: live-src
  source: '0xc0320b1d6475f22b4a151a4395d750f335888a45'
  file: PZMPOSTAG.sol
  line: 14
  has: bool public preOrderLive = false;
  says: the flag the registration function requires
  for:
  - what
- id: live
  call: '0xc0320b1d6475f22b4a151a4395d750f335888a45'
  fn: preOrderLive()(bool)
  is: true
  says: the pre-order flag reads true
  for:
  - what
- id: setter
  source: '0xc0320b1d6475f22b4a151a4395d750f335888a45'
  file: PZMPOSTAG.sol
  line: 117
  has: function setSignerAddress(address _newSigner) external onlyOwner {
  says: the signer setter carries the owner guard
  for:
  - evidence-2
- id: rotate-guard
  call: '0xc0320b1d6475f22b4a151a4395d750f335888a45'
  fn: setSignerAddress(address)
  args:
  - '0x7f16518cb6ffc503014e2192bcefa2abaa5c7359'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller that is not the owner is refused
  for:
  - evidence-2
  - justification
- id: owner-code
  code: '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
  is: contract
  says: the owner account holds code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xc0320b1d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Registration needs the stored signer''s ECDSA signature; the signer setter
    refuses non-owners. (candidate); the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: modifier lines 52-55 compare stored signer to ECDSA.recover; slot 0x2 holds 0x7f16...7359 (code empty, nonce 0); preOrderLive() reads true; setSignerAddress is onlyOwner and a non-owner call reverts with the Ownable message."
  claims: "60edfd16d4469787657e316b9dde4df698e0371a7bc35ae1a4188878f4b28a9e"
related: []
---

## What happens

Pre-order registration needs a signature that ECDSA recovers to the stored signer address. That signer account holds no code and has sent no transaction. The pre-order flag reads true.

## Evidence

- [The signature check](https://etherscan.io/address/0xc0320b1d6475f22b4a151a4395d750f335888a45#code) requires the stored signer to equal the recovered address.
- [The signer setter](https://etherscan.io/address/0xc0320b1d6475f22b4a151a4395d750f335888a45#code) reverts with the Ownable message for a caller that is not the owner.

## Reviewer notes

### Mechanism

recover and signer show the signature compare against the stored signer; setter and rotate-guard show the owner-only replacement; owner-code shows the owner holds code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch: the modifier lines read in recover hold one ECDSA recovery and one compare.

### Questions

- How the owner, an account that holds code, reaches setSignerAddress is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
