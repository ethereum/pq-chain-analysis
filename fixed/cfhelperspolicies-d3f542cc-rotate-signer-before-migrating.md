---
id: cfhelperspolicies-d3f542cc-rotate-signer-before-migrating
format: 2
title: Cofund policy admins must rotate their key before their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an admin takes real code; the admin can rotate its own seat by a direct call with no
  signatures first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  name: CFHelpersPolicies
  code: bytecode
  code_url: https://etherscan.io/address/0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell each client's admins to move their own seat to a new key with rotateUserWrapper before their account
  takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  is: contract
  bytes: 6682
  says: the address runs its own 6,682-byte code, not a proxy or delegation
  for:
  - notes
- id: domain
  call: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d3f542ccde21eaa79e97b5a831fd5a1156a7c3b3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000011434648656c70657273506f6c6963696573000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000276300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the contract's EIP-712 domain names it CFHelpersPolicies (version v0)
  for:
  - name
- id: state
  call: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  fn: stateContract()(address)
  is: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  says: the helper reads its state from the Cofund state contract
  for:
  - what
- id: forwarder
  call: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  fn: trustedForwarder()(address)
  is: '0x824149cf6bab3dcddf4103bcf94cb8448c679fb5'
  says: the helper's trusted ERC-2771 forwarder is the Cofund forwarder
  for:
  - notes
- id: is-forwarder
  call: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x824149cf6bab3dcddf4103bcf94cb8448c679fb5'
  is: true
  says: the helper accepts the Cofund forwarder as trusted
  for:
  - notes
- id: policies-helper
  call: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  fn: helperContracts(string)(address)
  args:
  - policies
  is: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  says: the state contract names this address its policies helper at the block
  for:
  - evidence-2
  - what
- id: users-helper
  call: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  fn: helperContracts(string)(address)
  args:
  - users
  is: '0xfe0a6be15df93b39860f469b5323a2d514f15cab'
  says: the state contract names the users helper that may call rotateUser
  for:
  - action
  - what
- id: activate-gate
  source: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  file: contracts/CFHelpersStatev0.sol
  lines:
  - 380
  - 393
  has: if (msg.sender != helperContracts["policies"])
  says: only the policies helper can write a policy into the state
  for:
  - what
- id: deactivate-gate
  source: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  file: contracts/CFHelpersStatev0.sol
  lines:
  - 415
  - 420
  has: if (msg.sender != helperContracts["policies"])
  says: only the policies helper can deactivate a policy in the state
  for:
  - what
- id: rotate-gate
  source: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  file: contracts/CFHelpersStatev0.sol
  lines:
  - 350
  - 356
  has: if (msg.sender != helperContracts["users"]) revert UnauthorizedCaller();
  says: the state changes a seat's address only when the users helper calls it
  for:
  - action
  - evidence-2
  - justification
  - notes
  - what
- id: rotate-write
  source: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  file: contracts/CFHelpersStatev0.sol
  line: 372
  has: rotatedUser.addr = newAddress;
  says: rotateUser writes the seat's new address into the state
  for:
  - action
  - evidence-2
  - justification
  - notes
  - what
- id: admins
  call: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  fn: getActiveAdmins(bytes32)(uint256)
  args:
  - '0x6d987e7190e8b903041d0ca6b4025f126140ec25e7dd3d17c53928b94adaa86f'
  is: 1
  says: a live Cofund client has one active admin at the block
  for:
  - evidence-3
- id: admin-user
  call: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  fn: getUser(bytes32,string)((address,string,bool,bool))
  args:
  - '0x6d987e7190e8b903041d0ca6b4025f126140ec25e7dd3d17c53928b94adaa86f'
  - d76f6f19-943b-421f-ae91-a01fe9329d75
  is:
  - '0x29e810799dbad4331de99e5f93ec70d211a9d16e'
  - admin
  - true
  - true
  says: that admin is active and is an admin in the state
  for:
  - evidence-3
