---
id: paypangeapaymaster-3f20c692-fixed-signer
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
  address: '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
  name: PayPangeaPaymaster
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d#code
  proxy_of: null
  copies: 27
  family: c24b5a05c34850eed31fc7c31f4a893f
  upgradeable: 'no'
  admin: '0xadb2bde70dbe503c0f497b1260a6c5024cfba10c'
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
  claims: "5e0e93e7ab60a53d42e541cc534eabf3349841d87f7aeb4fc4744f389d2f6837"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only family and copies changed: the address runs one of the six codes of study family c24b5a05c34850eed31fc7c31f4a893f, and the family's list has 27 addresses in use at the card's block, this one among them. Every other claim is as confirmed in #5016, and all checks re-ran ok at the block."
  claims: "d72e4e5107bc9385437e21ad2a8b72f9f4060d670ceb071f746135bfb9ce457d"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unfixed no-vouch holds: verifyingSigner is an immutable, no setter selector exists, and the check runs in bundler validation of someone else's operation."
  claims: "11500085b5d590fbe521222987bc405492a83493bb7fbda33f0d96f26ed91c68"
related: []
unfixed: no-vouch
checks:
- id: signer
  call: '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
  fn: verifyingSigner()(address)
  is: '0x89392f8f8fab48c5ad50138973964e94e682a04d'
  says: the paymaster names the one key whose signature it takes
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: recover
  source: '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
  file: lib/account-abstraction/contracts/samples/VerifyingPaymaster.sol
  line: 83
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: the signer the paymaster recovers must be that key; another one reports a failed signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: constant
  source: '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
  file: lib/account-abstraction/contracts/samples/VerifyingPaymaster.sol
  line: 25
  has: address public immutable verifyingSigner;
  says: the key is an immutable of the code
  for:
  - evidence-2
  - justification
  - action
  - notes
- id: ctor
  source: '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
  file: lib/account-abstraction/contracts/samples/VerifyingPaymaster.sol
  line: 32
  has: verifyingSigner = _verifyingSigner;
  says: only the constructor sets it
  for:
  - evidence-2
  - justification
  - notes
- id: gate
  source: '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
  file: lib/account-abstraction/contracts/core/BasePaymaster.sol
  line: 149
  has: require(msg.sender == address(entryPoint), "Sender not EntryPoint");
  says: only the EntryPoint calls the validation, in a bundler's transaction
  for:
  - what
  - notes
- id: sponsored
  tx: '0x50e0d01b15546f54a27eb61e267e9b3581b6e2aba3c483fa3c23561742ffe623'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a wallet operation was sponsored with a signature of that key
  for:
  - what
  - evidence-1
  - notes
- id: tampered
  call: '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
  data: '0x52b7512c0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009e35b2bba6bcf0a6cc301555e34665c599d5f1e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000927c00000000000000000000000000000eb38000000000000000000000000000000000000000000000000000000000000f12400000000000000000000000044c7656e0000000000000000000000006283b6310000000000000000000000000000000000000000000000000000000000000460000000000000000000000000000000000000000000000000000000000000054000000000000000000000000000000000000000000000000000000000000000580d117b68a7d440762222ab15a183bd6cfb6cf7575fbfb9cf000000000000000000000000d770d4aec280b140741ee2e10bc5125da9bddc3770f37eb95b19569ba3af505f9e4758ddf21f30c602f9a04c2222961a107a755f0000000000000000000000000000000000000000000000000000000000000000000000000000028447e1da2a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000adb2bde70dbe503c0f497b1260a6c5024cfba10c00000000000000000000000000000000000000000000000000000000000007d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000182ce7fe556624dff75fd2563678ac1c642f629e00000000000000000000000000000000000000000000000000000000000f3a70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b53f20c6921abd5b6c4a42bb9f44c6a70efa34558d000000000000000000000000000186a00000000000000000000000000000c350000000000000000000000000000000000000000000000000000000006a2156ac000000000000000000000000000000000000000000000000000000006a2152ec47987292f430f1d43d29f02dc463a8d38791c69077092dddd40eeed999181dab05e9cc257b8e6bb04ff7e522d0274c1862e13d1d3049a05046e350934aa45aff1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  at: 25243426
  is: '0x000000000000000000000000000000000000000000000000000000000000004000006a2152ec00006a2156ac00000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: one block before that operation, with one bit of the key's signature changed, the paymaster reports a failed signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: real
  call: '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
  data: '0x52b7512c0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009e35b2bba6bcf0a6cc301555e34665c599d5f1e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000927c00000000000000000000000000000eb38000000000000000000000000000000000000000000000000000000000000f12400000000000000000000000044c7656e0000000000000000000000006283b6310000000000000000000000000000000000000000000000000000000000000460000000000000000000000000000000000000000000000000000000000000054000000000000000000000000000000000000000000000000000000000000000580d117b68a7d440762222ab15a183bd6cfb6cf7575fbfb9cf000000000000000000000000d770d4aec280b140741ee2e10bc5125da9bddc3770f37eb95b19569ba3af505f9e4758ddf21f30c602f9a04c2222961a107a755f0000000000000000000000000000000000000000000000000000000000000000000000000000028447e1da2a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000adb2bde70dbe503c0f497b1260a6c5024cfba10c00000000000000000000000000000000000000000000000000000000000007d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000182ce7fe556624dff75fd2563678ac1c642f629e00000000000000000000000000000000000000000000000000000000000f3a70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b53f20c6921abd5b6c4a42bb9f44c6a70efa34558d000000000000000000000000000186a00000000000000000000000000000c350000000000000000000000000000000000000000000000000000000006a2156ac000000000000000000000000000000000000000000000000000000006a2152ec47987292f430f1d43d29f02dc463a8d38791c69077092dddd40eeed999181dab05e9cc257b8e6bb04ff7e522d0264c1862e13d1d3049a05046e350934aa45aff1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  at: 25243426
  is: '0x000000000000000000000000000000000000000000000000000000000000004000006a2152ec00006a2156ac00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the same call with the key's real signature passes
  for:
  - evidence-1
  - notes
