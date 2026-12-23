---
id: contract-b70bfe6b-rotate-signer-before-migrating
format: 2
title: A502 mint signer must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code; signed mints then stop until the admin
  sets a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb70bfe6ba1b2d28ca3b901be236b42f4d6da8305'
  code: bytecode
  code_url: https://etherscan.io/address/0xb70bfe6ba1b2d28ca3b901be236b42f4d6da8305#code
  proxy_of: '0xcd6a522881df0269907e2ecc98ce41d6f6cd91f1'
  copies: 2
  family: 3f8b3004b0c53b03c0dfa1088468ff44
  upgradeable: 'yes'
  admin: '0xdf148eac858176ee487d26abbaacbf3895080921'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Set a replacement signer from the stored admin account before that account takes real code.
evidence_level: bytecode
checks:
- id: gwslot
  storage: '0xb70bfe6ba1b2d28ca3b901be236b42f4d6da8305'
  slot: '0x65'
  is: '0x000000000000000000000000e6029229a01088451a67e211ec13d3c9f89a9df1'
  says: the stored signer the mint comparison requires
  for:
  - notes
- id: gwslot2021
  storage: '0xb70bfe6ba1b2d28ca3b901be236b42f4d6da8305'
  slot: '0x65'
  at: 11757377
  is: '0x000000000000000000000000e6029229a01088451a67e211ec13d3c9f89a9df1'
  says: the same signer was stored at the January 2021 mint request
  for:
  - evidence-2
- id: adminslot
  storage: '0xb70bfe6ba1b2d28ca3b901be236b42f4d6da8305'
  slot: '0x66'
  is: '0x000000000000000000000000c465f5d940af4639168142e0b394409e91025e50'
  says: the stored admin in the low 160 bits, with both flag bytes (emergency, lock) 0
  for:
  - what
- id: init0
  storage: '0xb70bfe6ba1b2d28ca3b901be236b42f4d6da8305'
  slot: '0x00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the one-time setup flag is set, so the initializer that installs the keys cannot run again
  for:
  - notes
- id: gweoa
  code: '0xe6029229a01088451a67e211ec13d3c9f89a9df1'
  is: empty
  says: the stored signer account holds no code at the block
  for:
  - justification
  - what
- id: admineoa
  code: '0xc465f5d940af4639168142e0b394409e91025e50'
  is: empty
  says: the stored admin account holds no code at the block
  for:
  - notes
- id: mintsel
  bytecode: '0xcd6a522881df0269907e2ecc98ce41d6f6cd91f1'
  has: '0x8063c77b66c21461053857'
  says: the runtime code dispatches one selector to a body that takes a serial, recipient, amount and signature
  for:
  - what
- id: gwcmp
  bytecode: '0xcd6a522881df0269907e2ecc98ce41d6f6cd91f1'
  has: '0x6065549091506001600160a01b03808316911614'
  says: the signed-mint body loads the stored signer slot and compares the recovered address with it
  for:
  - justification
  - what
- id: notgwsig
  bytecode: '0xcd6a522881df0269907e2ecc98ce41d6f6cd91f1'
  has: '0x416363657373436f6e74726f6c3a204e6f742067617465776179207369676e6174757265'
  says: the revert message of that comparison is present in the runtime code
  for:
  - evidence-1
  - what
- id: mintstr
  bytecode: '0xcd6a522881df0269907e2ecc98ce41d6f6cd91f1'
  has: '0x45524332303a206d696e7420746f20746865207a65726f2061646472657373'
  says: the mint credited recipient is an argument of the request
  for:
  - whose
- id: admchk
  bytecode: '0xcd6a522881df0269907e2ecc98ce41d6f6cd91f1'
  has: '0x6066546001600160a01b03163314'
  says: the key-replacement functions require the caller to equal the address stored in the admin slot
  for:
  - action
  - justification
  - what
