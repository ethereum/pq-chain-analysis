---
id: cowsmanagement-4e38dea2-rotate-signer-before-migrating
format: 2
title: Recognizing a new custody container fails once the management key has real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the management key takes real code, and a container's CASTL key can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e38dea24285510990e085445f9e2ec3d62fd63a'
  name: COWSManagement
  project: prometheum
  code: verified
  code_url: https://etherscan.io/address/0x4e38dea24285510990e085445f9e2ec3d62fd63a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Have a container's CASTL key switch the enabled management key for an inactive one before that key's account
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4e38dea24285510990e085445f9e2ec3d62fd63a'
  file: src/libraries/VerifySignatureUtil.sol
  line: 35
  has: return ECDSA.recover(messageHash, signature);
  says: every signature this contract checks is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: mgmt-check
  source: '0x4e38dea24285510990e085445f9e2ec3d62fd63a'
  file: src/COWSManagement.sol
  lines:
  - 311
  - 316
  has: if (!isCowsManagementKey(cowsMgmtKeyAddr)) revert InvalidCowsMgmtSignature();
  says: recognize requires the recovered management key to be an enabled stored key
  for:
  - evidence-1
  - justification
  - what
- id: stored-key
  source: '0x4e38dea24285510990e085445f9e2ec3d62fd63a'
  file: src/COWSManagement.sol
  line: 165
  has: isEnabled = cowsManagementKeys[keyAddress] == KeyStatus.Enabled;
  says: the recovered address is compared with the stored management key set
  for:
  - evidence-1
  - what
- id: enabled-now
  call: '0x4e38dea24285510990e085445f9e2ec3d62fd63a'
  fn: cowsManagementKeys(address)(uint8)
  args:
  - '0xe413892852d67fcae5c5336992952732b7b5059f'
  is: 1
  says: the stored key 0xe413892852d67fcae5c5336992952732b7b5059f is enabled
  for:
  - what
- id: key-eoa
  code: '0xe413892852d67fcae5c5336992952732b7b5059f'
  is: empty
  says: the enabled management key is an account with no code
  for:
  - action
  - justification
  - what
