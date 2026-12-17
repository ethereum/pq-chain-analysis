---
id: mahaxstaker-40203fab-signed-shortcut-lost
format: 2
title: MAHAX stakers whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A staker loses only the signed way, and only by moving its account to real code; delegate still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40203fabb70d382797a2c544dae4793202931988'
  name: MAHAXStaker
  code: verified
  code_url: https://etherscan.io/address/0x40203fabb70d382797a2c544dae4793202931988#code
  copies: 1
  upgradeable: 'no'
  admin: '0x67c569f960c1cc0b9a7979a851f5a67018c5a3b0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell stakers that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: sig-fn
  selector: '0x40203fabb70d382797a2c544dae4793202931988'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x40203fabb70d382797a2c544dae4793202931988'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - evidence-2
  - justification
  - what
- id: sig-body
  source: '0x40203fabb70d382797a2c544dae4793202931988'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 103
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - evidence-1
- id: recover
  source: '0x40203fabb70d382797a2c544dae4793202931988'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 112
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: use-signer
  source: '0x40203fabb70d382797a2c544dae4793202931988'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 119
  has: _delegate(signer, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - what
- id: delegate-body
  source: '0x40203fabb70d382797a2c544dae4793202931988'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 95
  - 98
  has: _delegate(account, delegatee);
  says: delegate moves the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x40203fabb70d382797a2c544dae4793202931988'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x40203fabb70d382797a2c544dae4793202931988'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-checkpoint
  storage: '0x40203fabb70d382797a2c544dae4793202931988'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the total-supply checkpoint array is empty, so no stake was ever recorded
  for:
  - what
- id: total-weight
  call: '0x40203fabb70d382797a2c544dae4793202931988'
  fn: totalWeight()(uint256)
  is: '0'
  says: no voting weight is staked here at the block
  for:
  - what
- id: reg
  call: '0x40203fabb70d382797a2c544dae4793202931988'
  fn: registry()(address)
  is: '0x270Cb299Bd822A856c0599235b3ABdd1B42afe85'
  says: this staker reads registry 0x270cb299
  for:
  - what
- id: reg-staker
  call: '0x270cb299bd822a856c0599235b3abdd1b42afe85'
  fn: staker()(address)
  is: '0xd2F6edE48264ddc942056b64A3e9e3c2952fc907'
  says: the registry names another address as its staker
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-40203fab1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MahaX staker: delegateBySig is ECDSA only, delegate stays open: PQ-19 INFORMATIONAL notice. Dormant:
    nobody ever staked here and the registry names another staker, but stake() is open and the registry unpaused.
    Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ECDSA and delegates the signer (Votes.sol:112,119); delegate stays direct (Votes.sol:95-98); empty checkpoints, totalWeight 0 and unpaused registry give the state"
  claims: "fbf5b59360f12c39e758b1d9ee19729ee42e2192f5af3c009e5e5cfcdd97bb30"
related: []
---

## What happens

This MAHAX staker lets a staker delegate votes with an ECDSA-signed delegateBySig or a direct delegate call. A staker whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. Nobody has ever staked here, and the registry names another staker.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x40203fabb70d382797a2c544dae4793202931988#code) recovers the signer with ECDSA and delegates that signer's votes; it never asks the signer's account.
- [delegate](https://etherscan.io/address/0x40203fabb70d382797a2c544dae4793202931988#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

delegateBySig (OpenZeppelin Votes.sol, lines 103-120) checks the expiry, recovers the signer with ECDSA.recover over the EIP-712 delegation digest (line 112), consumes the signer's nonce and calls _delegate(signer, delegatee) (line 119). delegate (lines 95-98) does the same for msg.sender without a signature. Voting units come from stakedBalances, set by stake, which needs the locker NFT's owner or approved address (MAHAXStaker.sol lines 41-48). Under EIP-8151 the recovery returns no address for an account with real code, so its signatures no longer delegate; a delegated account still recovers. At the block the total-supply checkpoint array (slot 4) is empty and totalWeight is 0: no stake was ever recorded here. The registry 0x270cb299 names 0xd2f6ede4 as its staker, a contract with other code. stake stays open to locker NFT holders while the registry is unpaused (paused() false).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: neither isValidSignature selector is in the runtime code, and delegateBySig has no such branch.
- Ruled out: another signed function: no function in the source recovers a signature except delegateBySig through the ECDSA library.
- Ruled out: a proxy or copy running this code: EIP-1967 and other proxy slots are empty per the scaffold, the dossier lists no copies, and the registry's staker 0xd2f6ede4 runs other code (hash 0x3349bf46...).
- Ruled out: a breakage with nobody migrating: delegateBySig forwards all gas to the recovery through the library; no fixed gas amount is in the source.
- Ruled out: an unused implementation: this is a standalone contract with an owner set and an immutable registry, not code behind a proxy; it is a dormant deployment, which the card states.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
