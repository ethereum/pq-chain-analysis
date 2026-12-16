---
id: makermanager-275a7d7c-signed-shortcut-lost
format: 2
title: Argent wallet owners with real code lose relayed Maker loan calls
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path stops, and only for an owner that takes real code; direct calls to removeCollateral
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  name: MakerManager
  project: argent
  code: verified
  code_url: https://etherscan.io/address/0x275a7d7c267793fa3df3f91027d83bdb193134a5#code
  copies: 2
  family: f5fc55be818d2483816dd6a239a96025
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell wallet owners whose accounts will take real code to call removeCollateral directly before migrating;
  the Maker CDP system is caged.
evidence_level: source
checks:
- id: ecdsa
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  line: 620
  has: return ecrecover(_signedHash, v, r, s);
  says: the relayed call's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner-match
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  lines:
  - 705
  - 708
  has: return isOwner(_wallet, signer);
  says: the recovered address must be the wallet's owner
  for:
  - evidence-1
  - justification
  - what
- id: is-owner
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  line: 440
  has: return _wallet.owner() == _addr;
  says: the owner is the address the wallet stores
  for:
  - evidence-1
- id: one-sig
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  lines:
  - 710
  - 712
  has: return 1;
  says: a relayed call needs exactly one signature
  for:
  - evidence-1
