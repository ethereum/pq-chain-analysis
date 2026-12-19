---
id: eip712typeddatasafemodule-846d961b-rotate-signer-before-migrating
format: 2
title: Managers of Safes on Brava's older module must rotate keys before real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only when a signer moves to real code; a Safe owner can replace managers and co-signers first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x846d961b1627212e070e0ece95f2251e73b53239'
  name: EIP712TypedDataSafeModule
  project: brava-finance
  code: verified
  code_url: https://etherscan.io/address/0x846d961b1627212e070e0ece95f2251e73b53239#code
  copies: 3
  family: 7d3429354f63a98f80cb92947470b8f0
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any manager or co-signer key in registry 0x64a7…136c before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x846d961b1627212e070e0ece95f2251e73b53239'
  file: project/contracts/auth/EIP712TypedDataSafeModule.sol
  line: 271
  has: address signer = _digest.recover(sig);
  says: each bundle signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: classify
  source: '0x846d961b1627212e070e0ece95f2251e73b53239'
  file: project/contracts/auth/EIP712TypedDataSafeModule.sol
  lines:
  - 359
  - 374
  has: revert Errors.EIP712TypedDataSafeModule_SignerNotAuthorised(signer);
  says: a recovered signer must be a Safe owner, a registry co-signer or a registry manager, else the bundle reverts
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x846d961b1627212e070e0ece95f2251e73b53239'
  file: project/contracts/auth/EIP712TypedDataSafeModule.sol
  lines:
  - 394
  - 402
  has: authRegistry.getManagerCoSignThreshold(_safeAddr)
  says: a bundle needs an owner, or a manager with the registry's number of co-signers
  for:
  - what