- id: gwstore
  bytecode: '0xcd6a522881df0269907e2ecc98ce41d6f6cd91f1'
  has: '0x606580546001600160a01b0319166001600160a01b0392909216919091179055'
  says: the signer setter writes the new signer into the stored signer slot
  for:
  - action
  - what
- id: admstore
  bytecode: '0xcd6a522881df0269907e2ecc98ce41d6f6cd91f1'
  has: '0x606680546001600160a01b0319166001600160a01b0392909216919091179055'
  says: the admin setter writes the new admin into the admin slot, keeping the flag bytes
  for:
  - notes
- id: gasall
  bytecode: '0xcd6a522881df0269907e2ecc98ce41d6f6cd91f1'
  has: '0x90855afa'
  says: the recovery precompile call forwards all remaining gas, not a fixed amount
  for:
  - what
- id: no1271
  bytecode: '0xcd6a522881df0269907e2ecc98ce41d6f6cd91f1'
  has: '0x1626ba7e'
  absent: true
  says: the ERC-1271 interface selector appears nowhere in the runtime code, in neither its plain nor its compiled
    form
  for:
  - notes
- id: sima
  call: '0xb70bfe6ba1b2d28ca3b901be236b42f4d6da8305'
  data: '0xc77b66c2deadbeef00000000000000000000000000000000000000000000000000000001000000000000000000000000c465f5d940af4639168142e0b394409e91025e50000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000040fd345a1be671c7892330f422730a67d54e0939e3cc9c63dfff2c38d68a4fc14d33607a92fdb274e690d6a477ebfa1650839e4fd66d62bf682f5772bd625c307b'
  reverts_with: 'ECDSA: invalid signature length'
  says: a short signature reverts in the signature checks, with the lock flag 0 and the serial unused at the block
  for:
  - notes
- id: simb
  call: '0xb70bfe6ba1b2d28ca3b901be236b42f4d6da8305'
  data: '0xc77b66c2deadbeef00000000000000000000000000000000000000000000000000000001000000000000000000000000c465f5d940af4639168142e0b394409e91025e50000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041fd345a1be671c7892330f422730a67d54e0939e3cc9c63dfff2c38d68a4fc14d33607a92fdb274e690d6a477ebfa1650839e4fd66d62bf682f5772bd625c307b1b'
  reverts_with: 'AccessControl: Not gateway signature'
  says: a well-formed signature from a different key reverts at the stored-signer comparison
  for:
  - evidence-1
  - justification
  - what
- id: tx2021
  tx: '0x44794e6130092c7d35db8bbf0d3eec3a2a68239fdf7fe8a3c5585cde663386b3'
  to: '0xb70bfe6ba1b2d28ca3b901be236b42f4d6da8305'
  ok: true
  says: a mint request through this path succeeded at block 11757377
  for:
  - evidence-2
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b70bfe6b-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: evidence-1: the author''s simb check does not give its recorded result - its calldata declares a
    64-byte signature (length word 0x40) but carries 65 bytes, and re-run it reverts ''ECDSA: invalid signature
    length''; with the correct length word 0x41 the same wrong-key signature reverts ''AccessControl: Not gateway
    signature'' (my mint-wrongkey check), so the card''s claim stands but the author should re-run simb with the
    corrected calldata.'
- who: reader-80, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A502 Wrapped ADA (unverified implementation behind this proxy, bytecode evidence, so the card
    files as candidate): the wrapped-ADA mint path accepts only a signature from the stored gateway signer (slot
    0x65, a codeless EOA), replaceable only by the stored admin''s setGateway (slot 0x66; the second 0x65-writer
    and the initializer are dead behind the already-initialized guard), so nothing breaks until that signer''s account
    takes real code, after which signed mints fail until the admin installs a new key; an EIP-7702 delegation keeps
    recovering. The old claim was wrong twice and the card fixes both: the signer is not the owner handed over via
    setAdmin (signer and admin are separate stored addresses with separate admin-only setters) and its LOW severity
    is now INFORMATIONAL (a migration notice is always that). No team/project is chain-verifiable beyond name()
    = A502 Wrapped ADA, and the study''s one more same-code address is not covered by this card. Executed disproof:
    a wrong-key 65-byte mint reverts AccessControl: Not gateway signature (the simb check''s calldata already declares
    the correct 0x41 signature length and records that revert - the second refuter''s length-word objection was
    a misreading, and its own re-run reproduces the same revert). Refuters: both agreed (the first on 13 checks
    including the wrong-key probe, the second with 8 re-run checks including the admin-gated setGateway); reader
    settled from the sheet.'
