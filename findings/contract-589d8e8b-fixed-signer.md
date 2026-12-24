---
id: contract-589d8e8b-fixed-signer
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
  address: '0x589d8e8bb1a85cf87c53ce18f6c63ed66714264e'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/0c44a3033da83cfdd214ad12c5856329c9eda4028c46453b733d0ba503cc4fd7.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xb01cb7b64bbcb0e00f349968b2d7cc426f0bce4a'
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
  claims: "32a46b1b71126474acc2c1cdbaf78d9f1fef676679a23ba7e7ea5f29a1b5f5d2"
related: []
unfixed: no-vouch
checks:
- id: signer
  call: '0x589d8e8bb1a85cf87c53ce18f6c63ed66714264e'
  fn: verifyingSigner()(address)
  is: '0xc8a3307505009d1c013b55f4ce90934cea0c6d1d'
  says: the paymaster names the one key whose signature it takes
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: constant
  bytecode: '0x589d8e8bb1a85cf87c53ce18f6c63ed66714264e'
  has: 7f000000000000000000000000c8a3307505009d1c013b55f4ce90934cea0c6d1d
  says: the key is a constant written into the code
  for:
  - evidence-2
  - justification
  - action
  - notes
- id: no-setter
  selector: '0x589d8e8bb1a85cf87c53ce18f6c63ed66714264e'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner function
  for:
  - evidence-2
  - justification
  - notes
- id: sponsored
  tx: '0x57881cda435feff29dd9d35f2074888e088b7504f8250f58e503fa973b0e1ce8'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a wallet operation was sponsored with a signature of that key
  for:
  - what
  - evidence-1
  - notes
- id: tampered
  call: '0x589d8e8bb1a85cf87c53ce18f6c63ed66714264e'
  data: '0xf465c77e0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005df1355618e75fea49507bbd00e4491c16285d430000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000d21c300000000000000000000000000000000000000000000000000000000000587d3000000000000000000000000000000000000000000000000000000000000d14800000000000000000000000000000000000000000000000000000006fa0526420000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000000000589406cc6185a346906296840746125a0e449764545fbfb9cf000000000000000000000000c8a3307505009d1c013b55f4ce90934cea0c6d1d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000095589d8e8bb1a85cf87c53ce18f6c63ed66714264e00000000000000000000000000000000000000000000000000000000deadbeef000000000000000000000000000000000000000000000000000000000000123478b99daf1304b35a2ee83480e3236e5fd27a018bf9e60b950c525c65619665f572f472d8bd6d37f0bbad3032c5847f5e0a48bfba6111adef7546f7cc0e4ee68e1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  at: 18827647
  is: '0x00000000000000000000000000000000000000000000000000000000000000400000000012340000deadbeef00000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: one block before that operation, with one bit of the key's signature changed, the paymaster reports a failed signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: real
  call: '0x589d8e8bb1a85cf87c53ce18f6c63ed66714264e'
  data: '0xf465c77e0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005df1355618e75fea49507bbd00e4491c16285d430000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000d21c300000000000000000000000000000000000000000000000000000000000587d3000000000000000000000000000000000000000000000000000000000000d14800000000000000000000000000000000000000000000000000000006fa0526420000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000000000589406cc6185a346906296840746125a0e449764545fbfb9cf000000000000000000000000c8a3307505009d1c013b55f4ce90934cea0c6d1d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000095589d8e8bb1a85cf87c53ce18f6c63ed66714264e00000000000000000000000000000000000000000000000000000000deadbeef000000000000000000000000000000000000000000000000000000000000123478b99daf1304b35a2ee83480e3236e5fd27a018bf9e60b950c525c65619665f572f472d8bd6d37f0bbad3032c5857f5e0a48bfba6111adef7546f7cc0e4ee68e1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  at: 18827647
  is: '0x00000000000000000000000000000000000000000000000000000000000000400000000012340000deadbeef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the same call with the key's real signature passes
  for:
  - evidence-1
  - notes
