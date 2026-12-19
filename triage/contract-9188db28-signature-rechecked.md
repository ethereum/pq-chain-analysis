---
id: contract-9188db28-signature-rechecked
format: 2
title: Recipients lose signed multisig payouts if an owner takes real code
status: candidate
severity: CRITICAL
justification: No update path; a recipient relying on a signed two-owner call loses it if one owner takes real code.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9188db2825bd0ad76a2ba3aba21274428dc696e5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9188db2825bd0ad76a2ba3aba21274428dc696e5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 3549
  last: 2026-12-18
impact: funds-loss
action: Deploy a replacement multisig that checks ERC-1271 or post-quantum signatures, and move the controlled funds before owners migrate.
evidence_level: bytecode
primitive: ecrecover
checks:
- id: code
  code: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  is: contract
  bytes: 4808
  says: the address runs 4,808 bytes of contract code
  for: [what, notes]
- id: ecrecover
  bytecode: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  has: 6020604051602081039080840390855afa
  says: the code contains the built-in ecrecover helper sequence
  for: [what, evidence-1, justification, notes]
- id: execute-selector
  selector: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  fn: execute(uint8[],bytes32[],bytes32[],bytes)
  says: the dispatcher exposes execute with the expected selector
  for: [what, evidence-1, evidence-2, notes]
- id: threshold
  call: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  fn: threshold()(uint256)
  is: 2
  says: the multisig requires two owner signatures
  for: [what, justification, notes]
- id: owner-1
  call: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  fn: isOwner(address)(bool)
  args: ['0x359da213f280cdbbeee957e9eeba542cb46233bf']
  is: true
  says: owner 0x359da213f280cdbbeee957e9eeba542cb46233bf is an owner at the block
  for: [what, notes]
- id: owner-2
  call: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  fn: isOwner(address)(bool)
  args: ['0x3dcbec599e76450fad8b5e4eafaabbdb1b3043c1']
  is: true
  says: owner 0x3dcbec599e76450fad8b5e4eafaabbdb1b3043c1 is an owner at the block
  for: [what, notes]
- id: owner-3
  call: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  fn: isOwner(address)(bool)
  args: ['0x9fbcee53081378c750ac8dffdfe0381983cffa4f']
  is: true
  says: owner 0x9fbcee53081378c750ac8dffdfe0381983cffa4f is an owner at the block
  for: [what, notes]
- id: owner-4
  call: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  fn: isOwner(address)(bool)
  args: ['0xead3f76f61c159ff6270ceda16dfe8e69d1d6132']
  is: true
  says: owner 0xead3f76f61c159ff6270ceda16dfe8e69d1d6132 is an owner at the block
  for: [what, notes]
- id: no-upgrade
  selector: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [justification, action, notes]
- id: no-upgrade2
  selector: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for: [justification, action, notes]
- id: no-transfer-owner
  selector: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership function
  for: [notes]
- id: no-add-owner
  selector: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  fn: addOwner(address)
  absent: true
  says: the code has no addOwner function
  for: [notes]
- id: no-remove-owner
  selector: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  fn: removeOwner(address)
  absent: true
  says: the code has no removeOwner function
  for: [notes]
- id: no-change-threshold
  selector: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  fn: changeThreshold(uint256)
  absent: true
  says: the code has no changeThreshold function
  for: [notes]
- id: no-1271
  selector: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for: [justification, notes]
- id: target-owner
  call: '0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4'
  fn: owner()(address)
  is: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  says: the controlled contract names the multisig as its owner
  for: [what, evidence-3, justification, notes]
- id: target-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4']
  is: '1390439559749585875779'
  says: the controlled contract holds 1,390.439559749586 ETH at the block
  for: [evidence-3, justification, notes]
- id: target-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4']
  is: '446360596969'
  says: the controlled contract holds 446,360.596969 USDC at the block
  for: [evidence-3, justification, notes]
- id: multisig-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x9188db2825bd0ad76a2ba3aba21274428dc696e5']
  is: 0
  says: the multisig address itself holds 0 ETH at the block
  for: [notes]
