---
id: verifyingpaymaster-88d3c546-fixed-signer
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
  address: '0x88d3c546a3a07ef23307e220f997df906ab96295'
  name: VerifyingPaymaster
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x88d3c546a3a07ef23307e220f997df906ab96295#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x5b419e1a55e24e91d7016d4313bc5b284382faf6'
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
  claims: "5877cbbb5a154560a1373662de84571de07fcc588235f346a9c913569cea2413"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no-vouch holds: verifyingSigner is an immutable checked in validation, and the new checks show no setVerifyingSigner, setVerifier or setSigner selector; the owner's direct call to a setter reverts"
  claims: "b37a915c60527b628a3fa20adbbeb0c67aee9105a0c2688ce43a2c1db00ba089"
related: []
unfixed: no-vouch
checks:
- id: signer
  call: '0x88d3c546a3a07ef23307e220f997df906ab96295'
  fn: verifyingSigner()(address)
  is: '0x5a365123e67938a8c1403ecea8f818b384532006'
  says: the paymaster names the one key whose signature it takes
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: recover
  source: '0x88d3c546a3a07ef23307e220f997df906ab96295'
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
  source: '0x88d3c546a3a07ef23307e220f997df906ab96295'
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
  source: '0x88d3c546a3a07ef23307e220f997df906ab96295'
  file: contracts/samples/VerifyingPaymaster.sol
  line: 30
  has: verifyingSigner = _verifyingSigner;
  says: only the constructor sets it
  for:
  - evidence-2
  - justification
  - notes
- id: gate
  source: '0x88d3c546a3a07ef23307e220f997df906ab96295'
  file: contracts/core/BasePaymaster.sol
  line: 110
  has: require(msg.sender == address(entryPoint), "Sender not EntryPoint");
  says: only the EntryPoint calls the validation, in a bundler's transaction
  for:
  - what
  - notes
- id: other-key
  call: '0x88d3c546a3a07ef23307e220f997df906ab96295'
  data: '0xf465c77e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040102030400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009588d3c546a3a07ef23307e220f997df906ab962950000000000000000000000000000000000000000000000000000ffffffffffff0000000000000000000000000000000000000000000000000000000000000000c41da8a2c9bb7c691e05d707cee7ccc995a3534a7e2d1c882c3758a5220ea38d25e2b180737891bbd2c8755c89190ed70e0fc95a8ec44dc6237bda4243fedbb61b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000040000000000000ffffffffffff00000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: an operation signed by another key gets a failed signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: take
  call: '0x88d3c546a3a07ef23307e220f997df906ab96295'
  data: '0x205c28780000000000000000000000005b419e1a55e24e91d7016d4313bc5b284382faf6000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: 0x
  from: '0x5b419e1a55e24e91d7016d4313bc5b284382faf6'
  says: the owner takes the EntryPoint deposit out by a direct call
  for:
  - whose
  - action
  - evidence-3
  - notes
- id: take-other
  call: '0x88d3c546a3a07ef23307e220f997df906ab96295'
  data: '0x205c28780000000000000000000000005b419e1a55e24e91d7016d4313bc5b284382faf6000000000000000000000000000000000000000000000000000000e8d4a51000'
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
  - '0x88d3c546a3a07ef23307e220f997df906ab96295'
  is: '13177515740444879'
  says: its deposit at the EntryPoint
  for:
  - evidence-3
  - notes
- id: owner
  call: '0x88d3c546a3a07ef23307e220f997df906ab96295'
  fn: owner()(address)
  is: '0x5b419e1a55e24e91d7016d4313bc5b284382faf6'
  says: its owner
  for:
  - action
  - notes
- id: signer-code
  code: '0x5a365123e67938a8c1403ecea8f818b384532006'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x88d3c546a3a07ef23307e220f997df906ab96295'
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
- id: no-setter-verifying-signer
  selector: '0x88d3c546a3a07ef23307e220f997df906ab96295'
  fn: setVerifyingSigner(address)
  absent: true
  says: the runtime code has no setVerifyingSigner selector
  for:
  - notes
- id: no-setter-verifier
  selector: '0x88d3c546a3a07ef23307e220f997df906ab96295'
  fn: setVerifier(address)
  absent: true
  says: the runtime code has no setVerifier selector
  for:
  - notes
- id: no-setter-signer
  selector: '0x88d3c546a3a07ef23307e220f997df906ab96295'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner selector
  for:
  - notes
- id: signer-setter-refused
  call: '0x88d3c546a3a07ef23307e220f997df906ab96295'
  data: '0xf5cba98c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x5b419e1a55e24e91d7016d4313bc5b284382faf6'
  reverts: true
  says: even the owner's direct call to a signer setter reverts, no such function
  for:
  - notes
---

## What happens

This paymaster pays gas for wallet operations that one fixed key signed. If that key's account takes real code, none passes and wallet users lose the free gas. The check runs in a bundler's validation, where the key can't vouch, and no function replaces the key. Users can pay their own gas.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x88d3c546a3a07ef23307e220f997df906ab96295#code) recovers the signer of the sponsorship and reports a failed signature unless it is that key.
- The [verified source](https://etherscan.io/address/0x88d3c546a3a07ef23307e220f997df906ab96295#code) keeps the key as a constant, [0x5a36…2006](https://etherscan.io/address/0x5a365123e67938a8c1403ecea8f818b384532006), and no function sets another.
- It has [0.0132 ETH deposited](https://etherscan.io/address/0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789#readContract) at the EntryPoint for sponsoring; only the owner can take it out, by a direct call.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0xf465c77e) takes calls only from EntryPoint v0.6 (0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789). It reads validity times and a signature from paymasterAndData, hashes the operation's fields, recovers the signer with ecrecover and compares it with verifyingSigner() 0x5a365123e67938a8c1403ecea8f818b384532006, an immutable set in the constructor. On a mismatch it returns 1 as the authorizer in validationData, and the EntryPoint refuses the operation. This runs in the validation phase of handleOps, which a bundler sends, so the key's own code cannot have run first and cannot vouch: no-vouch. The losers are the wallet users, who don't hold the key, and the operator, whose service stops. The address is not a proxy. The owner 0x5b419e1a55e24e91d7016d4313bc5b284382faf6 withdraws the deposit with withdrawTo, checked on msg.sender. transferOwnership does not change the key.

### Checks

- eth_getCode at block 26,690,000: 5,572 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x5b419e1a55e24e91d7016d4313bc5b284382faf6
- Sourcify for 0x88d3c546a3a07ef23307e220f997df906ab96295: verified, name VerifyingPaymaster
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- The key's account has nonce 10 and no code at the block; the owner has nonce 60.
- It has a deposit but no UserOperationEvent names it: it has sponsored nothing yet. Any operation that carries a signature of the key can draw on that deposit.
- With a test key put in the constant's place, an operation signed by the test key passes, so the constant is what the signature is compared with.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade, a fixed gas amount for the recovery.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-23: read for #4919: the source, and calls at the block. Filed as no-vouch, the label the lead chose on #4919.
- 2026-12-24: confirmed for #4991 by a reader outside the finder's sessions: facts and checks re-read at the block, the decompiled or verified code read for any function that writes the key, and the path read as ERC-4337 validation only.
- 2026-12-27: #5744: stays unfixed: no-vouch under the 2026-12-27 ruling (#5704): the signer is immutable and no direct call replaces it; replaced only by a new deployment.
