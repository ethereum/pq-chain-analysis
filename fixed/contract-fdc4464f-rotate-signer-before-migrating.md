---
id: contract-fdc4464f-rotate-signer-before-migrating
format: 2
title: Signing stops for this account once its operator key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the operator key's account takes real code; it can rotate the key with setOperator.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  code: bytecode
  code_url: https://etherscan.io/address/0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54#code
  proxy_of: '0xbb03c4c34c6ba4d8b6a5627f0480e5b4a2ef221e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb02ca8f1c4b2531de3855b11df7bb135c52bb8ef'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Rotate the operator key with setOperator before moving the operator's account to real code; the replacement
  signs for this account.
evidence_level: bytecode
checks:
- id: proxy
  code: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  is: contract
  bytes: 176
  says: this address runs a 176-byte proxy
  for:
  - notes
- id: impl
  code: '0xbb03c4c34c6ba4d8b6a5627f0480e5b4a2ef221e'
  is: contract
  bytes: 24197
  says: the code behind it is 24,197 bytes
  for:
  - evidence-1
- id: impl-slot
  storage: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xbb03c4c34c6ba4d8b6a5627f0480e5b4a2ef221e'
  says: the EIP-1967 implementation slot names the code that runs
  for:
  - notes
- id: admin-slot
  storage: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty, so no proxy admin can upgrade it
  for:
  - notes
- id: sig-sel
  selector: '0xbb03c4c34c6ba4d8b6a5627f0480e5b4a2ef221e'
  fn: isValidSignature(bytes32,bytes)
  says: the code carries the ERC-1271 check's selector
  for:
  - what
- id: setop-sel
  selector: '0xbb03c4c34c6ba4d8b6a5627f0480e5b4a2ef221e'
  fn: setOperator(address)
  says: the code carries a function that replaces the operator
  for:
  - notes
- id: upgrade-sel
  selector: '0xbb03c4c34c6ba4d8b6a5627f0480e5b4a2ef221e'
  fn: upgradeToAndCall(address,bytes)
  says: the code carries the UUPS upgrade function
  for:
  - notes
- id: operator
  call: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  fn: operator()(address)
  is: '0xb02ca8f1c4b2531de3855b11df7bb135c52bb8ef'
  says: the operator stored at the block is 0xb02ca8f1c4b2531de3855b11df7bb135c52bb8ef
  for:
  - admin
  - evidence-1
  - evidence-2
  - what
- id: slot0
  storage: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  slot: 0
  is: '0xb02ca8f1c4b2531de3855b11df7bb135c52bb8ef'
  says: slot 0 holds the operator in its low 160 bits, with the paused byte above it unset
  for:
  - what
- id: operator-nocode
  code: '0xb02ca8f1c4b2531de3855b11df7bb135c52bb8ef'
  is: empty
  says: the operator is an account with no code at the block
  for:
  - evidence-2
- id: operator-nonce
  nonce: '0xb02ca8f1c4b2531de3855b11df7bb135c52bb8ef'
  min: 1
  says: the operator has sent transactions, so it is an account key in use
  for:
  - evidence-2
- id: paused
  call: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  fn: paused()(bool)
  is: false
  says: the account is not paused at the block
  for:
  - evidence-1
  - what
- id: sig-magic
  call: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  override:
    '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: '0x1626ba7e'
  says: a signature from the account that slot 0 names returns the ERC-1271 magic value, and any caller can ask
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-mismatch
  call: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  is: '0xffffffff'
  says: the same signature is refused while slot 0 holds the real operator
  for:
  - evidence-1
  - what
- id: sig-other
  call: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c'
  override:
    '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: '0xffffffff'
  says: a signature from another key is refused even when slot 0 names the first key
  for:
  - evidence-1
  - what
- id: sig-paused
  call: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  override:
    '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000017e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: '0x1626ba7e'
  says: the magic value comes back with the paused flag set, so the pause does not gate the signed path
  for:
  - evidence-1
