---
id: tenbinhub-800e38bf-rotate-signer-before-migrating
format: 2
title: Hub refuses its own signatures if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; an admin can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x800e38bfd8f00257ab4e54e04747a9ad3032b240'
  name: TenbinHub
  code: verified
  code_url: https://etherscan.io/address/0x800e38bfd8f00257ab4e54e04747a9ad3032b240#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf7553153df73fc91c6a6d85adff579b13b0a1de1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Grant the signer role to a new key with setSigner, and remove the old one, before the signer's account moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x800e38bfd8f00257ab4e54e04747a9ad3032b240'
  file: src/tenbinHub/TenbinHub.sol
  line: 1458
  has: (address recovered, ECDSA.RecoverError err, ) = ECDSA.tryRecover(
  says: isValidSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x800e38bfd8f00257ab4e54e04747a9ad3032b240'
  file: src/tenbinHub/TenbinHub.sol
  line: 1464
  has: hasAnyRole(recovered, SIGNER_ROLE)
  says: the recovered address must hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x800e38bfd8f00257ab4e54e04747a9ad3032b240'
  file: src/tenbinHub/TenbinHub.sol
  lines:
  - 1411
  - 1412
  has: function setSigner(address account) external onlyAdmin {
  says: an admin can give the signer role to any account
  for:
  - action
  - evidence-3
  - justification
  - what
- id: removesigner
  source: '0x800e38bfd8f00257ab4e54e04747a9ad3032b240'
  file: src/tenbinHub/TenbinHub.sol
  lines:
  - 1420
  - 1421
  has: function removeSignerRole(address account) external onlyAdmin {
  says: an admin can remove the signer role
  for:
  - action
- id: setadmin
  source: '0x800e38bfd8f00257ab4e54e04747a9ad3032b240'
  file: src/tenbinHub/TenbinHub.sol
  lines:
  - 1064
  - 1065
  has: function setAdmin(address account) external onlyOwner {
  says: the owner appoints admins
  for:
  - evidence-3
  - what
- id: users
  source: '0x800e38bfd8f00257ab4e54e04747a9ad3032b240'
  file: src/tenbinHub/TenbinHub.sol
  line: 153
  has: st<token> to the end user
  says: the hub's orders carry end users' funds
  for:
  - whose
- id: owner
  call: '0x800e38bfd8f00257ab4e54e04747a9ad3032b240'
  fn: owner()(address)
  is: '0xf7553153df73fc91c6a6d85adff579b13b0a1de1'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - what
- id: ownercode
  code: '0xf7553153df73fc91c6a6d85adff579b13b0a1de1'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-3
- id: ownernonce
  nonce: '0xf7553153df73fc91c6a6d85adff579b13b0a1de1'
  min: 3
  says: the owner has sent transactions
  for:
  - evidence-3
- id: signerrole
  call: '0x800e38bfd8f00257ab4e54e04747a9ad3032b240'
  fn: rolesOf(address)(uint256)
  args:
  - '0xed401d4b0ecd1398e1f24ec5af6618c6ce710000'
  is: 2
  says: the key recovered in real calls holds the signer role
  for:
  - what
- id: signercode
  code: '0xed401d4b0ecd1398e1f24ec5af6618c6ce710000'
  is: empty
  says: the signer key's account has no code today
  for:
  - notes
- id: tx
  tx: '0x37fe24f4f7d63771a36b9c44b616cf8f519df3c66215a7417f8c09eff34e03dd'
  to: '0xb5ebdec6da02119dd7beb4782c181261f8bfecc2'
  ok: true
  says: a real call that checks the hub's signature succeeded
  for:
  - evidence-2
- id: replaytoday
  replay: '0x37fe24f4f7d63771a36b9c44b616cf8f519df3c66215a7417f8c09eff34e03dd'
  run: eip8151
  ok: true
  says: under the change alone the call still succeeds
  for:
  - evidence-2
- id: replaycode
  replay: '0x37fe24f4f7d63771a36b9c44b616cf8f519df3c66215a7417f8c09eff34e03dd'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer key the call reverts
  for:
  - evidence-2
  - what
- id: replaydeleg
  replay: '0x37fe24f4f7d63771a36b9c44b616cf8f519df3c66215a7417f8c09eff34e03dd'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer key the call succeeds
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-800e38bf, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TenbinHub: isValidSignature (lines 1454-1469) accepts only ECDSA signatures from keys with SIGNER_ROLE
    (0xed40...0000, no code); setSigner and removeSignerRole are admin-only, and the owner, a live account, appoints
    admins with setAdmin. Replays: succeeds under EIP-8151 alone and with a 7702 delegation, reverts only with code
    at the signer. PQ-17 migration notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and replay re-runs as stated; a PQ-17 INFORMATIONAL notice"
  claims: "a55dfdb1836a6e48efd007d67399561ca226a8e7dff3680598967b8b4fddeeb0"
related: []
---

## What happens

The hub accepts a signature made on its behalf when ECDSA recovers a key that holds its signer role. If that key's account takes real code, the hub refuses its signatures; an EIP-7702 delegation keeps working. An admin, appointed by the owner, can give the role to a new key.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x800e38bfd8f00257ab4e54e04747a9ad3032b240#code) recovers the signature with ECDSA and accepts it only if the key holds the signer role.
- [A real call](https://etherscan.io/tx/0x37fe24f4f7d63771a36b9c44b616cf8f519df3c66215a7417f8c09eff34e03dd) that checks the hub's signature reverts when replayed with real code at the signer key.
- [setSigner](https://etherscan.io/address/0x800e38bfd8f00257ab4e54e04747a9ad3032b240#code) lets an admin give the role to a new key; the owner, an account without code, appoints admins.

## Reviewer notes

### Mechanism

isValidSignature (TenbinHub.sol lines 1454-1469) runs ECDSA.tryRecover on the hash and returns the ERC-1271 magic value only when the recovered address holds SIGNER_ROLE (hasAnyRole, line 1464); otherwise 0xffffffff. There is no ERC-1271 call to the signer and no code-size branch. setSigner (line 1411, onlyAdmin) sets an account's roles to exactly SIGNER_ROLE; removeSignerRole (line 1420) removes it. setAdmin (line 1064, onlyOwner) appoints admins. At the block the owner is 0xf755...1de1, an account with no code and nonce 3; the recovered signer 0xed40...0000 holds role 2 (SIGNER_ROLE) and has no code. Another contract (0xb5eb...ecc2) calls this check in real transactions; the replay of one with real code at the signer reverts, with a delegation it succeeds, and under the change alone it succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isValidSignature has none (lines 1454-1469).
- Ruled out: breaks by itself: the replay under the change alone succeeds, with a little more gas used (835,767 against 832,467).
- Ruled out: a dead owner: the owner has no code and has sent 3 transactions; who holds ADMIN_ROLE now needs logs, but the owner can appoint one with setAdmin.
- Ruled out: rated signature re-check: the signature is checked in the same call that uses it (the replayed transaction), not later after another party acted on it.
- Ruled out: holdings: not claimed; the tool priced nothing at this address, and unpriced tokens were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
