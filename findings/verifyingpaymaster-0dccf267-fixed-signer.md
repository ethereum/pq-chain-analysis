---
id: verifyingpaymaster-0dccf267-fixed-signer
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
  address: '0x0dccf2671cdbfbf41ca28bc34acb538e13f22d7f'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x0dccf2671cdbfbf41ca28bc34acb538e13f22d7f#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x0628918b6bcff0376ac0ffc01f9ed3705affb6be'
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
  note: "tools/verify_card.py, another model, from --prepare: Key fixed (immutable set only in the constructor); checks re-run at the block show the signature decides validation, and it runs only in ERC-4337 validation, so no-vouch holds."
  claims: "c3866332f5ce4c5baeb5080256e6b51f7883480c1aa72ae1caca6d0b2eab4e60"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts now match the node: Similar Match only, so bytecode and no name. same-code checks hash both codes equal with the two signer words zeroed, so the twin's source lines hold here."
  claims: "04c9e7b56c4f2a9a4af3fb654c0539d0676f39ca8671f83830366d498d6b7844"
related: []
unfixed: no-vouch
checks:
- id: signer
  call: '0x0dccf2671cdbfbf41ca28bc34acb538e13f22d7f'
  fn: verifyingSigner()(address)
  is: '0x0628918b6bcff0376ac0ffc01f9ed3705affb6be'
  says: the paymaster names the one key whose signature it takes
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: recover
  source: "0x23cceb4484ea388b9abe58c0eacbb707afac894a"
  file: contracts/samples/VerifyingPaymaster.sol
  line: 91
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: the signer the paymaster recovers must be that key; another one reports a failed signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: constant
  source: "0x23cceb4484ea388b9abe58c0eacbb707afac894a"
  file: contracts/samples/VerifyingPaymaster.sol
  line: 23
  has: address public immutable verifyingSigner;
  says: the key is an immutable of the code
  for:
  - evidence-2
  - justification
  - action
  - notes
- id: ctor
  source: "0x23cceb4484ea388b9abe58c0eacbb707afac894a"
  file: contracts/samples/VerifyingPaymaster.sol
  line: 30
  has: verifyingSigner = _verifyingSigner;
  says: only the constructor sets it
  for:
  - evidence-2
  - justification
  - notes
- id: gate
  source: "0x23cceb4484ea388b9abe58c0eacbb707afac894a"
  file: contracts/core/BasePaymaster.sol
  line: 110
  has: require(msg.sender == address(entryPoint), "Sender not EntryPoint");
  says: only the EntryPoint calls the validation, in a bundler's transaction
  for:
  - what
  - notes
- id: other-key
  call: '0x0dccf2671cdbfbf41ca28bc34acb538e13f22d7f'
  data: '0xf465c77e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004010203040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000950dccf2671cdbfbf41ca28bc34acb538e13f22d7f0000000000000000000000000000000000000000000000000000ffffffffffff00000000000000000000000000000000000000000000000000000000000000009159021251202f87d6089432e1d3fbf8200eee03bfa9c073d2943d95ba79ed7d5f03d95ebf972ddf01148c618be2d82ecca781af63d1dc88db9ae131da50b7be1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000040000000000000ffffffffffff00000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: an operation signed by another key gets a failed signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: take
  call: '0x0dccf2671cdbfbf41ca28bc34acb538e13f22d7f'
  data: '0x205c28780000000000000000000000000628918b6bcff0376ac0ffc01f9ed3705affb6be000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: 0x
  from: '0x0628918b6bcff0376ac0ffc01f9ed3705affb6be'
  says: the owner takes the EntryPoint deposit out by a direct call
  for:
  - whose
  - action
  - evidence-3
  - notes
- id: take-other
  call: '0x0dccf2671cdbfbf41ca28bc34acb538e13f22d7f'
  data: '0x205c28780000000000000000000000000628918b6bcff0376ac0ffc01f9ed3705affb6be000000000000000000000000000000000000000000000000000000e8d4a51000'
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
  - '0x0dccf2671cdbfbf41ca28bc34acb538e13f22d7f'
  is: '6000000000000000'
  says: its deposit at the EntryPoint
  for:
  - evidence-3
  - notes
