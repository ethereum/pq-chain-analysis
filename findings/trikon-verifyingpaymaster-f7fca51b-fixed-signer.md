---
id: trikon-verifyingpaymaster-f7fca51b-fixed-signer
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
  address: '0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959'
  name: Trikon_VerifyingPaymaster
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xcadf1c21d590e47dbf684f3743a51a888936e44b'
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
  claims: "1a4c6b7d138ec953c6e347550e43c9cefe47fd6e665fbf2233b148260b751102"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no-vouch stands: the signer is an immutable set in the constructor and no setVerifyingSigner or updateVerifyingSigner exists (new checks ok); the live owner has no function to replace it."
  claims: "ac3b1f9b0a8485483977cf44d26344d500ba044dd5a24ec44348be3c1b62d851"
related: []
unfixed: no-vouch
checks:
- id: signer
  call: '0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959'
  fn: verifyingSigner()(address)
  is: '0xeceecebb1dbb8d358b2a429151acda4471a2d5c3'
  says: the paymaster names the one key whose signature it takes
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: recover
  source: '0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959'
  file: Trikon_VerifyingPaymaster.sol
  line: 1230
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: the signer the paymaster recovers must be that key; another one reports a failed signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: constant
  source: '0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959'
  file: Trikon_VerifyingPaymaster.sol
  line: 1171
  has: address public immutable verifyingSigner;
  says: the key is an immutable of the code
  for:
  - evidence-2
  - justification
  - action
  - notes
- id: ctor
  source: '0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959'
  file: Trikon_VerifyingPaymaster.sol
  line: 1178
  has: verifyingSigner = _verifyingSigner;
  says: only the constructor sets it
  for:
  - evidence-2
  - justification
  - notes
- id: gate
  source: '0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959'
  file: Trikon_VerifyingPaymaster.sol
  line: 861
  has: require(msg.sender == address(entryPoint), "Sender not EntryPoint");
  says: only the EntryPoint calls the validation, in a bundler's transaction
  for:
  - what
  - notes
- id: other-key
  call: '0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959'
  data: '0xf465c77e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000401020304000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000095f7fca51b1f68d201a8fdb3bd8762d024c4c9a9590000000000000000000000000000000000000000000000000000ffffffffffff00000000000000000000000000000000000000000000000000000000000000003a0a7d0bae546d291da60a79d01986857dbbfb0e592bf773a6370a2a26fada4a71e4ef8db12ea53d1e2972bc33e11cdabda839d52353cd1825f70305d8402a861c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000040000000000000ffffffffffff00000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: an operation signed by another key gets a failed signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: take
  call: '0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959'
  data: '0x205c2878000000000000000000000000cadf1c21d590e47dbf684f3743a51a888936e44b000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: 0x
  from: '0xcadf1c21d590e47dbf684f3743a51a888936e44b'
  says: the owner takes the EntryPoint deposit out by a direct call
  for:
  - whose
  - action
  - evidence-3
  - notes
- id: take-other
  call: '0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959'
  data: '0x205c2878000000000000000000000000cadf1c21d590e47dbf684f3743a51a888936e44b000000000000000000000000000000000000000000000000000000e8d4a51000'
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
  - '0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959'
  is: '2000000000000000'
  says: its deposit at the EntryPoint
  for:
  - evidence-3
  - notes
- id: owner
  call: '0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959'
  fn: owner()(address)
  is: '0xcadf1c21d590e47dbf684f3743a51a888936e44b'
  says: its owner
  for:
  - action
  - notes
- id: signer-code
  code: '0xeceecebb1dbb8d358b2a429151acda4471a2d5c3'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959'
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
- id: no-setter-signer
  selector: '0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner function
  for:
  - notes
- id: no-setter-update
  selector: '0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959'
  fn: updateVerifyingSigner(address)
  absent: true
  says: the code has no updateVerifyingSigner function
  for:
  - notes
---

## What happens

This paymaster pays gas for wallet operations that one fixed key signed. If that key's account takes real code, none passes and wallet users lose the free gas. The check runs in a bundler's validation, where the key can't vouch, and no function replaces the key. Users can pay their own gas.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959#code) recovers the signer of the sponsorship and reports a failed signature unless it is that key.
- The [verified source](https://etherscan.io/address/0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959#code) keeps the key as a constant, [0xecee…d5c3](https://etherscan.io/address/0xeceecebb1dbb8d358b2a429151acda4471a2d5c3), and no function sets another.
- It has [0.002 ETH deposited](https://etherscan.io/address/0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789#readContract) at the EntryPoint for sponsoring; only the owner can take it out, by a direct call.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0xf465c77e) takes calls only from EntryPoint v0.6 (0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789). It reads validity times and a signature from paymasterAndData, hashes the operation's fields, recovers the signer with ecrecover and compares it with verifyingSigner() 0xeceecebb1dbb8d358b2a429151acda4471a2d5c3, an immutable set in the constructor. On a mismatch it returns 1 as the authorizer in validationData, and the EntryPoint refuses the operation. This runs in the validation phase of handleOps, which a bundler sends, so the key's own code cannot have run first and cannot vouch: no-vouch. The losers are the wallet users, who don't hold the key, and the operator, whose service stops. The address is not a proxy. The owner 0xcadf1c21d590e47dbf684f3743a51a888936e44b withdraws the deposit with withdrawTo, checked on msg.sender. transferOwnership does not change the key.

### Checks

- eth_getCode at block 26,690,000: 4,348 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xcadf1c21d590e47dbf684f3743a51a888936e44b
- Sourcify for 0xf7fca51b1f68d201a8fdb3bd8762d024c4c9a959: verified, name Trikon_VerifyingPaymaster
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- The key's account has nonce 0 and no code at the block; the owner has nonce 3.
- It has a deposit but no UserOperationEvent names it: it has sponsored nothing yet. Any operation that carries a signature of the key can draw on that deposit.
- With a test key put in the constant's place, an operation signed by the test key passes, so the constant is what the signature is compared with.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade, a fixed gas amount for the recovery.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-23: read for #4919: the source, and calls at the block. Filed as no-vouch, the label the lead chose on #4919.
- 2026-12-24: confirmed for #4991 by a reader outside the finder's sessions: facts and checks re-read at the block, the decompiled or verified code read for any function that writes the key, and the path read as ERC-4337 validation only.
- 2026-12-27: #5704 ruling (AGENTS.md ruling 1 of 2026-12-23): the signer is an immutable set in the constructor and no function replaces it, so unfixed no-vouch stands.