- id: policy
  call: '0x55fb7c83429160bf82fd4f2357d277f30c23c82f'
  fn: getPolicy(bytes32,string)((bool,string,string,address[],uint256,(address,string),(uint256,address,address[]),bool))
  args:
  - '0x6d987e7190e8b903041d0ca6b4025f126140ec25e7dd3d17c53928b94adaa86f'
  - c456dce6-8cdb-4476-b6f1-3170006d5351
  is:
  - true
  - Test policy — $2.50
  - Operational_Expense
  - - '0x29e810799dbad4331de99e5f93ec70d211a9d16e'
    - '0x505ad7680afaa877fddc3f1c5da2cb1bc17ab8ed'
    - '0x50af067fae1a55849a5a3009d8a0407a1177f842'
    - '0x88aed34a474f908397c180ac8ed258cdceb607c2'
    - '0xa8af7aafee04e0ad4206a3c14f002088fcceaea7'
    - '0xb770918229229f0a3247dce9dc221f0ecb1ac3cc'
  - 6
  - - '0x0000000000000000000000000000000000000000'
    - ''
  - - 2500000
    - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    - []
  - false
  says: that client's policy is active at the block with six approvers and threshold six
  for:
  - evidence-3
- id: required
  call: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  fn: requiredPolicyActivationSignatures(bytes32,uint256)(uint256)
  args:
  - '0x6d987e7190e8b903041d0ca6b4025f126140ec25e7dd3d17c53928b94adaa86f'
  - 2
  is: 1
  says: the helper returns one required signature for a client with one active admin
  for:
  - notes
- id: activate-sel
  bytecode: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  has: be01ab8e
  says: the runtime code carries the activation entry point selector
  for:
  - what
- id: deactivate-sel
  selector: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  fn: deactivatePolicyWrapper(bytes32,string)
  says: the helper has the deactivation entry point
  for:
  - what
- id: no-erc1271
  selector: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the helper has no ERC-1271 path for an account with real code
  for:
  - evidence-1
  - what
- id: ecrecover-call
  bytecode: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  has: 60015afa
  says: the runtime code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-bound
  bytecode: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code applies the secp256k1 half-order bound of the ECDSA recovery library
  for:
  - evidence-1
  - what
- id: invalid-sig
  bytecode: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  has: 8baa579f
  says: the code carries the InvalidSignature error selector
  for:
  - notes
- id: state-user
  bytecode: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  has: 92b4682d
  says: the code calls the state contract's getUserIdByAddress
  for:
  - what
- id: state-getuser
  bytecode: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  has: 131c4f
  says: the code calls the state contract's getUser
  for:
  - what
- id: state-admins
  bytecode: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  has: cf19473d
  says: the code calls the state contract's getActiveAdmins
  for:
  - what
- id: state-const
  bytecode: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  has: 55fb7c83429160bf82fd4f2357d277f30c23c82f
  says: the code names the Cofund state contract
  for:
  - notes
- id: forwarder-const
  bytecode: '0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3'
  has: 824149cf6bab3dcddf4103bcf94cb8448c679fb5
  says: the code names the Cofund forwarder
  for:
  - notes
- id: rotate-wrapper
  selector: '0xfe0a6be15df93b39860f469b5323a2d514f15cab'
  fn: rotateUserWrapper(bytes32,string,address,string,string[],(bytes,bytes)[])
  says: the users helper has the rotateUserWrapper entry point the seat holder calls directly
  for:
  - action
  - justification
  - notes
  - what
- id: rotate-self
  call: '0xfe0a6be15df93b39860f469b5323a2d514f15cab'
  data: '0x9a23ef2a6d987e7190e8b903041d0ca6b4025f126140ec25e7dd3d17c53928b94adaa86f00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000002464373666366631392d393433622d343231662d616539312d613031666539333239643735000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010746573742d726f746174652d343934320000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x29e810799dbad4331de99e5f93ec70d211a9d16e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the active admin rotates its own seat by a direct call with no signatures
  for:
  - what
  - justification
  - notes