- id: setop-guard
  call: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  fn: setOperator(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x7c214f04'
  says: setOperator from any other account reverts with NotOperator
  for:
  - action
  - evidence-2
  - justification
- id: setop-rotate
  call: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  fn: setOperator(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xb02ca8f1c4b2531de3855b11df7bb135c52bb8ef'
  is: 0x
  says: the operator replaces itself with a new key by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: init-closed
  call: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  fn: initialize(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0xf92ee8a9'
  says: initialize cannot be called again, so nobody can set the operator through it
  for:
  - notes
- id: upgrade-guard
  call: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0x
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x7c214f04'
  says: only the operator passes the upgrade check; any other caller reverts with NotOperator
  for:
  - whose
- id: rescue-guard
  call: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  fn: rescue(address,uint256)()
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - 0
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x7c214f04'
  says: only the operator can call the function that moves tokens out
  for:
  - whose
- id: gas
  bytecode: '0xbb03c4c34c6ba4d8b6a5627f0480e5b4a2ef221e'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: the precompile at 0x01 is called with GAS as its gas argument, so it is given all gas left
  for:
  - what
- id: admin-operator
  call: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0x
  from: '0xb02ca8f1c4b2531de3855b11df7bb135c52bb8ef'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc60005260206000f3'
  is: 0x
  says: the stored operator passes the upgrade guard and can replace the implementation, so it is the admin
  for:
  - admin
- id: admin-denied
  call: '0xfdc4464f69fcfd0fc68f202a81ef4d3aeb398f54'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0x
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc60005260206000f3'
  reverts_with: '0x7c214f04'
  says: every other caller reverts with NotOperator, so the upgrade authority is exactly the stored operator
  for:
  - admin
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fdc4464f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: admin is stated as none, but the operator can replace the implementation (upgradeToAndCall
    from 0xb02ca8f1c4b2531de3855b11df7bb135c52bb8ef returns success against a valid proxiableUUID stub, while any
    other caller reverts NotOperator), so admin should be 0xb02ca8f1c4b2531de3855b11df7bb135c52bb8ef, or left empty
    as a question, not none. (the card was edited after this answer)'
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Signing proxy 0xfdc4464f (unverified 24,197-byte UUPS implementation 0xbb03c4c3): isValidSignature
    recovers the signer with ECDSA and returns the ERC-1271 magic value only for the operator in slot 0; setOperator
    replaces it and upgradeToAndCall needs the same operator. Live and not paused; the operator is a live EOA (no
    code, nonce 216). PQ-17 INFORMATIONAL candidate at bytecode level: rotate the operator key before moving its
    account to real code. Correction after the refuter: facts.admin set to the operator 0xb02ca8f1b8ef with a simulated
    upgrade from it and a NotOperator revert from any other caller; the EIP-1967 admin slot is empty. Open question:
    who relies on this account''s ERC-1271 signature is unestablished.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers with ECDSA and compares slot 0; the override proves the comparison; the operator is set, not paused, and setOperator is operator-only."
  claims: "0aff349b889abb006be850b4a9db0f9af7ff2d6dd6617451cf0e96bb253b13f0"
related: []
---

## What happens

This account signs for other contracts with ERC-1271. It recovers the signer with ECDSA and accepts only the operator it stores; a 7702 delegation keeps working. Once that account takes real code, recovery returns nothing and its signatures are refused until the key is rotated. The path is live.

## Evidence

- [This code](https://etherscan.io/address/0xbb03c4c34c6ba4d8b6a5627f0480e5b4a2ef221e#code) recovers the signer with ECDSA, accepts only the stored operator, and is live and not paused.
- [The operator](https://etherscan.io/address/0xB02ca8F1C4b2531DE3855b11Df7BB135c52BB8ef) has no code and has sent transactions; setOperator from another account reverts, from the operator it works.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy (176 bytes) delegating to 0xbb03c4c34c6ba4d8b6a5627f0480e5b4a2ef221e (24,197 bytes, unverified); the EIP-1967 admin slot is empty, so the implementation's own check decides who upgrades. isValidSignature (selector 0x1626ba7e, dispatcher target 0x040d) calls 0x0ad8, which calls 0x2025 with the hash and the signature. 0x2025 requires 65 bytes, reads r, s and the last byte as v, and calls 0x397b, the OpenZeppelin ECDSA tryRecover: it rejects s above 0x7fff...a0, stores h, v, r, s, and staticcalls 0x01 with GAS as the gas argument. Back at 0xb21 it returns 0x1626ba7e only when the error code is 0 and the recovered address equals the low 160 bits of slot 0; otherwise 0xffffffff. operator() reads the low 160 bits of slot 0 and paused() byte 20. setOperator requires msg.sender == operator and writes the low 160 bits; upgradeToAndCall's _authorizeUpgrade requires msg.sender == operator; initialize reverts InvalidInitialization. This is the only call to the precompile in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 fallback to the signer: the check never asks the operator's code, and the only recovery is the call at 0x39f6, whose caller 0x2025 is reached only from isValidSignature.
- Ruled out: No direct-call alternative for the signed act: the operator's direct calls act on this account, but only this contract's own code can return the ERC-1271 magic value for it, so signing for a third party has no direct-call substitute.
- Ruled out: Not a fixed-gas failure: the recovery is called with GAS as its gas argument (0x39f5-0x39f6), so it gets all gas left.
- Ruled out: Not closed: the operator is set to an account with no code, the account is not paused, the check has no caller restriction, and initialize cannot be called again.
- Ruled out: Not a signature another party re-checks later: the contract keeps no signed state; the signature is checked in the call that uses it.
- Ruled out: The operator's direct-call authority is unaffected: msg.sender == operator is not a signature check, so an account with real code keeps it; a different root issue.
- Ruled out: No second signature path: the DeFi functions' dispatcher at 0x206e parses steps and each requires msg.sender == operator; none recovers a signature.

### Questions

- Which protocol or off-chain system relies on this account's ERC-1271 signature is not established: no dependent contract is on record and the dossier has no use leads. Only logs or the team can show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
