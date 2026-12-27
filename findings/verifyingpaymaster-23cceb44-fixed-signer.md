---
id: verifyingpaymaster-23cceb44-fixed-signer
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
  address: '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
  name: VerifyingPaymaster
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x23cceb4484ea388b9abe58c0eacbb707afac894a#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x4bb15e747c6c337c82516f305701f135d84bf276'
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
  claims: "1c686ca9ccc43110ca242157ebabb8d56f217b9dc8b045814af3c48c65324a45"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Key is set in the constructor with no setter: four absent-selector checks pass; only a new deployment replaces it, so unfixed: no-vouch holds (ruling of #5704)."
  claims: "bceee3c11425a31c4a881c63e48da84e352fc694f00f96149822e8f2e58aeee6"
related: []
unfixed: no-vouch
checks:
- id: signer
  call: '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
  fn: verifyingSigner()(address)
  is: '0x4bb15e747c6c337c82516f305701f135d84bf276'
  says: the paymaster names the one key whose signature it takes
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: recover
  source: '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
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
  source: '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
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
  source: '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
  file: contracts/samples/VerifyingPaymaster.sol
  line: 30
  has: verifyingSigner = _verifyingSigner;
  says: only the constructor sets it
  for:
  - evidence-2
  - justification
  - notes
- id: gate
  source: '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
  file: contracts/core/BasePaymaster.sol
  line: 110
  has: require(msg.sender == address(entryPoint), "Sender not EntryPoint");
  says: only the EntryPoint calls the validation, in a bundler's transaction
  for:
  - what
  - notes
- id: other-key
  call: '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
  data: '0xf465c77e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040102030400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009523cceb4484ea388b9abe58c0eacbb707afac894a0000000000000000000000000000000000000000000000000000ffffffffffff0000000000000000000000000000000000000000000000000000000000000000aa9bdc53407dc43d622ca9a09e8cb0c640be34c68590254283f357432d878fb903d9a98f941aba360be2fd46d82beadb00d2b148090851640c3af52df8e0daa51b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000040000000000000ffffffffffff00000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: an operation signed by another key gets a failed signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: take
  call: '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
  data: '0x205c28780000000000000000000000004bb15e747c6c337c82516f305701f135d84bf276000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: 0x
  from: '0x4bb15e747c6c337c82516f305701f135d84bf276'
  says: the owner takes the EntryPoint deposit out by a direct call
  for:
  - whose
  - action
  - evidence-3
  - notes
- id: take-other
  call: '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
  data: '0x205c28780000000000000000000000004bb15e747c6c337c82516f305701f135d84bf276000000000000000000000000000000000000000000000000000000e8d4a51000'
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
  - '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
  is: '1210000000000000'
  says: its deposit at the EntryPoint
  for:
  - evidence-3
  - notes
- id: owner
  call: '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
  fn: owner()(address)
  is: '0x4bb15e747c6c337c82516f305701f135d84bf276'
  says: its owner, the same account as the signing key
  for:
  - action
  - notes
- id: signer-code
  code: '0x4bb15e747c6c337c82516f305701f135d84bf276'
  is: empty
  says: the key's account has no code at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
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
  selector: '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
  fn: setVerifyingSigner(address)
  absent: true
  says: the code has no setVerifyingSigner function
  for:
  - notes
- id: no-setter-2
  selector: '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
  fn: updateVerifyingSigner(address)
  absent: true
  says: the code has no updateVerifyingSigner function
  for:
  - notes
- id: no-setter-3
  selector: '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
  fn: updateSigner(address)
  absent: true
  says: the code has no updateSigner function
  for:
  - notes
- id: no-setter-4
  selector: '0x23cceb4484ea388b9abe58c0eacbb707afac894a'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - notes
---

## What happens

This paymaster pays gas for wallet operations that one fixed key signed. If that key's account takes real code, none passes and wallet users lose the free gas. The check runs in a bundler's validation, where the key can't vouch, and no function replaces the key. Users can pay their own gas.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x23cceb4484ea388b9abe58c0eacbb707afac894a#code) recovers the signer of the sponsorship and reports a failed signature unless it is that key.
- The [verified source](https://etherscan.io/address/0x23cceb4484ea388b9abe58c0eacbb707afac894a#code) keeps the key as a constant, [0x4bb1…f276](https://etherscan.io/address/0x4bb15e747c6c337c82516f305701f135d84bf276), and no function sets another.
- It has [0.0012 ETH deposited](https://etherscan.io/address/0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789#readContract) at the EntryPoint for sponsoring; only the owner can take it out, by a direct call.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0xf465c77e) takes calls only from EntryPoint v0.6 (0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789). It reads validity times and a signature from paymasterAndData, hashes the operation's fields, recovers the signer with ecrecover and compares it with verifyingSigner() 0x4bb15e747c6c337c82516f305701f135d84bf276, an immutable set in the constructor. On a mismatch it returns 1 as the authorizer in validationData, and the EntryPoint refuses the operation. This runs in the validation phase of handleOps, which a bundler sends, so the key's own code cannot have run first and cannot vouch: no-vouch. The losers are the wallet users, who don't hold the key, and the operator, whose service stops. The address is not a proxy. The owner 0x4bb15e747c6c337c82516f305701f135d84bf276 withdraws the deposit with withdrawTo, checked on msg.sender. transferOwnership does not change the key. The owner is the same account as the key today, so its own later calls as owner keep working.

### Checks

- eth_getCode at block 26,690,000: 5,540 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x4bb15e747c6c337c82516f305701f135d84bf276
- Sourcify for 0x23cceb4484ea388b9abe58c0eacbb707afac894a: verified, name VerifyingPaymaster
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- The key's account has nonce 10 and no code at the block; the owner has nonce 10.
- It has a deposit but no UserOperationEvent names it: it has sponsored nothing yet. Any operation that carries a signature of the key can draw on that deposit.
- With a test key put in the constant's place, an operation signed by the test key passes, so the constant is what the signature is compared with.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade, a fixed gas amount for the recovery.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-23: read for #4919: the source, and calls at the block. Filed as no-vouch, the label the lead chose on #4919.
- 2026-12-24: confirmed for #4991 by a reader outside the finder's sessions: facts and checks re-read at the block, the decompiled or verified code read for any function that writes the key, and the path read as ERC-4337 validation only.
- 2026-12-27: stays no-vouch under the census ruling of #5704: the key is fixed in code and no setter selector is in the contract (checked); only a new deployment replaces it.
