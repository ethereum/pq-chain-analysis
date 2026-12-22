---
id: referralcampaign-12a85685-fixed-signer
format: 2
title: Referral claims stop if the fixed operator key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims need the immutable operator's signature; if that account takes real code, ECDSA recovery fails and claims revert.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x12a85685d21bda78796efa05486120a756a2bc22"
  name: "ReferralCampaign"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x12a85685d21bda78796efa05486120a756a2bc22#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x22c8f24c9e30111ec2ef2eec432c4dd405f9d3e1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the operator account free of real code, or deploy a new campaign with a new operator, before the operator
  migrates.
evidence_level: source
checks:
- id: imm
  source: '0x12a85685d21bda78796efa05486120a756a2bc22'
  file: contracts/ReferralCampaign.sol
  line: 15
  has: address public immutable operator;
  says: the operator is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
  - notes
- id: ctor
  source: '0x12a85685d21bda78796efa05486120a756a2bc22'
  file: contracts/ReferralCampaign.sol
  line: 39
  has: operator = _operator;
  says: the operator is set once in the constructor
  for:
  - evidence-1
  - justification
  - notes
- id: recover
  source: '0x12a85685d21bda78796efa05486120a756a2bc22'
  file: contracts/ReferralCampaign.sol
  line: 109
  has: address signer = ECDSA.recover(hash, signature);
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: verify
  source: '0x12a85685d21bda78796efa05486120a756a2bc22'
  file: contracts/ReferralCampaign.sol
  line: 111
  has: if (signer != operator) {
  says: the recovered signer must equal the operator, else the claim reverts
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: claim
  source: '0x12a85685d21bda78796efa05486120a756a2bc22'
  file: contracts/ReferralCampaign.sol
  line: 46
  has: function claim(uint256 amount, bytes calldata signature) external {
  says: claim is external, so the claimant sends the call that checks the operator's signature
  for:
  - what
  - justification
  - notes
- id: pay
  source: '0x12a85685d21bda78796efa05486120a756a2bc22'
  file: contracts/ReferralCampaign.sol
  line: 129
  has: rewardToken.safeTransfer(msg.sender, amount);
  says: a valid claim pays the reward token to the claimant
  for:
  - what
  - notes
- id: opaddr
  call: '0x12a85685d21bda78796efa05486120a756a2bc22'
  fn: operator()(address)
  is: '0x28a24e5c432d5b828259ef2b1cc1bcd326996252'
  says: the operator address
  for:
  - evidence-2
  - what
  - notes
- id: opcode
  code: '0x28a24e5c432d5b828259ef2b1cc1bcd326996252'
  is: empty
  says: the operator has no code at the block, so ECDSA recovery works today
  for:
  - action
  - evidence-2
  - notes
- id: opnonce
  nonce: '0x28a24e5c432d5b828259ef2b1cc1bcd326996252'
  is: 3
  says: the operator has sent 3 transactions at the block
  for:
  - notes
- id: batch
  source: '0x12a85685d21bda78796efa05486120a756a2bc22'
  file: contracts/ReferralCampaign.sol
  line: 60
  has: function claimBatch(uint256[] calldata amounts, bytes[] calldata signatures) external {
  says: batch claims also check the operator's signature
  for:
  - notes
- id: withdraw
  source: '0x12a85685d21bda78796efa05486120a756a2bc22'
  file: contracts/ReferralCampaign.sol
  line: 86
  has: function withdraw(address _token) external onlyOwner {
  says: only the owner can withdraw tokens, without a signature
  for:
  - what
  - notes
- id: token
  call: '0x12a85685d21bda78796efa05486120a756a2bc22'
  fn: rewardToken()(address)
  is: '0x51c01829fd7f96685f24f4f40b031c7fc59f69a7'
  says: the reward token address
  for:
  - evidence-2
  - notes
- id: bal
  call: '0x51c01829fd7f96685f24f4f40b031c7fc59f69a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x12a85685d21bda78796efa05486120a756a2bc22'
  is: '0'
  says: the campaign holds none of its reward token at the block
  for:
  - evidence-2
  - what
  - notes
- id: no-1271
  selector: '0x12a85685d21bda78796efa05486120a756a2bc22'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - what
  - notes
sources:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29b08-f6f4-7009-8415-6f27ebc5f130, Amazon Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims recover the immutable operator with ECDSA and the claimant sends the call, so the operator's code cannot run first: no-vouch holds. The campaign holds 0 of its reward token at the block. All checks re-run."
  claims: "da0704e8691bf1b02c693d4dac813bada77b553fbd285066cadc08f70a7b8ee9"
- who: "skylenet:T-01a29b08-f6f4-7009-8415-6f27ebc5f130, Amazon Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claimants submit the immutable operator's signature and lose the reward; the operator does not lose, so third-party holds under PQ-17's owner rulings (#3442, #3437) and #4368. All checks re-run at the block."
  claims: "04523f5a91ab1e73534c4b108141cd0e21d5d06d5f3f3ecd2ce2b8cc7538eca6"
related: []
---

## What happens

Claims pay the reward token to a claimant who sends the immutable operator's signature. If the operator takes real code, recovery fails and claims revert: claimants submit that signature and lose the reward; the operator does not lose, and they cannot make it vouch. It holds no reward tokens.

## Evidence

- [_verifyAndConsumeNonce](https://etherscan.io/address/0x12a85685d21bda78796efa05486120a756a2bc22#code) recovers the claim signature with ECDSA and reverts unless it is the immutable operator, set once in the constructor.
- [The campaign](https://etherscan.io/address/0x12a85685d21bda78796efa05486120a756a2bc22#code) has operator 0x28a24e5c, an account with no code, and holds none of its reward token at the block.

## Reviewer notes

### Mechanism

claim (46) and claimBatch (60) call _verifyAndConsumeNonce, which builds an EIP-712 Claim hash for msg.sender and amount, recovers it with OpenZeppelin ECDSA.recover (109) and reverts unless the signer equals the immutable operator (111), set in the constructor (39) with no setter. A valid claim pays the reward token to msg.sender (129). The owner can withdraw any token (86) without a signature. Claimants submit the operator's signature and lose the reward if the operator takes real code; the operator does not lose, and claimants cannot make it vouch. The campaign holds none of its reward token at the block, so claims cannot pay until it is funded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- The operator has no code and nonce 3 at the block.
- Ruled out: an ERC-1271 path for an operator with code: the recovered address is compared directly (line 111) and no isValidSignature selector exists.
- Ruled out: a direct path to the rewards without the operator's signature: only the owner's withdraw moves tokens out, to the owner.
- The campaign holds 0 of its reward token at the block, so claims cannot pay until it is funded.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-21: named by the reader of lane reader-190 as the second campaign of the ReferralFactory, with a fixed operator; judgment written from the verified source and checks at the block.