- id: take
  call: '0x589d8e8bb1a85cf87c53ce18f6c63ed66714264e'
  data: '0x205c2878000000000000000000000000b01cb7b64bbcb0e00f349968b2d7cc426f0bce4a000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: 0x
  from: '0xb01cb7b64bbcb0e00f349968b2d7cc426f0bce4a'
  says: the owner takes the EntryPoint deposit out by a direct call
  for:
  - whose
  - action
  - evidence-3
  - notes
- id: take-other
  call: '0x589d8e8bb1a85cf87c53ce18f6c63ed66714264e'
  data: '0x205c2878000000000000000000000000b01cb7b64bbcb0e00f349968b2d7cc426f0bce4a000000000000000000000000000000000000000000000000000000e8d4a51000'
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
  - '0x589d8e8bb1a85cf87c53ce18f6c63ed66714264e'
  is: '643840668875030366'
  says: its deposit at the EntryPoint
  for:
  - evidence-3
  - notes
- id: owner
  call: '0x589d8e8bb1a85cf87c53ce18f6c63ed66714264e'
  fn: owner()(address)
  is: '0xb01cb7b64bbcb0e00f349968b2d7cc426f0bce4a'
  says: its owner
  for:
  - action
  - notes
- id: signer-code
  code: '0xc8a3307505009d1c013b55f4ce90934cea0c6d1d'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x589d8e8bb1a85cf87c53ce18f6c63ed66714264e'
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

- [A sponsored operation](https://etherscan.io/tx/0x57881cda435feff29dd9d35f2074888e088b7504f8250f58e503fa973b0e1ce8) passed with the key's signature; with one bit of it changed, the paymaster reports a failed signature.
- The [decompiled code](code/0c44a3033da83cfdd214ad12c5856329c9eda4028c46453b733d0ba503cc4fd7.sol) has the key as a constant, [0xc8a3…6d1d](https://etherscan.io/address/0xc8a3307505009d1c013b55f4ce90934cea0c6d1d), and no function sets another.
- It has [0.6438 ETH deposited](https://etherscan.io/address/0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789#readContract) at the EntryPoint for sponsoring; only the owner can take it out, by a direct call.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0xf465c77e) takes calls only from EntryPoint v0.6 (0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789). It reads validity times and a signature from paymasterAndData, hashes the operation's fields, recovers the signer with ecrecover and compares it with verifyingSigner() 0xc8a3307505009d1c013b55f4ce90934cea0c6d1d, a constant in the code. On a mismatch it returns 1 as the authorizer in validationData, and the EntryPoint refuses the operation. This runs in the validation phase of handleOps, which a bundler sends, so the key's own code cannot have run first and cannot vouch: no-vouch. The losers are the wallet users, who don't hold the key, and the operator, whose service stops. The address is not a proxy. The owner 0xb01cb7b64bbcb0e00f349968b2d7cc426f0bce4a withdraws the deposit with withdrawTo, checked on msg.sender. transferOwnership does not change the key.

### Checks

- eth_getCode at block 26,690,000: 4,528 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xb01cb7b64bbcb0e00f349968b2d7cc426f0bce4a
- Sourcify and Etherscan for 0x589d8e8bb1a85cf87c53ce18f6c63ed66714264e: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- The key's account has nonce 98 and no code at the block; the owner has nonce 34.
- Sponsored operations so far (UserOperationEvent logs to block 26,690,000): 6 transactions, the last in block 19,220,021.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade, a fixed gas amount for the recovery.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-23: read for #4919: the decompiled code, and calls at the block. Filed as no-vouch, the label the lead chose on #4919.
- 2026-12-24: confirmed for #4991 by a reader outside the finder's sessions: facts and checks re-read at the block, the decompiled or verified code read for any function that writes the key, and the path read as ERC-4337 validation only.
