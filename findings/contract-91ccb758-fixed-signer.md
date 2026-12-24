---
id: contract-91ccb758-fixed-signer
format: 2
title: Wallets lose this gas sponsor once its fixed signing key has real code
status: confirmed
severity: INFORMATIONAL
justification: Each sponsored operation needs one fixed key's signature; with real code there, none passes and no function replaces
  it.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-23
block: 26690000
contract:
  address: '0x91ccb758ac2054dce5c1453d914c2152a473ea58'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/85b8dc07c4e37bbcfd9c22a6dd29e2c43fefedbe71bd2097b349d08a5c9578ef.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xdca165eb20ebf84a9bcbfadb77e1e0cb63c4a52a'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Before the signing key's account takes real code, deploy a paymaster with a new key and move the deposit there with withdrawTo.
evidence_level: bytecode
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a5eb-6b98-75ee-910a-d1f197cedabd, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Key fixed (bytecode constant, no setter in decompiled code); checks re-run at the block show the signature decides validation, and it runs only in ERC-4337 validation, so no-vouch holds."
  claims: "11cbbba5cdb3c08f9653f5727f6948946d069720ad80f61f87d3222e579b7ea8"
related: []
unfixed: no-vouch
checks:
- id: signer
  call: '0x91ccb758ac2054dce5c1453d914c2152a473ea58'
  fn: verifyingSigner()(address)
  is: '0xdca165eb20ebf84a9bcbfadb77e1e0cb63c4a52a'
  says: the paymaster names the one key whose signature it takes
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: constant
  bytecode: '0x91ccb758ac2054dce5c1453d914c2152a473ea58'
  has: 7f000000000000000000000000dca165eb20ebf84a9bcbfadb77e1e0cb63c4a52a
  says: the key is a constant written into the code
  for:
  - evidence-2
  - justification
  - action
  - notes
- id: no-setter
  selector: '0x91ccb758ac2054dce5c1453d914c2152a473ea58'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner function
  for:
  - evidence-2
  - justification
  - notes
- id: other-key
  call: '0x91ccb758ac2054dce5c1453d914c2152a473ea58'
  data: '0xf465c77e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000260000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040102030400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006191ccb758ac2054dce5c1453d914c2152a473ea58ffffffffffff0000000000002a75e24e6ddfec940724794c3383cf246a66e89674e5b940a8c0dd43946c48cf2bb2f5ef6931c790a1ce5f0a0297ef6bc9cc8f7b8261b8d3cade577e003d53461c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000040000000000000ffffffffffff00000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: an operation signed by another key gets a failed signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: take
  call: '0x91ccb758ac2054dce5c1453d914c2152a473ea58'
  data: '0x205c2878000000000000000000000000dca165eb20ebf84a9bcbfadb77e1e0cb63c4a52a000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: 0x
  from: '0xdca165eb20ebf84a9bcbfadb77e1e0cb63c4a52a'
  says: the owner takes the EntryPoint deposit out by a direct call
  for:
  - whose
  - action
  - evidence-3
  - notes
- id: take-other
  call: '0x91ccb758ac2054dce5c1453d914c2152a473ea58'
  data: '0x205c2878000000000000000000000000dca165eb20ebf84a9bcbfadb77e1e0cb63c4a52a000000000000000000000000000000000000000000000000000000e8d4a51000'
  reverts_with: '0x118cdaa7'
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can
  for:
  - whose
  - notes
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0x91ccb758ac2054dce5c1453d914c2152a473ea58'
  is: '6000000000000000'
  says: its deposit at the EntryPoint
  for:
  - evidence-3
  - notes
- id: owner
  call: '0x91ccb758ac2054dce5c1453d914c2152a473ea58'
  fn: owner()(address)
  is: '0xdca165eb20ebf84a9bcbfadb77e1e0cb63c4a52a'
  says: its owner, the same account as the signing key
  for:
  - action
  - notes
- id: signer-code
  code: '0xdca165eb20ebf84a9bcbfadb77e1e0cb63c4a52a'
  is: delegation
  says: the key's account has an EIP-7702 delegation, which is not real code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x91ccb758ac2054dce5c1453d914c2152a473ea58'
  has: 1626ba7e
  absent: true
  says: the code never asks the key for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

This paymaster pays gas for wallet operations that one fixed key signed. If that key's account takes real code, none passes and wallet users lose the free gas. The check runs in a bundler's validation, where the key can't vouch, and no function replaces the key. Users can pay their own gas.

## Evidence

- The [paymaster](https://etherscan.io/address/0x91ccb758ac2054dce5c1453d914c2152a473ea58#code) reports a failed signature for an operation that another key signed; run as a call at the block.
- The [decompiled code](code/85b8dc07c4e37bbcfd9c22a6dd29e2c43fefedbe71bd2097b349d08a5c9578ef.sol) has the key as a constant, [0xdca1…a52a](https://etherscan.io/address/0xdca165eb20ebf84a9bcbfadb77e1e0cb63c4a52a), and no function sets another.
- It has [0.006 ETH deposited](https://etherscan.io/address/0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789#readContract) at the EntryPoint for sponsoring; only the owner can take it out, by a direct call.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0xf465c77e) takes calls only from EntryPoint v0.6 (0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789). It reads validity times and a signature from paymasterAndData, hashes the operation's fields, recovers the signer with ecrecover and compares it with verifyingSigner() 0xdca165eb20ebf84a9bcbfadb77e1e0cb63c4a52a, a constant in the code. On a mismatch it returns 1 as the authorizer in validationData, and the EntryPoint refuses the operation. This runs in the validation phase of handleOps, which a bundler sends, so the key's own code cannot have run first and cannot vouch: no-vouch. The losers are the wallet users, who don't hold the key, and the operator, whose service stops. The address is not a proxy. The owner 0xdca165eb20ebf84a9bcbfadb77e1e0cb63c4a52a withdraws the deposit with withdrawTo, checked on msg.sender. transferOwnership does not change the key. The owner is the same account as the key today, so its own later calls as owner keep working.

### Checks

- eth_getCode at block 26,690,000: 6,968 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xdca165eb20ebf84a9bcbfadb77e1e0cb63c4a52a
- Sourcify and Etherscan for 0x91ccb758ac2054dce5c1453d914c2152a473ea58: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- The key's account has nonce 65 and an EIP-7702 delegation at the block; the owner has nonce 65.
- It has a deposit but no UserOperationEvent names it: it has sponsored nothing yet. Any operation that carries a signature of the key can draw on that deposit.
- With a test key put in the constant's place, an operation signed by the test key passes, so the constant is what the signature is compared with.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade, a fixed gas amount for the recovery.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-23: read for #4919: the decompiled code, and calls at the block. Filed as no-vouch, the label the lead chose on #4919.
- 2026-12-24: confirmed for #4991 by a reader outside the finder's sessions: facts and checks re-read at the block, the decompiled or verified code read for any function that writes the key, and the path read as ERC-4337 validation only.
