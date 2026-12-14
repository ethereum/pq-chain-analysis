---
id: reward-6874d2aa-rotate-signer-before-migrating
format: 2
title: 'Reward: replace the owner before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes real code, and the owner can hand the role to another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  name: Reward
  code: verified
  code_url: https://etherscan.io/address/0x6874d2aab1417b2f27f3edbeadce8138e62abff2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5422ff0c7240711ffd4d0bd4f12f1e062fa76b45'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move ownership with transferOwnership to a key without real code before the owner's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  file: src/Reward.sol
  line: 61
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, signature);
  says: claimReward recovers the voucher signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: amount-min
  source: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  file: src/Reward.sol
  line: 41
  has: require(_rewardAmount > 0, "Reward amount must be greater than 0");
  says: a claim needs a nonzero amount, so one token base unit is the minimum
  for:
  - notes
- id: amount-max
  source: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  file: src/Reward.sol
  line: 17
  has: uint256 public constant MAX_REWARD = 10000 * 1e18;
  says: the claim cap MAX_REWARD is 10000 * 1e18 token base units
  for:
  - notes
- id: amount-cap
  source: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  file: src/Reward.sol
  line: 42
  has: require(_rewardAmount <= MAX_REWARD, "Reward amount exceeds maximum");
  says: a claim reverts above MAX_REWARD
  for:
  - notes
- id: match
  source: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  file: src/Reward.sol
  line: 63
  has: require(recoveredSigner == owner(), "Invalid signature - not from contract owner");
  says: the recovered address must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  file: src/Reward.sol
  line: 70
  has: rewardToken.safeTransfer(msg.sender, _rewardAmount);
  says: a valid claim sends the reward token to the caller
  for:
  - what
- id: balance-guard
  source: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  file: src/Reward.sol
  line: 43
  has: require(rewardToken.balanceOf(address(this)) >= _rewardAmount
  says: a claim reverts unless the contract holds at least the amount
  for:
  - what
- id: fund
  source: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  file: src/Reward.sol
  lines:
  - 84
  - 87
  has: rewardToken.safeTransferFrom(msg.sender, address(this), _amount);
  says: anyone can fund the contract with the reward token
  for:
  - what
- id: zero
  source: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - what
- id: setter-src
  source: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  file: lib/openzeppelin-contracts/contracts/access/Ownable.sol
  lines:
  - 84
  - 88
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and so the signer role, to another address
  for:
  - action
  - evidence-2
  - justification
- id: setter
  selector: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  fn: transferOwnership(address)
  says: the deployed code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: owner
  call: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  fn: owner()(address)
  is: '0x5422FF0c7240711Ffd4D0BD4F12f1E062Fa76b45'
  says: the owner, and so the signer, is 0x5422ff0c
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x5422ff0c7240711ffd4d0bd4f12f1e062fa76b45'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner account holds an EIP-7702 delegation, not real code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0x5422ff0c7240711ffd4d0bd4f12f1e062fa76b45'
  is: 24
  says: the owner account's nonce is 24
  for:
  - evidence-3
  - justification
- id: token
  call: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  fn: rewardToken()(address)
  is: '0x115b621cA7eAD65198Dd8BB14f788f1695c74CF7'
  says: the reward token is 0x115b621c
  for:
  - what
- id: token-sym
  call: '0x115b621ca7ead65198dd8bb14f788f1695c74cf7'
  fn: symbol()(string)
  is: $LOT
  says: the reward token's symbol is $LOT
  for:
  - what
- id: lot
  call: '0x115b621ca7ead65198dd8bb14f788f1695c74cf7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  is: '0'
  says: the contract holds no LOT
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: paused
  call: '0x6874d2aab1417b2f27f3edbeadce8138e62abff2'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6874d2aa, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Reward at 0x6874d2aa (verified source, standalone, not a proxy). claimReward hashes caller, nonce,
    amount, this address and chain id, recovers the eth_sign form with OpenZeppelin ECDSA.recover and requires the
    result to equal owner(), then sends that amount of LOT (0x115b621c) to the caller. No ERC-1271 path. Under EIP-8151
    a zero recovery makes ECDSA.recover revert, so once the owner''s account has real code every claim reverts.
    The owner (0x5422ff0c, an EIP-7702 delegation to 0x63c0c19a, nonce 24 at block 26438999) can move the role with
    Ownable transferOwnership. At block 26438999 the contract is not paused but holds no LOT and no ETH, so claims
    are dormant until someone funds it, which anyone can do with fundContract. Rated INFORMATIONAL liveness, PQ-17:
    rotate the signer before migrating. A refuter objected; the author corrected the card, and the refuter then
    agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms owner-only ECDSA vouchers and signer rotation; pinned reads establish delegation, unpaused state and zero LOT, making claims dormant until funded; no duplicate exists."
  claims: "c94a993ade713a2ff20ce0ad73410067c7f3d046bca54944b95cc77fd9f562e8"
related: []
---

## What happens

Reward pays its LOT token to a caller whose voucher the owner signed with ECDSA. If the owner's account takes real code, every claim reverts; its EIP-7702 delegation keeps working. It is not paused but holds no ETH and no LOT, so no claim pays until someone funds it.

## Evidence

- [claimReward](https://etherscan.io/address/0x6874d2aab1417b2f27f3edbeadce8138e62abff2#code) recovers the voucher with ECDSA and reverts unless it is the owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0x6874d2aab1417b2f27f3edbeadce8138e62abff2#code) changes the signer; only the owner can call it.
- The owner at the block is [0x5422…6b45](https://etherscan.io/address/0x5422ff0c7240711ffd4d0bd4f12f1e062fa76b45), an account with an EIP-7702 delegation whose nonce is 24.

## Reviewer notes

### Mechanism

claimReward (Reward.sol lines 36-74) requires the contract unpaused, a nonzero amount (line 41) of at most MAX_REWARD, 10000 * 1e18 token base units (lines 17, 42), and a LOT balance at least that amount (line 43). It hashes the caller, nonce, amount, this address and the chain id, refuses a hash already used, recovers the eth_sign form of that hash with OpenZeppelin ECDSA.recover (line 61) and requires the recovered address to equal owner() (line 63). It then marks the hash used and sends the amount of LOT to the caller. ECDSA.recover reverts ECDSAInvalidSignature when ecrecover yields the zero address (ECDSA.sol lines 149-150, 173), so with EIP-8151 a signature from an owner whose account has real code makes every claim revert. The owner key is replaceable through OpenZeppelin Ownable transferOwnership (Ownable.sol lines 84-88, onlyOwner). fundContract lets anyone add LOT; emergencyWithdraw lets the owner take it out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: claimReward recovers with ECDSA only (lines 61-63) and the code holds neither isValidSignature selector (no-1271, no-1271-legacy).
- Ruled out: an already-migrated or dead owner: owner() is an account with an EIP-7702 delegation, which EIP-8151 still recovers, and its nonce is 24 (owner, owner-code, owner-nonce).
- Ruled out: a direct path for the same act: emergencyWithdraw pays only the owner (line 92); no function lets a claimant take LOT without the owner's signature.
- Ruled out: a proxy or implementation: the address is a standalone contract, not upgradeable, with its own owner and token set in its constructor (token, owner).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
