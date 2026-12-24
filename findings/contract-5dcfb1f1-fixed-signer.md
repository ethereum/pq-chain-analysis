---
id: contract-5dcfb1f1-fixed-signer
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
  address: '0x5dcfb1f10a6940f82a08809037a84de4efd2c9c1'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/f642c04923ca50bab2e4cf968c1056ac037094acc3d4d7a2efa03fef85bb5618.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x39d89d06db954d36c84d9e3ea7997700f14cd76b'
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
  claims: "e452492dc96133847fd2841a1075315dfc2a872da965ef79e95b706d5abf6410"
related: []
unfixed: no-vouch
checks:
- id: signer
  call: '0x5dcfb1f10a6940f82a08809037a84de4efd2c9c1'
  fn: verifyingSigner()(address)
  is: '0x39d89d06db954d36c84d9e3ea7997700f14cd76b'
  says: the paymaster names the one key whose signature it takes
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: constant
  bytecode: '0x5dcfb1f10a6940f82a08809037a84de4efd2c9c1'
  has: 7f00000000000000000000000039d89d06db954d36c84d9e3ea7997700f14cd76b
  says: the key is a constant written into the code
  for:
  - evidence-2
  - justification
  - action
  - notes
- id: no-setter
  selector: '0x5dcfb1f10a6940f82a08809037a84de4efd2c9c1'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner function
  for:
  - evidence-2
  - justification
  - notes
- id: sponsored
  tx: '0xca3acc55e83b9460b4863441900bd55c741c4063e018cb66d7a14131329873e3'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a wallet operation was sponsored with a signature of that key
  for:
  - what
  - evidence-1
  - notes
- id: tampered
  call: '0x5dcfb1f10a6940f82a08809037a84de4efd2c9c1'
  data: '0xf465c77e000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000258d0740df4ca587b03674866a82ed6e8f369a300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000d21c300000000000000000000000000000000000000000000000000000000000587d3000000000000000000000000000000000000000000000000000000000000d14800000000000000000000000000000000000000000000000000000006fa0526420000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000000000589406cc6185a346906296840746125a0e449764545fbfb9cf00000000000000000000000039d89d06db954d36c84d9e3ea7997700f14cd76b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000955dcfb1f10a6940f82a08809037a84de4efd2c9c100000000000000000000000000000000000000000000000000000000deadbeef000000000000000000000000000000000000000000000000000000000000123436b9928bb5fae0819f8994ca71ae34326f97b26eaee2958b8e01ec7192ec66bc7bab4adc4c93b5d6c57ecb5c36b8e4374e47158d1982172121f6daf8341e76671c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  at: 18813034
  is: '0x00000000000000000000000000000000000000000000000000000000000000400000000012340000deadbeef00000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: one block before that operation, with one bit of the key's signature changed, the paymaster reports a failed signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: real
  call: '0x5dcfb1f10a6940f82a08809037a84de4efd2c9c1'
  data: '0xf465c77e000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000258d0740df4ca587b03674866a82ed6e8f369a300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000d21c300000000000000000000000000000000000000000000000000000000000587d3000000000000000000000000000000000000000000000000000000000000d14800000000000000000000000000000000000000000000000000000006fa0526420000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000000000589406cc6185a346906296840746125a0e449764545fbfb9cf00000000000000000000000039d89d06db954d36c84d9e3ea7997700f14cd76b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000955dcfb1f10a6940f82a08809037a84de4efd2c9c100000000000000000000000000000000000000000000000000000000deadbeef000000000000000000000000000000000000000000000000000000000000123436b9928bb5fae0819f8994ca71ae34326f97b26eaee2958b8e01ec7192ec66bc7bab4adc4c93b5d6c57ecb5c36b9e4374e47158d1982172121f6daf8341e76671c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  at: 18813034
  is: '0x00000000000000000000000000000000000000000000000000000000000000400000000012340000deadbeef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the same call with the key's real signature passes
  for:
  - evidence-1
  - notes
