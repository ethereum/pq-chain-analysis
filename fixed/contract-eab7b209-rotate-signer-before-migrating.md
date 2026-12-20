---
id: contract-eab7b209-rotate-signer-before-migrating
format: 2
title: Stored signing key stops verifying once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Its owner can replace the stored key, so the holder only has to arrange that before the account takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  code: bytecode
  code_url: https://etherscan.io/address/0xeab7b209fb33eb37070e176e8e7e596ac1e9656e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7f5ee5515f494488a314a88948ebdf5e9d3c04f2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Have the contract's owner replace the stored signing key before the account holding that key takes real
  code.
evidence_level: bytecode
checks:
- id: key
  call: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  data: '0xa83bdc05'
  is: '0x00000000000000000000000022d654921284e62981a206162f0c33475ab9f108'
  says: the contract keeps one signing key in storage; at the block it is 0x22d654921284e62981a206162f0c33475ab9f108
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  data: '0x8da5cb5b'
  is: '0x0000000000000000000000007f5ee5515f494488a314a88948ebdf5e9d3c04f2'
  says: the contract's owner getter returns a single address at the block
  for:
  - action
  - justification
- id: rotate-ok
  call: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  data: '0xb7737ac1000000000000000000000000000000000000000000000000000000000000dEaD'
  from: '0x7f5ee5515f494488a314a88948ebdf5e9d3c04f2'
  is: 0x
  says: a read-only call from the owner of a key replacement succeeds, so the owner can replace the stored key
  for:
  - action
  - justification
  - what
- id: rotate-denied
  call: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  data: '0xb7737ac1000000000000000000000000000000000000000000000000000000000000dEaD'
  from: '0x0000000000000000000000000000000000000042'
  reverts_with: '0x118cdaa7'
  says: 'the same call from any other address reverts with OwnableUnauthorizedAccount: nobody but the owner can
    replace the key'
  for:
  - what
- id: gate
  call: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  data: '0x52b7512c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000042'
  reverts_with: '0x9a581e9c'
  says: a caller that is not the fixed registry address is rejected with its own error before any signature work
  for:
  - what
- id: gate-registry
  call: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  data: '0x52b7512c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  reverts_with: '0x2ce87eeb'
  says: the registry's address passes that gate and fails later on the all-zero action, a different error
  for:
  - notes
- id: ecrecover
  bytecode: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  has: '0x60015afa'
  says: 'the recovery calls the precompile at address 1 with all remaining gas (PUSH1 1, GAS, STATICCALL): no fixed
    gas amount gates it'
  for:
  - evidence-1
  - what
- id: eip712
  bytecode: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  has: '0x8b73c3c69bb8fe3d512ecc4cf759cc79239f7b179b0ffacaa9a75d522b39400f'
  says: 'the signature is an EIP-712 typed signature: the domain''s type hash (name, version, chain id, verifying
    contract) is fixed in the code'
  for:
  - what
- id: struct-hash
  bytecode: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  has: '0x14882ccf8c36c444d94ce0c0a4345aab901d953e3a5873b86a471b746095d489'
  says: the signed action's own type hash is fixed in the code
  for:
  - notes
- id: registry-const
  bytecode: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  has: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the registry's address is a constant of the runtime code
  for:
  - notes
- id: no-1271
  bytecode: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  has: '0x1626ba7e'
  absent: true
  says: 'the final ERC-1271 selector appears nowhere in the code: a key whose account has code is never asked through
    a contract'
  for:
  - what
- id: compare
  bytecode: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  has: '0x6001600160a01b03918216911614'
  says: one equality over 160-bit-masked values exists in the code; the disassembly places it after the recovery
    in the registry-gated function
  for:
  - what
- id: key-account
  code: '0x22d654921284e62981a206162f0c33475ab9f108'
  is: empty
  says: the stored key's account holds no code today
  for:
  - notes
- id: key-nonce
  nonce: '0x22d654921284e62981a206162f0c33475ab9f108'
  is: 0
  says: the stored key's account has never sent a transaction (presumed live)
  for:
  - notes
- id: owner-nonce
  nonce: '0x7f5ee5515f494488a314a88948ebdf5e9d3c04f2'
  min: 1
  says: the owner is a live account
  for:
  - action
- id: action-ran
  logs: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  topic: '0x04fcec606a8cc50d3383655f92f6a43998a3c70a1b734f867f54be01db46232c'
  from: 26103902
  to: 26103902
  min: 1
  says: the contract emitted its action event in the block of the last bundle
  for:
  - evidence-2
- id: bundle
  tx: '0x8f81dfb676a181062ce518277b9ae588a0e7c4078e32b3fa9b333d15475e32e2'
  to: '0x950fD558f47E234A2fDe23B7d61f7Ccdbcb4A86F'
  ok: true
  says: the last traced bundle succeeded; the dossier's trace has it calling this contract
  for:
  - evidence-2
- id: setter-dispatch
  bytecode: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  has: '63b7737ac11461049857'
  says: the dispatcher routes selector 0xb7737ac1 to the setter body at 0x498
  for:
  - notes
- id: setter-guard-call
  bytecode: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  has: '6104b2610ef6565b6104ba611078565b'
  says: the setter body decodes its address argument and then calls the guard at 0x1078
  for:
  - notes
