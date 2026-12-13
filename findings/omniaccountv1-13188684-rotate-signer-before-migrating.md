---
id: omniaccountv1-13188684-rotate-signer-before-migrating
format: 2
title: Smart account's root signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the root key's account moves to real code; the owner can then add a new root signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13188684d7f509bbe41418e0446c3a5e723806df'
  name: OmniAccountV1
  code: verified
  code_url: https://etherscan.io/address/0xd936f8ef3d36290e2c98c41da30c4093ca453773#code
  proxy_of: '0xd936f8ef3d36290e2c98c41da30c4093ca453773'
  copies: 13
  family: 409d4f3db45d147ba36415633d2be02e
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner add a new root signer with addRootSigner before the current root key's account moves to real
  code.
evidence_level: source
checks:
- id: name
  source: '0xd936f8ef3d36290e2c98c41da30c4093ca453773'
  file: src/accounts/OmniAccountV1.sol
  line: 26
  has: contract OmniAccountV1
  says: the verified code this proxy runs declares the contract OmniAccountV1
  for:
  - name
- id: rootsig
  source: '0xd936f8ef3d36290e2c98c41da30c4093ca453773'
  file: src/accounts/OmniAccountV1.sol
  lines:
  - 177
  - 181
  has: 'return isRootSigner(signer) ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: a root-key signature is recovered with ECDSA and accepted only if the address is a stored root signer
  for:
  - evidence-1
  - justification
  - what
- id: ownersig
  source: '0xd936f8ef3d36290e2c98c41da30c4093ca453773'
  file: src/accounts/OmniAccountV1.sol
  lines:
  - 171
  - 175
  has: 'return owner == _determineOa(signer) ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: an owner signature is recovered with ECDSA and compared with the stored owner hash
  for:
  - what
- id: execute
  source: '0xd936f8ef3d36290e2c98c41da30c4093ca453773'
  file: src/core/BaseAccount.sol
  lines:
  - 47
  - 48
  has: _requireForExecute();
  says: execute is gated by _requireForExecute
  for:
  - what
- id: fromep
  source: '0xd936f8ef3d36290e2c98c41da30c4093ca453773'
  file: src/core/BaseAccount.sol
  lines:
  - 95
  - 101
  has: 'require(msg.sender == address(entryPoint()), "account: not from EntryPoint");'
  says: only the EntryPoint can make the account execute calls, so they need a validated signed operation
  for:
  - what
- id: addroot
  source: '0xd936f8ef3d36290e2c98c41da30c4093ca453773'
  file: src/accounts/OmniAccountV1.sol
  lines:
  - 251
  - 254
  has: rootSigners[root] = true;
  says: addRootSigner, an onlyOwner function, adds a root signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: removeroot
  source: '0xd936f8ef3d36290e2c98c41da30c4093ca453773'
  file: src/accounts/OmniAccountV1.sol
  lines:
  - 256
  - 259
  has: rootSigners[root] = false;
  says: removeRootSigner, an onlyOwner function, removes a root signer
  for:
  - evidence-2
  - what
- id: onlyowner
  source: '0xd936f8ef3d36290e2c98c41da30c4093ca453773'
  file: src/accounts/OmniAccountV1.sol
  lines:
  - 79
  - 83
  has: _determineOa(msg.sender) == owner || msg.sender == address(entryPoint())
  says: onlyOwner accepts a direct call from the owner's address or a call through the EntryPoint
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rootset
  call: '0x13188684d7f509bbe41418e0446c3a5e723806df'
  fn: isRootSigner(address)(bool)
  args:
  - '0xda140bc619a1019a45ced30a3347589f469a175d'
  is: 'true'
  says: a root signer is set at the block
  for:
  - action
- id: rootcode
  code: '0xda140bc619a1019a45ced30a3347589f469a175d'
  is: empty
  says: the root signer has no code today, so its signatures still count
  for:
  - notes
