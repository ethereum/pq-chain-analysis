---
id: dposumbrewards-e8bd21db-rotate-signer-before-migrating
format: 2
title: 'DPoSUmbRewards: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Reward transfers are off. If the owner turns them on, a signer with real code breaks signed reward transfers.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8bd21db0be11f3fcfb16bdd9bf9109064ec812f'
  name: DPoSUmbRewards
  code: verified
  code_url: https://etherscan.io/address/0xe8bd21db0be11f3fcfb16bdd9bf9109064ec812f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa6e4ffa19b213abea258ae72e8e1a209b9e543e7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setRewardSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe8bd21db0be11f3fcfb16bdd9bf9109064ec812f'
  file: contracts/dpos/DPoSCore.sol
  line: 105
  has: require(rewardSigner == recover(_token, _recipient, _totalAmount, _signature), "invalid signature");
  says: _executeClaim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe8bd21db0be11f3fcfb16bdd9bf9109064ec812f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe8bd21db0be11f3fcfb16bdd9bf9109064ec812f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe8bd21db0be11f3fcfb16bdd9bf9109064ec812f'
  file: contracts/dpos/DPoSCore.sol
  line: 59
  has: function setRewardSigner
  says: setRewardSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe8bd21db0be11f3fcfb16bdd9bf9109064ec812f'
  fn: rewardSigner()(address)
  is: '0xa6e4ffa19b213abea258ae72e8e1a209b9e543e7'
  says: The signer it keeps in storage is 0xa6e4ffa19b213abea258ae72e8e1a209b9e543e7 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa6e4ffa19b213abea258ae72e8e1a209b9e543e7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xe8bd21db0be11f3fcfb16bdd9bf9109064ec812f'
  file: 'contracts/dpos/DPoSUmbRewards.sol'
  line: 46
  has: 'require(rewardStatus.transferringActive, "transferring NOT active");'
  says: 'transferReward, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xe8bd21db0be11f3fcfb16bdd9bf9109064ec812f'
  fn: 'rewardStatus()(uint96,uint96,bool,bool)'
  is:
  - 0
  - 0
  - false
  - false
  says: 'At the block rewardStatus() shows transferringActive false'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xe8bd21db0be11f3fcfb16bdd9bf9109064ec812f'
  file: 'contracts/dpos/DPoSUmbRewards.sol'
  lines:
  - 81
  - 82
  has: 'function setTransferringStatus(bool _active) public onlyOwner {'
  says: 'The owner can turn them on with setTransferringStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xe8bd21db0be11f3fcfb16bdd9bf9109064ec812f'
  fn: 'owner()(address)'
  is: '0xa6e4ffa19b213abea258ae72e8e1a209b9e543e7'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: DPoSCore.sol:105 requires rewardSigner == ECDSA recover with no 1271 selector; owner-only setRewardSigner replaces it; signer 0xa6e4\u202643e7 has no code at the block"
  claims: "7d50f5ef02aef9cc47d30302dbe06df54d37e8d087d154775d4232a59a69925a"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: transferReward, the signed entry, reverts unless this guard holds; At the block rewardStatus() shows transferringActive false; The owner can turn them on with setTransferringStatus; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "45c93c6661724284705ec14e64d214fcdc37cdc6bf6891a851aa31b3473d93cb"
related: []
---

## What happens

DPoSUmbRewards checks the signer's ECDSA signature for signed reward transfers, but reward transfers are off. The owner can turn them on; then a signer that takes real code breaks signed reward transfers. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_executeClaim](https://etherscan.io/address/0xe8bd21db0be11f3fcfb16bdd9bf9109064ec812f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setRewardSigner and setTransferringStatus](https://etherscan.io/address/0xe8bd21db0be11f3fcfb16bdd9bf9109064ec812f#code) change the signer and turn reward transfers on, which are off; only the owner can call them.
- The signer at the block is [0xa6e4…43e7](https://etherscan.io/address/0xa6e4ffa19b213abea258ae72e8e1a209b9e543e7), an account without code.

## Reviewer notes

### Mechanism

_executeClaim (contracts/dpos/DPoSCore.sol, line 87) recovers a signer on line 105 and tests it on line 105 against the signer it keeps in storage (rewardSigner() returns 0xa6e4ffa19b213abea258ae72e8e1a209b9e543e7). Neither isValidSignature selector is in the code, so that account is never asked. _setRewardSigner (contracts/dpos/DPoSCore.sol, line 80) writes it, called by setRewardSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: rewardStatus() shows transferringActive false (and totalLimit 0), so transferReward, the signed entry, reverts at line 46. The owner, an account without code that has sent transactions, can turn it on with setTransferringStatus (line 81); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
