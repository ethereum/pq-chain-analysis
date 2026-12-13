---
id: bitsafeevmassetbridge-b5d425d6-attestor-quorum
format: 2
title: BitSafe bridge pays ETH withdrawals on three attestors' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Forged attestor keys withdraw users' ETH up to 100 ETH a call; the fix is an upgrade through the proxy's timelock.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xb5d425d678b10949dd0f7bb0dd0427c47451d57e"
  name: "BitSafeEvmAssetBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb5d425d678b10949dd0f7bb0dd0427c47451d57e#code
  proxy_of: "0x228e610f26cfbc366b8f003e124871f8caee78aa"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x393aa3ca8566c10fc5aab740b8fe43cec8f141ad"
value:
  usd: 229803
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge to check post-quantum attestor signatures.
evidence_level: source
checks:
- id: recover
  source: '0x228e610f26cfbc366b8f003e124871f8caee78aa'
  file: src/BitSafeEvmAssetBridge.sol
  line: 574
  has: (address signer, ECDSA.RecoverError err,) = ECDSA.tryRecover(digest, signatures[i]);
  says: withdraw recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: attestor
  source: '0x228e610f26cfbc366b8f003e124871f8caee78aa'
  file: src/BitSafeEvmAssetBridge.sol
  line: 576
  has: if (!hasRole(ATTESTOR_ROLE, signer)) revert SignerIsNotAttestor(signer);
  says: each recovered signer must hold the attestor role
  for:
  - what
  - evidence-1
- id: count
  source: '0x228e610f26cfbc366b8f003e124871f8caee78aa'
  file: src/BitSafeEvmAssetBridge.sol
  line: 569
  has: if (signatures.length < threshold_) revert NotEnoughSignatures();
  says: a withdrawal needs at least threshold distinct attestor signatures
  for:
  - what
  - evidence-1
- id: caller
  source: '0x228e610f26cfbc366b8f003e124871f8caee78aa'
  file: src/BitSafeEvmAssetBridge.sol
  line: 552
  has: ) external onlyRole(ATTESTOR_ROLE) whenNotPaused nonReentrant {
  says: withdraw must also be sent by an attestor account
  for:
  - what
  - notes
- id: threshold
  call: '0xb5d425d678b10949dd0f7bb0dd0427c47451d57e'
  fn: threshold()(uint256)
  is: 3
  says: three attestor signatures are needed
  for:
  - what
  - evidence-1
  - justification
- id: pay-eth
  source: '0x228e610f26cfbc366b8f003e124871f8caee78aa'
  file: src/BitSafeEvmAssetBridge.sol
  line: 593
  has: '(bool ok,) = destinationAddress.call{value: amount}("");'
  says: the signed amount of ETH goes to the signed destination
  for:
  - what
  - evidence-2
- id: asset
  call: '0xb5d425d678b10949dd0f7bb0dd0427c47451d57e'
  fn: asset()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the bridged asset is ETH
  for:
  - what
  - evidence-2
- id: deposit
  source: '0x228e610f26cfbc366b8f003e124871f8caee78aa'
  file: src/BitSafeEvmAssetBridge.sol
  line: 473
  has: function depositETH(bytes calldata depositAccountId) external payable whenNotPaused {
  says: users deposit ETH into the bridge
  for:
  - what
  - whose
- id: limits
  call: '0xb5d425d678b10949dd0f7bb0dd0427c47451d57e'
  fn: withdrawLimits()(uint256,uint256)
  is:
  - 10000000000000000
  - 100000000000000000000
  says: one withdrawal is at most 100 ETH
  for:
  - evidence-2
  - justification
- id: rate
  call: '0xb5d425d678b10949dd0f7bb0dd0427c47451d57e'
  fn: withdrawRateLimit()(uint208,uint48,uint256)
  is:
  - 0
  - 0
  - 0
  says: no withdrawal rate limit is set, so withdrawals can repeat
  for:
  - evidence-2
  - notes
- id: rate-off
  source: '0x228e610f26cfbc366b8f003e124871f8caee78aa'
  file: src/BitSafeEvmAssetBridge.sol
  line: 416
  has: if (limiter._capacity == 0) return;
  says: a rate limit with zero capacity is not enforced
  for:
  - evidence-2
  - notes
- id: not-paused
  call: '0xb5d425d678b10949dd0f7bb0dd0427c47451d57e'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - notes
- id: proxyadmin-owner
  call: '0x393aa3ca8566c10fc5aab740b8fe43cec8f141ad'
  fn: owner()(address)
  is: '0x518ada723335df607be22a32889dab10d908f317'
  says: the proxy admin is owned by 0x518ada72
  for:
  - evidence-3
  - justification
  - action
- id: timelock
  call: '0x518ada723335df607be22a32889dab10d908f317'
  fn: getMinDelay()(uint256)
  is: 172800
  says: that owner is a timelock with a two-day delay
  for:
  - evidence-3
  - justification
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers three distinct attestor ECDSA signatures and sends ETH, capped at 100 ETH a call; proxy admin is a timelock"
  claims: "f5f55aa0c1845da348f636b22c56e75567f803017792dd7202ca0d7c48aea0ac"
related: []
---

## What happens

BitSafe's bridge holds users' ETH deposits. An attestor pays a withdrawal by submitting at least three attestor signatures, each recovered with ECDSA. A quantum attacker who derives three attestor keys can send ETH to any address, up to 100 ETH a call and with no rate limit set.

## Evidence

- [withdraw](https://etherscan.io/address/0x228e610f26cfbc366b8f003e124871f8caee78aa#code) recovers each signature with ECDSA and needs three distinct attestors.
- It [sends](https://etherscan.io/address/0x228e610f26cfbc366b8f003e124871f8caee78aa#code) the signed amount of ETH to the signed address; one call is capped at 100 ETH and no rate limit is set.
- The [bridge](https://etherscan.io/address/0xb5d425d678b10949dd0f7bb0dd0427c47451d57e) is a proxy whose admin is owned by a timelock with a two-day delay.

## Reviewer notes

### Mechanism

withdraw (BitSafeEvmAssetBridge.sol 546-599) is onlyRole(ATTESTOR_ROLE) and whenNotPaused; it checks the per-call limits (100 ETH at most), the rate limit (capacity 0 at the block, so skipped), the deadline and horizon (0, so unchecked), then recovers each signature with ECDSA.tryRecover over the EIP-712 digest and requires threshold (3) distinct attestors, and sends the ETH. The caller check adds nothing against a CRQC: the attestor accounts are ECDSA keys too. Five attestors are listed at the block. The proxy's admin 0x393aa3ca is owned by 0x518ada72, whose getMinDelay is 172,800 seconds. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,600,000: 1,460 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x228e610f26cfbc366b8f003e124871f8caee78aa
- EIP-1967 admin slot at block 26,600,000: 0x393aa3ca8566c10fc5aab740b8fe43cec8f141ad
- Sourcify/Blockscout for 0xb5d425d678b10949dd0f7bb0dd0427c47451d57e: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x228e610f26cfbc366b8f003e124871f8caee78aa: verified, name BitSafeEvmAssetBridge
- value at block 26,600,000: 154.93 ETH + 0 priced tokens = $229,803
- Guards read at block 26,600,000: paused() false; threshold() 3; withdrawLimits() 0.01 to 100 ETH; withdrawRateLimit() capacity 0; withdrawalHorizon() 0; getAttestors() lists five addresses.
- The timelock proposers and executors were not read; the bridge admin can pause and void requests.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
