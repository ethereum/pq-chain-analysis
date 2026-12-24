---
id: contract-18346b4f-fixed-signer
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
  address: '0x18346b4f3dc3e1deeb142a00bfb5182bd90e187a'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/22feb2ef19644c8a0c9f3ab04ebe944c5426245a340185d4c0ab37b0e893493f.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xc18d6cd493b16a0fce3b24dd0f38eaf487ba7bc9'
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
  claims: "bb83c331b0d62f3a253cae19afbb9bdf6d123eea575e65297d7666af79f94996"
related: []
unfixed: no-vouch
checks:
- id: signer
  call: '0x18346b4f3dc3e1deeb142a00bfb5182bd90e187a'
  fn: verifyingSigner()(address)
  is: '0xc18d6cd493b16a0fce3b24dd0f38eaf487ba7bc9'
  says: the paymaster names the one key whose signature it takes
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: constant
  bytecode: '0x18346b4f3dc3e1deeb142a00bfb5182bd90e187a'
  has: 7f000000000000000000000000c18d6cd493b16a0fce3b24dd0f38eaf487ba7bc9
  says: the key is a constant written into the code
  for:
  - evidence-2
  - justification
  - action
  - notes
- id: no-setter
  selector: '0x18346b4f3dc3e1deeb142a00bfb5182bd90e187a'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner function
  for:
  - evidence-2
  - justification
  - notes
- id: sponsored
  tx: '0x8683a8a94536d9a88ae503c305894cd0bd660f3c78079380e0805b614dd963f3'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a wallet operation was sponsored with a signature of that key
  for:
  - what
  - evidence-1
  - notes
- id: tampered
  call: '0x18346b4f3dc3e1deeb142a00bfb5182bd90e187a'
  data: '0xf465c77e000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a31ae059d0b78a24e584800b76c42fd2ac73b65e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000d21c300000000000000000000000000000000000000000000000000000000000587d3000000000000000000000000000000000000000000000000000000000000d14800000000000000000000000000000000000000000000000000000006fa0526420000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000000000589406cc6185a346906296840746125a0e449764545fbfb9cf000000000000000000000000c18d6cd493b16a0fce3b24dd0f38eaf487ba7bc9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009518346b4f3dc3e1deeb142a00bfb5182bd90e187a00000000000000000000000000000000000000000000000000000000deadbeef00000000000000000000000000000000000000000000000000000000000012342b27442f60f316fb7e866131e02485415f13f82d0756c8e1b1963e582633a1a455c84761f020f353ae87aa6d7b15385a87816003255e9d0bf25cd025501484261b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  at: 18808181
  is: '0x00000000000000000000000000000000000000000000000000000000000000400000000012340000deadbeef00000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: one block before that operation, with one bit of the key's signature changed, the paymaster reports a failed signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: real
  call: '0x18346b4f3dc3e1deeb142a00bfb5182bd90e187a'
  data: '0xf465c77e000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a31ae059d0b78a24e584800b76c42fd2ac73b65e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000d21c300000000000000000000000000000000000000000000000000000000000587d3000000000000000000000000000000000000000000000000000000000000d14800000000000000000000000000000000000000000000000000000006fa0526420000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000000000589406cc6185a346906296840746125a0e449764545fbfb9cf000000000000000000000000c18d6cd493b16a0fce3b24dd0f38eaf487ba7bc9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009518346b4f3dc3e1deeb142a00bfb5182bd90e187a00000000000000000000000000000000000000000000000000000000deadbeef00000000000000000000000000000000000000000000000000000000000012342b27442f60f316fb7e866131e02485415f13f82d0756c8e1b1963e582633a1a455c84761f020f353ae87aa6d7b14385a87816003255e9d0bf25cd025501484261b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  at: 18808181
  is: '0x00000000000000000000000000000000000000000000000000000000000000400000000012340000deadbeef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the same call with the key's real signature passes
  for:
  - evidence-1
  - notes
