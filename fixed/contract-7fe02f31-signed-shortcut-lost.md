---
id: contract-7fe02f31-signed-shortcut-lost
format: 2
title: Signed role grants stop working for admins whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: An admin with real code loses the signed grant; the direct grant call stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7fe02f319e813801ac5399fb567d03b60917f6ba'
  code: bytecode
  code_url: https://etherscan.io/address/0x7fe02f319e813801ac5399fb567d03b60917f6ba#code
  proxy_of: '0x87736ad6f0cb689ea6b7030a45f3f45221dd571d'
  copies: 3
  family: ad92a8f69b99bcab3a149a977a5d32a1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant roles with the direct calls, not signatures, once an admin account takes real code.
evidence_level: bytecode
checks:
- id: proxy
  bytecode: '0x7fe02f319e813801ac5399fb567d03b60917f6ba'
  has: 87736ad6f0cb689ea6b7030a45f3f45221dd571d
  says: this address is a clone that delegates to the implementation 0x8773..71d
  for:
  - what
- id: sel-signed-admin
  selector: '0x87736ad6f0cb689ea6b7030a45f3f45221dd571d'
  fn: addSignedWhitelistAdmin(address,bytes)
  says: the implementation has the signed admin grant
  for:
  - evidence-1
  - justification
  - what
- id: sel-direct-admin
  selector: '0x87736ad6f0cb689ea6b7030a45f3f45221dd571d'
  fn: addWhitelistAdmin(address)
  says: the implementation has the direct admin grant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-direct-white
  selector: '0x87736ad6f0cb689ea6b7030a45f3f45221dd571d'
  fn: addWhitelisted(address)
  says: the implementation has the direct whitelisted grant
  for:
  - action
- id: msg-admin
  bytecode: '0x87736ad6f0cb689ea6b7030a45f3f45221dd571d'
  has: 6164645369676e656457686974656c69737441646d696e
  says: the implementation holds the text addSignedWhitelistAdmin that the signed grant hashes
  for:
  - evidence-1
  - justification
  - what
- id: adminrole
  call: '0x7fe02f319e813801ac5399fb567d03b60917f6ba'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0x1c8a536e89918e3b548a932f333cded442394d10'
  is: 'true'
  says: an account holds the admin role here, so the role is set
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7fe02f31-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Read from the implementation''s bytecode (decompiled; unverified). addSignedWhitelistAdmin(address,bytes)
    (0xe94e39ee) hashes the text ''addSignedWhitelistAdmin'', the argument and the contract''s own address, recovers
    the signer from the signature and requires that signer to hold the whitelist-admin role (stored in a mapping
    at slot 0x66). Direct addWhitelistAdmin(address) (0x7362d9c8) requires msg.sender to hold the same role and
    grants it the same way. addSignedWhitelisted and addWhitelisted are the same pair for the whitelisted role.
    INFORMATIONAL PQ-19 under signed-shortcut-lost (was LOW); a candidate on bytecode evidence, as the author found
    and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pattern PQ-19 fits: a signed admin grant (ecrecover) beside a direct admin-gated grant; selectors, message text and role state re-verified, no ERC-1271 selector in the implementation; INFORMATIONAL is correct for a migration notice."
  claims: "c718053c4d3628e6ab3d619c88340ec210aacacc9cb60f2db42d6728f5033d92"
related: []
---

## What happens

This clone lets a whitelist admin add a role holder either by an ECDSA signature or by calling the grant function directly. An admin whose account takes real code loses the signed path and keeps the direct one. An EIP-7702 delegation keeps working.

## Evidence

- The [implementation bytecode](https://etherscan.io/address/0x87736ad6f0cb689ea6b7030a45f3f45221dd571d#code) holds the signed grant and the direct grant of the admin role.

## Reviewer notes

### Mechanism

Read from the implementation's bytecode (decompiled; unverified). addSignedWhitelistAdmin(address,bytes) (0xe94e39ee) hashes the text 'addSignedWhitelistAdmin', the argument and the contract's own address, recovers the signer from the signature and requires that signer to hold the whitelist-admin role (stored in a mapping at slot 0x66). Direct addWhitelistAdmin(address) (0x7362d9c8) requires msg.sender to hold the same role and grants it the same way. addSignedWhitelisted and addWhitelisted are the same pair for the whitelisted role. An admin that must move to real code can therefore keep acting by direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed-gas recovery: the recovery is a staticcall to address 1 with all gas (GAS before STATICCALL at 0x30df).
- Ruled out: an ERC-1271 path: no call to the signer for isValidSignature found in the signed functions.

### Questions

- The signed functions are read from bytecode and a decompiler, not from verified source; the argument order of the signed hash is not checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
