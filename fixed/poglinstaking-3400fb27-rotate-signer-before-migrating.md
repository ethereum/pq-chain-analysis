---
id: poglinstaking-3400fb27-rotate-signer-before-migrating
format: 2
title: Staking reward claims stop if the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; an operator can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3400fb271c5b2f2b8aba6850a32e1c780e1669bb'
  name: PoglinStaking
  code: verified
  code_url: https://etherscan.io/address/0x0ef39ed600ac80ea7f99de268b4d893a7ef192c1#code
  proxy_of: '0x0ef39ed600ac80ea7f99de268b4d893a7ef192c1'
  copies: 1
  upgradeable: 'yes'
  admin: '0xab7ab65f600ed040f5a975be21ad4241cda1c4c1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the claim signer with setSignerAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: claim
  source: '0x0ef39ed600ac80ea7f99de268b4d893a7ef192c1'
  file: PoglinStaking.sol
  lines:
  - 355
  - 361
  has: PoglinLodestars(_rewardContractAddress).mintBatch(msg.sender, tokenIds, amounts, '');
  says: claimReward mints the claimed rewards to the caller after verifyArgs passes
  for:
  - what
- id: ecdsa
  source: '0x0ef39ed600ac80ea7f99de268b4d893a7ef192c1'
  file: PoglinStaking.sol
  line: 371
  has: return recoverSigner(messageHash, signature) == _signer;
  says: a claim is valid only when the recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0ef39ed600ac80ea7f99de268b4d893a7ef192c1'
  file: PoglinStaking.sol
  line: 398
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with plain ecrecover
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0ef39ed600ac80ea7f99de268b4d893a7ef192c1'
  file: PoglinStaking.sol
  lines:
  - 165
  - 167
  has: function setSignerAddress(address signer) public onlyOperator {
  says: an operator can replace the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x3400fb271c5b2f2b8aba6850a32e1c780e1669bb'
  slot: '0x9a'
  is: '0x0000000000000000000000014fa4d9f8d0338662c3afbcf00787b9c49d390447'
  says: the stored signer is 0x4fa4d9f8d0338662c3afbcf00787b9c49d390447 (packed with the swap flag)
  for:
  - what
- id: signer-code
  code: '0x4fa4d9f8d0338662c3afbcf00787b9c49d390447'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: operator
  call: '0x3400fb271c5b2f2b8aba6850a32e1c780e1669bb'
  fn: isOperator(address)(bool)
  args:
  - '0x94e59b602a8cdfe5f2e3261a2890bb1474f16385'
  is: true
  says: 0x94e59b602a8cdfe5f2e3261a2890bb1474f16385 is an operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: op-live
  nonce: '0x94e59b602a8cdfe5f2e3261a2890bb1474f16385'
  is: 21
  says: the operator is an account that has sent transactions
  for:
  - evidence-2
  - justification
- id: reward-guard
  source: '0x0ef39ed600ac80ea7f99de268b4d893a7ef192c1'
  file: PoglinStaking.sol
  line: 357
  has: require(_rewardContractAddress != address(0), "Reward contract address has not yet been set");
  says: a claim reverts while no reward contract is set
  for:
  - evidence-2
  - what
- id: reward-unset
  call: '0x3400fb271c5b2f2b8aba6850a32e1c780e1669bb'
  fn: getRewardContractAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no reward contract is set at the block
  for:
  - evidence-2
  - what
- id: set-reward
  source: '0x0ef39ed600ac80ea7f99de268b4d893a7ef192c1'
  file: PoglinStaking.sol
  lines:
  - 125
  - 129
  has: function setRewardContractAddress(address contractAddress) public nonReentrant onlyOperator {
  says: an operator can set the reward contract
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3400fb27, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: PoglinStaking proxy. claimReward mints only when plain ecrecover returns the stored signer
    (no code); no ERC-1271. Nothing breaks unless that key holder moves to code: PQ-17 INFORMATIONAL. Claims are
    dormant (no reward contract set) but the live operator (nonce 21, also owns the ProxyAdmin) can set one and
    replace the signer with setSignerAddress. Unstaking needs no signature. Refuter agrees; no corrections.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "0bed1df2aff357f08d9de02347ba29b68471de6aa2e8787aacee0b62c2df13fc"
related: []
---

## What happens

This staking contract mints rewards to a caller whose claim is signed by one stored signer key, checked with plain ECDSA. If that key's account takes real code, claims fail until an operator sets a new signer; an EIP-7702 delegation keeps working. Claims are dormant now: no reward contract is set.

## Evidence

- [verifyArgs](https://etherscan.io/address/0x0ef39ed600ac80ea7f99de268b4d893a7ef192c1#code) accepts a claim only when ecrecover returns the stored signer, which setSignerAddress lets an operator replace.
- [claimReward](https://etherscan.io/address/0x0ef39ed600ac80ea7f99de268b4d893a7ef192c1#code) also needs a reward contract; none is set, and an operator can set one.

## Reviewer notes

### Mechanism

claimReward (lines 355-364) requires verifyArgs(msg.sender, ...) to return true, then a non-zero reward contract (line 357) and a period above the caller's last one, and calls mintBatch on the reward contract. verifyArgs (lines 366-376) requires a non-zero _signer, hashes the claim with abi.encode, and compares recoverSigner(hash, signature) with _signer; recoverSigner (lines 396-399) calls ecrecover directly. _signer (slot 154, packed with _allowSwaps) holds 0x4fa4d9f8d0338662c3afbcf00787b9c49d390447 at the block, an account with no code and nonce 0 (presumed live: it signs off chain). setSignerAddress (lines 165-167) lets any operator replace it; 0x94e59b602a8cdfe5f2e3261a2890bb1474f16385 is an operator, an EOA with nonce 21, and also the owner and the proxy admin's owner. The reward contract address reads zero, so claimReward reverts at line 357 today; setRewardContractAddress (lines 125-130, onlyOperator) can set it, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: verifyArgs and recoverSigner have none (lines 366-399).
- Ruled out: a direct path to the reward without a signature: claimReward is the only caller of mintBatch in this contract (line 361).
- Ruled out: a signature others already relied on (rated root issue): the claim is checked in the same call that mints it.
- Ruled out: a path closed for good: the reward contract is unset, but a live operator can set it (lines 125-130).
- Ruled out: a fixed gas amount: ecrecover is called directly at line 398 with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
