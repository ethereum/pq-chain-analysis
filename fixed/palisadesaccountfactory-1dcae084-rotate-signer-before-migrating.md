---
id: palisadesaccountfactory-1dcae084-rotate-signer-before-migrating
format: 2
title: Safe account factory stops deploying if its deployer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the deployer key moves its account to real code; the owner can set a new deployer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1dcae08460bbe7cdc90033bf9357c0a10bd8f82a'
  name: PalisadesAccountFactory
  code: verified
  code_url: https://etherscan.io/address/0x1dcae08460bbe7cdc90033bf9357c0a10bd8f82a#code
  copies: 1
  admin: '0x5c8b3dd70adf88e5e46dc52685d430b1a2a31769'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new deployer key with setDeployer before moving the current deployer account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1dcae08460bbe7cdc90033bf9357c0a10bd8f82a'
  file: src/PalisadesAccountFactory.sol
  lines:
  - 68
  - 69
  has: if (recovered != deployer) revert InvalidSignature();
  says: createProxy recovers the signature with ECDSA and reverts unless it is the stored deployer
  for:
  - evidence-1
  - justification
  - what
- id: create2
  source: '0x1dcae08460bbe7cdc90033bf9357c0a10bd8f82a'
  file: src/PalisadesAccountFactory.sol
  line: 76
  has: proxy := create2(0x0, add(0x20, deploymentData), mload(deploymentData), salt)
  says: the Safe proxy is deployed by CREATE2 from the salt
  for:
  - what
- id: setdeployer
  source: '0x1dcae08460bbe7cdc90033bf9357c0a10bd8f82a'
  file: src/PalisadesAccountFactory.sol
  lines:
  - 46
  - 50
  has: function setDeployer(address _deployer) external onlyOwner {
  says: the owner can replace the deployer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deployer
  call: '0x1dcae08460bbe7cdc90033bf9357c0a10bd8f82a'
  fn: deployer()(address)
  is: '0x26132e8074a6a08a83f865c100a7c3237cceab58'
  says: the deployer key is set at the block
  for:
  - action
  - evidence-1
  - what
- id: deployercode
  code: '0x26132e8074a6a08a83f865c100a7c3237cceab58'
  is: empty
  says: the deployer account has no code at the block
  for:
  - notes
- id: owner
  call: '0x1dcae08460bbe7cdc90033bf9357c0a10bd8f82a'
  fn: owner()(address)
  is: '0x5c8b3dd70adf88e5e46dc52685d430b1a2a31769'
  says: the owner that can call setDeployer is a nonzero account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pending
  call: '0x1dcae08460bbe7cdc90033bf9357c0a10bd8f82a'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: used
  nonce: '0x1dcae08460bbe7cdc90033bf9357c0a10bd8f82a'
  is: 14
  says: the factory has created contracts by the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1dcae084, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PalisadesAccountFactory: a new wallet needs a signature by the stored deployer key; the owner can
    replace it. PQ-17, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createProxy needs the stored deployer's ECDSA signature; the owner replaces the deployer by a direct call: PQ-17, INFORMATIONAL."
  claims: "b737f156bf885b087a46030e8cc59ff2fcb673632e0635890a763999d06ca013"
related: []
---

## What happens

This factory deploys Safe wallets at fixed addresses, and each deployment needs an ECDSA signature from one stored deployer key. If that key's account takes real code, new wallets cannot be deployed until the owner sets another key; an EIP-7702 delegation keeps working.

## Evidence

- [createProxy](https://etherscan.io/address/0x1dcae08460bbe7cdc90033bf9357c0a10bd8f82a#code) recovers the signature with ECDSA and reverts unless it is the stored deployer.
- The [owner](https://etherscan.io/address/0x5c8b3dd70adf88e5e46dc52685d430b1a2a31769) can replace the deployer key with setDeployer.

## Reviewer notes

### Mechanism

createProxy (lines 57-89) builds an EIP-191 digest of chain id, factory, salt and initializer hash, recovers it with OpenZeppelin ECDSA.recover (line 68) and reverts with InvalidSignature unless the result equals the stored deployer (line 69). It then deploys a SafeProxy by CREATE2 from the salt alone and runs the initializer. setDeployer (lines 46-50, onlyOwner) replaces the deployer; the digest does not name the deployer, so a new key works at once. Under EIP-8151 a deployer account with real code recovers nothing, ECDSA.recover reverts, and no new wallet can be created at its precomputed address until the owner rotates the key. Existing Safes are not affected. At the block the deployer is 0x2613...ab58 and the owner 0x5c8b...1769, both accounts without code and with nonce 0; the factory's nonce is 14, so it has created contracts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a deployer with code: createProxy has none (lines 68-69).
- Ruled out: the earlier note that the signer is the owner: the recovered address is compared with deployer (line 69), not owner; the owner only rotates it.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: the owner being unable to act: owner() is a nonzero account at the block, and pendingOwner is zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
