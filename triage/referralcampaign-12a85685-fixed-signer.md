---
id: referralcampaign-12a85685-fixed-signer
format: 2
title: Referral claims stop if the fixed operator key moves to real code
status: candidate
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
- id: ctor
  source: '0x12a85685d21bda78796efa05486120a756a2bc22'
  file: contracts/ReferralCampaign.sol
  line: 39
  has: operator = _operator;
  says: the operator is set once in the constructor
  for:
  - evidence-1
  - justification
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
- id: claim
  source: '0x12a85685d21bda78796efa05486120a756a2bc22'
  file: contracts/ReferralCampaign.sol
  line: 46
  has: function claim(uint256 amount, bytes calldata signature) external {
  says: claim has no caller gate; the claimant sends it and is paid as msg.sender
  for:
  - what
  - notes
- id: pay
  source: '0x12a85685d21bda78796efa05486120a756a2bc22'
  file: contracts/ReferralCampaign.sol
  line: 129
  has: rewardToken.safeTransfer(msg.sender, amount);
  says: a valid claim pays the reward token to the claimant
  for:
  - what
- id: opaddr
  call: '0x12a85685d21bda78796efa05486120a756a2bc22'
  fn: operator()(address)
  is: '0x28a24e5c432d5b828259ef2b1cc1bcd326996252'
  says: the operator address
  for:
  - evidence-2
  - what
- id: opcode
  code: '0x28a24e5c432d5b828259ef2b1cc1bcd326996252'
  is: empty
  says: the operator has no code at the block
  for:
  - action
  - evidence-2
- id: token
  call: '0x12a85685d21bda78796efa05486120a756a2bc22'
  fn: rewardToken()(address)
  is: '0x51c01829fd7f96685f24f4f40b031c7fc59f69a7'
  says: the reward token address
  for:
  - evidence-2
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
- id: no-1271
  selector: '0x12a85685d21bda78796efa05486120a756a2bc22'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - what
sources:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This referral campaign pays its reward token to users who send a claim signed by one operator key, fixed at deployment. If that operator account takes real code, every claim reverts; claimants send the claim and cannot make the operator vouch. It holds none of its reward token at the block.

## Evidence

- [_verifyAndConsumeNonce](https://etherscan.io/address/0x12a85685d21bda78796efa05486120a756a2bc22#code) recovers the claim signature with ECDSA and reverts unless it is the immutable operator, set once in the constructor.
- [The campaign](https://etherscan.io/address/0x12a85685d21bda78796efa05486120a756a2bc22#code) has operator 0x28a24e5c, an account with no code, and holds none of its reward token at the block.

## Reviewer notes

### Mechanism

The second campaign the ReferralFactory deployed; its sibling 0xf9a6cf19 has the same code and the same operator. claim (line 46) and claimBatch call _verifyAndConsumeNonce, which builds an EIP-712 Claim hash for msg.sender, amount and a per-user nonce, recovers it with OpenZeppelin ECDSA.recover (line 109) and reverts unless the signer equals the immutable operator (line 111), set in the constructor (line 39) with no setter. A valid claim pays the reward token to msg.sender (line 129). The owner can withdraw any token (line 86) without a signature. Under the amended EIP-8151 the claimant sends claim, so the operator would have to vouch; the claimants who lose cannot make it.

### Checks

- eth_getCode at block 26,438,999: 6,168 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,438,999: 0x22c8f24c9e30111ec2ef2eec432c4dd405f9d3e1
- Sourcify for 0x12a85685d21bda78796efa05486120a756a2bc22: verified, name ReferralCampaign
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 path for an operator with code: the recovered address is compared directly (line 111) and no isValidSignature selector exists.
- Ruled out: a direct path to the rewards without the operator's signature: only the owner's withdraw moves tokens out, to the owner.
- The reward token 0x51c01829fd7f96685f24f4f40b031c7fc59f69a7 is not a priced token; the campaign holds 0 of it and 0 ETH, its owner 0x22c8f24c has sent 30 transactions, and the operator 0x28a24e5c432d5b828259ef2b1cc1bcd326996252 has no code and nonce 3.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-21: named by the reader of lane reader-190 as the second campaign of the ReferralFactory, with a fixed operator; judgment written from the verified source and checks at the block.
