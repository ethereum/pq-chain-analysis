---
id: referralcampaign-f9a6cf19-fixed-signer
format: 2
title: Referral claims stop if the fixed operator key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claimants submit the fixed operator's signature and cannot make it vouch, so claims revert if
  it takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f'
  name: ReferralCampaign
  code: verified
  code_url: https://etherscan.io/address/0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f#code
  copies: 3
  family: 58bdeed6c07c17900f817469ef949249
  upgradeable: 'no'
  admin: '0x22c8f24c9e30111ec2ef2eec432c4dd405f9d3e1'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the operator account free of real code, or deploy a new campaign with a new operator, before the
  operator migrates.
evidence_level: source
checks:
- id: imm
  source: '0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f'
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
  source: '0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f'
  file: contracts/ReferralCampaign.sol
  line: 39
  has: operator = _operator;
  says: the operator is set once in the constructor
  for:
  - justification
- id: verify
  source: '0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f'
  file: contracts/ReferralCampaign.sol
  lines:
  - 109
  - 112
  has: if (signer != operator) {
  says: the recovered signer must equal the operator, else the claim reverts
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f'
  file: contracts/ReferralCampaign.sol
  lines:
  - 120
  - 129
  has: rewardToken.safeTransfer(msg.sender, amount);
  says: a valid claim pays the reward token to the claiming user
  for:
  - what
  - whose
- id: claimopen
  source: '0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f'
  file: contracts/ReferralCampaign.sol
  lines:
  - 46
  - 48
  has: _verifyAndConsumeNonce(amount, signature);
  says: claim is external and passes the claimant's signature to the verifier
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: topup
  source: '0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f'
  file: contracts/ReferralCampaign.sol
  line: 126
  has: Please contact admin to top up referral rewards
  says: claims revert while the balance is short
  for:
  - what
- id: withdraw
  source: '0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f'
  file: contracts/ReferralCampaign.sol
  line: 86
  has: function withdraw(address _token) external onlyOwner {
  says: the owner can withdraw any token
  for:
  - notes
- id: token
  call: '0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f'
  fn: rewardToken()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the reward token is USDC
  for:
  - what
- id: bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f'
  is: '0'
  says: the campaign holds no USDC at the block
  for:
  - what
- id: owner
  call: '0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f'
  fn: owner()(address)
  is: '0x22c8f24c9e30111ec2ef2eec432c4dd405f9d3e1'
  says: the owner is set
  for:
  - action
- id: opcode
  code: '0x28a24e5c432d5b828259ef2b1cc1bcd326996252'
  is: empty
  says: the operator has no code at the block
  for:
  - evidence-2
  - notes
- id: opaddr
  call: '0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f'
  fn: operator()(address)
  is: '0x28a24e5c432d5b828259ef2b1cc1bcd326996252'
  says: the operator address
  for:
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-f9a6cf19, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ReferralCampaign (verified): every claim needs an ECDSA signature from an operator key fixed
    at deployment (plain, 3 transactions), no setter, no ERC-1271 path, recovery with all gas. Re-rated from MEDIUM
    to INFORMATIONAL PQ-17; holds 0 USDC and 0 ETH, so claims revert until funded; the owner''s withdraw needs no
    signature. The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim/claimBatch require ECDSA.recover == immutable operator (ReferralCampaign.sol:15,39,109-112) with no setter or 1271 path; node confirms operator EOA, 0 USDC"
  claims: "de800745043f22c6843791f5d176227321ab0026e8c562ddf0a53c9211514add"
- who: "skylenet:T-01a29b08-e0dc-7230-87c3-ce5d4d9b1d7a, Amazon Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17's owner ruling covers users who submit a fixed key's claim signature: the claimant sends claim and cannot make the immutable operator vouch; all checks re-run at the block hold."
  claims: "033cffffcec39b0e88c8cc8fb54dbf34aa6758cccc3f3d47249852efebb89c25"
related: []
---

## What happens

This referral campaign pays USDC rewards to users who send a claim signed by one operator key, fixed at deployment. Claimants send the claim and cannot make the operator's account vouch, so if it takes real code, every claim reverts. It holds no USDC at this block, so claims revert until funded.

## Evidence

- [_verifyAndConsumeNonce](https://etherscan.io/address/0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f#code) recovers the claim signature with ECDSA and reverts unless it is the immutable operator.
- [claim](https://etherscan.io/address/0xf9a6cf1943fc9320bcda0bb09055b37f464f0b2f#code) is open to the claimant, who sends the operator's signature and is paid as msg.sender; the operator has no code at the block.

## Reviewer notes

### Mechanism

claim (lines 46-51) and claimBatch (lines 60-80) call _verifyAndConsumeNonce (lines 104-114), which builds an EIP-712 Claim hash for msg.sender, amount and nonce, recovers it with OpenZeppelin ECDSA.recover (line 109) and reverts unless the signer equals operator, an immutable set in the constructor (line 39) with no setter. _validateAndTransfer sends rewardToken (USDC) to msg.sender (line 129). The owner (an EOA, nonce 30) can withdraw any token or ETH with withdraw (lines 86-97). Under the amended EIP-8151 the claimant sends claim, so the operator's account would have to vouch for the signature; the claimant cannot make it. At the block the contract holds 0 USDC and the operator 0x28a24e5c432d5b828259ef2b1cc1bcd326996252 is an EOA with no code (nonce 3).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an operator with code: none, the recovered address is compared directly (line 111).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity ecrecover (ECDSA.sol line 139), which forwards all gas.
- Ruled out: a direct path without the operator's signature: claim and claimBatch both require it; only the owner's withdraw moves tokens out, to the owner.
- Ruled out: the operator being the zero address or already having code: operator() is an account with no code at the block (nonce 3).
- Who sends the checking call: the claimant. claim and claimBatch are external and pay msg.sender (lines 46, 60, 129), so the operator's account would have to vouch in the claimant's transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: moved back to findings/ with unfixed: third-party: claimants submit the fixed operator's signature and cannot make that account vouch (#4368).
