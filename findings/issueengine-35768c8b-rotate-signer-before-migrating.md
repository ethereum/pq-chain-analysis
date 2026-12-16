---
id: issueengine-35768c8b-rotate-signer-before-migrating
format: 2
title: Collection mints stop if the issuing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing key's account takes real code; an admin can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35768c8b3c0f33b13779b353179e39abe64c1174'
  name: IssueEngine
  code: verified
  code_url: https://etherscan.io/address/0x35768c8b3c0f33b13779b353179e39abe64c1174#code
  copies: 2
  family: 529cf692116e93df20de33e3351f7024
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signing key with setSignatureGenerator before moving the current key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x35768c8b3c0f33b13779b353179e39abe64c1174'
  file: contracts/IssueEngine.sol
  lines:
  - 68
  - 69
  has: 'require(signer == signature_generator, "IssueEngine: invalid signature");'
  says: execute recovers the signer with ECDSA and requires the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x35768c8b3c0f33b13779b353179e39abe64c1174'
  file: contracts/IssueEngine.sol
  line: 73
  has: collection.mintBatch(user, collectionsId, "");
  says: a valid request mints the collection tokens to the user
  for:
  - what
- id: setter
  source: '0x35768c8b3c0f33b13779b353179e39abe64c1174'
  file: contracts/IssueEngine.sol
  lines:
  - 110
  - 112
  has: function setSignatureGenerator(address _signature_generator) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: an account with DEFAULT_ADMIN_ROLE can replace the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x35768c8b3c0f33b13779b353179e39abe64c1174'
  slot: '0x3'
  is: '0x00000000000000000000000032af1ff220c871e8a38f42079dc79f86845b45fc'
  says: the stored signing key at the block
  for:
  - what
- id: signercode
  code: '0x32af1ff220c871e8a38f42079dc79f86845b45fc'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - notes
- id: admin
  call: '0x35768c8b3c0f33b13779b353179e39abe64c1174'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x32af1ff220c871e8a38f42079dc79f86845b45fc'
  is: true
  says: the signing key's account holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x35768c8b3c0f33b13779b353179e39abe64c1174'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: minter
  call: '0x78dbe029a5e87ab1aacd0c737756ee5c12e9f066'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x35768c8b3c0f33b13779b353179e39abe64c1174'
  is: true
  says: the collection lets this contract mint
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
- who: r-35768c8b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IssueEngine, used alone and not paused, mints collection tokens through execute only with an
    ECDSA signature from one stored signing key, with no ERC-1271 path; it holds the collection''s MINTER_ROLE,
    so the path is live. A key whose account takes real code stops counting, so it is a PQ-17 migration notice,
    INFORMATIONAL, re-rated from LOW: an admin (the key''s own live account holds DEFAULT_ADMIN_ROLE) replaces it
    with setSignatureGenerator first. The refuter agreed with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ECDSA recover equals stored key, holds collection MINTER_ROLE (live), the key's live account is admin and can replace it. INFORMATIONAL PQ-17 fits."
  claims: "59c6aaeeb26dcc788795ceaff6bcd42a63f05678baa77aa9e24ed36cd52e861d"
related: []
---

## What happens

This contract mints collection tokens to a user when a request is signed with ECDSA by one stored key. If that key's account takes real code, every request is refused until an admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0x35768c8b3c0f33b13779b353179e39abe64c1174#code) recovers the signature with ECDSA and requires it to match the stored signing key.
- [setSignatureGenerator](https://etherscan.io/address/0x35768c8b3c0f33b13779b353179e39abe64c1174#code) lets an admin replace the key; the key's own account holds the admin role.

## Reviewer notes

### Mechanism

execute (IssueEngine.sol, lines 61-76) builds an EIP-712 digest of the user, the collection ids, the deadline and the user's next nonce, recovers the signer with OpenZeppelin ECDSA (line 68) and requires it to equal signature_generator (line 69), then calls collection.mintBatch for the user (line 73). signature_generator sits in storage slot 3 and holds 0x32af1ff220c871e8a38f42079dc79f86845b45fc, an account with no code and nonce 9 at the block. setSignatureGenerator (lines 110-112) replaces it, gated by DEFAULT_ADMIN_ROLE, which that same account holds. The contract is not paused, and the collection 0x78dbe029a5e87ab1aacd0c737756ee5c12e9f066 grants it MINTER_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signing key with code: execute has none (line 68-69 compare the ECDSA result only).
- Ruled out: a proxy or an implementation behind proxies: the tool found no proxy slots or DELEGATECALL, and runs.tsv lists no proxy running this code; it is used alone.
- Ruled out: a pause: paused() is false at the block.
- Ruled out: a key that is unset or already a contract: slot 3 holds an account with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
