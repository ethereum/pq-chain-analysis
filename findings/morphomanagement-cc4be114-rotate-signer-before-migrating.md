---
id: morphomanagement-cc4be114-rotate-signer-before-migrating
format: 2
title: Position restrictions stop if the validator key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator key moves to real code; the owner can set a new validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  name: MorphoManagement
  code: verified
  code_url: https://etherscan.io/address/0xcc4be11499156e97af5ce7939d6fbb8dc483cd28#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the validator role to a new key and point each position manager to it with setValidator before the
  validator account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  file: contracts/utils/MorphoManagementSigner.sol
  line: 51
  has: signer = hash.recover(signature);
  says: restrictPosition's EIP-712 signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  file: contracts/MorphoManagement.sol
  lines:
  - 220
  - 222
  has: signer == apmValidators[apm],
  says: the recovered address must equal the validator stored for the position manager
  for:
  - evidence-1
  - justification
  - what
- id: apply
  source: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  file: contracts/MorphoManagement.sol
  line: 225
  has: IAccountPositionManager(apm).restrictPosition(positionId, state);
  says: on a match the contract sets the position's permission state in the position manager
  for:
  - what
- id: zero
  source: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is treated as an invalid signature
  for:
  - what
- id: throw
  source: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts the call
  for:
  - what
