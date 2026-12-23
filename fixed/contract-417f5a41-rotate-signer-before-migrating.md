---
id: contract-417f5a41-rotate-signer-before-migrating
format: 2
title: Wallet owners must rotate the validator key before their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an owner's account takes real code; the wallet replaces the key with a direct call first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x417f5a41305ddc99d18b5e176521b468b2a31b86'
  code: bytecode
  code_url: https://etherscan.io/address/0x417f5a41305ddc99d18b5e176521b468b2a31b86#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have each wallet's owner call enable with a new key before that owner's account takes real code.
evidence_level: executed
checks:
- id: op-sel
  selector: '0x417f5a41305ddc99d18b5e176521b468b2a31b86'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the contract takes validateUserOp, the ERC-4337 operation check
  for:
  - what
- id: en-sel
  selector: '0x417f5a41305ddc99d18b5e176521b468b2a31b86'
  fn: enable(bytes)
  says: the contract takes enable, which replaces the stored owner
  for:
  - action
  - justification
  - what
- id: eip191
  bytecode: '0x417f5a41305ddc99d18b5e176521b468b2a31b86'
  has: '0x19457468657265756d205369676e6564204d6573736167653a0a3332'
  says: the code recovers with the eth-signed form of the hash
  for:
  - evidence-1
- id: ev-topic
  bytecode: '0x417f5a41305ddc99d18b5e176521b468b2a31b86'
  has: '0x381c0d11398486654573703c51ee8210ce9461764d133f9f0e53b6a539705331'
  says: the code contains the OwnerChanged event the enable write emits
  for:
  - what
- id: owner-stored
  call: '0x417f5a41305ddc99d18b5e176521b468b2a31b86'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0xe29b2b2ae6bf3377e8e1d7981e5d2a0874b86496'
  is: '0xf5b99585e3b90f097c5ea27de9619195ef0f1996'
  says: the validator still stores this owner for the wallet at the block
  for:
  - what
- id: owner-stored-2
  call: '0x417f5a41305ddc99d18b5e176521b468b2a31b86'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0x6651fa0d314c5b5818d60320c6809f6d5254fdb9'
  is: '0x2e0446079705b6bacc4730fb3eda5da68ae5fe4d'
  says: a second wallet's owner is still stored at the block
  for:
  - action
- id: owner-slot
  storage: '0x417f5a41305ddc99d18b5e176521b468b2a31b86'
  slot: '0x926db83ce5e0e8c2ae6c74fe168ecb51b2f4c52531743e24f18e728afa77c3c5'
  is: '0x000000000000000000000000f5b99585e3b90f097c5ea27de9619195ef0f1996'
  says: the raw storage slot the executed check overrides holds the wallet's owner
  for:
  - evidence-1
- id: wallet-code
  code: '0xe29b2b2ae6bf3377e8e1d7981e5d2a0874b86496'
  is: contract
  says: the account whose owner is stored here is a wallet contract
  for:
  - evidence-2
- id: owner-code
  code: '0xf5b99585e3b90f097c5ea27de9619195ef0f1996'
  is: empty
  says: the stored owner has no code, so its signatures still recover today
  for:
  - evidence-2
- id: tx-en
  tx: '0x810bfab01cfc06767e5aa098f64b43e88fbc68df752255c48284110c020b1880'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: the wallet had its owner set through the entry point; the call succeeded
  for:
  - action
  - evidence-2
  - what
- id: logs-oc
  logs: '0x417f5a41305ddc99d18b5e176521b468b2a31b86'
  topic: '0x381c0d11398486654573703c51ee8210ce9461764d133f9f0e53b6a539705331'
  from: 18500000
  to: 18501999
  count: 1
  says: 'one OwnerChanged log by the validator there: the owner change of that transaction'
  for:
  - evidence-2
- id: exec-ok
  call: '0x417f5a41305ddc99d18b5e176521b468b2a31b86'
  data: '0x3a871cdd00000000000000000000000000000000000000000000000000000000000000600ecbfbe2f68e5cbd493cd48a6b0bd916e81b24c27440e70d3a71efe9e48211f50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e29b2b2ae6bf3377e8e1d7981e5d2a0874b864960000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e9a34c52527e90b2977fb7d56997f095ed8f7f62d6c488890ffd0fad9eeda40c78466b0af01fb4c226aa69399a4539421aa189eddce293c354be5d4f28a0bb641b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x417f5a41305ddc99d18b5e176521b468b2a31b86':
      stateDiff:
        '0x926db83ce5e0e8c2ae6c74fe168ecb51b2f4c52531743e24f18e728afa77c3c5': '0x0000000000000000000000000d2d598c0ca6e506abe1e7236e97217c768f2991'
  says: with the wallet's owner slot set to the fresh signer 0x0d2d598c..., its signature validates (0)
  for:
  - evidence-1
