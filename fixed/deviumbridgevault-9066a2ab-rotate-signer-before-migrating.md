---
id: deviumbridgevault-9066a2ab-rotate-signer-before-migrating
format: 2
title: Devium bridge vault validators must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until validators move to real code; governance can replace them while the vault is paused.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  name: DeviumBridgeVault
  code: bytecode
  code_url: https://etherscan.io/address/0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff#code
  copies: 2
  family: 2af65da4b66ada5d41f12dadb29086db
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have governance pause the vault and replace a validator with setValidators before that validator's account
  takes real code.
evidence_level: bytecode
checks:
- id: unlocksel
  selector: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: unlock(bytes32,address,address,uint256,uint256,bytes[])
  says: the vault has the signed unlock function
  for:
  - what
- id: threshold
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: SIGNATURE_THRESHOLD()(uint256)
  is: 2
  says: two signatures are required
  for:
  - what
- id: validators
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: validators()(address[3])
  is:
  - '0x389c95530a6a663c12e221298e35deee1cf1731b'
  - '0x541417de330b4fc54b7fa6076b13bbe9f324fed7'
  - '0x384b26a5415750ef2940cafa5577efb6430f0141'
  says: three validators are stored
  for:
  - what
- id: ecrec
  bytecode: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isval
  bytecode: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  has: 81165f9081526008602052604090205490915060ff166116055760405163de8e9f3b
  says: the recovered address must be marked in the validator mapping (slot 8), else UnauthorizedValidator
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a validator through ERC-1271
  for:
  - what
- id: no1271legacy
  selector: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - what
- id: setsel
  selector: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: setValidators(address[3])
  says: the vault has a function that sets the validators
  for:
  - action
  - evidence-2
- id: setguard
  bytecode: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  has: 5b5f61092a8161125a565b61093261126456
  says: setValidators checks role 0 (DEFAULT_ADMIN_ROLE) for the caller, then the paused requirement
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pausedreq
  bytecode: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  has: 5b60015460ff166106ad57604051638dfc202b
  says: that requirement reverts with ExpectedPause unless the vault is paused
  for:
  - evidence-2
- id: store
  bytecode: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  has: 600582600381106113e7576113e76120f2565b0180546001600160a01b0319166001600160a01b0392909216919091179055
  says: setValidators writes each new address into the validator slots 5 to 7
  for:
  - action
  - evidence-2
  - justification
  - what
- id: govrole
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2aa2839c0258dde8a43b7b4eb55e6d3f10c4fadf'
  is: true
  says: the governance contract holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: govaddr
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: governance()(address)
  is: '0x2aa2839c0258dde8a43b7b4eb55e6d3f10c4fadf'
  says: the vault names this address its governance
  for:
  - notes
- id: rolesfixed
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: grantRole(bytes32,address)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000001'
  from: '0x2aa2839c0258dde8a43b7b4eb55e6d3f10c4fadf'
  reverts_with: '0x2e6b8d0b'
  says: role changes are disabled, even for governance
  for:
  - notes
- id: pauser
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x2aa2839c0258dde8a43b7b4eb55e6d3f10c4fadf'
  is: true
  says: governance holds PAUSER_ROLE
  for:
  - action
- id: pausecode
  bytecode: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  has: 5b7f65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a610cba8161125a56
  says: pause checks PAUSER_ROLE for the caller
  for:
  - action
- id: notpaused
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
- id: govsig
  call: '0x2aa2839c0258dde8a43b7b4eb55e6d3f10c4fadf'
  fn: SIGNATURE_THRESHOLD()(uint256)
  is: 2
  says: governance acts on two signatures
  for:
  - notes
- id: govsigners
  call: '0x2aa2839c0258dde8a43b7b4eb55e6d3f10c4fadf'
  fn: signers()(address[3])
  is:
  - '0x52a47a79a50497de18354a40ece89c90a865a5d3'
  - '0xa99048eebc5a6a84abf97d7aabb27c5f4936098e'
  - '0x16f983db9f39466f710b9f1ddcb3cde8dccf019b'
  says: governance has three signers
  for:
  - notes
- id: v1code
  code: '0x389c95530a6a663c12e221298e35deee1cf1731b'
  is: empty
  says: the first validator has no code
  for:
  - notes