- id: rotate
  source: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  file: contracts/MorphoManagement.sol
  lines:
  - 182
  - 189
  has: apmValidators[apm] = validator;
  says: setValidator stores a new validator for a position manager
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  file: contracts/MorphoManagement.sol
  line: 185
  has: ) external onlyAdmin checkValidator(validator) {
  says: setValidator needs the admin and a new validator that holds the validator role
  for:
  - action
  - evidence-2
- id: admin
  source: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  file: contracts/protocol/OptimexAdminGuard.sol
  line: 27
  has: if (sender != _getProtocol().owner())
  says: the admin is the owner of the protocol contract
  for:
  - evidence-2
  - justification
  - what
- id: rolecheck
  source: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  file: contracts/protocol/OptimexAdminGuard.sol
  line: 62
  has: return _getProtocol().hasRole(role, account);
  says: the validator role is read from the protocol contract
  for:
  - notes
- id: protocol
  call: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  fn: getProtocol()(address)
  is: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  says: the protocol contract this one trusts
  for:
  - evidence-2
- id: powner
  call: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  fn: owner()(address)
  is: '0xb2238b928a3daba9776b81299b9e21ebcc0ef9e2'
  says: the protocol's owner, who can call setValidator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the validator role is granted by the default admin role
  for:
  - action
- id: sadmin
  call: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb2238b928a3daba9776b81299b9e21ebcc0ef9e2'
  is: true
  says: the owner holds the default admin role, so it can grant the validator role
  for:
  - action
- id: threshold
  call: '0xb2238b928a3daba9776b81299b9e21ebcc0ef9e2'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a multisig with threshold 2
  for:
  - notes
- id: owners
  call: '0xb2238b928a3daba9776b81299b9e21ebcc0ef9e2'
  fn: getOwners()(address[])
  is:
  - '0xc0d58549e974e1f7b0f9e77217b4b7601a64f976'
  - '0xca3d41e1e8436fb111cc10c02fd03e876aee07a2'
  - '0xccd27b3c1dcf857bf52095c974b188b04865b973'
  says: the multisig has three owners
  for:
  - notes
- id: sversion
  call: '0xb2238b928a3daba9776b81299b9e21ebcc0ef9e2'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner answers as Safe 1.4.1
  for:
  - notes
- id: apms
  nonce: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  is: 24
  says: the contract has made 23 contract creations, one clone per createAPM
  for:
  - evidence-3
- id: lastapm
  nonce: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  at: 23775012
  is: 23
  says: the 23rd creation happened at block 23,775,013
  for:
  - evidence-3
- id: log1
  logs: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  topic: '0xfc6101b511f74a184b42bd871b3d7cb469f1b014e22481f97dcffabb8326b854'
  from: 23494875
  to: 23494875
  has: 943ef246c4ec7bd48ee4df075c159d9ef5fda712
  says: the first position manager was created at block 23,494,875
  for:
  - evidence-3
- id: log23
  logs: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  topic: '0xfc6101b511f74a184b42bd871b3d7cb469f1b014e22481f97dcffabb8326b854'
  from: 23775013
  to: 23775013
  has: 53b9fdb97a6ab2689a000ee52ffc80a4677f031d
  says: the 23rd position manager was created at block 23,775,013
  for:
  - evidence-3
- id: val1
  call: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  fn: apmValidators(address)(address)
  args:
  - '0x943ef246c4ec7bd48ee4df075c159d9ef5fda712'
  is: '0x50f3f19db2e5976fa8a61a3f0d0310fd70463c09'
  says: the first position manager's validator
  for:
  - evidence-3
- id: val23
  call: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  fn: apmValidators(address)(address)
  args:
  - '0x53b9fdb97a6ab2689a000ee52ffc80a4677f031d'
  is: '0x50f3f19db2e5976fa8a61a3f0d0310fd70463c09'
  says: the 23rd position manager's validator
  for:
  - evidence-3
- id: vcode
  code: '0x50f3f19db2e5976fa8a61a3f0d0310fd70463c09'
  is: empty
  says: the validator account has no code
  for:
  - evidence-3
- id: vrole
  call: '0xe7f59e0d589142dfa1b7cc1f160e0015a5fe57c6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0x50f3f19db2e5976fa8a61a3f0d0310fd70463c09'
  is: true
  says: the validator holds the validator role
  for:
  - evidence-3
- id: vnonce
  nonce: '0x50f3f19db2e5976fa8a61a3f0d0310fd70463c09'
  is: 0
  says: the validator account has sent no transaction; it signs off-chain
  for:
  - notes
- id: mgmt
  call: '0x943ef246c4ec7bd48ee4df075c159d9ef5fda712'
  data: '0x88a8d602'
  is: '0x000000000000000000000000cc4be11499156e97af5ce7939d6fbb8dc483cd28'
  says: the first position manager names this contract as its management
  for:
  - notes
- id: apmguard
  call: '0x943ef246c4ec7bd48ee4df075c159d9ef5fda712'
  data: '0x46d4783b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x8e4a23d6000000000000000000000000000000000000000000000000000000000000dead'
  says: the position manager refuses restrictPosition from another caller
  for:
  - notes
- id: nopause
  source: '0xcc4be11499156e97af5ce7939d6fbb8dc483cd28'
  file: contracts/MorphoManagement.sol
  lines:
  - 202
  - 208
  has: '    ) external {'
  says: restrictPosition has no pause or role guard; anyone can submit the validator's signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-cc4be114, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MorphoManagement 0xcc4be114: restrictPosition recovers an EIP-712 signature with OZ 5.1 ECDSA
    and requires it to equal apmValidators[apm], then sets that position manager''s permission state. A zero recovery
    reverts. setValidator is onlyAdmin, meaning the owner of protocol 0xe7f5..57c6, which is the 2-of-3 Safe 1.4.1
    0xb223..f9e2. The same Safe holds DEFAULT_ADMIN_ROLE, which grants VALIDATOR_ROLE. Live: paused false, and restrictPosition
    has no pause guard. Nonce 24 means 23 managers were created, the last at block 23,775,013. The first and last
    managers name validator 0x50f3..3c09, an account with no code and nonce 0 that holds the role. The managers
    accept restrictPosition only from this contract. No ERC-1271 path. Rated INFORMATIONAL PQ-17 (rotate-signer-before-migrating),
    impact liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks establish a live validator-only ECDSA path and owner-controlled rotation via setValidator; no alternate restriction path or duplicate was found."
  claims: "bc2dfb2df83ea2482d91fbe2c5e838827176d5d0d79ba00beb6ee153fc4c26e3"
related: []
---

## What happens

Restricting a position in one of its position managers needs an ECDSA signature from the validator key stored for that manager. If that key's account takes real code, the call reverts until the protocol's owner sets a new validator; an EIP-7702 delegation keeps working.

## Evidence

- [restrictPosition](https://etherscan.io/address/0xcc4be11499156e97af5ce7939d6fbb8dc483cd28#code) recovers the validator's signature with ECDSA and requires it to match the validator stored for the position manager.
- [setValidator](https://etherscan.io/address/0xcc4be11499156e97af5ce7939d6fbb8dc483cd28#code) lets the protocol's [owner](https://etherscan.io/address/0xb2238b928a3daba9776b81299b9e21ebcc0ef9e2) point a manager to another key that holds the validator role.
- The first and last of its 23 position managers name validator [0x50f3…3c09](https://etherscan.io/address/0x50f3f19db2e5976fa8a61a3f0d0310fd70463c09), an account with no code that holds the validator role.

## Reviewer notes

### Mechanism

restrictPosition (MorphoManagement.sol 202-228) is open to any caller and has no pause guard. It checks that the position manager was deployed by this contract, that the deadline has not passed, then recovers an EIP-712 RestrictPosition signature with OpenZeppelin 5.1 ECDSA.recover (MorphoManagementSigner.sol 51) and requires the signer to equal apmValidators[apm]. On a match it calls the manager's restrictPosition, which sets the position to FULL_ACCESS, EXIT_ONLY or REPAY_WITHDRAW. Under EIP-8151 a validator account with real code recovers to zero; ECDSA.recover treats zero as an invalid signature and reverts (ECDSA.sol 148-150, 173). setValidator (182-192) is onlyAdmin, the owner of the protocol contract 0xe7f5…57c6, which is the 2-of-3 Safe 1.4.1 0xb223…f9e2; the new validator must hold VALIDATOR_ROLE there, a role whose admin is DEFAULT_ADMIN_ROLE, held by the same Safe.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: restrictPosition only compares the ECDSA recovery (lines 213-222).
- Ruled out: a direct call by the validator: restrictPosition always takes a signature, and the position manager reverts restrictPosition from any caller but this contract (Unauthorized), so the validator has no path without a signature.
- Ruled out: a closed path: paused() is false at the block, restrictPosition has no pause guard, and the validator 0x50f3…3c09 of the first and last managers still holds the role; the global pause by the owner is a different act that stops all positions.
- Ruled out: the signatures the position managers check themselves (owner and authorizer) run in their own clone template 0x32a2…ca56, not in this contract's path.
- Ruled out: not in use: 23 position managers were created through createAPM, the last at block 23,775,013, and the first and last read at the block name 0x50f3…3c09 as validator.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
