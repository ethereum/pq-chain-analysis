---
id: blockchainassetmanager-03fba07b-rotate-signer-before-migrating
format: 2
title: Asset manager dispatchers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a dispatcher's account takes real code; the admin Safe can then grant the role to a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03fba07b98ce91ab9d8ee3c70817ab340b12b20c'
  name: BlockchainAssetManager
  code: verified
  code_url: https://etherscan.io/address/0x03fba07b98ce91ab9d8ee3c70817ab340b12b20c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb977bdbef480aeb3521cba7eb4001aa2f057714a'
value:
  usd: 3031
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the dispatcher role to a new key with updateDispatcherRoles before a dispatcher's account moves to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x03fba07b98ce91ab9d8ee3c70817ab340b12b20c'
  file: src/Bam.sol
  line: 331
  has: address recoveredSigner = hash.recover(signature);
  says: isValidSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x03fba07b98ce91ab9d8ee3c70817ab340b12b20c'
  file: src/Bam.sol
  lines:
  - 333
  - 337
  has: if (hasRole(DISPATCHER_ROLE, recoveredSigner)) {
  says: the signature is valid only when the recovered address holds the dispatcher role; otherwise 0xffffffff
  for:
  - evidence-1
  - justification
  - what
- id: comment
  source: '0x03fba07b98ce91ab9d8ee3c70817ab340b12b20c'
  file: src/Bam.sol
  line: 325
  has: Called externally by other smart contracts to verify the signature was signed by a dispatcher
  says: other contracts call it to verify a dispatcher's signature
  for:
  - what
- id: rotate
  source: '0x03fba07b98ce91ab9d8ee3c70817ab340b12b20c'
  file: src/Bam.sol
  lines:
  - 416
  - 425
  has: _updateRole(users[i], dispatcherStatuses[i], DISPATCHER_ROLE);
  says: updateDispatcherRoles, callable by the default admin, grants or revokes the dispatcher role
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x03fba07b98ce91ab9d8ee3c70817ab340b12b20c'
  fn: getHasDefaultAdminRole(address)(bool)
  args:
  - '0xb977bdbef480aeb3521cba7eb4001aa2f057714a'
  is: true
  says: the Safe holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: safe
  call: '0xb977bdbef480aeb3521cba7eb4001aa2f057714a'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin is a Safe that needs two owner signatures
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x03fba07b98ce91ab9d8ee3c70817ab340b12b20c'
  fn: owner()(address)
  is: '0xb977bdbef480aeb3521cba7eb4001aa2f057714a'
  says: the owner, who receives withdrawals, is the admin Safe
  for:
  - whose
- id: fund-admin
  source: '0x03fba07b98ce91ab9d8ee3c70817ab340b12b20c'
  file: src/Bam.sol
  line: 251
  has: function fundIndexFundWithNativeCurrency() external payable onlyRole(DEFAULT_ADMIN_ROLE) whenNotPaused {
  says: only the admin funds the contract
  for:
  - whose
- id: withdraw-owner
  source: '0x03fba07b98ce91ab9d8ee3c70817ab340b12b20c'
  file: src/Bam.sol
  line: 448
  has: SafeERC20.safeTransfer(IERC20(token), owner(), amount);
  says: withdrawals go to the owner
  for:
  - whose
- id: disp-role
  call: '0x03fba07b98ce91ab9d8ee3c70817ab340b12b20c'
  fn: getHasDispatcherRole(address)(bool)
  args:
  - '0x7a60a79582b92257d3de1515d0815198923809cb'
  is: true
  says: the account seen signing holds the dispatcher role
  for:
  - what
- id: disp-code
  code: '0x7a60a79582b92257d3de1515d0815198923809cb'
  is: delegation
  says: that dispatcher has an EIP-7702 delegation, which still recovers
  for:
  - what
- id: paused
  call: '0x03fba07b98ce91ab9d8ee3c70817ab340b12b20c'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: safe-nonce
  call: '0xb977bdbef480aeb3521cba7eb4001aa2f057714a'
  fn: nonce()(uint256)
  is: 7
  says: the admin Safe has executed seven transactions
  for:
  - notes
- id: swap-tx
  tx: '0x7b3e922b1e8035d79ca52ce8f098a61679a4f5214a7529cc95f68cb92534dcb0'
  to: '0x03fba07b98ce91ab9d8ee3c70817ab340b12b20c'
  ok: true
  says: a dispatcher's swap through this contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-03fba07b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BlockchainAssetManager (verified): isValidSignature accepts a signature only when the ECDSA signer
    holds the dispatcher role; the admin, an active 2-of-3 Safe, can grant the role to a new key with updateDispatcherRoles:
    migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. The dispatcher seen signing holds an EIP-7702
    delegation, which keeps working. Funds are the operator''s. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (src/Bam.sol:330-338) accepts only a recovered DISPATCHER_ROLE holder; updateDispatcherRoles (416-430) lets the admin Safe (threshold 2, holds admin) rotate it"
  claims: "0c38b4b371a33202fbfd798c578a2d03b19d7d92d6dca49fbe33c4fbebcc314c"
related: []
---

## What happens

Other contracts ask this asset manager whether a signature made for it is valid; it says yes when the ECDSA signer holds its dispatcher role. A dispatcher whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x03fba07b98ce91ab9d8ee3c70817ab340b12b20c#code) recovers the signer with ECDSA and accepts it only if it holds the dispatcher role.
- [updateDispatcherRoles](https://etherscan.io/address/0x03fba07b98ce91ab9d8ee3c70817ab340b12b20c#code) lets the admin, a 2-of-3 Safe, grant or revoke the dispatcher role.

## Reviewer notes

### Mechanism

isValidSignature (Bam.sol, lines 330-338) recovers the signer of the hash with OpenZeppelin ECDSA and returns the ERC-1271 magic value only when that address holds DISPATCHER_ROLE; it has no branch for a signer with code. updateDispatcherRoles (lines 416-430) grants or revokes DISPATCHER_ROLE and is callable by DEFAULT_ADMIN_ROLE, held at the block by the Safe 0xb977bdbef480aeb3521cba7eb4001aa2f057714a (threshold 2, version 1.4.1), which is also owner() and the recipient of the paused-only withdrawals (lines 441-502). Funding is admin-only (lines 251-283), so the money is the operator's. The dispatcher 0x7a60a79582b92257d3de1515d0815198923809cb holds the role and has an EIP-7702 delegation at the block, so it still recovers. A dispatcher's swap (tx 0x7b3e922b...) calls executeSwap with a router command that carries a signature for this contract, which the router's permit contract checks through isValidSignature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a dispatcher with real code: isValidSignature has none (lines 330-338).
- Ruled out: a fixed gas amount: the recovery uses the OpenZeppelin ECDSA library, which forwards all gas to the precompile.
- Ruled out: a paused or closed path: paused() is false at the block, and the admin Safe has executed transactions (nonce 7).
- Ruled out: a dispatcher already holding real code: the dispatcher seen signing has only an EIP-7702 delegation at the block.
- Ruled out: an owner of the admin Safe moving to real code is the Safe's own matter, not this contract's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