- id: take
  call: '0x18346b4f3dc3e1deeb142a00bfb5182bd90e187a'
  data: '0x205c2878000000000000000000000000c18d6cd493b16a0fce3b24dd0f38eaf487ba7bc9000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: 0x
  from: '0xc18d6cd493b16a0fce3b24dd0f38eaf487ba7bc9'
  says: the owner takes the EntryPoint deposit out by a direct call
  for:
  - whose
  - action
  - evidence-3
  - notes
- id: take-other
  call: '0x18346b4f3dc3e1deeb142a00bfb5182bd90e187a'
  data: '0x205c2878000000000000000000000000c18d6cd493b16a0fce3b24dd0f38eaf487ba7bc9000000000000000000000000000000000000000000000000000000e8d4a51000'
  reverts_with: caller is not the owner
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can
  for:
  - whose
  - notes
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0x18346b4f3dc3e1deeb142a00bfb5182bd90e187a'
  is: '84631146137939250'
  says: its deposit at the EntryPoint
  for:
  - evidence-3
  - notes
- id: owner
  call: '0x18346b4f3dc3e1deeb142a00bfb5182bd90e187a'
  fn: owner()(address)
  is: '0xc18d6cd493b16a0fce3b24dd0f38eaf487ba7bc9'
  says: its owner, the same account as the signing key
  for:
  - action
  - notes
- id: signer-code
  code: '0xc18d6cd493b16a0fce3b24dd0f38eaf487ba7bc9'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x18346b4f3dc3e1deeb142a00bfb5182bd90e187a'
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

- [A sponsored operation](https://etherscan.io/tx/0x8683a8a94536d9a88ae503c305894cd0bd660f3c78079380e0805b614dd963f3) passed with the key's signature; with one bit of it changed, the paymaster reports a failed signature.
- The [decompiled code](code/22feb2ef19644c8a0c9f3ab04ebe944c5426245a340185d4c0ab37b0e893493f.sol) has the key as a constant, [0xc18d…7bc9](https://etherscan.io/address/0xc18d6cd493b16a0fce3b24dd0f38eaf487ba7bc9), and no function sets another.
- It has [0.0846 ETH deposited](https://etherscan.io/address/0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789#readContract) at the EntryPoint for sponsoring; only the owner can take it out, by a direct call.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0xf465c77e) takes calls only from EntryPoint v0.6 (0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789). It reads validity times and a signature from paymasterAndData, hashes the operation's fields, recovers the signer with ecrecover and compares it with verifyingSigner() 0xc18d6cd493b16a0fce3b24dd0f38eaf487ba7bc9, a constant in the code. On a mismatch it returns 1 as the authorizer in validationData, and the EntryPoint refuses the operation. This runs in the validation phase of handleOps, which a bundler sends, so the key's own code cannot have run first and cannot vouch: no-vouch. The losers are the wallet users, who don't hold the key, and the operator, whose service stops. The address is not a proxy. The owner 0xc18d6cd493b16a0fce3b24dd0f38eaf487ba7bc9 withdraws the deposit with withdrawTo, checked on msg.sender. transferOwnership does not change the key. The owner is the same account as the key today, so its own later calls as owner keep working.

### Checks

- eth_getCode at block 26,690,000: 4,653 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xc18d6cd493b16a0fce3b24dd0f38eaf487ba7bc9
- Sourcify and Etherscan for 0x18346b4f3dc3e1deeb142a00bfb5182bd90e187a: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- The key's account has nonce 8 and no code at the block; the owner has nonce 8.
- Sponsored operations so far (UserOperationEvent logs to block 26,690,000): 2 transactions, the last in block 18,808,203.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade, a fixed gas amount for the recovery.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-23: read for #4919: the decompiled code, and calls at the block. Filed as no-vouch, the label the lead chose on #4919.
- 2026-12-24: confirmed for #4991 by a reader outside the finder's sessions: facts and checks re-read at the block, the decompiled or verified code read for any function that writes the key, and the path read as ERC-4337 validation only.