- id: exec
  source: '0x846d961b1627212e070e0ece95f2251e73b53239'
  file: project/contracts/auth/EIP712TypedDataSafeModule.sol
  line: 485
  has: ISafe(safeAddr).execTransactionFromModuleReturnData(
  says: the approved sequence runs in the user's Safe through the module interface
  for:
  - what
  - whose
- id: usersafe
  source: '0x846d961b1627212e070e0ece95f2251e73b53239'
  file: project/contracts/auth/SafeDeployment.sol
  line: 104
  has: function deploySafe(address _userAddress)
  says: each Safe is deployed for one user address
  for:
  - whose
- id: init
  call: '0x846d961b1627212e070e0ece95f2251e73b53239'
  fn: isInitialized()(bool)
  is: true
  says: the module is configured, so executeBundle can run
  for:
  - what
- id: registry
  call: '0x846d961b1627212e070e0ece95f2251e73b53239'
  fn: authRegistry()(address)
  is: '0x64a75f5a319909fd5ac4ea12bfcf89729c36136c'
  says: the registry whose managers and co-signers this module trusts
  for:
  - action
  - what
- id: rotate
  source: '0x846d961b1627212e070e0ece95f2251e73b53239'
  file: project/contracts/auth/AuthRegistry.sol
  lines:
  - 111
  - 135
  has: _assertSignerIsOwner(_safe, signer);
  says: applyAuthBundle replaces a Safe's managers and co-signers on a bundle signed by a Safe owner
  for:
  - action
  - justification
- id: rotate-sel
  selector: '0x64a75f5a319909fd5ac4ea12bfcf89729c36136c'
  fn: applyAuthBundle(address,(uint256,(uint256,address[],address[],uint256,(address,uint8[])[])),bytes)
  says: the registry this module uses has applyAuthBundle
  for:
  - action
  - justification
- id: factory
  call: '0x846d961b1627212e070e0ece95f2251e73b53239'
  fn: SAFE_DEPLOYMENT()(address)
  is: '0x7a4c05149de13dd991e2a7c1c1b0839c694c38f9'
  says: the Safe factory this module uses
  for:
  - evidence-2
  - what
- id: setupreg
  call: '0x7a4c05149de13dd991e2a7c1c1b0839c694c38f9'
  fn: getSetupRegistry()(address)
  is: '0x1c741e48855602630d262b46f510baa0ff5e06d9'
  says: the factory takes the modules for new Safes from this setup registry
  for:
  - evidence-2
  - what
- id: notcurrent
  call: '0x1c741e48855602630d262b46f510baa0ff5e06d9'
  fn: isModuleInCurrentConfig(address)(bool)
  args:
  - '0x846d961b1627212e070e0ece95f2251e73b53239'
  is: false
  says: new Safes are not set up with this module
  for:
  - evidence-2
  - what
- id: singleton
  call: '0x7a4c05149de13dd991e2a7c1c1b0839c694c38f9'
  fn: getSafeSingleton()(address)
  is: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  says: Brava's Safes run this Safe singleton
  for:
  - evidence-3
- id: approvehash
  selector: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  fn: approveHash(bytes32)
  says: a Safe owner can approve a Safe transaction on chain without a signature
  for:
  - evidence-3
- id: team
  source: '0x846d961b1627212e070e0ece95f2251e73b53239'
  file: project/contracts/auth/EIP712TypedDataSafeModule.sol
  line: 26
  has: /// @author Brava Finance
  says: the verified source names Brava Finance as its author
  for:
  - project
- id: newcurrent
  call: '0x1c741e48855602630d262b46f510baa0ff5e06d9'
  fn: isModuleInCurrentConfig(address)(bool)
  args:
  - '0x8c2e945a8d460b4333e52dd47f0a639f54fa81af'
  is: true
  says: new Safes are set up with module 0x8c2e…81af
  for:
  - evidence-2
  - what
- id: newregistry
  call: '0x8c2e945a8d460b4333e52dd47f0a639f54fa81af'
  fn: authRegistry()(address)
  is: '0xadacaa4240d2656da88aa158d97d8a801e9b21d8'
  says: the current module trusts another registry, 0xadac…21d8
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-846d961b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: this address is a replaced Brava module version (setup now enables 0x8c2e... with registry
    0xadac...); the card should say it concerns only Safes still enabling this old module, not Brava Safe managers
    in general; action/path state: the card should state the path is dormant (no calls in 90 days, not in the current
    setup) and that it is not established whether any Safe still enables it, naming registry 0x64a7... (the card
    was edited after this answer)'
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, corrected by its author on the refuter''s objections: the card now covers only Safes that still
    enable this older Brava module, names its registry 0x64a7...136c, and states that new Safes are set up with
    module 0x8c2e...81af and registry 0xadac...21d8 (backed by checks). The module accepts bundle signatures recovered
    with ECDSA from Safe owners and from managers and co-signers in its registry, which a Safe owner can replace:
    PQ-17, INFORMATIONAL. The path is dormant as far as can be read (no calls in 90 days, not in the current setup);
    which Safes still enable it stays an open question, so the card stays a candidate.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeBundle accepts only ECDSA-recovered owners, co-signers or managers (lines 271, 359-374), applyAuthBundle rotates them; isInitialized, setup registry and dormant state match the node"
  claims: "c36e60cb9d88fda0c80be68e0a51278411e6dd63c0acef31cdbba4e0df362950"
- who: "skylenet:T-01a2634b-b3f1-7685-a800-e7ef96381b10, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeBundle recovers each signer with ECDSA and classifies via the Safe or registry (lines 271, 359-374); rotation by applyAuthBundle verified; dormant: not in the setup registry's current config, no calls in 90 days"
  claims: "c36e60cb9d88fda0c80be68e0a51278411e6dd63c0acef31cdbba4e0df362950"
related: []
---

## What happens

This older Brava module runs a Safe on ECDSA bundles from an owner, or a manager and co-signers in registry 0x64a7…136c. A signer whose account takes real code stops counting; a 7702 delegation still works. New Safes get module 0x8c2e…81af instead; nobody called this one in 90 days: it is dormant.

## Evidence

- [executeBundle](https://etherscan.io/address/0x846d961b1627212e070e0ece95f2251e73b53239#code) recovers each signature with ECDSA and rejects a signer that is not an owner, co-signer or manager of the Safe.
- Brava's [setup registry](https://etherscan.io/address/0x1c741e48855602630d262b46f510baa0ff5e06d9#readContract) gives new Safes module 0x8c2e…81af, which uses registry 0xadac…21d8.
- A Safe owner can still act on its Safe directly, through the Safe's own [approveHash](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code).

## Reviewer notes

### Mechanism

This card covers only Safes that still enable this older module. executeBundle (lines 204-239) is gated only by isInitialized (true at the block), the bundle's expiry and the Safe's sequence nonce. _recoverSigners (lines 250-287) recovers every 65-byte signature with OpenZeppelin ECDSA.recover. _classifySigners (lines 350-375) counts a signer as owner if the Safe's isOwner says so, else as co-signer or manager from the AuthRegistry at 0x64a7...136c, and reverts for anyone else. _verifyThresholds (lines 388-404) needs an owner, or a manager plus the registry's co-sign threshold. The sequence then runs in the Safe through execTransactionFromModuleReturnData, which the Safe allows only for an enabled module. Under EIP-8151 a signer with real code recovers nothing and the bundle reverts. Managers and co-signers are replaced by applyAuthBundle on the registry, which an owner of the Safe signs (registry source lines 111-135, selector present at 0x64a7). Owners are the Safe's own and are changed through the Safe. State at the block: initialized, not in the setup registry's current config (which lists 0x8c2e...81af with registry 0xadac...21d8), and no calls in the 90 days to the block: dormant as far as can be read.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: _recoverSigners and _classifySigners have none (lines 250-287, 350-375).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, which forwards all gas; the study lists no replay for this code.
- Ruled out: a pause or other stored switch on executeBundle: only isInitialized, which is true and cannot be unset.
- Ruled out: the current module 0x8c2e945a8d460b4333e52dd47f0a639f54fa81af in the factory's setup runs other code (40,713 bytes) with registry 0xadacaa4240d2656da88aa158d97d8a801e9b21d8; it is not this address, its Safes are not covered here, and it gets its own row if affected.

### Questions

- Which Safes have this module enabled at block 26,438,999? Only the Safes' EnabledModule and DisabledModule logs show it. If no Safe has it enabled, the address is a retired version and the row is not affected; the study's data shows no call to it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