- id: take
  call: '0x5dcfb1f10a6940f82a08809037a84de4efd2c9c1'
  data: '0x205c287800000000000000000000000039d89d06db954d36c84d9e3ea7997700f14cd76b000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: 0x
  from: '0x39d89d06db954d36c84d9e3ea7997700f14cd76b'
  says: the owner takes the EntryPoint deposit out by a direct call
  for:
  - whose
  - action
  - evidence-3
  - notes
- id: take-other
  call: '0x5dcfb1f10a6940f82a08809037a84de4efd2c9c1'
  data: '0x205c287800000000000000000000000039d89d06db954d36c84d9e3ea7997700f14cd76b000000000000000000000000000000000000000000000000000000e8d4a51000'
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
  - '0x5dcfb1f10a6940f82a08809037a84de4efd2c9c1'
  is: '283888177717965500'
  says: its deposit at the EntryPoint
  for:
  - evidence-3
  - notes
- id: owner
  call: '0x5dcfb1f10a6940f82a08809037a84de4efd2c9c1'
  fn: owner()(address)
  is: '0x39d89d06db954d36c84d9e3ea7997700f14cd76b'
  says: its owner, the same account as the signing key
  for:
  - action
  - notes
- id: signer-code
  code: '0x39d89d06db954d36c84d9e3ea7997700f14cd76b'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x5dcfb1f10a6940f82a08809037a84de4efd2c9c1'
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

- [A sponsored operation](https://etherscan.io/tx/0xca3acc55e83b9460b4863441900bd55c741c4063e018cb66d7a14131329873e3) passed with the key's signature; with one bit of it changed, the paymaster reports a failed signature.
- The [decompiled code](code/f642c04923ca50bab2e4cf968c1056ac037094acc3d4d7a2efa03fef85bb5618.sol) has the key as a constant, [0x39d8…d76b](https://etherscan.io/address/0x39d89d06db954d36c84d9e3ea7997700f14cd76b), and no function sets another.
- It has [0.2839 ETH deposited](https://etherscan.io/address/0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789#readContract) at the EntryPoint for sponsoring; only the owner can take it out, by a direct call.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0xf465c77e) takes calls only from EntryPoint v0.6 (0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789). It reads validity times and a signature from paymasterAndData, hashes the operation's fields, recovers the signer with ecrecover and compares it with verifyingSigner() 0x39d89d06db954d36c84d9e3ea7997700f14cd76b, a constant in the code. On a mismatch it returns 1 as the authorizer in validationData, and the EntryPoint refuses the operation. This runs in the validation phase of handleOps, which a bundler sends, so the key's own code cannot have run first and cannot vouch: no-vouch. The losers are the wallet users, who don't hold the key, and the operator, whose service stops. The address is not a proxy. The owner 0x39d89d06db954d36c84d9e3ea7997700f14cd76b withdraws the deposit with withdrawTo, checked on msg.sender. transferOwnership does not change the key. The owner is the same account as the key today, so its own later calls as owner keep working.

### Checks

- eth_getCode at block 26,690,000: 4,653 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x39d89d06db954d36c84d9e3ea7997700f14cd76b
- Sourcify and Etherscan for 0x5dcfb1f10a6940f82a08809037a84de4efd2c9c1: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- The key's account has nonce 17 and no code at the block; the owner has nonce 17.
- Sponsored operations so far (UserOperationEvent logs to block 26,690,000): 2 transactions, the last in block 18,813,041.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade, a fixed gas amount for the recovery.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-23: read for #4919: the decompiled code, and calls at the block. Filed as no-vouch, the label the lead chose on #4919.
- 2026-12-24: confirmed for #4991 by a reader outside the finder's sessions: facts and checks re-read at the block, the decompiled or verified code read for any function that writes the key, and the path read as ERC-4337 validation only.