- id: rootnonce
  nonce: '0xda140bc619a1019a45ced30a3347589f469a175d'
  is: 0
  says: the root signer has sent no transaction and is presumed live
  for:
  - notes
- id: ownertype
  call: '0x13188684d7f509bbe41418e0446c3a5e723806df'
  fn: ownerType()(uint8)
  is: '6'
  says: the owner type is Evm, so root keys cannot call the restricted functions
  for:
  - notes
- id: passkeys
  call: '0x13188684d7f509bbe41418e0446c3a5e723806df'
  fn: passkeySignerCount()(uint256)
  is: '0'
  says: no passkey signers are set
  for:
  - notes
- id: no1271
  selector: '0xd936f8ef3d36290e2c98c41da30c4093ca453773'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - what
- id: wallet
  source: '0xd936f8ef3d36290e2c98c41da30c4093ca453773'
  file: src/accounts/OmniAccountV1.sol
  lines:
  - 20
  - 24
  has: smart wallet account
  says: the contract is a user's smart wallet
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x13188684d7f509bbe41418e0446c3a5e723806df'
  is: '8323'
  says: the account holds 0.008323 USDC
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-13188684, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OmniAccountV1 proxy: operations signed with ECDSA by a stored root signer; the owner (a different
    key, stored as a hash) can addRootSigner/removeRootSigner. INFORMATIONAL PQ-17 notice, not LOW. Refuter agreed.
    The card check asked for the contract name: reader stated OmniAccountV1 with a source check of the implementation.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateRootKey (OmniAccountV1.sol:177-181) accepts only an ECDSA-recovered stored root signer; onlyOwner addRootSigner/removeRootSigner (251-259, 79-83) rotate it; execute is EntryPoint-only"
  claims: "8fe2da2eaf69bac174ff339e360b014076f5e5f91a30e4a2064e0e0c495fc0e8"
related: []
---

## What happens

This smart account runs operations signed by its owner or by a stored root signer key, both checked with ECDSA. If the root key's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can add or remove root signers.

## Evidence

- [The root key check](https://etherscan.io/address/0xd936f8ef3d36290e2c98c41da30c4093ca453773#code) recovers the signer with ECDSA and accepts it if it is a stored root signer.
- [addRootSigner and removeRootSigner](https://etherscan.io/address/0xd936f8ef3d36290e2c98c41da30c4093ca453773#code) let the owner change the root signers.

## Reviewer notes

### Mechanism

execute and executeBatch run only for the EntryPoint (BaseAccount lines 47-48, 95-101), so every move of funds is a user operation. _validateSignature reads the first signature byte: Owner recovers with ECDSA and compares sha256(clientId, 'evm', signer) with the stored owner hash (lines 171-175); RootKey recovers with ECDSA and accepts a stored root signer (lines 177-181); SessionKey needs a session proof recovered with ECDSA from a root signer (lines 197-202). At the block ownerType is 6 (Evm) and passkeySignerCount is 0, so root keys may not call the restricted functions (lines 139-147). Root signer 0xda140bc619a1019a45ced30a3347589f469a175d is set, has no code and has sent no transaction. addRootSigner and removeRootSigner (lines 251-259) are onlyOwner, which accepts a direct call from the owner's own address or a call from the EntryPoint (lines 79-83). If the root key's account takes real code, root-key and session-key operations fail; the owner can still sign operations or call addRootSigner directly, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no isValidSignature(bytes32,bytes) selector, and the validators use only ECDSA.recover (lines 171-203).
- Ruled out: an unused implementation: this proxy is initialized, with an owner hash, ownerType Evm and a root signer set at the block.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, which calls the precompile with all remaining gas.
- Ruled out: the owner key: it is stored only as a hash and has no setter, but an owner whose account takes real code can still call onlyOwner functions directly (lines 79-83); that is not this row's issue.
- Ruled out: a replay: the dossier lists none for this code, so no transaction is shown failing at its gas limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
