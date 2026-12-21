---
id: contract-7db87b18-rotate-signer-before-migrating
format: 2
title: RumClub's claim verifier key must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the verifier key moves to real code; the owner can then replace it with setVerifier.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7db87b180c38c662ed75c4729a3c69d260489a7b'
  code: bytecode
  code_url: https://etherscan.io/address/0x7db87b180c38c662ed75c4729a3c69d260489a7b#code
  proxy_of: '0x019f17402444bb853ea86cff6e8435948a3c521c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x368e1b2065ff99b4ca481a958a668d5681dbccb2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setVerifier with a new key before the current verifier's account takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x019f17402444bb853ea86cff6e8435948a3c521c'
  has: 6398cb72e6146103dd57
  says: selector 0x98cb72e6 dispatches to the signed claim
  for:
  - what
- id: rec
  bytecode: '0x019f17402444bb853ea86cff6e8435948a3c521c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - what
- id: cmp
  bytecode: '0x019f17402444bb853ea86cff6e8435948a3c521c'
  has: 5b610191546001600160a01b03908116911614610bb557
  says: the recovered signer must equal the address stored in slot 0x191
  for:
  - evidence-1
  - justification
  - what
- id: sig
  bytecode: '0x019f17402444bb853ea86cff6e8435948a3c521c'
  has: 7f424150433a20696e76616c6964207369676e6174757265000000000000000000
  says: 'a mismatch reverts with ''BAPC: invalid signature'''
  for:
  - evidence-1
  - what
- id: mint
  bytecode: '0x019f17402444bb853ea86cff6e8435948a3c521c'
  has: 5b610bd1826005886040518060200160405280600081525061145556
  says: after the check the code mints token id 5
  for:
  - what
- id: setv
  bytecode: '0x019f17402444bb853ea86cff6e8435948a3c521c'
  has: 5b610988610ddc565b61019180546001600160a01b0319166001600160a01b039290921691909117905556
  says: setVerifier runs the owner check and then writes the new verifier into slot 0x191
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setvsel
  selector: '0x019f17402444bb853ea86cff6e8435948a3c521c'
  fn: setVerifier(address)
  says: the code has setVerifier
  for:
  - notes
- id: onlyowner
  bytecode: '0x019f17402444bb853ea86cff6e8435948a3c521c'
  has: 5b6033546001600160a01b0316331461073e57
  says: the owner check compares the caller with the owner in slot 0x33
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7db87b180c38c662ed75c4729a3c69d260489a7b'
  fn: owner()(address)
  is: '0xE23159ea1f120449F07c4Ab27e5eF1a820D1Eb44'
  says: the owner is set at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xe23159ea1f120449f07c4ab27e5ef1a820d1eb44'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: vslot
  storage: '0x7db87b180c38c662ed75c4729a3c69d260489a7b'
  slot: '0x191'
  is: '0x0000000000000000000000003ad97de69b7242f9e378f874625190680c280570'
  says: the stored verifier is 0x3ad97de6
  for:
  - evidence-1
  - what
- id: vcode
  code: '0x3ad97de69b7242f9e378f874625190680c280570'
  is: empty
  says: the verifier has no code at the block
  for:
  - evidence-1
- id: vnonce
  nonce: '0x3ad97de69b7242f9e378f874625190680c280570'
  is: 0
  says: the verifier has never sent a transaction
  for:
  - evidence-1
- id: paused
  call: '0x7db87b180c38c662ed75c4729a3c69d260489a7b'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: no1271
  selector: '0x019f17402444bb853ea86cff6e8435948a3c521c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7db87b18, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RumClub proxy (unverified implementation, judged from bytecode): the claim of token 5 needs a
    signature that ecrecover matches to the verifier key in slot 0x191, with no ERC-1271 path; the live owner can
    replace it with setVerifier. LOW to INFORMATIONAL: a migration notice, kept a candidate because the code is
    unverified. The refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks at exact offsets back the recovery and the comparison with the verifier slot, the verifier has no code and nonce 0, the contract is not paused, and the live owner alone can call setVerifier. A candidate INFORMATIONAL notice fits unverified code."
  claims: "e9a1366f371bd1db15c3630a7465613858ca07bc7b449af1e4848f8593a78b05"
related: []
---

## What happens

RumClub mints token 5 to a caller when the stored verifier key signed the request. If that key's account takes real code, the check fails and these claims stop; an EIP-7702 delegation keeps working. The contract is not paused, and the owner can replace the key.

## Evidence

- [The code](https://etherscan.io/address/0x019f17402444bb853ea86cff6e8435948a3c521c#code) compares the recovered signer with the stored verifier, a key with no code that has never sent a transaction.
- [setVerifier](https://etherscan.io/address/0x7db87b180c38c662ed75c4729a3c69d260489a7b#code) replaces the verifier and only the owner, an account with no code, can call it.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0x019f1740. Selector 0x98cb72e6 dispatches to 0x0a44: it requires a non-zero amount and a per-caller counter (mapping at slot 0x1c7) to match, a deadline above block.timestamp ('BAPC: outdated transaction'), hashes the packed request with the caller, recovers the signer through the ecrecover precompile with all gas (0x25c7-0x25dd), and at 0x0b57 requires it to equal the address in slot 0x191, else 'BAPC: invalid signature'. It then mints token id 5 to the caller (0x0bb5) and adds the amount to the counter. setVerifier (0x5437988d, body at 0x0980) runs the owner check at 0x0ddc (slot 0x33 == caller) and writes slot 0x191. At the block slot 0x191 holds 0x3ad97de6..., an account with no code and nonce 0; owner() is 0xe23159ea..., an account with no code and nonce 1202, which also owns the proxy admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: the comparison at 0x0b57 is a direct equality, and the ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: unused implementation: this is the proxy itself, initialized, with an owner, a verifier and tokens minted (totalSupply of ids 1, 2, 4, 5 is non-zero); the implementation 0x019f1740 was removed separately as never initialized.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so no rated gas finding.
- Ruled out: other paths: mintReserved (0xd8e41744) goes through the owner check at 0x0ddc; the ids it mints were not read, so the card does not claim the signed claim is the only way to get token 5. Selector 0x302be5e3 burns token 5 ('BAPC: not enough IRL Rum') and is not a mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
