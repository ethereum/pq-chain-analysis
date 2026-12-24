---
id: contract-4b98f62d-fixed-signer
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
  address: '0x4b98f62d0541f6084a3d7f46756c1464a5dea212'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/30f0297380758b5db1cbaf442614a32a2ac733335e2930d0d4be86b1040c0961.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x0026bee4d478a2629317f0c18ab384c93c35eb28'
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
  claims: "504f4a784ef4d8b5a0fbf66e37238a62e10882fb6621440102c3ec502e50ebc7"
related: []
unfixed: no-vouch
checks:
- id: signer
  call: '0x4b98f62d0541f6084a3d7f46756c1464a5dea212'
  fn: verifyingSigner()(address)
  is: '0x0026bee4d478a2629317f0c18ab384c93c35eb28'
  says: the paymaster names the one key whose signature it takes
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: constant
  bytecode: '0x4b98f62d0541f6084a3d7f46756c1464a5dea212'
  has: 7f0000000000000000000000000026bee4d478a2629317f0c18ab384c93c35eb28
  says: the key is a constant written into the code
  for:
  - evidence-2
  - justification
  - action
  - notes
- id: no-setter
  selector: '0x4b98f62d0541f6084a3d7f46756c1464a5dea212'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner function
  for:
  - evidence-2
  - justification
  - notes
- id: other-key
  call: '0x4b98f62d0541f6084a3d7f46756c1464a5dea212'
  data: '0x52b7512c00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004010203040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b54b98f62d0541f6084a3d7f46756c1464a5dea212000000000000000000000000000186a0000000000000000000000000000186a00000000000000000000000000000000000000000000000000000ffffffffffff0000000000000000000000000000000000000000000000000000000000000000caed338bf7d8e46b0ec4dd0e36cf3d895a30e33b3744bd4be866c879944cb7f4016b0a6729fd4ec8739feb656a6088b68f4e85e1a330b7c6016205663b91fabf1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000040000000000000ffffffffffff00000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: an operation signed by another key gets a failed signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: take
  call: '0x4b98f62d0541f6084a3d7f46756c1464a5dea212'
  data: '0x205c28780000000000000000000000000026bee4d478a2629317f0c18ab384c93c35eb28000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: 0x
  from: '0x0026bee4d478a2629317f0c18ab384c93c35eb28'
  says: the owner takes the EntryPoint deposit out by a direct call
  for:
  - whose
  - action
  - evidence-3
  - notes
- id: take-other
  call: '0x4b98f62d0541f6084a3d7f46756c1464a5dea212'
  data: '0x205c28780000000000000000000000000026bee4d478a2629317f0c18ab384c93c35eb28000000000000000000000000000000000000000000000000000000e8d4a51000'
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
  - '0x4b98f62d0541f6084a3d7f46756c1464a5dea212'
  is: '20400000000000000'
  says: its deposit at the EntryPoint
  for:
  - evidence-3
  - notes
- id: owner
  call: '0x4b98f62d0541f6084a3d7f46756c1464a5dea212'
  fn: owner()(address)
  is: '0x0026bee4d478a2629317f0c18ab384c93c35eb28'
  says: its owner, the same account as the signing key
  for:
  - action
  - notes
- id: signer-code
  code: '0x0026bee4d478a2629317f0c18ab384c93c35eb28'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x4b98f62d0541f6084a3d7f46756c1464a5dea212'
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

- The [paymaster](https://etherscan.io/address/0x4b98f62d0541f6084a3d7f46756c1464a5dea212#code) reports a failed signature for an operation that another key signed; run as a call at the block.
- The [decompiled code](code/30f0297380758b5db1cbaf442614a32a2ac733335e2930d0d4be86b1040c0961.sol) has the key as a constant, [0x0026…eb28](https://etherscan.io/address/0x0026bee4d478a2629317f0c18ab384c93c35eb28), and no function sets another.
- It has [0.0204 ETH deposited](https://etherscan.io/address/0x4337084d9e255ff0702461cf8895ce9e3b5ff108#readContract) at the EntryPoint for sponsoring; only the owner can take it out, by a direct call.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0x52b7512c) takes calls only from EntryPoint v0.8 (0x4337084d9e255ff0702461cf8895ce9e3b5ff108). It reads validity times and a signature from paymasterAndData, hashes the operation's fields, recovers the signer with ecrecover and compares it with verifyingSigner() 0x0026bee4d478a2629317f0c18ab384c93c35eb28, a constant in the code. On a mismatch it returns 1 as the authorizer in validationData, and the EntryPoint refuses the operation. This runs in the validation phase of handleOps, which a bundler sends, so the key's own code cannot have run first and cannot vouch: no-vouch. The losers are the wallet users, who don't hold the key, and the operator, whose service stops. The address is not a proxy. The owner 0x0026bee4d478a2629317f0c18ab384c93c35eb28 withdraws the deposit with withdrawTo, checked on msg.sender. transferOwnership does not change the key. The owner is the same account as the key today, so its own later calls as owner keep working.

### Checks

- eth_getCode at block 26,690,000: 7,569 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x0026bee4d478a2629317f0c18ab384c93c35eb28
- Sourcify and Etherscan for 0x4b98f62d0541f6084a3d7f46756c1464a5dea212: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- The key's account has nonce 4 and no code at the block; the owner has nonce 4.
- It has a deposit but no UserOperationEvent names it: it has sponsored nothing yet. Any operation that carries a signature of the key can draw on that deposit.
- With a test key put in the constant's place, an operation signed by the test key passes, so the constant is what the signature is compared with.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade, a fixed gas amount for the recovery.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-23: read for #4919: the decompiled code, and calls at the block. Filed as no-vouch, the label the lead chose on #4919.
- 2026-12-24: confirmed for #4991 by a reader outside the finder's sessions: facts and checks re-read at the block, the decompiled or verified code read for any function that writes the key, and the path read as ERC-4337 validation only.
