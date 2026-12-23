---
id: contract-9188db28-signature-rechecked
format: 2
title: Fixed 2-of-4 multisig locks its controlled funds if three owners take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless owners move to real code; nobody can replace them, so the funds must move first.
category: migration-notice
pattern: PQ-17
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
impact: funds-locked
action: Move the controlled funds to a wallet with changeable signers before three of the four owners take real code.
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
  for: [what, evidence-1, notes]
- id: execute-selector
  selector: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  fn: execute(uint8[],bytes32[],bytes32[],bytes)
  says: the dispatcher exposes execute with the expected selector
  for: [what, evidence-1, evidence-2, notes]
- id: nonce-guard
  bytecode: '0x9188db2825bd0ad76a2ba3aba21274428dc696e5'
  has: 696e76616c6964206e6f6e6365
  says: execute reverts with "invalid nonce" unless the signed nonce is the sending address's own
  for: [notes]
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
- id: target-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4']
  is: '352639927242'
  says: the controlled contract holds 352,639.93 USDT at the block
  for: [notes]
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
sources:
- who: "skylenet:T-01a28df1-c13b-70e9-b7a9-54bd3e59753f, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet of a custody operator. The 25 most frequent ETH senders to 0x1ce2...fac4 are copies of one
    deposit-address code (two checked were created by relayer 0xa4c5...b7c5 through one factory), and it pays out in
    batches; nothing on chain records a depositor''s claim, so the funds are the operator''s to move. The relayer sends
    execute (3,548 of 3,549 direct calls in 90 days). execute takes any sender the signed nonce names, with or without
    code (run with two stand-in owners at the block), so the sender calls the migrated owners'' wallets first and they
    vouch.'
related: []
---

## What happens

This multisig runs a call on another contract once two of its four fixed owners have signed it, recovering both signatures in the relayed call. No function replaces an owner. An owner with real code stops counting; once three have, two signatures are unreachable and the controlled funds stay put.

## Evidence

- The [multisig bytecode](https://etherscan.io/address/0x9188db2825bd0ad76a2ba3aba21274428dc696e5#code) recovers owner signatures with ecrecover and calls a target with the signed data.
- [A recent execute](https://etherscan.io/tx/0x617d1c9b0018a5b1f6fd0eef5b65658ce80a23c9f590e161da3bf5f000dd1cf1) carried two owner signatures and succeeded.
- The [controlled contract](https://etherscan.io/address/0x1ce24ad9908a0964acc91b8edbd104dd6f9ffac4#code) names this multisig as owner and holds 1,390.439559749586 ETH and 446,360.596969 USDC at the block.

## Reviewer notes

### Mechanism

The runtime code is 4,808 bytes and not a proxy. execute(uint8[] v,bytes32[] r,bytes32[] s,bytes data) (selector 0x5bebe4ee) hashes data, recovers threshold (slot 1, 2) signatures with the ecrecover precompile, requires each recovered address to be an owner (mapping slot 0) in strictly ascending order, checks a value derived from the caller's nonce (mapping slot 2) against a field decoded from the RLP data, advances that nonce, and CALLs the decoded target with the decoded value and calldata. No function adds or removes an owner, changes the threshold, or upgrades the code. The controlled contract 0x1ce24ad9 (deployed at block 17,886,451) names this multisig as owner() and moves its ETH and tokens only for it.

The signatures are recovered in the same call that runs the signed data, so nobody relies on them earlier: this is a fixed signer set (PQ-17), not a signature checked again later. Under EIP-8151 an owner whose account has real code no longer recovers; once three of the four have real code, two signatures are unreachable and nothing moves the controlled funds. Under the amended text each such owner's account can vouch for its own signature, in a transaction that calls it first. execute compares the signed nonce with fullNonce(msg.sender) and reverts "invalid nonce" otherwise, so a signed call can be sent only by the address whose nonce it names; that need not be the relayer, so the owners can sign a call for their own address and send it, calling the migrated owners' wallets first. The controlled contract is a custody operator's wallet, also holding 352,639.93 USDT: the operator's relayer sends the calls and would lose if they stopped, so it can have the migrated owners vouch.

### Checks

- Header facts at block 26,660,000: 4,808 bytes, not a proxy, upgradeable no; no verified source found. This address holds 0 ETH and 0 priced tokens.
- State at block: threshold() 2; isOwner true for the four owners in the checks; target owner() is this multisig.
- Recent use: in the 90 days to the block, 3,548 of the 3,549 direct calls to execute came from relayer 0xa4c542fc03ab644b35d0ef51bc3c58380f78b7c5; the last was at block 26,659,956.
- Ruled out: an owner or upgrade setter: the dispatcher has only isOwner, threshold, execute, nonces and fullNonce.
- Ruled out: PQ-15: both signatures are recovered in the execute call that runs the signed data.

### History

- 2026-12-19: read the bytecode, controlled contract and recent transaction; filed as candidate from task #3661 (PQ-15, CRITICAL).
- 2026-12-19: re-filed as PQ-17, INFORMATIONAL: the signatures are checked in the same relayed call (#3700, the lead's ruling).
- 2026-12-19: read execute's nonce check from the bytecode: the signed nonce is the sender's own (#3700).
- 2026-12-22: read for #3778: covered by the amended EIP-8151; the action and the USDT balance are corrected.
