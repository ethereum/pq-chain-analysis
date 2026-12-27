---
id: verifyingpaymaster-2207649c-fixed-signer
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
  address: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  name: VerifyingPaymaster
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x2207649c7b4108282fb94b438fd40c5d115bb76a#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xa4c4b76340c293ea5787da9ce9a55c14c5f00677'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Before the signing key's account takes real code, deploy a paymaster with a new key and move the deposit there with withdrawTo.
evidence_level: source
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
  note: "tools/verify_card.py, another model, from --prepare: Key fixed (immutable set only in the constructor); checks re-run at the block show the signature decides validation, and it runs only in ERC-4337 validation, so no-vouch holds."
  claims: "e85fdee718a1ddc5451547a96e527b5da2d93b728c498e86fbc965bb59b1fd3f"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Key is set in the constructor with no setter: four absent-selector checks pass; only a new deployment replaces it, so unfixed: no-vouch holds (ruling of #5704)."
  claims: "0b7e153ba9795c76466ee4b33be4cefdab6f7d0c50e27e515d9a23fafa5e79f7"
related: []
unfixed: no-vouch
checks:
- id: signer
  call: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  fn: verifyingSigner()(address)
  is: '0x44b36975558f9dd9b993cf1a6bac13f7418dac2c'
  says: the paymaster names the one key whose signature it takes
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: recover
  source: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  file: contracts/samples/VerifyingPaymaster.sol
  line: 83
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: the signer the paymaster recovers must be that key; another one reports a failed signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: constant
  source: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  file: contracts/samples/VerifyingPaymaster.sol
  line: 25
  has: address public immutable verifyingSigner;
  says: the key is an immutable of the code
  for:
  - evidence-2
  - justification
  - action
  - notes
- id: ctor
  source: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  file: contracts/samples/VerifyingPaymaster.sol
  line: 32
  has: verifyingSigner = _verifyingSigner;
  says: only the constructor sets it
  for:
  - evidence-2
  - justification
  - notes
- id: gate
  source: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  file: contracts/core/BasePaymaster.sol
  line: 149
  has: require(msg.sender == address(entryPoint), "Sender not EntryPoint");
  says: only the EntryPoint calls the validation, in a bundler's transaction
  for:
  - what
  - notes
- id: sponsored
  tx: '0x7ccae95a4fc7dcbc68accb571257167c6a12afe2a056ed3cdf0c707e47b00496'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a wallet operation was sponsored with a signature of that key
  for:
  - what
  - evidence-1
  - notes
- id: tampered
  call: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  data: '0x52b7512c0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003a1e897ccbf1be225deb5631b5e1e7c6ee6fdea80000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000001449c00000000000000000000000000011be8000000000000000000000000000000000000000000000000000000000001109b0000000000000000000000001125f1ad0000000000000000000000001125f1ad00000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a447e1da2a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ae78736cd615f374d3085123a210448e74fc639300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000417658210b2e72b38a439565a33558e1d95739610000000000000000000000000000000000000000000000000015c14062b4df4c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b52207649c7b4108282fb94b438fd40c5d115bb76a00000000000000000000000000011170000000000000000000000000000d0000000000000000000000000000000000000000000000000000000000006a631968000000000000000000000000000000000000000000000000000000006a630b589a5551a24dee0ea0453662f7c3ca8557bbfcd23f9cd61e8d99e09304df2f31f17af59c53676ad051e4a9e4c9fdd6170ef01ed5a413ffd4279647a15e3ada03551c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  at: 25600922
  is: '0x000000000000000000000000000000000000000000000000000000000000004000006a630b5800006a63196800000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: one block before that operation, with one bit of the key's signature changed, the paymaster reports a failed signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: real
  call: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  data: '0x52b7512c0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003a1e897ccbf1be225deb5631b5e1e7c6ee6fdea80000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000001449c00000000000000000000000000011be8000000000000000000000000000000000000000000000000000000000001109b0000000000000000000000001125f1ad0000000000000000000000001125f1ad00000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a447e1da2a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ae78736cd615f374d3085123a210448e74fc639300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000417658210b2e72b38a439565a33558e1d95739610000000000000000000000000000000000000000000000000015c14062b4df4c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b52207649c7b4108282fb94b438fd40c5d115bb76a00000000000000000000000000011170000000000000000000000000000d0000000000000000000000000000000000000000000000000000000000006a631968000000000000000000000000000000000000000000000000000000006a630b589a5551a24dee0ea0453662f7c3ca8557bbfcd23f9cd61e8d99e09304df2f31f17af59c53676ad051e4a9e4c9fdd7170ef01ed5a413ffd4279647a15e3ada03551c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  at: 25600922
  is: '0x000000000000000000000000000000000000000000000000000000000000004000006a630b5800006a63196800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the same call with the key's real signature passes
  for:
  - evidence-1
  - notes
- id: take
  call: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  data: '0x205c2878000000000000000000000000a4c4b76340c293ea5787da9ce9a55c14c5f00677000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: 0x
  from: '0xa4c4b76340c293ea5787da9ce9a55c14c5f00677'
  says: the owner takes the EntryPoint deposit out by a direct call
  for:
  - whose
  - action
  - evidence-3
  - notes
- id: take-other
  call: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  data: '0x205c2878000000000000000000000000a4c4b76340c293ea5787da9ce9a55c14c5f00677000000000000000000000000000000000000000000000000000000e8d4a51000'
  reverts_with: '0x118cdaa7'
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can
  for:
  - whose
  - notes
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  is: '5750473588587255'
  says: its deposit at the EntryPoint
  for:
  - evidence-3
  - notes
- id: owner
  call: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  fn: owner()(address)
  is: '0xa4c4b76340c293ea5787da9ce9a55c14c5f00677'
  says: its owner
  for:
  - action
  - notes
- id: signer-code
  code: '0x44b36975558f9dd9b993cf1a6bac13f7418dac2c'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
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
- id: no-setter-1
  selector: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner function
  for:
  - notes
- id: no-setter-2
  selector: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  fn: updateVerifyingSigner(address)
  absent: true
  says: the code has no updateVerifyingSigner function
  for:
  - notes
- id: no-setter-3
  selector: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  fn: updateSigner(address)
  absent: true
  says: the code has no updateSigner function
  for:
  - notes
- id: no-setter-4
  selector: '0x2207649c7b4108282fb94b438fd40c5d115bb76a'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - notes
---

## What happens

This paymaster pays gas for wallet operations that one fixed key signed. If that key's account takes real code, none passes and wallet users lose the free gas. The check runs in a bundler's validation, where the key can't vouch, and no function replaces the key. Users can pay their own gas.

## Evidence

- [A sponsored operation](https://etherscan.io/tx/0x7ccae95a4fc7dcbc68accb571257167c6a12afe2a056ed3cdf0c707e47b00496) passed with the key's signature; with one bit of it changed, the paymaster reports a failed signature.
- The [verified source](https://etherscan.io/address/0x2207649c7b4108282fb94b438fd40c5d115bb76a#code) keeps the key as a constant, [0x44b3…ac2c](https://etherscan.io/address/0x44b36975558f9dd9b993cf1a6bac13f7418dac2c), and no function sets another.
- It has [0.0058 ETH deposited](https://etherscan.io/address/0x0000000071727de22e5e9d8baf0edac6f37da032#readContract) at the EntryPoint for sponsoring; only the owner can take it out, by a direct call.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0x52b7512c) takes calls only from EntryPoint v0.7 (0x0000000071727de22e5e9d8baf0edac6f37da032). It reads validity times and a signature from paymasterAndData, hashes the operation's fields, recovers the signer with ecrecover and compares it with verifyingSigner() 0x44b36975558f9dd9b993cf1a6bac13f7418dac2c, an immutable set in the constructor. On a mismatch it returns 1 as the authorizer in validationData, and the EntryPoint refuses the operation. This runs in the validation phase of handleOps, which a bundler sends, so the key's own code cannot have run first and cannot vouch: no-vouch. The losers are the wallet users, who don't hold the key, and the operator, whose service stops. The address is not a proxy. The owner 0xa4c4b76340c293ea5787da9ce9a55c14c5f00677 withdraws the deposit with withdrawTo, checked on msg.sender. transferOwnership does not change the key.

### Checks

- eth_getCode at block 26,690,000: 5,220 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xa4c4b76340c293ea5787da9ce9a55c14c5f00677
- Sourcify for 0x2207649c7b4108282fb94b438fd40c5d115bb76a: verified, name VerifyingPaymaster
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- The key's account has nonce 0 and no code at the block; the owner has nonce 33, an EIP-7702 delegation.
- Sponsored operations so far (UserOperationEvent logs to block 26,690,000): 12 transactions, the last in block 25,601,011.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade, a fixed gas amount for the recovery.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-23: read for #4919: the source, and calls at the block. Filed as no-vouch, the label the lead chose on #4919.
- 2026-12-24: confirmed for #4991 by a reader outside the finder's sessions: facts and checks re-read at the block, the decompiled or verified code read for any function that writes the key, and the path read as ERC-4337 validation only.
- 2026-12-27: stays no-vouch under the census ruling of #5704: the key is fixed in code and no setter selector is in the contract (checked); only a new deployment replaces it.
