---
id: contract-740f76ce-rotate-signer-before-migrating
format: 2
title: Signer keys must be rotated before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the owner can replace signer keys
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  code: bytecode
  code_url: https://etherscan.io/address/0x740f76ce57b3984391400d6c798814fb1b26c64e#code
  copies: 2
  family: 1de9b64a5551bd9817a623e49b901804
  upgradeable: 'no'
  admin: '0x1c7b63a487fe654db7c0f8406ec7440e6494017f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace a signer key with addSigners and removeSigners before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the secp256k1 half-order bound that ECDSA recovery checks
  for:
  - evidence-1
  - justification
  - what
- id: pre
  bytecode: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  has: 82805260015afa
  says: the code calls the precompile at address 1 (ecrecover) with all the gas left
  for:
  - evidence-1
  - justification
  - what
- id: calls
  bytecode: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  has: 44bb966bfd9b7ce752c6fae6b5096ca5d4e0bcb447ee1b2d137a2e6e8af4b05d
  says: the code holds the hash of the typed-data type Call(address target,uint256 value,bytes callData)
  for:
  - what
- id: signers
  call: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  data: '0x30f3d236'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dbea7a7950539f59acf8ffe1980a4e3f65334b14000000000000000000000000d5d317584e830309af5f7b7ec5a43bd0e88a0c6a'
  says: the stored signer list holds two addresses
  for:
  - what
- id: signer1
  code: '0xdbea7a7950539f59acf8ffe1980a4e3f65334b14'
  is: empty
  says: the first signer is an account with no code
  for:
  - what
- id: signer2
  code: '0xd5d317584e830309af5f7b7ec5a43bd0e88a0c6a'
  is: empty
  says: the second signer is an account with no code
  for:
  - what
- id: strange
  call: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  data: '0x0db39b9300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x815e1d64'
  says: a well-formed ECDSA signature by a stranger, with a live deadline and a fresh nonce, is refused with the
    signer error
  for:
  - evidence-1
  - what
- id: owner
  call: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  fn: owner()(address)
  is: '0x1c7b63a487fe654db7c0f8406ec7440e6494017f'
  says: the owner is 0x1c7b...017f
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x1c7b63a487fe654db7c0f8406ec7440e6494017f'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x1c7b63a487fe654db7c0f8406ec7440e6494017f'
  min: 1
  says: the owner has sent transactions, so its key is live
  for:
  - what
- id: addsel
  selector: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  fn: addSigners(address[])
  says: the code has addSigners
  for:
  - what
- id: rmsel
  selector: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  fn: removeSigners(address[])
  says: the code has removeSigners
  for:
  - what
- id: addok
  call: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  data: '0xe8906a2d0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000f1'
  from: '0x1c7b63a487fe654db7c0f8406ec7440e6494017f'
  is: 0x
  says: addSigners called by the owner succeeds
  for:
  - action
  - justification
  - what
- id: rmok
  call: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  data: '0x8d361e4300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dbea7a7950539f59acf8ffe1980a4e3f65334b14'
  from: '0x1c7b63a487fe654db7c0f8406ec7440e6494017f'
  is: 0x
  says: removeSigners called by the owner succeeds
  for:
  - action
  - justification
  - what
- id: addstranger
  call: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  data: '0xe8906a2d0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000f1'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: addSigners called by an outside account reverts with the owner error
  for:
  - action
  - evidence-2
  - what
- id: rmstranger
  call: '0x740f76ce57b3984391400d6c798814fb1b26c64e'
  data: '0x8d361e4300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dbea7a7950539f59acf8ffe1980a4e3f65334b14'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: removeSigners called by an outside account reverts with the owner error
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-740f76ce, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signer keys must be rotated before their accounts move to real code. Its two stored signer keys sign
    requests that carry a list of calls, using ECDSA. A signer whose account moves to real code can no longer sign
    by ECDSA; an EIP-7702 delegation keeps working. The owner, an ordinary account, can replace signers. Replace
    a signer key with addSigners and removeSigners before that signer''s account moves to real code. INFORMATIONAL
    PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Its two stored signer keys sign requests that carry a list of calls, using ECDSA. A signer whose account moves to real code can no longer sign by ECDSA; an EIP-7702 delegation keeps working. The owner, an ordinary account, can replace signers.

## Evidence

- [The contract's code](https://etherscan.io/address/0x740f76ce57b3984391400d6c798814fb1b26c64e#code) recovers signatures with ECDSA and refuses one that recovers outside the stored signer set.
- [The owner](https://etherscan.io/address/0x1c7b63a487fe654db7c0f8406ec7440e6494017f) is an ordinary account; an outside account's addSigners or removeSigners call reverts.

## Reviewer notes

### Mechanism

Read from the bytecode (unverified; a decompiler and the disassembly). Entry point 0x0db39b93 checks the deadline and a used-nonce bitmap, hashes an EIP-712 request that holds a list of Call(target, value, callData), recovers a signature with OpenZeppelin-style ECDSA (the precompile at address 1 with all the gas) and reverts with 0x815e1d64 unless the recovered address is in the signer map (slot 7, list in slot 6). It then recovers a second signature, which must come from the caller. Entry point 0x0664255d names a signer address, requires it in the signer map and checks a signature of a stated type: type 1 is ECDSA, other types go to the immutable contract 0xe630...63ab. addSigners and removeSigners (owner-only, slot 0) change the map.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent from the code, so a signer with real code is never asked.
- Ruled out: Fixed gas: the precompile call passes all the gas left (GAS opcode), so it is not a fixed-gas case.
- Ruled out: Paused or dormant: paused() is false at the block; the contract holds no ETH.
- Ruled out: A second recovery that must equal the caller (0x0db39b93) and the typed-signature types above 1 that go to 0xe630...63ab were not read to the end; they may belong to other findings.
- Ruled out: One more address runs the same code; not read here.

### Questions

- The code is unverified: confirm this flow against verified source or the team's source.
- Does the verifier at 0xe630...63ab, called for signature types above 1, accept a signer whose account has real code?
- Who holds the two signer keys, and which accounts rely on this contract? Event logs would show who calls it; not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
