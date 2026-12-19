---
id: contract-4f624a90-rotate-signer-before-migrating
format: 2
title: Notary signatures are refused once the notary's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the notary's account takes real code; the owner must then replace that key, or its attestations
  are refused.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb'
  code: bytecode
  code_url: https://etherscan.io/address/0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb#code
  proxy_of: '0xa50f05bb8ae6ac6958885e7d57aeb28a48fe325d'
  copies: 2
  family: aabcde3fa5e82b3630c42f76b24d2125
  upgradeable: 'yes'
  admin: '0x7e00d33b5c571ca2b2879309c4846ddd80f4128e'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the notary key with setNotary before that account takes real code; an EIP-7702 delegation keeps
  working.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a50f05bb8ae6ac6958885e7d57aeb28a48fe325d'
  says: the proxy's implementation slot names 0xa50f05bb..., the code that runs
  for:
  - notes
- id: proxy-code
  code: '0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb'
  is: contract
  bytes: 76
  says: the address is a 76-byte ERC-1967 proxy, not the implementation itself
  for:
  - notes
- id: verify-fn
  selector: '0xa50f05bb8ae6ac6958885e7d57aeb28a48fe325d'
  fn: verify(bytes,bytes)()
  says: the implementation dispatches verify(bytes,bytes), the function that checks a signed attestation
  for:
  - evidence-1
  - what
- id: eip191
  bytecode: '0xa50f05bb8ae6ac6958885e7d57aeb28a48fe325d'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signature is over the EIP-191 signed-message hash of the attestation
  for:
  - what
- id: allgas
  bytecode: '0xa50f05bb8ae6ac6958885e7d57aeb28a48fe325d'
  has: 82805260015afa
  says: the ecrecover precompile is called with all gas, so no fixed limit breaks under the change
  for:
  - what
- id: notary-base
  bytecode: '0xa50f05bb8ae6ac6958885e7d57aeb28a48fe325d'
  has: 7e0f45e5fb68069046082b9a29aa418cbadf43bb1025c0e2debddab14853f801
  says: the notary set is the mapping at that storage base, read after the recovery
  for:
  - notes
- id: notary-gate
  call: '0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb'
  fn: verify(bytes,bytes)()
  args:
  - 0x
  - '0xa663519ecbaa976cb9bf15ae05b74e2125070ef9cc86fef35eb90a61627a8c7725d17f17cb01679ae20d55b1253cba074a245ccbfc6ffe446f2329c054d62fd21c'
  override:
    '0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb':
      stateDiff:
        '0x7e0f45e5fb68069046082b9a29aa418cbadf43bb1025c0e2debddab14853f800': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xb29d807f00000000000000000000000095d979574540dda52964223b104f4466a8901779'
  says: 'with the fee set to zero, the signer 0x95d9... is refused with its own address: not a notary'
  for:
  - evidence-1
  - what
- id: notary-pass
  call: '0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb'
  fn: verify(bytes,bytes)()
  args:
  - 0x
  - '0xa663519ecbaa976cb9bf15ae05b74e2125070ef9cc86fef35eb90a61627a8c7725d17f17cb01679ae20d55b1253cba074a245ccbfc6ffe446f2329c054d62fd21c'
  override:
    '0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb':
      stateDiff:
        '0x7e0f45e5fb68069046082b9a29aa418cbadf43bb1025c0e2debddab14853f800': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0258ccac17ffe60c69e928446c0a4a5f42f1be1e8c1f3b60790b7d178aca9994': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xcdda5c84'
  says: 'with the same call and that signer''s own notary slot set, the notary error is gone: the lookup is that
    mapping'
  for:
  - evidence-1
  - what
- id: notary-set
  storage: '0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb'
  slot: '0xde21d3a506c138330996f26f805d18da7e65273bf5602d1ebea12879447ed158'
  is: 1
  says: 0xcb5bf326... is a notary in this contract at the block
  for:
  - evidence-2
  - justification
- id: notary-nocode
  code: '0xcb5bf326745666041f57af74c27a43da822081c1'
  is: empty
  says: the notary's account holds no code at the block, so its signatures recover today
  for:
  - justification
  - what
- id: notary-log
  logs: '0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb'
  topic: '0x8527c5e32c2059c979b70453c904bebfd464c755eb3a24c6e1a9d9fc3fdd4d78'
  from: 26287665
  to: 26287665
  count: 1
  has: '0xcb5bf326745666041f57af74c27a43da822081c1'
  says: the deployment transaction made 0xcb5bf326... a notary
  for:
  - evidence-2
- id: deploy
  tx: '0x2ef503158a46e04831c468def997f59b7ffa4249700903d5be296509104e506a'
  to: '0x4ab4177683b8c3f40c487f9e765f77f0c5f5a023'
  ok: true
  says: the proxy was created and initialized by this successful call to the deployer's factory
  for:
  - evidence-2
- id: owner
  call: '0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb'
  fn: owner()(address)
  is: '0x7e00d33b5c571ca2b2879309c4846ddd80f4128e'
  says: the owner that writes the notary set
  for:
  - action
  - what
- id: owner-nocode
  code: '0x7e00d33b5c571ca2b2879309c4846ddd80f4128e'
  is: empty
  says: the owner is a live account with no code, so its key can call the setter
  for:
  - action
  - what
