---
id: multiecdsavalidatornew-9392c6a8-signed-shortcut-lost
format: 2
title: Kernel wallet owners lose signed operations once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the holder can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9392c6a8a0b5d49cc697b8242d477509bae16700'
  name: MultiECDSAValidatorNew
  code: verified
  code_url: https://etherscan.io/address/0x9392c6a8a0b5d49cc697b8242d477509bae16700#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell wallet owners to call the wallet directly once their accounts take real code.
evidence_level: source
checks:
- id: recover-op
  source: '0x9392c6a8a0b5d49cc697b8242d477509bae16700'
  file: src/validator/MultiECDSAValidatorNew.sol
  line: 40
  has: address signer = ECDSA.recover(_userOpHash, _userOp.signature);
  says: validateUserOp recovers the signer of the user operation hash with ECDSA
  for:
  - evidence-1
  - what
- id: owner-match
  source: '0x9392c6a8a0b5d49cc697b8242d477509bae16700'
  file: src/validator/MultiECDSAValidatorNew.sol
  lines:
  - 41
  - 50
  has: if (!isOwner[signer][msg.sender]) {
  says: the operation passes when the recovered address is an owner stored for the calling wallet, else it fails
  for:
  - evidence-1
  - what
- id: recover-sig
  source: '0x9392c6a8a0b5d49cc697b8242d477509bae16700'
  file: src/validator/MultiECDSAValidatorNew.sol
  lines:
  - 57
  - 59
  has: address signer = ECDSA.recover(wrappedHash, signature);
  says: validateSignature recovers the signer with ECDSA and checks it against the wallet's owners
  for:
  - evidence-1
  - what
- id: valid-caller
  source: '0x9392c6a8a0b5d49cc697b8242d477509bae16700'
  file: src/validator/MultiECDSAValidatorNew.sol
  line: 74
  has: return isOwner[_caller][msg.sender];
  says: validCaller accepts a caller that is an owner of the asking wallet, with no signature
  for:
  - justification
  - what
- id: disable
  source: '0x9392c6a8a0b5d49cc697b8242d477509bae16700'
  file: src/validator/MultiECDSAValidatorNew.sol
  lines:
  - 18
  - 24
  has: isOwner[owners[i]][msg.sender] = false;
  says: disable removes owners of the calling wallet
  for:
  - justification
- id: enable
  source: '0x9392c6a8a0b5d49cc697b8242d477509bae16700'
  file: src/validator/MultiECDSAValidatorNew.sol
  lines:
  - 26
  - 33
  has: isOwner[owners[i]][msg.sender] = true;
  says: enable adds owners of the calling wallet
  for:
  - justification
- id: default
  call: '0x201ecec8e8ec06fa51e658870af85e7ccfc78c86'
  fn: getDefaultValidator()(address)
  is: '0x9392c6a8a0b5d49cc697b8242d477509bae16700'
  says: the Kernel wallet's default validator is this module
  for:
  - evidence-2
  - what
- id: version
  call: '0x201ecec8e8ec06fa51e658870af85e7ccfc78c86'
  fn: version()(string)
  is: 0.2.1
  says: the wallet runs Kernel 0.2.1
  for:
  - notes
- id: entrypoint
  call: '0x201ecec8e8ec06fa51e658870af85e7ccfc78c86'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the wallet's EntryPoint is v0.6
  for:
  - notes
  - what
  - justification

- id: not-disabled
  call: '0x201ecec8e8ec06fa51e658870af85e7ccfc78c86'
  fn: getDisabledMode()(bytes4)
  is: '0x00000000'
  says: no mode of the wallet is disabled
  for:
  - notes
- id: owner-a
  call: '0x9392c6a8a0b5d49cc697b8242d477509bae16700'
  fn: isOwner(address,address)(bool)
  args:
  - '0x096b4332cbe90d45be5a38a199cc19f003f7ef85'
  - '0x201ecec8e8ec06fa51e658870af85e7ccfc78c86'
  is: true
  says: 0x096b4332 is an owner of the wallet
  for:
  - evidence-2
- id: owner-b
  call: '0x9392c6a8a0b5d49cc697b8242d477509bae16700'
  fn: isOwner(address,address)(bool)
  args:
  - '0x57fc98c43e0fda0e74bbc1c2d51c78d85516ee2d'
  - '0x201ecec8e8ec06fa51e658870af85e7ccfc78c86'
  is: true
  says: 0x57fc98c4 is an owner of the wallet
  for:
  - evidence-2
- id: owner-a-code
  code: '0x096b4332cbe90d45be5a38a199cc19f003f7ef85'
  is: empty
  says: owner 0x096b4332 has no code
  for:
  - notes
- id: owner-b-code
  code: '0x57fc98c43e0fda0e74bbc1c2d51c78d85516ee2d'
  is: empty
  says: owner 0x57fc98c4 has no code
  for:
  - notes
- id: direct-owner
  call: '0x201ecec8e8ec06fa51e658870af85e7ccfc78c86'
  data: '0x51945447000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x096b4332cbe90d45be5a38a199cc19f003f7ef85'
  is: 0x
  says: an owner's direct call to execute (a plain call, no value) returns
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x201ecec8e8ec06fa51e658870af85e7ccfc78c86'
  data: '0x51945447000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x7046c88d'
  says: the same call from a non-owner reverts with NotAuthorizedCaller
  for:
  - evidence-2
- id: tx
  tx: '0x3c2f36cca5e0c97b675fb662af97951af11117766d27fd4be85460aaa085dc06'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a handleOps transaction to EntryPoint v0.6 for the wallet succeeded
  for:
  - evidence-3
  - what
  - justification

- id: logs-added
  logs: '0x9392c6a8a0b5d49cc697b8242d477509bae16700'
  topic: '0xc82bdbbf677a2462f2a7e22e4ba9abd209496b69cd7b868b3b1d28f76e09a40a'
  from: 22632059
  to: 22632059
  topics:
  - '0x000000000000000000000000201ecec8e8ec06fa51e658870af85e7ccfc78c86'
  count: 3
  says: in that block the module emitted three OwnerAdded events for the wallet
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless that account's own code vouched for the signature
    in the transaction
  for:
  - what
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: 0x
  says: EntryPoint v0.6 handleOps accepts a coded caller (Multicall3), so an owner can send its own operation
  for:
  - what
  - justification
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9392c6a8, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-206, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Kernel multi-owner validator; moved from PQ-17 to PQ-19, INFORMATIONAL, unfixed: no-vouch. Owners
    lose signed operations and ERC-1271 signatures and keep the direct call to the wallet. The refuter agreed with
    the card. Reader''s correction: no-vouch added, as on the confirmed Kernel validator cards, because self-bundling
    waits for the owner''s ruling (#3673).'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp and validateSignature compare ECDSA recoveries with stored owners (35-68); validCaller admits an owner's direct call (70-75)."
  claims: "8aa488faeb28e56f147f2de16df6c6cbc90424697a1c64be715ff97e8040ddf1"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.6 handleOps itself, so its wallet runs first and vouches for the signature; the owner is its sender."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the holder can bundle its own operation, so its wallet vouches first.; checks re-ran on the node at the block"
  claims: "b4e9c1182aed5ccec0bbb25a2423114bcb4b7ab8b429862cb79e254c23fa2cdc"

related: []
---

## What happens

This module approves a Kernel wallet's operations and signatures when ECDSA recovers an owner it stores for that wallet. An owner whose account takes real code can bundle its own operation on EntryPoint v0.6, so its wallet vouches; its direct call to the wallet still passes.

## Evidence

- [validateUserOp and validateSignature](https://etherscan.io/address/0x9392c6a8a0b5d49cc697b8242d477509bae16700#code) recover the signer with ECDSA and accept it when it is an owner of the calling wallet.
- [Kernel wallet 0x201ecec8](https://etherscan.io/address/0x201ecec8e8ec06fa51e658870af85e7ccfc78c86) uses this module as its default validator; its owners' direct execute calls pass and other callers are refused.
- [A user operation of that wallet](https://etherscan.io/tx/0x3c2f36cca5e0c97b675fb662af97951af11117766d27fd4be85460aaa085dc06) went through the EntryPoint and set its owners in this module.

## Reviewer notes

### Mechanism

validateUserOp (lines 35-51) recovers the user operation hash with solady ECDSA.recover, which reverts when the precompile returns nothing, then its eth-signed form, and passes when isOwner[signer][msg.sender] is set for the calling wallet. validateSignature (lines 53-68) does the same for the wallet's ERC-1271 checks over keccak(hash, wallet). validCaller (lines 70-75) returns isOwner[caller][wallet] with no signature. enable (lines 26-33) and disable (lines 18-24) set and clear owners for msg.sender, so the wallet itself replaces its owners. Kernel 0.2.1 wallet 0x201ecec8 (EntryPoint v0.6 0x5ff137d4) has this module as default validator, no disabled mode, and owners 0x096b4332 and 0x57fc98c4 (no code at the block). Its execute from either owner returns, while another sender gets NotAuthorizedCaller (0x7046c88d): Kernel asks the default validator's validCaller. So an owner that takes real code keeps its direct path. The holder can send EntryPoint v0.6 handleOps itself (check handleops-open), so its coded wallet runs first and vouches for the signature: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed owner set (the row's old root issue): enable and disable let the wallet replace its owners (lines 18-33), and the owners can call the wallet directly.
- Ruled out: an ERC-1271 path for owners with code inside the module: validateUserOp and validateSignature only compare ECDSA recoveries (lines 35-68).
- Ruled out: unused code: the module is the default validator of Kernel wallet 0x201ecec8 at the block, and user operation 0x3c2f36cc (block 22,632,059) emitted its OwnerAdded events.
- Ruled out: a break with nobody migrating: the module forwards no fixed gas to the recovery; no replay of it is recorded.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
