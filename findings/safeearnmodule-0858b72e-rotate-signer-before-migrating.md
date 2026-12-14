---
id: safeearnmodule-0858b72e-rotate-signer-before-migrating
format: 2
title: Safe Earn module refuses a relayer's orders once its key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a relayer moves its account to real code; the owner or another relayer can authorize
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0858b72e848ef1d267dd6d3651b841237909ba01'
  name: SafeEarnModule
  code: verified
  code_url: https://etherscan.io/address/0x0858b72e848ef1d267dd6d3651b841237909ba01#code
  copies: 1
  upgradeable: 'no'
  admin: '0x56aed5eb340d661993d1aa4907f5e7a293ea1082'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Authorize a new relayer key with addAuthorizedRelayer before a relayer's account moves to real code, then
  remove the old key.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0858b72e848ef1d267dd6d3651b841237909ba01'
  file: src/SafeEarnModule.sol
  line: 335
  has: address signer = ECDSA.recover(ethSignedHash, signature);
  says: the order's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: relayer-check
  source: '0x0858b72e848ef1d267dd6d3651b841237909ba01'
  file: src/SafeEarnModule.sol
  line: 337
  has: if (!authorizedRelayers[signer]) revert NotAuthorized(signer);
  says: the recovered address must be in the stored set of authorized relayers
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x0858b72e848ef1d267dd6d3651b841237909ba01'
  file: src/SafeEarnModule.sol
  lines:
  - 206
  - 211
  has: if (msg.sender != owner() && !authorizedRelayers[msg.sender]) {
  says: addAuthorizedRelayer lets the owner or any authorized relayer authorize a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x0858b72e848ef1d267dd6d3651b841237909ba01'
  file: src/SafeEarnModule.sol
  lines:
  - 218
  - 223
  has: authorizedRelayers[relayer] = false;
  says: removeAuthorizedRelayer lets the owner or another authorized relayer remove a key
  for:
  - action
  - evidence-2
- id: safe-deposit
  source: '0x0858b72e848ef1d267dd6d3651b841237909ba01'
  file: src/SafeEarnModule.sol
  line: 434
  has: if (!ISafe(safe).execTransactionFromModule(wrapper, 0, depositData, 0)) {
  says: a signed deposit moves the Safe's own tokens through the Safe
  for:
  - what
  - whose
- id: safe-redeem
  source: '0x0858b72e848ef1d267dd6d3651b841237909ba01'
  file: src/SafeEarnModule.sol
  line: 520
  has: if (!ISafe(safe).execTransactionFromModule(wrapper, 0, redeemData, 0)) {
  says: a signed withdrawal redeems the Safe's wrapper shares through the Safe
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0x0858b72e848ef1d267dd6d3651b841237909ba01'
  has: 1626ba7e
  absent: true
  says: the module never asks a signer through ERC-1271
  for:
  - what
- id: owner
  call: '0x0858b72e848ef1d267dd6d3651b841237909ba01'
  fn: owner()(address)
  is: '0x56aed5eb340d661993d1aa4907f5e7a293ea1082'
  says: the owner that can add and remove relayers
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x56aed5eb340d661993d1aa4907f5e7a293ea1082'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x56aed5eb340d661993d1aa4907f5e7a293ea1082'
  min: 42
  says: the owner has sent transactions, so its key is live
  for:
  - evidence-2
- id: relayer-on
  call: '0x0858b72e848ef1d267dd6d3651b841237909ba01'
  fn: authorizedRelayers(address)(bool)
  args:
  - '0x8d55257fa2b5248837cfc3ea48e5c561902d3327'
  is: true
  says: the relayer set at deployment is still authorized
  for:
  - evidence-3
- id: relayer-eoa
  code: '0x8d55257fa2b5248837cfc3ea48e5c561902d3327'
  is: empty
  says: that relayer's account has no code
  for:
  - evidence-3
- id: not-yet
  code: '0x0858b72e848ef1d267dd6d3651b841237909ba01'
  is: empty
  at: 24783774
  says: the module had no code the block before its deployment
  for:
  - notes
- id: deployed
  code: '0x0858b72e848ef1d267dd6d3651b841237909ba01'
  is: contract
  at: 24783775
  says: the module was deployed at block 24,783,775
  for:
  - notes
- id: no-installs
  logs: '0x0858b72e848ef1d267dd6d3651b841237909ba01'
  topic: '0x27b541a16df0902e262f34789782092ab25125513b8ed73608e802951771b928'
  from: 24783775
  count: 0
  says: 'no ModuleInitialized event since deployment: no Safe has installed the module'
  for:
  - what
- id: oninstall-open
  source: '0x0858b72e848ef1d267dd6d3651b841237909ba01'
  file: src/SafeEarnModule.sol
  line: 236
  has: function onInstall(bytes calldata data) external {
  says: any Safe can install the module; no pause or phase
  for:
  - what
- id: needs-install
  source: '0x0858b72e848ef1d267dd6d3651b841237909ba01'
  file: src/SafeEarnModule.sol
  line: 366
  has: if (config.rootHash == bytes32(0)) revert ModuleNotInitialized(safe);
  says: a signed order runs only for a Safe that installed the module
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
- who: r-0858b72e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SafeEarnModule: a Safe module that deposits or redeems a Safe''s tokens in vault wrappers on
    an order signed by an authorized relayer (ECDSA.recover, then authorizedRelayers). The owner (an EOA with nonce
    42) or any relayer can add and remove relayer keys, so a key can be swapped before its account takes code. The
    path is open: any Safe can install the module, and relayer 0x8d55 is authorized. LOW -> INFORMATIONAL PQ-17,
    liveness. The refuter agreed and added checks (the owner''s addAuthorizedRelayer passes; a stranger''s reverts).
    No corrections.'
- who: "reader-60"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish ECDSA-only relayer orders, live key rotation, and a dormant path reopenable through onInstall; no duplicate is listed."
  claims: "f7f724a926b0d91049188327e0756d6a90e601543dc7f155bc03e40808fdfc74"
related: []
---

## What happens

This Safe module moves a Safe's tokens into or out of vault wrappers on an order an authorized relayer signs with ECDSA. It is dormant: no Safe has installed it. If a relayer's account moves to real code, its orders are refused until a new key is authorized; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x0858b72e848ef1d267dd6d3651b841237909ba01#code) recovers the signer with ECDSA and refuses it unless it is an authorized relayer.
- The [owner](https://etherscan.io/address/0x56aed5eb340d661993d1aa4907f5e7a293ea1082), an account without code, or any authorized relayer can add or remove relayer keys.
- Relayer [0x8d55…3327](https://etherscan.io/address/0x8d55257fa2b5248837cfc3ea48e5c561902d3327) is authorized at the block and has no code.

## Reviewer notes

### Mechanism

autoDeposit and autoWithdraw build a message hash over the action, chain id, token, amount, vault, fee, Safe and nonce, then _verifySignatureAndReplay applies the EIP-191 prefix, recovers the signer with ECDSA.recover and reverts with NotAuthorized unless authorizedRelayers[signer] is true; the hash is then marked used. After a merkle-proof check of the vault and fee against the Safe's stored root, the module calls execTransactionFromModule on the Safe to approve and deposit into the wrapper (receiver the Safe) or to redeem the Safe's wrapper shares back to the Safe. addAuthorizedRelayer and removeAuthorizedRelayer accept msg.sender equal to owner() or any authorized relayer, so a relayer whose account already has real code can still add a new key by a direct call. A relayer cannot remove itself; the owner or another relayer can. The constructor authorized 0x8d55257fa2b5248837cfc3ea48e5c561902d3327 (event in the deployment transaction 0x3247cc90…797c4 at block 24,783,775); it is still authorized at block 26,438,999, has no code and nonce 0. The owner 0x56aed5eb…1082 is an account without code with nonce 42, and deployed the module. State at the block: dormant. ModuleInitialized was never emitted from deployment (block 24,783,775) to the block, so no Safe has a config and every order reverts ModuleNotInitialized; onInstall is open to any Safe, which reopens the path at any time.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a relayer with code: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a failure with nobody migrating: the recovery is the Solidity ecrecover builtin inside OpenZeppelin ECDSA, which forwards all remaining gas; no constant gas amount is given to the precompile.
- Ruled out: a proxy or unused implementation: the address is not a proxy and its owner and relayer are set at the block.
- Ruled out: a direct path for the same act: autoDeposit and autoWithdraw need a relayer signature whoever sends them, so this is not a shortcut beside a direct call. The VaultWrapper source in this bundle lets the share owner (the Safe) redeem its own shares (redeem, line 574), so a migrating relayer stops the automatic moves but locks nothing.
- Ruled out: use: the factory 0x1ee782fb…fb41 has nonce 2 at the block, one wrapper (0x3238ba5f…1dff, USDC, created by the owner at block 24,783,795) holding about 1.02 USDC of assets; whether any Safe installed this module needs its ModuleInitialized logs, which were not scanned. The card does not depend on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