- id: set-owner
  call: '0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb'
  fn: setNotary(address,bool)()
  args:
  - '0x95d979574540dda52964223b104f4466a8901779'
  - true
  from: '0x7e00d33b5c571ca2b2879309c4846ddd80f4128e'
  is: ''
  says: the owner can set a notary in this call, so a key can be replaced without an upgrade
  for:
  - action
  - justification
  - what
- id: set-stranger
  call: '0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb'
  fn: setNotary(address,bool)()
  args:
  - '0x95d979574540dda52964223b104f4466a8901779'
  - true
  from: '0x95d979574540dda52964223b104f4466a8901779'
  reverts_with: '0x118cdaa7'
  says: anyone else reverts with the owner check, so only the owner replaces a notary
  for:
  - what
- id: fee
  call: '0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb'
  fn: fee()(uint256)
  is: 180000000000000
  says: the fee a caller must send with an attestation
  for:
  - notes
- id: fee-gate
  call: '0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb'
  fn: verify(bytes,bytes)()
  args:
  - 0x
  - '0xa663519ecbaa976cb9bf15ae05b74e2125070ef9cc86fef35eb90a61627a8c7725d17f17cb01679ae20d55b1253cba074a245ccbfc6ffe446f2329c054d62fd21c'
  reverts_with: '0x23b18f5f'
  says: an attestation call without the fee reverts with WrongFee
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb'
  is: 720000000000000
  says: the contract holds 0.00072 ETH, four times its fee
  for:
  - notes
- id: no1271
  bytecode: '0xa50f05bb8ae6ac6958885e7d57aeb28a48fe325d'
  has: 1626ba7e
  absent: true
  says: 'no ERC-1271 path: a signer with real code is never asked through its own contract'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4f624a90, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The proxy runs code whose verify() recovers the signer with ECDSA and accepts it only if the owner
    has made that address a notary; setNotary is owner-gated and writes the same mapping, and the notary at the
    block has no code. INFORMATIONAL, PQ-17: nothing fails unless that account takes real code, and the owner can
    replace it first. Candidate: the code is unverified and the card rests on bytecode and two state-override calls.
    The study''s replay and 90-day count belong to a sibling proxy with different code and are not cited; whether
    this deployment still takes attestations is an open question for a reader with logs. Refuter agreed, re-running
    the notary slot and the setter.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() accepts a signature only from an address the owner has made a notary, and setNotary is owner-gated and writes the same mapping. PQ-17 and INFORMATIONAL fit; the card is a candidate from unverified code and names the open question about current use."
  claims: "af9b37813e32f05d3d53c4eec2a2e72341fa7c74707eda3d152e22981a63da01"
related: []
---

## What happens

The contract recovers the signer of an attestation with ECDSA and accepts it only if that address is a notary the owner set. Under EIP-8151 a notary whose account takes real code stops recovering, so its attestations are refused until the owner replaces the key; an EIP-7702 delegation still works.

## Evidence

- [The code](https://etherscan.io/address/0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb#code) recovers the signer with ECDSA and reverts with 0xb29d807f and the signer's address when it is not a notary.
- [The deployment transaction](https://etherscan.io/tx/0x2ef503158a46e04831c468def997f59b7ffa4249700903d5be296509104e506a) made 0xcb5bf326745666041f57af74c27a43da822081c1 a notary, and it is still a notary at the block.

## Reviewer notes

### Mechanism

verify(bytes,bytes), selector 0xf7e83aee, is payable and reads the fee at slot 0x7e0f45e5...f800, reverting WrongFee unless msg.value equals it. It hashes the message with the EIP-191 prefix and recovers the signer with the ecrecover precompile, forwarding all gas; a bad signature reverts InvalidSignature. It then reads the notary mapping at 0x7e0f45e5...f801 and reverts NotNotary with the recovered address when the signer is unset. setNotary(address,bool) writes that mapping and is onlyOwner; the owner at the block is an EOA with nonce 65, and renounceOwnership is disabled, so the owner can always replace a notary. There is no ERC-1271 path: a signer whose account holds real code is never asked through its own contract. The proxy was initialized in its deployment transaction with this owner, this notary and a 0.00018 ETH fee.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Not a fixed gas amount: the ecrecover call forwards all gas, so the change adds cost but no constant limit fails.
- Ruled out: No ERC-1271 path: selector 0x1626ba7e is absent, so a signer with real code is never asked through its own contract.
- Ruled out: Not replaceable only by an upgrade: setNotary writes the notary set and the owner can call it; a stranger reverts with 0x118cdaa7.
- Ruled out: The notary set is not empty: 0xcb5bf326745666041f57af74c27a43da822081c1 is a notary at the block, its account has no code and nonce 0.
- Ruled out: The study's replay is not cited: the transaction it replays calls 0xa2c959b2940bdb8f97af52401c1603000a3aa46b, a different proxy whose implementation 0x17ac76573f50a33b2c8207c07f10e198b53fc53e has rotate(bytes,bytes) and none of this code; the two share only the 76-byte proxy code, so the scan's recovery and the 90-day count are the family's, not this address's.
- Ruled out: The header's 90-day count is that family read: at its last block, 26,350,073, the only call to either proxy went to 0xa2c959b2..., and this address was not called in that block.
- Ruled out: Not an unused implementation: this is an initialized proxy with an owner, a fee, a fee recipient and a notary set, and it holds 0.00072 ETH at the block.

### Questions

- Whether this deployment still takes attestations: its own calls are not visible in the state, and the study's 90-day count is the family's (its last entry is a call to the sibling proxy 0xa2c959b2...). A reader with logs can say which transactions called 0x4f624a90... in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
