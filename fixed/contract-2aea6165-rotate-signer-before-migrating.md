---
id: contract-2aea6165-rotate-signer-before-migrating
format: 2
title: Safe signature verifier refuses a stored key once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until a stored key's account takes real code; the Safe can replace that key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2aea6165552d06e8eef6fee370726f67bd1a03d4'
  code: bytecode
  code_url: https://etherscan.io/address/0x2aea6165552d06e8eef6fee370726f67bd1a03d4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 162
impact: liveness
action: Replace the signer key with setSigner from the Safe before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x2aea6165552d06e8eef6fee370726f67bd1a03d4'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x2aea6165552d06e8eef6fee370726f67bd1a03d4'
  has: 630b135d3f60e11b
  says: the code builds the ERC-1271 magic value 0x1626ba7e as its success answer
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0x2aea6165552d06e8eef6fee370726f67bd1a03d4'
  has: 335f525f60205260405f20
  says: setSigner keys the signer mapping by the caller, so each Safe sets its own keys
  for:
  - action
  - justification
  - what
- id: set-call
  call: '0x2aea6165552d06e8eef6fee370726f67bd1a03d4'
  from: '0x16ed41e31d7f5028b6b3769471279b9c452ef92b'
  data: '0x31cb610500000000000000000000000042949e0e30da08d56c0feef56fcc8bd0e78044e50000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the Safe can remove the key with setSigner at the block
  for:
  - action
  - justification
- id: valid
  call: '0x2aea6165552d06e8eef6fee370726f67bd1a03d4'
  data: '0x53f00b1400000000000000000000000016ed41e31d7f5028b6b3769471279b9c452ef92b000000000000000000000000da7afeed021eafc1c1af9c362de477dad0396b8169d777e0c8601964f95e41860694022d9a8e8bd38d4cabe09055ab3149020f87e572931d0abd468af7bc63bc161e0604a1bb7ba561d9fa04e0bb4694daa624c17a953dcb4e69cddbf79827452d6add3864ef3fea7a92dad82b5292960bffcaa600000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414ca877fb0b35cb90f31c72d3e12d8de6e4cfe99b26803ff27b2666dbe7312a354898c247f453aec13191dad263b77031a9840017e01b59472cac755f53e10ac81b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the signature from the 0x6c0e transaction, over its typed-data hash, verifies for Safe 0x16ed at the block
  for:
  - evidence-1
  - evidence-3
  - what
- id: other-safe
  call: '0x2aea6165552d06e8eef6fee370726f67bd1a03d4'
  data: '0x53f00b14000000000000000000000000b09999a44e3240193193be9dd99cc73c8cc945a6000000000000000000000000da7afeed021eafc1c1af9c362de477dad0396b8169d777e0c8601964f95e41860694022d9a8e8bd38d4cabe09055ab3149020f87e572931d0abd468af7bc63bc161e0604a1bb7ba561d9fa04e0bb4694daa624c17a953dcb4e69cddbf79827452d6add3864ef3fea7a92dad82b5292960bffcaa600000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414ca877fb0b35cb90f31c72d3e12d8de6e4cfe99b26803ff27b2666dbe7312a354898c247f453aec13191dad263b77031a9840017e01b59472cac755f53e10ac81b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same signature is refused for an account that did not store the key
  for:
  - evidence-1
  - what
- id: is-signer
  call: '0x2aea6165552d06e8eef6fee370726f67bd1a03d4'
  fn: isSigner(address,address)(bool)
  args:
  - '0x16ed41e31d7f5028b6b3769471279b9c452ef92b'
  - '0x42949e0e30da08d56c0feef56fcc8bd0e78044e5'
  is: true
  says: the Safe trusts key 0x4294 at the block
  for:
  - evidence-2
- id: key-code
  code: '0x42949e0e30da08d56c0feef56fcc8bd0e78044e5'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: handler
  storage: '0x16ed41e31d7f5028b6b3769471279b9c452ef92b'
  slot: '0x6c9a6c4a39284e37ed1cf53d337577d14212a4870fb976a4366c693b939918d5'
  is: '0x00000000000000000000000085a8ca358d388530ad0fb95d0cb89dd44fc242c3'
  says: the Safe's fallback handler is 0x85a8…42c3
  for:
  - evidence-2
- id: domain
  call: '0x85a8ca358d388530ad0fb95d0cb89dd44fc242c3'
  fn: domainVerifiers(address,bytes32)(address)
  args:
  - '0x16ed41e31d7f5028b6b3769471279b9c452ef92b'
  - '0xe572931d0abd468af7bc63bc161e0604a1bb7ba561d9fa04e0bb4694daa624c1'
  is: '0x2aea6165552d06e8eef6fee370726f67bd1a03d4'
  says: the handler sends the Safe's signatures for this domain to this contract
  for:
  - evidence-2
  - what
