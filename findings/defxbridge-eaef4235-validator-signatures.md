---
id: defxbridge-eaef4235-validator-signatures
format: 2
title: DefX bridge pays withdrawals on its three hot validators' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Forging the three hot keys pays out users' deposits; the fix is an upgrade by the owner Safe.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xeaef42356f5893e1043b38b050d6ed6a0231e8b0"
  name: "DefxBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeaef42356f5893e1043b38b050d6ed6a0231e8b0#code
  proxy_of: "0xca88d12919ecfe0eaf91326a1d9daedf4517b794"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x390c1bd56c94e9cc7224f6407446650be64949ad"
value:
  usd: 17
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge to check post-quantum validator signatures.
evidence_level: source
checks:
- id: recover
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/library/ValidatorLibrary.sol
  line: 108
  has: signers[i] = SignatureLibrary.recoverSigner(
  says: each signature is recovered
  for:
  - what
  - evidence-1
- id: ecdsa
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/library/SignatureLibrary.sol
  line: 43
  has: return ECDSA.recover(digest, signature);
  says: recovery is plain ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/library/ValidatorLibrary.sol
  line: 121
  has: signers[i] == validatorsForVerification.validators[j]
  says: the recovered address must equal a stored validator key
  for:
  - what
  - evidence-1
- id: quorum
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/library/ValidatorLibrary.sol
  line: 147
  has: return 3 * accumulatedPower > 2 * cumulativeValidatorPower;
  says: the matched keys need more than two thirds of the total power
  for:
  - what
  - evidence-1
- id: hot-withdraw
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/DefxBridge.sol
  lines:
  - 569
  - 575
  has: validatorsHotWallets
  says: withdrawal requests are checked against the hot keys
  for:
  - what
  - evidence-1
- id: total
  call: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  fn: cumulativeValidatorPower()(uint64)
  is: '3'
  says: the total power is 3, so all three keys of a set must sign
  for:
  - what
  - evidence-1
- id: deposit
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/DefxBridge.sol
  lines:
  - 506
  - 510
  has: deposits[i].user,
  says: deposits take tokens from users
  for:
  - what
  - whose
- id: payout
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/DefxBridge.sol
  lines:
  - 696
  - 699
  has: requestedWithdrawals[message].user,
  says: withdrawals pay tokens to users
  for:
  - what
  - evidence-2
  - justification
- id: paused
  call: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - notes
- id: upgrade
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/DefxBridge.sol
  lines:
  - 87
  - 89
  has: internal override onlyOwner {}
  says: the owner can upgrade the code
  for:
  - evidence-3
  - justification
  - action
- id: owner
  call: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  fn: owner()(address)
  is: '0x390c1bd56c94e9cc7224f6407446650be64949ad'
  says: the owner, which can upgrade, is 0x390c1bd5
  for:
  - evidence-3
  - justification
- id: safe-threshold
  call: '0x390c1bd56c94e9cc7224f6407446650be64949ad'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 signatures
  for:
  - evidence-3
  - notes
- id: open-finalize
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/DefxBridge.sol
  lines:
  - 655
  - 657
  has: ) external whenNotPaused nonReentrant {
  says: anyone can finalize a requested withdrawal once its dispute window has passed
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: verifyValidatorQuorom counts each hot validator once until two thirds of power; finalizeWithdrawal pays after the window; owner Safe can upgrade"
  claims: "aa20e9d89e99f30f61426f26e5205a98b416a0e7e02dbcf2eb525092781c354b"
related: []
---

## What happens

DefX's bridge holds users' deposits. A withdrawal is requested with ECDSA signatures of its hot validator keys, all three today, and anyone pays it out after a dispute window. A quantum attacker who derives the three hot keys can pay the deposits to any address.

## Evidence

- [verifyValidatorQuorom](https://etherscan.io/address/0xca88d12919ecfe0eaf91326a1d9daedf4517b794#code) recovers each signature with ECDSA and needs over two thirds of the hot keys' power.
- [finalizeWithdrawal](https://etherscan.io/address/0xca88d12919ecfe0eaf91326a1d9daedf4517b794#code), open to anyone after the dispute window, pays the requested user.
- The [bridge](https://etherscan.io/address/0xeaef42356f5893e1043b38b050d6ed6a0231e8b0) is a UUPS proxy its owner, a 2-of-3 Safe of the cold keys, can upgrade.

## Reviewer notes

### Mechanism

batchRequestWithdrawals (DefxBridge.sol 527-) checks the hot set through verifyValidatorQuorom (ValidatorLibrary.sol 89-147): every signature recovered with ECDSA.recover, matched to a distinct stored key, 3 x power > 2 x total; three keys of power 1 each, so all three. finalizeWithdrawal (655-700) is open to anyone, skips invalidated, finalized or unrequested messages and those still in the dispute window, and pays the user. Cold keys can invalidate withdrawals and rotate both sets (proposeValidatorSet, then finalizeValidatorSetUpdate), and lockers can pause, which needs someone watching. The owner Safe can upgrade (_authorizeUpgrade, onlyOwner). Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by a live owner.

### Checks

- eth_getCode at block 26,600,000: 170 bytes
- EIP-1967 implementation slot at block 26,600,000: 0xca88d12919ecfe0eaf91326a1d9daedf4517b794
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,600,000: 0x390c1bd56c94e9cc7224f6407446650be64949ad
- the verified source of 0xca88d12919ecfe0eaf91326a1d9daedf4517b794 can upgrade: _authorizeUpgrade in DefxBridge does not always revert
- Sourcify/Blockscout for 0xeaef42356f5893e1043b38b050d6ed6a0231e8b0: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xca88d12919ecfe0eaf91326a1d9daedf4517b794: verified, name DefxBridge
- value at block 26,600,000: 0.00 ETH + 8 priced tokens = $17
- paused() false at block 26,600,000. The bridge holds about $17; deposits that arrive later are exposed the same way.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
