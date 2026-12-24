---
id: contract-494ca978-fixed-signer
format: 2
title: Wallets lose this gas sponsor once its fixed signing key has real code
status: candidate
severity: INFORMATIONAL
justification: Each sponsored operation needs one fixed key's signature; with real code there, none passes and no function replaces
  it.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-23
block: 26690000
contract:
  address: '0x494ca978f55dcd22a2ba706036e2b55c9c5cac9a'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/bd3365a0db2d3d37a1c50a77f04b071f4bb51a84f760fa7641c2e4b042f304cd.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601'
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
reviews: []
related:
- contract-a91f07f8-fixed-signer
unfixed: no-vouch
checks:
- id: signer
  call: '0x494ca978f55dcd22a2ba706036e2b55c9c5cac9a'
  fn: signer()(address)
  is: '0xec825984e53c966a99af8bb4b4fe39d84d851649'
  says: the paymaster names the one key whose signature it takes
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: constant
  bytecode: '0x494ca978f55dcd22a2ba706036e2b55c9c5cac9a'
  has: 7f000000000000000000000000ec825984e53c966a99af8bb4b4fe39d84d851649
  says: the key is a constant written into the code
  for:
  - evidence-2
  - justification
  - action
  - notes
- id: no-setter
  selector: '0x494ca978f55dcd22a2ba706036e2b55c9c5cac9a'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner function
  for:
  - evidence-2
  - justification
  - notes
- id: other-key
  call: '0x494ca978f55dcd22a2ba706036e2b55c9c5cac9a'
  data: '0x52b7512c0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000401020304000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000081494ca978f55dcd22a2ba706036e2b55c9c5cac9a000000000000000000000000000186a0000000000000000000000000000186a0ffffffffffff00000000000062eac1054de3c93d6225194e7ea6e0e0202277267c71c2de57dee027cf1464ad01e37ff7bc2aac13d106c01e22cad7839c612f928bffb632f472cafcd67f662c1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000040000000000000ffffffffffff00000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  override:
    '0x494ca978f55dcd22a2ba706036e2b55c9c5cac9a':
      stateDiff:
        '0xe008c987436f9fcf7b9e1d3dc389ebf5d36507bb0bea55095bb2c9892cf6b5ef': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: an operation signed by another key gets a failed signature, also from an allowed bundler
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: take
  call: '0x494ca978f55dcd22a2ba706036e2b55c9c5cac9a'
  data: '0x205c28780000000000000000000000008c5ee3f90ca6d24ed2e2c1817f0caee89e521601000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: 0x
  from: '0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601'
  says: the owner takes the EntryPoint deposit out by a direct call
  for:
  - whose
  - action
  - evidence-3
  - notes
- id: take-other
  call: '0x494ca978f55dcd22a2ba706036e2b55c9c5cac9a'
  data: '0x205c28780000000000000000000000008c5ee3f90ca6d24ed2e2c1817f0caee89e521601000000000000000000000000000000000000000000000000000000e8d4a51000'
  reverts_with: '0x118cdaa7'
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can
  for:
  - whose
  - notes
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0x494ca978f55dcd22a2ba706036e2b55c9c5cac9a'
  is: '100000000000000000'
  says: its deposit at the EntryPoint
  for:
  - evidence-3
  - notes
- id: owner
  call: '0x494ca978f55dcd22a2ba706036e2b55c9c5cac9a'
  fn: owner()(address)
  is: '0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601'
  says: its owner
  for:
  - action
  - notes
- id: signer-code
  code: '0xec825984e53c966a99af8bb4b4fe39d84d851649'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x494ca978f55dcd22a2ba706036e2b55c9c5cac9a'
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

- The [paymaster](https://etherscan.io/address/0x494ca978f55dcd22a2ba706036e2b55c9c5cac9a#code) reports a failed signature for an operation that another key signed; run as a call at the block.
- The [decompiled code](code/bd3365a0db2d3d37a1c50a77f04b071f4bb51a84f760fa7641c2e4b042f304cd.sol) has the key as a constant, [0xec82…1649](https://etherscan.io/address/0xec825984e53c966a99af8bb4b4fe39d84d851649), and no function sets another.
- It has [0.1 ETH deposited](https://etherscan.io/address/0x4337084d9e255ff0702461cf8895ce9e3b5ff108#readContract) at the EntryPoint for sponsoring; only the owner can take it out, by a direct call.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0x52b7512c) takes calls only from EntryPoint v0.8 (0x4337084d9e255ff0702461cf8895ce9e3b5ff108). It reads validity times and a signature from paymasterAndData, hashes the operation's fields, recovers the signer with ecrecover and compares it with signer() 0xec825984e53c966a99af8bb4b4fe39d84d851649, a constant in the code. On a mismatch it returns 1 as the authorizer in validationData, and the EntryPoint refuses the operation. This runs in the validation phase of handleOps, which a bundler sends, so the key's own code cannot have run first and cannot vouch: no-vouch. The losers are the wallet users, who don't hold the key, and the operator, whose service stops. The address is not a proxy. The owner 0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601 withdraws the deposit with withdrawTo, checked on msg.sender. transferOwnership does not change the key.

### Checks

- eth_getCode at block 26,690,000: 4,377 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x8c5ee3f90ca6d24ed2e2c1817f0caee89e521601
- Sourcify and Etherscan for 0x494ca978f55dcd22a2ba706036e2b55c9c5cac9a: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- The key's account has nonce 0 and no code at the block; the owner has nonce 701.
- It has a deposit but no UserOperationEvent names it: it has sponsored nothing yet. Anyone can use it with a signature of the key.
- With a test key put in the constant's place, an operation signed by the test key passes, so the constant is what the signature is compared with.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade, a fixed gas amount for the recovery.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-23: read for #4919: the decompiled code, and calls at the block. Filed as no-vouch, the label the lead chose on #4919.
