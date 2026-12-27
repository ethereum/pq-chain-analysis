---
id: shieldedverifyingpaymasterv6-6442f472-rotate-signer-before-migrating
format: 2
title: thirdweb paymaster refuses a sponsor signer whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its own account to real code; the owner can add another with one call
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6442f4729ee8c890d310ef92845d43184a12ee6a'
  name: ShieldedVerifyingPaymasterV6
  code: verified
  code_url: https://etherscan.io/address/0x6442f4729ee8c890d310ef92845d43184a12ee6a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6dd80d80dad8a7b687ac4d3bfde4cbd85954fc01'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer with addSigner before moving a signer's account to real code.
evidence_level: source
checks:
- id: rec
  source: '0x6442f4729ee8c890d310ef92845d43184a12ee6a'
  file: src/paymaster/ShieldedVerifyingPaymasterV6.sol
  line: 54
  has: address recoveredSigner = ECDSA.recover(hash, signature);
  says: The paymaster recovers the sponsor address with ECDSA.recover.
  for:
  - evidence-1
  - justification
  - what
- id: valid
  source: '0x6442f4729ee8c890d310ef92845d43184a12ee6a'
  file: src/paymaster/ShieldedVerifyingPaymasterV6.sol
  has: bool isSignatureValid = signers[recoveredSigner];
  line: 56
  says: Sponsorship is valid only if the recovered address is a registered signer.
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x6442f4729ee8c890d310ef92845d43184a12ee6a'
  file: src/paymaster/MultiSigner.sol
  line: 52
  has: function addSigner(address _signer) public onlyOwner {
  says: the owner adds signers
  for:
  - action
  - evidence-1
  - what
- id: owner
  call: '0x6442f4729ee8c890d310ef92845d43184a12ee6a'
  fn: owner()(address)
  is: '0x6dd80d80dad8a7b687ac4d3bfde4cbd85954fc01'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  code: '0x6dd80d80dad8a7b687ac4d3bfde4cbd85954fc01'
  is: empty
  says: the owner is a plain account
  for:
  - what
- id: add-owner
  call: '0x6442f4729ee8c890d310ef92845d43184a12ee6a'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x6dd80d80dad8a7b687ac4d3bfde4cbd85954fc01'
  is: ''
  says: the owner can add a signer
  for:
  - action
  - justification
  - what
- id: add-other
  call: '0x6442f4729ee8c890d310ef92845d43184a12ee6a'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: others cannot
  for:
  - evidence-1
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: owner-nonce
  nonce: '0x6dd80d80dad8a7b687ac4d3bfde4cbd85954fc01'
  min: 1
  says: 'the owner has sent transactions: a live key'
  for:
  - notes
- id: signer-setter-owner
  call: '0x6442f4729ee8c890d310ef92845d43184a12ee6a'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x6dd80d80dad8a7b687ac4d3bfde4cbd85954fc01'
  is: []
  says: the owner can replace the signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x6442f4729ee8c890d310ef92845d43184a12ee6a'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x82b42900'
  says: anyone else is refused
  for:
  - notes
- id: signer-remover-owner
  call: '0x6442f4729ee8c890d310ef92845d43184a12ee6a'
  fn: removeSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x6dd80d80dad8a7b687ac4d3bfde4cbd85954fc01'
  is: []
  says: the owner can also remove a signer with a direct call
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6442f472, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: thirdweb paymaster refuses a sponsor signer whose account takes real code. This paymaster sponsors
    a user operation only when ECDSA recovers a key in its signers set. If that signer''s account takes real code,
    its sponsorships are refused; an EIP-7702 delegation keeps working. The owner, a plain account, can add another
    signer. Add a new signer with addSigner before moving a signer''s account to real code. INFORMATIONAL PQ-17
    (candidate), re-rated from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "f984ed6661e215df11988f643bab63a8913951862df32e10dcd31678c3aaa159"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: covered holds: addSigner is onlyOwner, live owner 0x6dd80d80 adds a signer by a direct call (ok), a stranger reverts 0x82b42900; the PQ-4 card is a different issue."
  claims: "2622f09d172ad3a7337b34543a415c1536b4b0e65bb28124d4a5f11c67c132aa"
related: []
---

## What happens

This paymaster sponsors a user operation only when ECDSA recovers a key in its signers set. If that signer's account takes real code, sponsorship stops: the recovery runs before any code of the signer. The owner, a plain account, can add another signer.

## Evidence

- [The paymaster](https://etherscan.io/address/0x6442f4729ee8c890d310ef92845d43184a12ee6a#code) accepts a sponsorship when the ECDSA-recovered address is in signers; addSigner is owner-only.

## Reviewer notes

### Mechanism

_validatePaymasterUserOp recovers the sponsor with OpenZeppelin ECDSA and accepts only if signers[recovered] is true. MultiSigner.addSigner (line 52) is onlyOwner; the owner 0x6dd8...fc01 is a plain account and a simulated addSigner from it succeeds, while a plain address reverts. Under EIP-8151 a signer with real code no longer recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the paymaster checks signers[ECDSA.recover] only.
- Ruled out: quantum forgery of a signer key: the first-study card on this address.

### Questions

- Which keys are in signers at the block: signer changes are only in the event logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered by the census session ruling of 2026-12-27 (#5704), from AGENTS.md ruling 1 of 2026-12-23: the owner adds a signer with addSigner behind onlyOwner, so unfixed: no-vouch is removed; this card and its V6/V7 twin share one owner and one cause.