- id: execute-sig
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  lines:
  - 520
  - 522
  has: if(requiredSignatures == 0 || validateSignatures(_wallet, _data, signHash, _signatures)) {
  says: execute runs the relayed data only after the signature validates
  for:
  - evidence-1
  - what
- id: direct-owner
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  line: 393
  has: 'require(msg.sender == address(this) || isOwner(_wallet, msg.sender), "BM: must be an owner for the wallet");'
  says: onlyWalletOwner accepts the module itself (a relayed call) or the wallet's owner as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: open-loan
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  lines:
  - 785
  - 801
  has: onlyWalletOwner(_wallet)
  says: openLoan is guarded by onlyWalletOwner
  for:
  - evidence-2
- id: close-loan
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  lines:
  - 808
  - 818
  has: onlyWalletOwner(_wallet)
  says: closeLoan is guarded by onlyWalletOwner
  for:
  - evidence-2
- id: add-collateral
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  lines:
  - 827
  - 840
  has: onlyWalletOwner(_wallet)
  says: addCollateral is guarded by onlyWalletOwner
  for:
  - evidence-2
- id: remove-collateral
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  lines:
  - 849
  - 862
  has: onlyWalletOwner(_wallet)
  says: removeCollateral is guarded by onlyWalletOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-debt
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  lines:
  - 871
  - 884
  has: onlyWalletOwner(_wallet)
  says: addDebt is guarded by onlyWalletOwner
  for:
  - evidence-2
- id: remove-debt
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  lines:
  - 893
  - 906
  has: onlyWalletOwner(_wallet)
  says: removeDebt is guarded by onlyWalletOwner
  for:
  - evidence-2
- id: only-when-unlocked
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  lines:
  - 754
  - 758
  has: 'require(!guardianStorage.isLocked(_wallet), "MakerManager: wallet must be unlocked");'
  says: the guardian lock applies to both the relayed and the direct path
  for:
  - notes
- id: purpose
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  line: 717
  has: '@dev Module to borrow tokens with MakerDAO'
  says: the source describes the module's purpose
  for:
  - what
- id: team
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  line: 718
  has: '@author Olivier VDB - <olivier@argent.xyz>'
  says: the verified source names Argent
  for:
  - project
- id: contract-name
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  line: 720
  has: contract MakerManager is Loan, BaseModule, RelayerModule, OnlyOwnerModule {
  says: the contract is MakerManager and implements the Loan module
  for:
  - notes
- id: add-module
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  lines:
  - 419
  - 422
  has: 'require(registry.isRegisteredModule(address(_module)), "BM: module is not registered");'
  says: a wallet owner can add a registered module to a wallet with addModule
  for:
  - notes
- id: refund
  source: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  file: MakerManager.sol
  lines:
  - 633
  - 636
  has: if(_gasPrice > 0 && _signatures > 1 && amount <= _gasLimit) {
  says: the relayer refund pays only for more than one signature
  for:
  - notes
- id: no-1271
  selector: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - notes
- id: no-1271-old
  selector: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 function
  for:
  - notes
- id: no-proxy-slot
  storage: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
- id: registry-slot
  storage: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  slot: '0x0'
  is: '0x0000000000000000000000008ff41919435d50f113afd5bc25b88acf4cc3d8cc'
  says: the module reads registry 0x8ff4...d8cc
  for:
  - evidence-3
- id: registered
  call: '0x8ff41919435d50f113afd5bc25b88acf4cc3d8cc'
  fn: isRegisteredModule(address)(bool)
  args:
  - '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  is: true
  says: the registry lists this module as registered
  for:
  - evidence-3
- id: module-name
  call: '0x8ff41919435d50f113afd5bc25b88acf4cc3d8cc'
  fn: moduleInfo(address)(bytes32)
  args:
  - '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  is: '0x4d616b65724d616e616765720000000000000000000000000000000000000000'
  says: the registry names it MakerManager
  for:
  - evidence-3
- id: maker-cdp
  call: '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  fn: makerCdp()(address)
  is: '0x448a5065aebb8e423f0896e6c5d525c040f59af3'
  says: the module reads the MakerDAO SCD Tub 0x448a...9af3
  for:
  - notes
- id: cdp-cap
  call: '0x448a5065aebb8e423f0896e6c5d525c040f59af3'
  fn: cap()(uint256)
  is: 20000000000000000000000000
  says: the Maker CDP contract it reads still has a debt cap at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  is: 0
  says: the module holds no ETH at the block
  for:
  - notes
- id: sai
  call: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  fn: balanceOf(address)(uint256)
  args:
  - '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  is: 0
  says: the module holds no SAI at the block
  for:
  - notes
- id: mkr
  call: '0x9f8f72aa9304c8b593d555f12ef6589cc3a579a2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  is: 0
  says: the module holds no MKR at the block
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  is: 0
  says: the module holds no WETH at the block
  for:
  - notes
- id: peth
  call: '0xf53ad2c6851052a81b42133467480961b2321c09'
  fn: balanceOf(address)(uint256)
  args:
  - '0x275a7d7c267793fa3df3f91027d83bdb193134a5'
  is: 0
  says: the module holds no PETH at the block
  for:
  - notes
- id: tub-off
  call: '0x448a5065aebb8e423f0896e6c5d525c040f59af3'
  fn: off()(bool)
  is: true
  says: the Maker SCD Tub is caged (off = true) at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tub-out
  call: '0x448a5065aebb8e423f0896e6c5d525c040f59af3'
  fn: out()(bool)
  is: true
  says: the Tub allows post-cage exit (out = true) at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tub-open-reverts
  call: '0x448a5065aebb8e423f0896e6c5d525c040f59af3'
  fn: open()(bytes32)
  reverts: true
  says: Tub.open() reverts at the block because off = true
  for:
  - action
  - evidence-2
  - what
- id: tub-pep
  call: '0xf4478157da574c5635bd766641f1083f26cd4cd9'
  fn: peek()(bytes32,bool)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - false
  says: the Tub's pep price feed returns no value (0, false)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-275a7d7c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1, what-2, justification, action: at block 26,438,999 the Maker SCD Tub this module calls
    (makerCdp() = 0x448a5065aebb8e423f0896e6c5d525c040f59af3) is caged: off() = true and out() = true, open() reverts,
    and the pep feed returns (0,false). openLoan, addCollateral, addDebt, removeDebt and closeLoan all revert in
    the Tub (open/join/draw/wipe/shut require !off); only removeCollateral (free, then exit with out() = true) can
    still succeed. The card should state this state at the block instead o (the card was edited after this answer)'
- who: reader-134, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Argent MakerManager at 0x275a7d7c267793fa3df3f91027d83bdb193134a5: execute recovers one ECDSA
    signature with ecrecover and requires it to be the wallet''s owner (MakerManager.sol lines 502-528, 705-708,
    620, 440, 520-522); the loan functions are guarded by onlyWalletOwner (line 393), which also accepts a direct
    call from the owner. The Maker SCD Tub it reads (0x448a5065aebb8e423f0896e6c5d525c040f59af3) is caged at the
    block: off() is true, out() is true, open() reverts, and its pep feed 0xf4478157da574c5635bd766641f1083f26cd4cd9
    returns (0, false). open, join, draw, wipe and shut require !off and no function clears off, so openLoan, addCollateral,
    addDebt, removeDebt and closeLoan revert; only removeCollateral remains callable. LOW -> INFORMATIONAL PQ-19,
    liveness: an owner whose account takes real code loses the signed path, while an EIP-7702 delegation keeps working
    and direct removeCollateral still works. Resolved the refuter''s objection: the card now states the caged Maker
    CDP system and that only removeCollateral remains callable, with checks tub-off, tub-out, tub-open-reverts and
    tub-pep; action updated accordingly. No second refuter was started for the same objection; the corrected draft
    was accepted.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: execute recovers one ECDSA signature and requires the wallet owner, loan functions accept a direct owner call, and the Maker SCD Tub is caged so only removeCollateral remains callable; checks for tub-off, tub-out, tub-open-reverts and tub-pep pass."
  claims: "73594cd9a81a966145bdc942a67a15ef0288755b84d7ca1088b9a26f08d1052f"
related: []
---

## What happens

Argent's MakerManager runs MakerDAO CDP calls by direct call or ECDSA-signed relay. The Maker CDP system is caged at the block, so only removeCollateral remains callable. An owner whose account takes real code loses the signed path; direct removeCollateral still works and EIP-7702 keeps working.

## Evidence

- [execute](https://etherscan.io/address/0x275a7d7c267793fa3df3f91027d83bdb193134a5#code) recovers the relayed call's one signature with ECDSA and runs it only if it is the wallet's owner.
- [loan functions](https://etherscan.io/address/0x275a7d7c267793fa3df3f91027d83bdb193134a5#code) accept direct calls from the owner; the caged Maker CDP Tub leaves only removeCollateral callable.
- The [module registry](https://etherscan.io/address/0x8ff41919435d50f113afd5bc25b88acf4cc3d8cc) this module reads lists it as a registered module named MakerManager.

## Reviewer notes

### Mechanism

execute (RelayerModule lines 502-528) builds the signed hash, checks the incremental nonce, and requires one signature (OnlyOwnerModule lines 710-712). validateSignatures (lines 705-708) recovers it with ecrecover (recoverSigner line 620) and compares it with the wallet's owner (isOwner line 440). On a match the module calls itself with the relayed data (line 522). The loan functions (openLoan, closeLoan, addCollateral, removeCollateral, addDebt, removeDebt; lines 785-906) are guarded by onlyWalletOwner (line 393), which accepts the module itself or the wallet's owner, and by onlyWhenUnlocked (lines 754-758). The Maker SCD Tub (makerCdp() = 0x448a5065aebb8e423f0896e6c5d525c040f59af3) is caged at the block: off() is true, out() is true, open() reverts, and its pep feed 0xf4478157da574c5635bd766641f1083f26cd4cd9 returns (0, false). open, join, draw, wipe and shut require !off and no function clears off, so openLoan, addCollateral, addDebt, removeDebt and closeLoan revert; only removeCollateral (free then exit allowed by out()) can still go through. Under EIP-8151 an owner with real code loses the relayed path, while an EIP-7702 delegation keeps working and direct removeCollateral still works. addModule is strictOnlyWalletOwner and init is onlyWallet, so neither runs through execute.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with real code: validateSignatures (lines 705-708) compares the recovered address only, and neither isValidSignature selector is in the code.
- Ruled out: a gas amount fixed in the code: the recovery is Solidity's ecrecover (line 620), which forwards all gas, and execute's self-call (line 522) forwards all gas.
- Ruled out: a relayer refund that the change would void: refund pays only for more than one signature (lines 633-636), and this module requires exactly one (lines 710-712).
- Ruled out: a signature checked later after another party relied on it: execute validates the signature in the same call that runs the action (lines 520-522).
- Ruled out: the direct path closed by the guardian lock: onlyWhenUnlocked (lines 754-758) guards the relayed and the direct call alike.
- Ruled out: the Maker CDP system is caged at the block: Tub off() and out() are true, open() reverts, and its pep feed returns (0, false); only removeCollateral remains callable.
- Ruled out: unused implementation: the address is not a proxy (the EIP-1967 slot is empty); it is the module itself.
- Ruled out: which wallets enabled this module and their CDP positions need event logs and were not read.
- Ruled out: copies: the row says 2 addresses run this code, but the dossier lists none; they are not part of this card.
- Ruled out: value: the address holds no ETH, SAI, MKR, WETH or PETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