- id: execute-tx
  tx: '0x617d1c9b0018a5b1f6fd0eef5b65658ce80a23c9f590e161da3bf5f000dd1cf1'
  to: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  ok: true
  says: a relayer called execute with two signatures and the call succeeded
  for: [evidence-2, notes]
- id: target-code
  bytecode: '0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4'
  has: 7f0000000000000000000000009188db2825bd0ad76a2ba3aba21274428dc696e5
  says: the controlled contract embeds the multisig address as its owner
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a28df1-c13b-70e9-b7a9-54bd3e59753f, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This multisig executes a call to another contract after recovering two of four owner signatures over the call data. A recipient relies on a signed call; if one signing owner moves its account to real code first, the recovery returns no address and execute reverts.

## Evidence

- The [multisig bytecode](https://etherscan.io/address/0x9188db2825bd0ad76a2ba3aba21274428dc696e5#code) recovers owner signatures with ecrecover and calls a target with the signed data.
- [A recent execute](https://etherscan.io/tx/0x617d1c9b0018a5b1f6fd0eef5b65658ce80a23c9f590e161da3bf5f000dd1cf1) carried two owner signatures and succeeded.
- The [controlled contract](https://etherscan.io/address/0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4#code) names this multisig as owner and holds 1,390.439559749586 ETH and 446,360.596969 USDC at the block.

## Reviewer notes

### Mechanism

The runtime code is 4,808 bytes and not a proxy. execute(uint8[] v,bytes32[] r,bytes32[] s,bytes data) (selector 0x5bebe4ee) hashes data, recovers threshold (slot 1, 2) signatures with the ecrecover precompile, requires each recovered address to be an owner (mapping slot 0) in strictly ascending order, checks a value derived from the caller's nonce (mapping slot 2) against a field decoded from the RLP data, advances that nonce, and CALLs the decoded target with the decoded value and calldata. No function adds or removes an owner, changes the threshold, or upgrades the code. At the block, isOwner returns true for four owner addresses and threshold() is 2. The controlled contract 0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4 was deployed at block 17,886,451, outside this scan's range; its owner() is this multisig, its token and ETH transfer functions require msg.sender to be this multisig, and it holds 1,390.439559749586 ETH and 446,360.596969 USDC. A recipient holding a signed execute call loses it if one of the two signing owners takes real code before execution: the recovery returns no address and execute reverts. One owner cannot cancel a signed call without a second owner consuming the nonce.

### Checks

- Header facts at block 26,660,000: 4,808 bytes, not a proxy, upgradeable no; Sourcify and Routescan report no verified source; Blockscout returned HTTP 500 during verification. This address holds 0 ETH and 0 priced tokens.
- State at block: threshold() 2; isOwner true for 0x359da213f280cdbbeee957e9eeba542cb46233bf, 0x3dcbec599e76450fad8b5e4eafaabbdb1b3043c1, 0x9fbcee53081378c750ac8dffdfe0381983cffa4f and 0xead3f76f61c159ff6270ceda16dfe8e69d1d6132; target owner() is this multisig.
- Target balances at block 26,660,000: 1,390.439559749586 ETH and 446,360.596969 USDC.
- Recent use: in the 90 days to the block, 3,548 direct calls to execute came from relayer 0xa4c542fc03ab644b35d0ef51bc3c58380f78b7c5 and one from 0x98257a73b02857679aac5b76f550d39d1c2d16c5, 3,549 direct transactions in all; the last was at block 26,659,956. Transaction 0x617d1c9b0018a5b1f6fd0eef5b65658ce80a23c9f590e161da3bf5f000dd1cf1 succeeded with two signatures and called the controlled contract.
- Ruled out: an owner or upgrade setter; the dispatcher has only isOwner, threshold, execute, nonces and fullNonce, and upgradeTo, upgradeToAndCall, transferOwnership, addOwner, removeOwner and changeThreshold are absent.
- Blockscout gap: during verification the explorer returned HTTP 500; Sourcify and Routescan returned no source. This card rests on bytecode.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: read the bytecode, controlled contract and recent transaction; filed as candidate from task #3661.

### Questions

- Blockscout returned HTTP 500 during verification, so its source could not be checked; is verified source available elsewhere? Does a recipient hold a signed execute call before execution, or only the relayer? The contract keeps no record of off-chain reliance.