- id: owner
  call: '0x0dccf2671cdbfbf41ca28bc34acb538e13f22d7f'
  fn: owner()(address)
  is: '0x0628918b6bcff0376ac0ffc01f9ed3705affb6be'
  says: its owner, the same account as the signing key
  for:
  - action
  - notes
- id: signer-code
  code: '0x0628918b6bcff0376ac0ffc01f9ed3705affb6be'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x0dccf2671cdbfbf41ca28bc34acb538e13f22d7f'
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
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000000dccf2671cdbfbf41ca28bc34acb538e13f22d7f000000000000000000000000000000000000000000000000000000000000013f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c820000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xeaddd321fb01cd4161a2eb684a87b653dc5cc8bc387b3662890f743eca634cd1"
  says: "this contract's code, its 2 immutable words zeroed, hashes to this"
  for: [action, evidence-1, evidence-2, justification, notes, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000023cceb4484ea388b9abe58c0eacbb707afac894a000000000000000000000000000000000000000000000000000000000000013f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c820000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xeaddd321fb01cd4161a2eb684a87b653dc5cc8bc387b3662890f743eca634cd1"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [action, evidence-1, evidence-2, justification, notes, what]
---

## What happens

This paymaster pays gas for wallet operations that one fixed key signed. If that key's account takes real code, none passes and wallet users lose the free gas. The check runs in a bundler's validation, where the key can't vouch, and no function replaces the key. Users can pay their own gas.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x23cceb4484ea388b9abe58c0eacbb707afac894a#code) recovers the signer of the sponsorship and reports a failed signature unless it is that key.
- The [source](https://etherscan.io/address/0x23cceb4484ea388b9abe58c0eacbb707afac894a#code), verified for a contract with the same code, keeps the key as a constant, [0x0628…b6be](https://etherscan.io/address/0x0628918b6bcff0376ac0ffc01f9ed3705affb6be), and no function sets another.
- It has [0.006 ETH deposited](https://etherscan.io/address/0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789#readContract) at the EntryPoint for sponsoring; only the owner can take it out, by a direct call.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0xf465c77e) takes calls only from EntryPoint v0.6 (0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789). It reads validity times and a signature from paymasterAndData, hashes the operation's fields, recovers the signer with ecrecover and compares it with verifyingSigner() 0x0628918b6bcff0376ac0ffc01f9ed3705affb6be, an immutable set in the constructor. On a mismatch it returns 1 as the authorizer in validationData, and the EntryPoint refuses the operation. This runs in the validation phase of handleOps, which a bundler sends, so the key's own code cannot have run first and cannot vouch: no-vouch. The losers are the wallet users, who don't hold the key, and the operator, whose service stops. The address is not a proxy. The owner 0x0628918b6bcff0376ac0ffc01f9ed3705affb6be withdraws the deposit with withdrawTo, checked on msg.sender. transferOwnership does not change the key. The owner is the same account as the key today, so its own later calls as owner keep working.

### Checks

- eth_getCode at block 26,690,000: 5,540 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x0628918b6bcff0376ac0ffc01f9ed3705affb6be
- Etherscan shows source for this address only as a Similar Match of 0x23cceb4484ea388b9abe58c0eacbb707afac894a, which is verified. The two codes are the same but for two immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- The key's account has nonce 4 and no code at the block; the owner has nonce 4.
- It has a deposit but no UserOperationEvent names it: it has sponsored nothing yet. Any operation that carries a signature of the key can draw on that deposit.
- With a test key put in the constant's place, an operation signed by the test key passes, so the constant is what the signature is compared with.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade, a fixed gas amount for the recovery.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-23: read for #4919: the source, and calls at the block. Filed as no-vouch, the label the lead chose on #4919.
- 2026-12-24: confirmed for #4991 by a reader outside the finder's sessions: facts and checks re-read at the block, the decompiled or verified code read for any function that writes the key, and the path read as ERC-4337 validation only.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