- who: "reader-80"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: signer/admin slots 0x65/0x66 read at block 26438999, signer has no code, setGateway/setAdmin are admin-gated in bytecode, sims revert at the signer comparison, ERC-1271 absent, 2021 tx trace confirms the mint path."
  claims: "26a03cfb108bdb9b7f63d0336b31d6b25657007b96de512b25adcc45c510bb50"
related: []
---

## What happens

The token mints against a signature from one stored signer key, compared to the stored address after recovery. Only a setter the stored admin calls can replace that key. The signer has no code today; if it takes real code, signed mints fail until the admin sets a new one; EIP-7702 delegations work.

## Evidence

- [The token's bytecode](https://etherscan.io/address/0xb70bfe6ba1b2d28ca3b901be236b42f4d6da8305#code) recovers each mint signature with ECDSA and reverts unless the signer equals the stored signer.
- [A January 2021 mint request](https://etherscan.io/tx/0x44794e6130092c7d35db8bbf0d3eec3a2a68239fdf7fe8a3c5585cde663386b3) through this path succeeded.

## Reviewer notes

### Mechanism

The proxy is an OpenZeppelin AdminUpgradeabilityProxy delegating to an unverified implementation. The mint request function (selector 0xc77b66c2) takes a serial number, a recipient, an amount and a 65-byte signature. It requires the lock flag (bits 168-175 of slot 102) to be 0 and the serial to be unused (mapping at slot 103), hashes the packed request as an Ethereum signed message, recovers with ECDSA (65-byte length, s-value and v checks, then the ecrecover precompile called with all remaining gas), and requires the recovered address to equal the address in slot 101, reverting with 'AccessControl: Not gateway signature' otherwise. It then marks the serial used, mints to the recipient and emits an event. Slot 101 holds 0xe6029229a01088451a67e211ec13d3c9f89a9df1, an account with no code at the block, and held the same value at block 11757377, where a mint request from 0xc465f5d940af4639168142e0b394409e91025e50 succeeded. Slot 102's low 160 bits hold that admin account; its flag bytes (emergency at bits 160-167, lock at bits 168-175) are 0. setGateway (0x90646b4a) and setAdmin (0x704b6c02) both require the caller to equal the stored admin and write slots 101 and 102; setAdmin lets the admin hand the role on. A one-time initializer (slot 0 = 1, already used) installed both keys. Under EIP-8151, ecrecover returns nothing when the recovered account holds real code, so every signed mint reverts until the admin stores a new signer; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed-gas recovery (no other root issue): the recovery precompile call forwards all remaining gas, so a call under the change does not fail for gas reasons.
- Ruled out: no ERC-1271 path for the signer: the runtime code contains neither the interface selector nor its compiled constant form, and the recovered address is compared with the stored signer address.
- Ruled out: Direct mint or burn paths that skip the signature: the code's emergency mint and burn require the stored admin and the emergency flag; both flag bytes are 0 at the block, and the one-time setup that installs the keys has already run.
- Ruled out: Recent use: the study's tables record the recoveries through this address in early 2021 and none in the latest traced transactions, so the recent calls touch the plain token functions, not the signed path; the signed path still works (the stored signer has no code).
- Ruled out: Scope: the study counts one more address on this code; every fact and state read here is this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
