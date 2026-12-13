---
id: bridge-f15e150a-validator-signatures
format: 2
title: Bridge pays withdrawals on two of three validators' ECDSA hot-key signatures
status: confirmed
severity: MEDIUM
justification: Forged validator and relayer keys pay out deposits; the fix is validators and a relayer moving funds to a new bridge.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xf15e150a8d4685b6466b2d07b644635ccfca8b11"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf15e150a8d4685b6466b2d07b644635ccfca8b11#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4809463301dea62bebf2afa086227eb95e386f22"
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a bridge that checks post-quantum validator signatures and move deposits and users to it.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  line: 890
  has: address signer = ECDSA.recover(digest, signatures[i]);
  says: each signature is recovered with ECDSA, then looked up in the validator index
  for:
  - action
  - what
  - evidence-1
  - justification
- id: hotcold
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  lines:
  - 908
  - 910
  has: '? (signer == validator.hAddress) : (signer == validator.cAddress);'
  says: the recovered address must be the validator's hot key or its cold key, as the caller asks
  for:
  - what
  - evidence-1
- id: quorum
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  line: 917
  has: if (3 * cw >= 2 * tw) {
  says: the signers' weight must reach two thirds of the total weight
  for:
  - what
  - evidence-1
- id: req-hot
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  line: 727
  has: _checkForQuorum(digest, request.signatures, true);
  says: a withdrawal request needs a quorum of hot-key signatures
  for:
  - what
  - evidence-1
- id: len
  call: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  fn: validatorLength()(uint256)
  is: '3'
  says: the set has three validators
  for:
  - what
  - evidence-1
- id: tw
  call: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  fn: totalValidatorWeight()(uint256)
  is: '3000000'
  says: the total weight is 3,000,000, so two validators make a quorum
  for:
  - what
  - evidence-1
- id: paused
  call: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - notes
- id: deposit
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  line: 807
  has: IERC20(token).safeTransferFrom(owner_, address(this), amount);
  says: deposits move the user's tokens into the bridge
  for:
  - what
  - whose
- id: finalize
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  lines:
  - 781
  - 784
  has: IERC20(pWithdrawal.token).safeTransfer( pWithdrawal.receiver, pWithdrawal.amount );
  says: a finalized withdrawal pays the receiver from the bridge's tokens
  for:
  - what
  - evidence-2
  - justification
- id: uvs-cold
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  line: 255
  has: _checkForQuorum(digest, signatures, false);
  says: a new validator set needs a quorum of cold-key signatures
  for:
  - evidence-3
  - notes
- id: owner
  call: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  fn: owner()(address)
  is: '0x4809463301dea62bebf2afa086227eb95e386f22'
  says: the owner is the admin contract 0x48094633...6f22
  for:
  - evidence-3
  - notes
- id: relayer-only
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  line: 757
  has: ) public whenNotPaused onlyRelayer nonReentrant {
  says: only a relayer finalizes a withdrawal
  for:
  - what
  - evidence-2
  - justification
- id: dispute-period
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  line: 36
  has: uint256 public constant DISPUTE_PERIOD = 15 minutes;
  says: a withdrawal waits 15 minutes, during which a disputer can stop it
  for:
  - evidence-2
  - notes
- id: no-proxy
  storage: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: requestWithdraw recovers two of three hot-key ECDSA signatures; a relayer finalizes after 15 minutes; no upgrade"
  claims: "97ec9581bc001bc558f840c4258eebc0efe5e213c4acb77a6306220853d290b5"
related: []
---

## What happens

This bridge holds users' deposits. A withdrawal is requested with ECDSA signatures of two of its three validators' hot keys and paid 15 minutes later when a relayer finalizes it. A quantum attacker who derives two hot keys and a relayer key can pay the deposits to any address.

## Evidence

- [requestWithdraw](https://etherscan.io/address/0xf15e150a8d4685b6466b2d07b644635ccfca8b11#code) recovers each signature with ECDSA and needs two thirds of the validators' weight, two of three.
- [finalizeWithdraw](https://etherscan.io/address/0xf15e150a8d4685b6466b2d07b644635ccfca8b11#code), relayer only, pays the receiver after a 15-minute dispute period.
- The [bridge](https://etherscan.io/address/0xf15e150a8d4685b6466b2d07b644635ccfca8b11) has no upgrade; validator sets change only on cold-key ECDSA signatures through its owner contract.

## Reviewer notes

### Mechanism

requestWithdraw (Bridge.sol 694-748) builds an EIP-712 digest and calls _checkForQuorum (864-930) with hot keys: each signature recovered with ECDSA.recover (890), matched to a validator's hot key, until 3 x weight >= 2 x total (three validators of weight 1,000,000). finalizeWithdraw (755-787) is whenNotPaused and onlyRelayer and pays after DISPUTE_PERIOD; disputeWithdrawal (513-) lets a disputer stop a pending one, and emergencyPause stops the bridge, which needs someone watching. Relayers and validators are ECDSA keys, set by the owner contract and by cold-key signatures. Rated MEDIUM (exposure rubric, step 3): no upgrade, and a new validator set is again ECDSA; the fix is a new bridge that two hot validators and a relayer move the deposits to by signed withdrawals. Users have no withdrawal without signatures.

### Checks

- eth_getCode at block 26,600,000: 17,872 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x4809463301dea62bebf2afa086227eb95e386f22
- Sourcify/Blockscout for 0xf15e150a8d4685b6466b2d07b644635ccfca8b11: verified, name Bridge
- value at block 26,600,000: 0.00 ETH + 14 priced tokens = $6
- The bridge holds about $6 at block 26,600,000; deposits that arrive later are exposed the same way.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked for #1543 against verified source; tied the action to its checks.