- id: v2code
  code: '0x541417de330b4fc54b7fa6076b13bbe9f324fed7'
  is: empty
  says: the second validator has no code
  for:
  - notes
- id: v3code
  code: '0x384b26a5415750ef2940cafa5577efb6430f0141'
  is: empty
  says: the third validator has no code
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  is: 0
  says: the vault holds no ETH
  for:
  - what
- id: eth
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: isTokenEnabled(address)(bool)
  args:
  - '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  is: false
  says: ETH deposits are not enabled
  for:
  - what
- id: locksel
  selector: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: lock(address,uint256,address,uint256)
  says: users lock tokens through lock
  for:
  - whose
- id: lockopen
  bytecode: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  has: 5b5f80610e54610689565b610e5c6106af56
  says: lock checks only the pause flag and re-entry, no role, so any user can lock
  for:
  - whose
- id: domain
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - DeviumBridgeVault
  - '1'
  - 1
  - '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract names itself DeviumBridgeVault
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9066a2ab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DeviumBridgeVault (unverified): token unlocks need ECDSA signatures from 2 of 3 stored validators;
    governance (0x2aa2…fadf) replaces them with setValidators while paused, and holds the admin and pauser roles.
    PQ-17, INFORMATIONAL (re-rated from LOW), candidate on bytecode. The old note''s grantRole/revokeRole path reverts
    RoleChangesDisabled. Refuter agreed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover plus isValidator check (de8e9f3b), no ERC-1271; setValidators from governance passes the role check and reverts only with ExpectedPause (0x8dfc202b) while unpaused"
  claims: "baaa99268a603e33cf6f146df0521a1f478acefa329216e8a4df78af78d13018"
related: []
---

## What happens

This bridge vault releases locked tokens when two of its three validators sign with ECDSA. At the block it holds nothing and takes no ETH. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working. Governance can replace validators while the vault is paused.

## Evidence

- [The vault's code](https://etherscan.io/address/0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff#code) recovers each signer with ecrecover and rejects one that is not a stored validator.
- [setValidators](https://etherscan.io/address/0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff#code) rewrites the three validators; it needs the admin role, which governance holds, and a paused vault.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. unlock(bytes32,address,address,uint256,uint256,bytes[]) (selector 0x7570bbc6) requires the vault unpaused and not re-entered, builds a digest, and for each signature calls the ecrecover precompile with all remaining gas (offset 0x1c22). The recovered address is looked up in the isValidator mapping (slot 8); a miss reverts with UnauthorizedValidator (offset 0x15c8). SIGNATURE_THRESHOLD is 2 and VALIDATOR_COUNT 3; the validators sit in slots 5 to 7. setValidators(address[3]) (0x2f29d581) checks DEFAULT_ADMIN_ROLE (role 0) for the caller, then requires the paused flag (ExpectedPause otherwise), clears the old isValidator entries, writes the new addresses into slots 5 to 7 and sets their isValidator entries. pause and unpause need PAUSER_ROLE. grantRole, revokeRole and renounceRole all revert with RoleChangesDisabled, so the role holders set at deployment stay. The governance address holds DEFAULT_ADMIN_ROLE and PAUSER_ROLE; it is a contract named DeviumBridgeGovernance that executes calls on two of three signatures.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for validators with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a role change that could hand the setter to someone else: grantRole reverts with RoleChangesDisabled.
- Ruled out: a dormant or closed path: the vault is not paused, and its three validators are accounts without code that have never sent a transaction, so they are presumed live.
- Ruled out: a rated issue: the recovery forwards all remaining gas, so the higher recovery price breaks no fixed gas amount; no real transaction of this address was available to replay.
- Ruled out: the governance contract also recovers its own signers with ECDSA and can replace them with setSigners; that is a separate address and a separate row.
- Ruled out: one other address runs the same code (0xc6dbe9224e3baaaf9e47c50440d48e8fa957f3e5, per the study's family data); it was not read here and needs its own card.

### Questions

- Which tokens are enabled for locking, and does any account besides governance hold DEFAULT_ADMIN_ROLE? Both are known only from the RoleGranted and token-enable event logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