- id: owner-gate
  bytecode: '0xeab7b209fb33eb37070e176e8e7e596ac1e9656e'
  has: '5b5f546001600160a01b0316330361108b57'
  says: the guard at 0x1078 compares the caller with the owner in slot 0 and reverts otherwise; it recovers no signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eab7b209, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified action-runner behind a fixed registry (bytecode evidence, card stays a candidate):
    the action entry gates on CALLER equal to the compile-time registry constant 0x4337084ff108 (differential call
    test: non-registry callers revert 0x9a581e9c; the registry caller proceeds), builds an EIP-712 digest and recovers
    the action signature with an all-gas ecrecover staticcall, then compares the recovered address (160-bit mask)
    against the single stored signing key in slot 2 — a zero recovery reverts. The key (an EOA that has never sent
    a transaction) is replaceable by the owner-only rotation, with the owner a live EOA (nonce 51). Re-rated LOW
    to INFORMATIONAL: PQ-17 migration notice — the action path reverts once the signing key''s account takes real
    code, until the owner replaces the key; an EIP-7702 delegation keeps working; no fixed-gas failure (the precompile
    call forwards all remaining gas) and no ERC-1271 fallback (selector absent). Path open: the last traced bundle
    (block 26,103,902) succeeded and emitted the action event, with the recovered address equal to the stored key.
    Who holds the key, and who the registry serves, are open questions (no project filed). 0 ETH held. Author and
    refuter agree (the refuter disassembled all 5,062 runtime bytes); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Disassembly and 4 node reads at 0x1936D57 settle every claim: registry-gated EIP-712 action compared to the stored slot-2 key, owner-only setter, no ERC-1271 fallback, live key; no duplicate filed."
  claims: "d2ef53376dfbf0e0e0f045ba01c68f01ecae0a24dbf26e9476531e671f5212f9"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner 0x7f5e...04f2, a live account (owner, owner-nonce), calls 0xb7737ac1 directly; the function passes a plain caller check against the owner in slot 0 and replaces the signing key in slot 2 without any signature being recovered (setter-dispatch, setter-guard-call, owner-gate, rotate-ok, rotate-denied)."
related: []
---

## What happens

The contract runs an action handed in by a fixed registry address when the action's EIP-712 signature recovers the one signing key the contract stores. An owner-only function replaces that key. If the key's account takes real code it stops verifying; an EIP-7702 delegation keeps working.

## Evidence

- [The contract's code](https://etherscan.io/address/0xeab7b209fb33eb37070e176e8e7e596ac1e9656e#code) recovers the action's signature with the precompile and keeps one signing key in storage.
- [Bundle 0x8f81dfb6](https://etherscan.io/tx/0x8f81dfb676a181062ce518277b9ae588a0e7c4078e32b3fa9b333d15475e32e2) succeeded, and in its block the contract emitted its action event.

## Reviewer notes

### Mechanism

Read from the runtime code at the block (no verified source). The dispatcher exposes about 27 functions. The action function (selector 0x52b7512c) requires the caller to equal a registry address fixed in the code (0x4337084d9e255ff0702461cf8895ce9e3b5ff108, a contract at the block): another caller is rejected with error 0x9a581e9c before signature work, while the registry caller passes and fails later on an all-zero action with error 0x2ce87eeb. Storage slot 2 packs a mode byte (1 at the block) over one address; a getter (selector 0xa83bdc05, matching signingAuthority()) returns it: 0x22d654921284e62981a206162f0c33475ab9f108. The action path hashes an EIP-712 struct (domain: a fixed name hash, version hash keccak('2'), chain id, this address) and recovers the signature with a static call to the precompile at address 1 given all remaining gas (bytes 60015afa). One 160-bit-masked equality follows the recovery; the study's scanner classed the site as comparing the recovery with a stored value (tag S2), and in the last traced bundle (block 26,103,902) the address this contract recovered was 0x22d654921284e62981a206162f0c33475ab9f108, the stored key. The setter (selector 0xb7737ac1, matching setSigningAuthority(address)) requires the caller to equal slot 0 (the owner) and a non-zero address, writes slot 2 keeping the mode byte, and emits its own event; any other caller gets OwnableUnauthorizedAccount. The owner funded the registry through this contract in October 2026.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed-gas recovery: the precompile call forwards all remaining gas (bytes 60015afa), so the fixed 3,000-gas regression does not reach this contract.
- Ruled out: An ERC-1271 fallback: the final ERC-1271 selector 0x1626ba7e appears nowhere in the runtime code, so a key whose account has code is never asked through a contract.
- Ruled out: A signatureless path: the only function that runs actions is gated on the fixed registry address; the owner's other functions forward deposits and configuration to the registry and cannot run this contract's action.
- Ruled out: The key unset, a contract, or dead: slot 2 holds an address whose account has no code and has never sent a transaction (presumed live), and the owner that can replace it is live.
- Ruled out: A proxy or an unused implementation: the tool read no proxy here and the scan lists one address running this code.

### Questions

- Who holds the stored signing key 0x22d654921284e62981a206162f0c33475ab9f108, and under whose operation? The action assumes the owner can reach whoever holds it.
- What the mode byte stored over the key in slot 2 (1 at the block) selects between in the action function; the branch that runs the EIP-712 check and the event was read in the code, not traced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
