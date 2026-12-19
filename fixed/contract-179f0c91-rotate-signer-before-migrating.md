---
id: contract-179f0c91-rotate-signer-before-migrating
format: 2
title: Contract refuses its signer's messages once that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code, and the admin can store a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x179f0c91cd82a95c4b8eacb922b53835e02d9eee'
  code: bytecode
  code_url: https://etherscan.io/address/0x179f0c91cd82a95c4b8eacb922b53835e02d9eee#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Store a new signer key with the admin's set-signer function (selector 0x690021b6) before the current signer's
  account takes real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0x179f0c91cd82a95c4b8eacb922b53835e02d9eee'
  has: 61190160f01b
  says: the signed function builds an EIP-712 digest (0x1901 prefix)
  for:
  - what
- id: ecrgas
  bytecode: '0x179f0c91cd82a95c4b8eacb922b53835e02d9eee'
  has: 60015afa
  says: the recovery is a staticcall to the precompile at address 1 with all remaining gas
  for:
  - what
- id: cmp
  bytecode: '0x179f0c91cd82a95c4b8eacb922b53835e02d9eee'
  has: 6001600160a01b038060095416911603610eb5
  says: the recovered address is compared with the address in storage slot 9 and a mismatch jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: mark
  bytecode: '0x179f0c91cd82a95c4b8eacb922b53835e02d9eee'
  has: 600b60205260ff60406000205416610ea4576000908152600b60205260409020805460ff19166001179055005b
  says: a used digest reverts; otherwise the digest is marked used in mapping slot 0x0b and the call stops
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0x179f0c91cd82a95c4b8eacb922b53835e02d9eee'
  has: 610f23611753565b168073ffffffffffffffffffffffffffffffffffffffff196009541617600955
  says: function 0x690021b6 writes a new address into slot 9 after the role check at 0x1753
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role
  bytecode: '0x179f0c91cd82a95c4b8eacb922b53835e02d9eee'
  has: 3360009081527fac33ff75c19e70fe83507db0d683fd3465c996598dc972688b7ace676c89077b602052604090205460ff161561178c57
  says: the check at 0x1753 reverts unless the caller is a member of role 0x00 (members mapping keccak(0x00, 2))
  for:
  - evidence-2
  - what
- id: sel
  bytecode: '0x179f0c91cd82a95c4b8eacb922b53835e02d9eee'
  has: 63690021b614610ed757
  says: the dispatcher sends selector 0x690021b6 to the set-signer code at 0x0ed7
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x179f0c91cd82a95c4b8eacb922b53835e02d9eee'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 call selector
  for:
  - notes
- id: signer
  storage: '0x179f0c91cd82a95c4b8eacb922b53835e02d9eee'
  slot: '0x9'
  is: '0x0000000000000000000000014505841be79347d9131329535b2b64bab7329cfe'
  says: the stored signer is 0x4505841be79347d9131329535b2b64bab7329cfe, beside a state byte of 1
  for:
  - evidence-2
- id: signercode
  code: '0x4505841be79347d9131329535b2b64bab7329cfe'
  is: empty
  says: the signer account has no code
  for:
  - evidence-2
- id: signernonce
  nonce: '0x4505841be79347d9131329535b2b64bab7329cfe'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: admin
  call: '0x179f0c91cd82a95c4b8eacb922b53835e02d9eee'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf6753e3135d769ba6f797c293ea55dbc0aa3dc9e'
  is: true
  says: 0xf6753e3135d769ba6f797c293ea55dbc0aa3dc9e holds the admin role 0x00
  for:
  - action
  - justification
  - what
- id: admincode
  code: '0xf6753e3135d769ba6f797c293ea55dbc0aa3dc9e'
  is: empty
  says: the admin account has no code
  for:
  - notes
- id: adminnonce
  nonce: '0xf6753e3135d769ba6f797c293ea55dbc0aa3dc9e'
  is: 22
  says: the admin account has sent 22 transactions
  for:
  - notes
- id: admintx
  tx: '0x5c968e9d5488e615cffdf28f4942992022060255075b870c3af44f499e1fe2e6'
  to: '0x179f0c91cd82a95c4b8eacb922b53835e02d9eee'
  ok: true
  says: a successful call to this contract in the 90 days to the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-179f0c91, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract whose signed function (0x7b97ab5f) recovers an EIP-712 signature with all
    gas, requires the key in slot 9, and marks the message hash used; the admin-role holder (an account without
    code, 22 transactions) replaces the key with 0x690021b6. Migration notice, PQ-17, INFORMATIONAL (from LOW).
    Candidate: bytecode evidence; who holds the signer and what relies on the used-message record are open. Refuter
    agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp and setter in the bytecode show the slot 9 key compared after an all-gas recovery and replaceable by the admin role; the admin is an account without code"
  claims: "6b900e22ba015e3b55ac1dc894de14d8bebd76ca69a0487d8af0530dbb2531d7"
related: []
---

## What happens

This unverified contract accepts a signed message only from one key it keeps in storage, and then records that message as used. If that key's account takes real code, each new message is refused; an EIP-7702 delegation keeps working. An account with the admin role can store a new key.

## Evidence

- The [bytecode](https://etherscan.io/address/0x179f0c91cd82a95c4b8eacb922b53835e02d9eee#code) compares the recovered address with the stored key and reverts on a mismatch, else marks the message used.
- The [bytecode](https://etherscan.io/address/0x179f0c91cd82a95c4b8eacb922b53835e02d9eee#code) lets only the admin role replace the stored key, which is an account with no code.

## Reviewer notes

### Mechanism

Read from the disassembly (no verified source). Function 0x7b97ab5f(uint256,uint256,uint256,deadline,v,r,s), callable by anyone, requires the deadline not passed, hashes the three values and the deadline with a type hash, builds an EIP-712 digest (0x1901 prefix), and recovers it through the precompile at address 1 with all gas (PUSH1 1, GAS, STATICCALL). The recovered address is compared with the low 160 bits of storage slot 9 (code 0x0e5f); a mismatch reverts. It then reverts if mapping slot 0x0b already holds the digest, sets it and stops: no event, no transfer. Slot 9 holds signer 0x4505841be79347d9131329535b2b64bab7329cfe (no code, nonce 0) and a state byte (1). Function 0x690021b6(address) (code 0x0ed7) writes the low 160 bits of slot 9 after the check at 0x1753, which reverts unless the caller is a member of role 0x00 (members mapping keccak(0x00, 2)). hasRole(0x00, 0xf6753e3135d769ba6f797c293ea55dbc0aa3dc9e) is true; that account has no code and nonce 22 and sent the three latest calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: selector 0x1626ba7e is absent and the recovered address is compared directly with slot 9.
- Ruled out: a fixed gas amount: the recovery forwards all gas (60015afa), so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: a direct path that records a message without a signature: mapping slot 0x0b is written only in the signed function (the only two PUSH1 0x0b in the code).
- Ruled out: a path closed by the exchange state: the signed function does not read the state byte of slot 9.
- Ruled out: the setter being unusable: the admin role holder 0xf675…dc9e is an account with no code that sent transactions in the 90 days to the block.

### Questions

- What relies on the signed function (selector 0x7b97ab5f)? It only records the message hash as used, emits no event, and no other function reads that record; whether it was ever called needs the address's transaction list.
- Who holds the signer key 0x4505841be79347d9131329535b2b64bab7329cfe, which has never sent a transaction?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