- id: rotate-call
  bytecode: '0xfe0a6be15df93b39860f469b5323a2d514f15cab'
  has: 1c444cbb
  says: the users helper's code carries the shifted selector of the state's rotateUser (0xe22265d8)
  for:
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d3f542cc, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice, covered by the amended text (no unfixed): the Cofund
    policies helper''s activation path recovers ECDSA signatures from active admins with no ERC-1271 path; an admin
    whose account takes real code can move its seat to a new key with rotateUser, and the helper accepts a direct
    call or its trusted forwarder. Candidate at bytecode evidence. Author and refuter agree; no reader correction.
    Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the helper's activation path calls the ECDSA precompile with no ERC-1271 path, the state contract names this helper for policies and moves a seat's address with rotateUser, and one active admin is recorded; an admin whose account takes real code can move its seat first and the helper accepts a direct call or the trusted forwarder, so the amended text covers it (no unfixed); candidate at bytecode evidence; no other card covers this contract."
  claims: "53899f6f185689ebc70691d2152d9448bdd31eb3d2b336879b97a1fc17300b75"
- who: "skylenet:T-01a2a52c-8788-7331-be3f-c8a36973e07e, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rotate-self (0x9a23ef2a) returns true from the active admin with no signatures and rotateUser moves the seat (CFHelpersStatev0.sol:350-372), so the amended text covers it; no unfixed."
  claims: "63dc9774ed0ec070e8f04512542b4e40cecf9189d52a923c1349fd870cfe9332"
related: []
---

## What happens

This helper activates and deactivates policies; activation needs active admins' ECDSA signatures. An admin with real code is not recovered, so its signature is refused until its seat moves. The admin can move its own seat by a direct call to rotateUserWrapper on the users helper, with no signatures.

## Evidence

- The [helper's code](https://etherscan.io/address/0xd3f542ccde21eaa79e97b5a831fd5a1156a7c3b3#code) calls the ECDSA precompile and has no ERC-1271 path.
- The [state contract](https://etherscan.io/address/0x55fb7c83429160bf82fd4f2357d277f30c23c82f#code) names this helper for policies, moves seats only through the users helper, and has one active admin.
- The [users helper](https://etherscan.io/address/0xfe0a6be15df93b39860f469b5323a2d514f15cab#code) lets the active admin rotate its own seat by a direct call with no signatures.

## Reviewer notes

### Mechanism

activatePolicy (0xbe01ab8e) checks that the caller is an active admin in the state contract 0x55fb7c83, spends the authId in its own mapping, computes requiredPolicyActivationSignatures from state.getActiveAdmins, recovers each supplied signature through ECDSA.tryRecover (the ecrecover precompile at address 1, all gas, InvalidSignature on failure), requires ascending distinct addresses that state.getUserIdByAddress/getUser record as active admins, then calls state.activatePolicy. deactivatePolicyWrapper (0x53d65221) checks the same caller is an active admin and calls state.deactivatePolicy. The state contract accepts policy writes only from helperContracts['policies'] (this address) and moves a seat's address only in rotateUser, called by helperContracts['users'] (0xfe0a6be1), whose rotateUserWrapper calls it. The users helper's rotateUserWrapper lets the active seat holder rotate its own seat by a direct call with no signatures (rotate-self returns true from the active admin at the block). Under EIP-8151 ecrecover returns nothing for an account with real code, so an admin whose account takes real code cannot have its signature recovered for an activation until its seat moves to a new key; a 7702 delegation still recovers. The admin can rotate its own seat first by a direct call, so the key is replaceable by a direct call and the amended text covers it (no unfixed).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not a proxy or a delegation: 6,682 bytes of the helper's own code run at the address, with no upgrade path and no admin.
- Ruled out: No ERC-1271 path: isValidSignature(bytes32,bytes) is absent from the runtime code and the recovery library reverts InvalidSignature on a failed recovery.
- Ruled out: Not a fixed-gas finding: the ecrecover call forwards all remaining gas (60015afa).
- Ruled out: Not a signature another party holds and re-checks later: the admin signatures are checked in the activation call that uses them.
- Ruled out: Deactivation is not lost for an admin with real code: deactivatePolicyWrapper checks the caller's admin record and calls state.deactivatePolicy without an ECDSA recovery.
- Ruled out: an unfixed case: the active admin rotates its own seat by a direct call with no signatures (rotate-self), so the key is replaceable by a direct call; no unfixed.
- Ruled out: EIP-8151 still recovers an EIP-7702 delegation; only real code loses the signature path.
- Ruled out: Copies: one address runs this code.
- Ruled out: The dossier has no replay for this address; the card rests on bytecode and state calls.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4942: settled covered: the active admin rotates its own seat by a direct call with no signatures; no unfixed.