- id: switch-fn
  source: '0x4e38dea24285510990e085445f9e2ec3d62fd63a'
  file: src/COWSManagement.sol
  line: 474
  has: function switchCowsManagementKey(
  says: a function replaces the enabled management key
  for:
  - action
  - evidence-2
  - what
- id: switch-castl
  source: '0x4e38dea24285510990e085445f9e2ec3d62fd63a'
  file: src/COWSManagement.sol
  lines:
  - 507
  - 515
  has: getCASTLKey(castlKey)
  says: the switch needs a CASTL key of a container to sign it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: switch-enable
  source: '0x4e38dea24285510990e085445f9e2ec3d62fd63a'
  file: src/COWSManagement.sol
  lines:
  - 518
  - 526
  has: cowsManagementKeys[enableKey] = KeyStatus.Enabled;
  says: the switch expires the enabled key and enables an inactive one
  for:
  - action
  - evidence-2
  - what
- id: keys-left
  call: '0x4e38dea24285510990e085445f9e2ec3d62fd63a'
  fn: cmgtKeyLeft()(uint8)
  is: 9
  says: 9 inactive management keys are left to switch to
  for:
  - action
  - evidence-2
  - what
- id: containers
  call: '0x4e38dea24285510990e085445f9e2ec3d62fd63a'
  fn: totalActiveContainers()(uint8)
  is: 4
  says: four custody containers are registered through this contract
  for:
  - what
- id: cowid
  call: '0x4e38dea24285510990e085445f9e2ec3d62fd63a'
  fn: getCowId(address)(bytes32)
  args:
  - '0xae56924268972a2d3628d54b037f663b463297db'
  is: '0x3500000000000000000000000000000000000000000000000000000000000000'
  says: the container 0xae56924268972a2d3628d54b037f663b463297db is registered here
  for:
  - what
- id: state
  call: '0xae56924268972a2d3628d54b037f663b463297db'
  fn: getGlobalState()(uint8)
  is: 2
  says: that container is in ActiveNormal, the state a switch needs
  for:
  - what
- id: castl-count
  call: '0xae56924268972a2d3628d54b037f663b463297db'
  fn: getTotalActiveCASTLKeys()(uint8)
  is: 5
  says: that container has 5 active CASTL keys that can sign a switch
  for:
  - what
- id: tx
  tx: '0x15e5788ee9703172ff4636f602bbd7569203878493359df2696677a6fcfc8df1'
  to: '0x4e38dea24285510990e085445f9e2ec3d62fd63a'
  ok: true
  says: a real recognize call to this contract succeeded
  for:
  - evidence-3
- id: team
  source: '0x4e38dea24285510990e085445f9e2ec3d62fd63a'
  file: src/COWSManagement.sol
  line: 21
  has: /// @author Prometheum Inc.
  says: the verified source names Prometheum as the team
  for:
  - project
- id: oz-recover
  source: '0x4e38dea24285510990e085445f9e2ec3d62fd63a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the precompile is called with all gas, with no fixed amount
  for:
  - notes
- id: no-1271
  selector: '0x4e38dea24285510990e085445f9e2ec3d62fd63a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 entry point for a key whose account has real code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4e38dea2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: COWSManagement''s recognize() recovers the signer and requires it to be the stored management key
    (0xe413..., an EOA and Enabled at the block). INFORMATIONAL, PQ-17: nothing fails unless that key''s account
    takes real code, and the key can be switched first. The switch is not the key holder''s own act: switchCowsManagementKey
    needs a CASTL key of container 0xae56... in ActiveNormal, and only a key registered at deployment can replace
    it (nine inactive keys, no way to add one), so the team holds the path. The card cites a real recognize signed
    by that key. Refuter agreed, re-running the guards and the signature recovery.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recognize() recovers the signer and requires the stored management key, which is switched through a CASTL key of an ActiveNormal container using a key registered at deployment. PQ-17 and INFORMATIONAL fit."
  claims: "c37f14289fd14ea3a9c8bcfe8f28052c9743ca3f794cd82f6df1bb30f848cc61"
related: []
---

## What happens

New custody containers are recognized only on ECDSA signatures from the enabled management key and a container's CASTL keys. If that key takes real code before it is switched, registration reverts; an EIP-7702 delegation still works. A container's CASTL key can switch it for an inactive key first.

## Evidence

- [recognize](https://etherscan.io/address/0x4e38dea24285510990e085445f9e2ec3d62fd63a#code) recovers the management key's signature with ECDSA and requires an enabled stored key.
- [switchCowsManagementKey](https://etherscan.io/address/0x4e38dea24285510990e085445f9e2ec3d62fd63a#code) expires the enabled key and enables an inactive one, signed by a container's CASTL key; 9 inactive keys are left.
- [A recognize call](https://etherscan.io/tx/0x15e5788ee9703172ff4636f602bbd7569203878493359df2696677a6fcfc8df1) to this contract succeeded.

## Reviewer notes

### Mechanism

recognize() (src/COWSManagement.sol, lines 268-383) forms a delimited message, recovers the management key with VerifySignatureUtil.verifySignature (OpenZeppelin ECDSA.recover, library line 35) and requires isCowsManagementKey(recovered) (line 316) to be Enabled in cowsManagementKeys (line 165). The constructor sets the first key Enabled and the rest Inactive (lines 110-127); cmgtKeyLeft counts the Inactive keys left. switchCowsManagementKey (lines 474-532) requires the deprecate key Enabled (line 490), the container ActiveNormal (line 492) and a CASTL key of that container to sign (lines 507-515), then sets it Expired (line 518) and the enable key Enabled (line 525), decrementing cmgtKeyLeft. The CASTL and approver keys are the container's own storage, so their replacement is the container's card. ECDSA.recover reverts with ECDSAInvalidSignature when the precompile returns no address, so recognize() reverts for a key with real code; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a key whose account has real code: verifySignature calls only ECDSA.recover (library line 35), and the contract has no isValidSignature selector in its code.
- Ruled out: A direct call that registers a container without the management key: recognize() is the only function that writes cowsContainers and containerIds (lines 371-375), and it always recovers the management key (lines 311-316).
- Ruled out: A fixed or capped gas amount on the way to the precompile: the recovery is OpenZeppelin ECDSA.recover, which calls the ecrecover builtin with all gas (ECDSA.sol line 142); no assembly call with a gas operand is on the path.
- Ruled out: A signature checked later, after another party relied on it: the management key's signature is checked in the same call that registers the container, so the loss falls on the key holder's own act and not on a party that relied on it.
- Ruled out: A path closed for good: the enabled key is an account with no code, four containers are registered, and the contract was called in the 90 days to the block (the tool's activity read).
- Ruled out: A key fixed in the code: the keys are storage, and switchCowsManagementKey changes which one is enabled; it can only pick a key registered at deployment, and 9 inactive ones are left.
- Ruled out: Other code than what runs here: the address is not a proxy (the tool read no proxy_of), and its verified source is this management contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: switchCowsManagementKey's CASTL-signed gate re-confirmed live. Holds.