- id: exec-fail
  call: '0x417f5a41305ddc99d18b5e176521b468b2a31b86'
  data: '0x3a871cdd00000000000000000000000000000000000000000000000000000000000000600ecbfbe2f68e5cbd493cd48a6b0bd916e81b24c27440e70d3a71efe9e48211f50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e29b2b2ae6bf3377e8e1d7981e5d2a0874b864960000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e9a34c52527e90b2977fb7d56997f095ed8f7f62d6c488890ffd0fad9eeda40c78466b0af01fb4c226aa69399a4539421aa189eddce293c354be5d4f28a0bb641b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the owner actually stored, the same signature fails validation (1)
  for:
  - evidence-1
  - justification
  - what
- id: src-zerodev
  ref: https://github.com/zerodevapp/kernel/blob/5f8e8f46438e5920eb37d3c7c1e8717f07a213ce/src/validator/ECDSAValidator.sol
  says: ZeroDev's kernel repository publishes this interface and the same OwnerChanged event
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-417f5a41, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-177, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Kernel-style ERC-4337 validator (unverified bytecode) stores one ECDSA owner per wallet and accepts
    an operation only when the recovery matches the owner stored for the account named in it. PQ-17, INFORMATIONAL:
    a migration notice with no unfixed reason — the wallet replaces the key itself by a direct enable call, so the
    amended text covers the contract and the card is on the sweep''s path to fixed/. The author''s draft was accepted
    as written and the refuter agreed after re-deriving the storage layout, the enable gate (an executed direct
    call) and the November 2023 owner-setting transaction; the model check accepted. State at the block: both known
    wallets'' stored owners are keyless accounts with no code, so the break is latent; no project is named anywhere,
    so the field stays empty.'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the validator stores one owner per wallet and compares the recovery against it, the November 2023 transaction set the owner still stored, enable() by the wallet replaces the key with no other gate, and the covered reading (no unfixed) follows from that replaceable key"
  claims: "0d79ed06d41440246e820ae7175e62d094ba5d3dcea93762f8c69c263513bdf0"
related: []
---

## What happens

This validator stores one ECDSA owner per wallet; when that owner's account takes real code, its signature stops recovering and the wallet refuses it until the key is replaced. The wallet replaces the key by a direct call, so its owner rotates first; an EIP-7702 delegation keeps working.

## Evidence

- The [operation check](https://etherscan.io/address/0x417f5a41305ddc99d18b5e176521b468b2a31b86#code) recovers the signer and compares it with the owner stored for the account named in the operation.
- A [wallet operation](https://etherscan.io/tx/0x810bfab01cfc06767e5aa098f64b43e88fbc68df752255c48284110c020b1880) set the owner this validator stores for the wallet in November 2023; it still holds it.

## Reviewer notes

### Mechanism

validateUserOp (selector 0x3a871cdd) reads the owner this contract stores for the account named in the operation (keccak(sender, 0) in the slot-0 mapping), then returns 0 (accepted) only when ECDSA recovery of userOp.signature gives that owner, first over the raw userOpHash and then over its eth-signed form. validateSignature (0x333daf92) does the same keyed by the caller. enable(bytes) (0x0c959556) writes the stored owner from the first 20 bytes of its argument, with no signature check, and emits OwnerChanged(caller, old owner, new owner); disable(bytes) (0x8fc925aa) deletes the entry. The interface matches ZeroDev's published kernel v2 ECDSAValidator without its later validCaller. On 4 November 2023 (block 18,501,329) wallet 0xe29b2b2ae6bf3377e8e1d7981e5d2a0874b86496 had its owner set through entry point 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789 (tx 0x810bfab0...): the event names the wallet as caller, old owner zero, new owner 0xf5b99585e3b90f097c5ea27de9619195ef0f1996, and the same owner is still stored at the block (slot 0x926db83ce5e0e8c2ae6c74fe168ecb51b2f4c52531743e24f18e728afa77c3c5). A second wallet from the same week (0x6651fa0d314c5b5818d60320c6809f6d5254fdb9) still stores its owner too. Executed checks: validateUserOp with a fresh key's signature over the eth-signed hash returns 1 with the owner actually stored and returns 0 with that key placed in the wallet's owner slot, so the comparison is with the stored owner, keyed by the account named in the operation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path in this code: it exposes five functions and none asks a contract signature; a signature check on the wallet goes through the same recovery of the stored owner.
- Ruled out: The recoveries forward all gas to the precompile, so no gas amount is fixed in this code.
- Ruled out: No replay or gas-limit data exists for this validator's calls, so no sender-gas-limit claim is made for the two recoveries per operation.
- Ruled out: The address is a singleton that holds its own mapping, not implementation code behind a proxy: wallets call it and four wallets read in November 2023 still store owners at the block.
- Ruled out: The stored owners read at the block have no code, so the break is latent, not running today.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