- id: safe-version
  call: '0x16ed41e31d7f5028b6b3769471279b9c452ef92b'
  fn: VERSION()(string)
  is: 1.5.0
  says: the account is a Safe 1.5.0
  for:
  - notes
- id: safe-owners
  call: '0x16ed41e31d7f5028b6b3769471279b9c452ef92b'
  fn: getOwners()(address[])
  is:
  - '0x0D2AA0b6480FCdDc222321cFF408Cb30131CC051'
  - '0xC869C0B64385089041B97550Bf07D014efF1091e'
  says: the Safe has two owners
  for:
  - action
- id: safe-threshold
  call: '0x16ed41e31d7f5028b6b3769471279b9c452ef92b'
  fn: getThreshold()(uint256)
  is: 1
  says: one owner can execute a Safe transaction
  for:
  - action
- id: set-tx
  tx: '0x4aa0a63c561e8ab58c1217c02749eb980c486b9dde1042fcbef53b02a4faefbc'
  to: '0x16ed41e31d7f5028b6b3769471279b9c452ef92b'
  ok: true
  says: the Safe transaction that stored the key succeeded
  for:
  - evidence-2
- id: set-log
  logs: '0x2aea6165552d06e8eef6fee370726f67bd1a03d4'
  topic: '0x2e85d5886300e2b920955899335d72f68171f6f2f59e6264c05d82a56a2f762c'
  from: 26226722
  to: 26226722
  count: 1
  has: 42949e0e30da08d56c0feef56fcc8bd0e78044e5
  says: at block 26,226,722 the Safe stored key 0x4294 here
  for:
  - evidence-2
- id: use-tx
  tx: '0x6c0ed7d88fb0a30777ecc59acb05c2774adc33c643008fc794adf59ab5a0b93e'
  to: '0xda7afeed021eafc1c1af9c362de477dad0396b81'
  ok: true
  says: the transaction carrying the key's signature succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2aea6165, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed; Safe can replace its key with setSigner; candidate on bytecode, question on other
    Safes; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode calls ecrecover and returns 0x1626ba7e only for a key the Safe stored (valid vs other-safe calls); setSigner is keyed by caller and the Safe can call it"
  claims: "23ddb7cad80d7cd9040ac515e3f586f5a1f0190c79c36a723618430e137445b9"
related: []
---

## What happens

This contract checks typed-data signatures for Safes that route a signing domain to it, and accepts one only from a key the calling Safe stored with setSigner. A key whose account moves to real code is refused until the Safe replaces it; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x2aea6165552d06e8eef6fee370726f67bd1a03d4#code) recovers the signer with ECDSA and answers the ERC-1271 magic value only for a key the Safe stored.
- [Safe 0x16ed…f92b](https://etherscan.io/address/0x16ed41e31d7f5028b6b3769471279b9c452ef92b) routes its domain here and stored key 0x4294…44e5 in [this transaction](https://etherscan.io/tx/0x4aa0a63c561e8ab58c1217c02749eb980c486b9dde1042fcbef53b02a4faefbc).
- A signature by that key from [this transaction](https://etherscan.io/tx/0x6c0ed7d88fb0a30777ecc59acb05c2774adc33c643008fc794adf59ab5a0b93e) still verifies here for that Safe.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. isValidSafeSignature(safe, sender, hash, domainSeparator, typeHash, encodeData, payload) returns 0xffffffff unless domainSeparator and typeHash equal the two constants DOMAIN_SEPARATOR() and 0x1baf24d2() return. It then splits the 65-byte payload, calls the ecrecover precompile with all gas (PUSH1 1, GAS, STATICCALL) over hash, and returns 0x1626ba7e only when the recovered address is non-zero and isSigner(safe, recovered) is set. setSigner(address,bool) writes isSigner(msg.sender, signer), so each caller (a Safe) manages its own keys, and emits an event with the caller and the signer. There is no other path: no code-size branch and no ERC-1271 call to the signer. Safe 0x16ed…f92b (v1.5.0, two owners, threshold 1) uses the ExtensibleFallbackHandler 0x85a8…42c3, whose domainVerifiers entry for this domain is this contract; it stored key 0x4294…44e5 at block 26,226,722.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the bytecode's only external call is one STATICCALL to the precompile; a zero recovery returns 0xffffffff.
- Ruled out: a fixed gas amount: the recovery passes GAS, all remaining gas; the eip8151 replay of the 0x6c0e… transaction succeeds.
- Ruled out: a stale key: isSigner(Safe 0x16ed…f92b, 0x4294…44e5) is true at block 26,438,999 and the key's account has no code.
- Ruled out: the replay with code at the signer reverts, but the batch carries other signatures and I did not read every step, so it is not cited.

### Questions

- Which other Safes stored keys here? Only the SignerSet logs of this contract from block 26,225,949 (its deployment) show them; I read the first 10,000 blocks only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: setSigner keys the signer mapping by the caller, so each Safe only replaces its own key; no authorization bypass. Holds.
