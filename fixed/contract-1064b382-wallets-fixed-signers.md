---
id: contract-1064b382-wallets-fixed-signers
format: 2
title: Smart account locks its funds if its key's address takes a real contract
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the key's account takes real code; the key can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1064b382d5810b5996bbda9c9aae2f5323ffa446'
  code: bytecode
  code_url: https://etherscan.io/address/0x1064b382d5810b5996bbda9c9aae2f5323ffa446#code
  proxy_of: '0x59bc6a730a5d97a69917f1ebfefa3d6123009857'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Move the account's funds out with a signed user operation before a real contract is deployed at the key's
  address.
evidence_level: bytecode
checks:
- id: validate-sel
  selector: '0x59bc6a730a5d97a69917f1ebfefa3d6123009857'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the implementation exposes the ERC-4337 validateUserOp for the v0.8 packed user operation
  for:
  - evidence-1
  - what
- id: entrypoint
  call: '0x1064b382d5810b5996bbda9c9aae2f5323ffa446'
  data: '0xb0d691fe'
  is: '0x0000000000000000000000004337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the account answers to the v0.8 EntryPoint singleton 0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108
  for:
  - what
- id: ecrecover-gas
  bytecode: '0x59bc6a730a5d97a69917f1ebfefa3d6123009857'
  has: 60015afa
  says: the signature is recovered by a static call to the ecrecover precompile (address 1) with all remaining gas,
    so no fixed gas limit applies
  for:
  - evidence-1
  - what
- id: no-erc1271
  selector: '0x59bc6a730a5d97a69917f1ebfefa3d6123009857'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account never asks a signer's contract through ERC-1271
  for:
  - notes
- id: key-slot
  storage: '0x1064b382d5810b5996bbda9c9aae2f5323ffa446'
  slot: '0x0'
  is: '0xcce95b033f573f325f9f0b5a42c25833602c1abe406b9b95fe90661b4f1dc4d3'
  says: the key's commitment sits in storage slot 0 of the account
  for:
  - what
- id: pxkey
  call: '0x1064b382d5810b5996bbda9c9aae2f5323ffa446'
  data: '0x258db7e2'
  is: '0xcce95b033f573f325f9f0b5a42c25833602c1abe406b9b95fe90661b4f1dc4d3'
  says: the account's own key getter returns exactly the value in slot 0
  for:
  - what
- id: init-once
  call: '0x1064b382d5810b5996bbda9c9aae2f5323ffa446'
  data: '0xbe13f47c0000000000000000000000000000000000000000000000000000000000031dea0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf92ee8a9'
  says: initializing again with a new key reverts (already-initialized error), so the key is set once
  for:
  - evidence-3
  - justification
  - what
- id: upgrade-ep
  call: '0x1064b382d5810b5996bbda9c9aae2f5323ffa446'
  data: '0x4f1ef28600000000000000000000000059bc6a730a5d97a69917f1ebfefa3d612300985700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108'
  reverts_with: No upgrade allowed yet
  says: even the EntryPoint cannot upgrade the account at the block
  for:
  - evidence-3
  - justification
  - what
- id: upgrade-self
  call: '0x1064b382d5810b5996bbda9c9aae2f5323ffa446'
  data: '0x4f1ef28600000000000000000000000059bc6a730a5d97a69917f1ebfefa3d612300985700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1064b382d5810b5996bbda9c9aae2f5323ffa446'
  reverts_with: No upgrade allowed yet
  says: the account cannot upgrade itself either, so the key cannot be replaced through an upgrade
  for:
  - evidence-3
  - justification
  - what
- id: execute-guard
  call: '0x1064b382d5810b5996bbda9c9aae2f5323ffa446'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000031dea'
  reverts_with: 'account: not from EntryPoint'
  says: ETH and calls move only through the EntryPoint's validated path; there is no direct call without a signature
  for:
  - action
  - evidence-2
  - what
  - whose
- id: nonce-zero
  call: '0x1064b382d5810b5996bbda9c9aae2f5323ffa446'
  fn: getNonce()(uint256)
  is: 0
  says: no user operation has ever executed through this account
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1064b382d5810b5996bbda9c9aae2f5323ffa446'
  is: 699969999998996
  says: the account holds about 0.0007 ETH, the user's money
  for:
  - action
  - what
  - whose
- id: handleops-open
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.8 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1064b382, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''the funds stay locked'' does not follow - ecrecover still returns the address when
    the recovered account''s code is a 7702 delegation indicator (study README, The change; the amendment changes
    only the price and the vouch), so the key EOA''s only migration, EIP-7702, keeps the account working and needs
    no vouch; the card should say the lock needs a real contract at the key''s address, which an existing EOA cannot
    take by migrating; title: ''locks its funds if its key''s account takes real cod (the card was edited after
    this answer)'