- id: take
  call: '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
  data: '0x205c2878000000000000000000000000adb2bde70dbe503c0f497b1260a6c5024cfba10c000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: 0x
  from: '0xadb2bde70dbe503c0f497b1260a6c5024cfba10c'
  says: the owner takes the EntryPoint deposit out by a direct call
  for:
  - whose
  - action
  - evidence-3
  - notes
- id: take-other
  call: '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
  data: '0x205c2878000000000000000000000000adb2bde70dbe503c0f497b1260a6c5024cfba10c000000000000000000000000000000000000000000000000000000e8d4a51000'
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
  - '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
  is: '116412075570350062'
  says: its deposit at the EntryPoint
  for:
  - evidence-3
  - notes
- id: owner
  call: '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
  fn: owner()(address)
  is: '0xadb2bde70dbe503c0f497b1260a6c5024cfba10c'
  says: its owner
  for:
  - action
  - notes
- id: signer-code
  code: '0x89392f8f8fab48c5ad50138973964e94e682a04d'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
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
- id: no-setter-verifying
  selector: '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner
  for:
  - notes
- id: no-setter-update
  selector: '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
  fn: updateSigner(address)
  absent: true
  says: the code has no updateSigner
  for:
  - notes
- id: no-setter-change
  selector: '0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d'
  fn: changeSigner(address)
  absent: true
  says: the code has no changeSigner
  for:
  - notes
---

## What happens

This paymaster pays gas for wallet operations that one fixed key signed. If that key's account takes real code, none passes and wallet users lose the free gas. The check runs in a bundler's validation, where the key can't vouch, and no function replaces the key. Users can pay their own gas.

## Evidence

- [A sponsored operation](https://etherscan.io/tx/0x50e0d01b15546f54a27eb61e267e9b3581b6e2aba3c483fa3c23561742ffe623) passed with the key's signature; with one bit of it changed, the paymaster reports a failed signature.
- The [verified source](https://etherscan.io/address/0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d#code) keeps the key as a constant, [0x8939…a04d](https://etherscan.io/address/0x89392f8f8fab48c5ad50138973964e94e682a04d), and no function sets another.
- It has [0.1164 ETH deposited](https://etherscan.io/address/0x0000000071727de22e5e9d8baf0edac6f37da032#readContract) at the EntryPoint for sponsoring; only the owner can take it out, by a direct call.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0x52b7512c) takes calls only from EntryPoint v0.7 (0x0000000071727de22e5e9d8baf0edac6f37da032). It reads validity times and a signature from paymasterAndData, hashes the operation's fields, recovers the signer with ecrecover and compares it with verifyingSigner() 0x89392f8f8fab48c5ad50138973964e94e682a04d, an immutable set in the constructor. On a mismatch it returns 1 as the authorizer in validationData, and the EntryPoint refuses the operation. This runs in the validation phase of handleOps, which a bundler sends, so the key's own code cannot have run first and cannot vouch: no-vouch. The losers are the wallet users, who don't hold the key, and the operator, whose service stops. The address is not a proxy. The owner 0xadb2bde70dbe503c0f497b1260a6c5024cfba10c withdraws the deposit with withdrawTo, checked on msg.sender. transferOwnership does not change the key.

### Checks

- eth_getCode at block 26,690,000: 4,422 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xadb2bde70dbe503c0f497b1260a6c5024cfba10c
- Sourcify for 0x3f20c6921abd5b6c4a42bb9f44c6a70efa34558d: verified, name PayPangeaPaymaster
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- The key's account has nonce 0 and no code at the block; the owner has nonce 7.
- Sponsored operations so far (UserOperationEvent logs to block 26,690,000): 6 transactions, the last in block 25,244,029.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade, a fixed gas amount for the recovery.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-23: read for #4919: the source, and calls at the block. Filed as no-vouch, the label the lead chose on #4919.
- 2026-12-24: confirmed for #4991 by a reader outside the finder's sessions: facts and checks re-read at the block, the decompiled or verified code read for any function that writes the key, and the path read as ERC-4337 validation only.
- 2026-12-24: copies set to 27 with family c24b5a05c34850eed31fc7c31f4a893f, the published list for #4991: its code is one of that study family's six.
- 2026-12-27: stays unfixed: no-vouch under the census session ruling of 2026-12-27 (#5704): the signer is an immutable and no setter exists (selectors absent).