- who: reader-180, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 migration notice, INFORMATIONAL, impact funds-locked, unfixed no-vouch: the account accepts
    a user operation only on one key set once in slot 0, execute takes only the EntryPoint, initialize reverts as
    already run and the upgrade guard reverts for every caller, so the key changes only with a new deployment. The
    census''s reading stands with one correction from the refuter, which I made to the card: the break is not the
    key holder''s migration, which under EIP-8151 an EIP-7702 delegation covers (it still recovers), but a real
    contract deployed at the key''s address - nothing in a bundler''s handleOps runs that contract first, so no
    vouch helps and the account''s about 0.0007 ETH stays unmovable. The refuter confirmed the mechanism, the no-setter
    reading and the dead upgrade path on chain and objected only to the overstated trigger; the corrected title,
    justification, what-3, action and mechanism say the trigger exactly. Open questions kept in the card: the team
    is unknown, the exact signature blob could not be simulated (the slot-0 binding rests on the code reading),
    and when the upgrade guard stops reverting.'
- who: "reader-180"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block: the key sits once in slot 0 (re-initializing reverts), the account's own key getter returns that value, execute takes only the EntryPoint, the upgrade guard reverts for the EntryPoint and the account, and the implementation calls the ecrecover precompile with all remaining gas and compares its result (an EQ follows the recovery) with the stored commitment, so a real contract at the key's address stops validation and no other path moves the funds."
  claims: "5b640a99ef948b072c1e5fb70f6582fcab13c4b5494a3e57ed57c3bec0f049d8"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.8 itself; its own wallet runs first in that transaction and vouches for its signature."
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "2c0b15a9c033d1c71614d7c858a7676704a4010ff8bddfde3f57e530baf6bfe3"
related: []
---

## What happens

A v0.8 EntryPoint smart account, never used, holding about 0.0007 ETH. It accepts a user operation only on one key, set once in slot 0. If that key's account takes real code, it can send its own operation to the EntryPoint, so its wallet vouches first; one that can't vouch leaves the ETH locked.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x59bc6a730a5d97a69917f1ebfefa3d6123009857#code) recovers the signature with the ecrecover precompile and is given all remaining gas.
- [execute](https://etherscan.io/address/0x1064b382d5810b5996bbda9c9aae2f5323ffa446#code) reverts with 'account: not from EntryPoint' for any other caller, so funds move only through the EntryPoint.
- [upgradeToAndCall](https://etherscan.io/address/0x59bc6a730a5d97a69917f1ebfefa3d6123009857#code) reverts with 'No upgrade allowed yet' for the EntryPoint and the account; initializing again reverts.

## Reviewer notes

### Mechanism

A 149-byte EIP-1967 proxy delegates to unverified implementation 0x59bc6a730a5d97a69917f1ebfefa3d6123009857, which exposes 13 selectors; one (0xa7b86f1e) reverts bare for every caller. The v0.8 EntryPoint address is an immutable. validateUserOp decodes the packed operation and reaches a staticcall to the ecrecover precompile with all remaining gas; modular-multiplication loops and a 'Modulus is zero' revert point to an RSA check beside it. The census reads the signature as carrying a public key whose hash must equal slot 0's value and whose address must match ecrecover's result; I could not confirm this with a call. Storage holds only slot 0; the single SSTORE fits a nonce flag. initialize reverts (InvalidInitialization) and upgradeToAndCall with 'No upgrade allowed yet' for every caller tested. execute and executeBatch revert with 'account: not from EntryPoint' for any other caller. Under the amended text the key's account can send handleOps itself, so its wallet runs first and vouches; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the isValidSignature(bytes32,bytes) selector is absent; the account recovers with the precompile itself.
- Ruled out: A direct path without a signature: execute and executeBatch revert for any caller but the EntryPoint.
- Ruled out: A way to replace the key: initialize reverts as already done, upgradeToAndCall reverts for every caller tested, and the common owner-setter selectors are absent.
- Ruled out: A fixed-gas failure: the ecrecover call gets all remaining gas, so the account breaks only when the recovered account has real code.
- Ruled out: A replay: the dossier has none for this family and this account has no transaction to cite; nothing fails under the change with nobody migrating.
- Ruled out: Wrong code: the bytecode checks run on the implementation the proxy's slot names.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### Questions

- Which team runs this account family? The code is unverified everywhere the dossier looked; the initialization event is MetasigAccountInitialized(address,bytes32); I found no source or operator.
- What signature blob does validateUserOp expect? Every layout I tried (a 65-byte ECDSA signature, with or without an appended public key, against slot 0 overridden to my key's keccak and sha256 commitments) reverted with empty data; the slot 0 binding rests on the census's reading.
- When does the upgrade guard ('No upgrade allowed yet') stop reverting? Every caller tested is refused.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
