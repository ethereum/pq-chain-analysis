---
id: mcityrewardclaim-c0f71dd0-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner, the same account, can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0f71dd0b6d2ac248172687a553e5281e51e6338'
  name: MCITYRewardClaim
  code: verified
  code_url: https://etherscan.io/address/0xc0f71dd0b6d2ac248172687a553e5281e51e6338#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd0fa41ac8afbc3c686e88ff6166668281897cedb'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the signer account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc0f71dd0b6d2ac248172687a553e5281e51e6338'
  file: contracts/MCITYRewardClaim.sol
  line: 54
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, signature);
  says: claim recovers the signer of the claim with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc0f71dd0b6d2ac248172687a553e5281e51e6338'
  file: contracts/MCITYRewardClaim.sol
  line: 56
  has: require(recoveredSigner == signer, "Invalid signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xc0f71dd0b6d2ac248172687a553e5281e51e6338'
  file: contracts/MCITYRewardClaim.sol
  line: 60
  has: mcityToken.safeTransfer(msg.sender, amount);
  says: a valid claim pays MCITY to the caller
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc0f71dd0b6d2ac248172687a553e5281e51e6338'
  file: contracts/MCITYRewardClaim.sol
  lines:
  - 65
  - 69
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces the signer by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0xc0f71dd0b6d2ac248172687a553e5281e51e6338'
  file: contracts/MCITYRewardClaim.sol
  lines:
  - 82
  - 85
  has: function withdrawTokens(address to, uint256 amount) external onlyOwner {
  says: the owner can withdraw the MCITY without a signature
  for:
  - evidence-2
  - whose
- id: signer
  call: '0xc0f71dd0b6d2ac248172687a553e5281e51e6338'
  fn: signer()(address)
  is: '0xd0fa41ac8afbc3c686e88ff6166668281897cedb'
  says: the stored signer at the block
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xc0f71dd0b6d2ac248172687a553e5281e51e6338'
  fn: owner()(address)
  is: '0xd0fa41ac8afbc3c686e88ff6166668281897cedb'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: delegated
  code: '0xd0fa41ac8afbc3c686e88ff6166668281897cedb'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: paused
  call: '0xc0f71dd0b6d2ac248172687a553e5281e51e6338'
  fn: paused()(bool)
  is: false
  says: claims are open at the block
  for:
  - notes
- id: balance
  call: '0x975f38bee41ff6823e130ce797aa58f33501dee1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc0f71dd0b6d2ac248172687a553e5281e51e6338'
  is: '6680000000000000000000'
  says: the contract holds 6,680 MCITY
  for:
  - evidence-2
- id: symbol
  call: '0x975f38bee41ff6823e130ce797aa58f33501dee1'
  fn: symbol()(string)
  is: MCITY
  says: the reward token is MCITY
  for:
  - evidence-2
  - what
- id: token
  call: '0xc0f71dd0b6d2ac248172687a553e5281e51e6338'
  fn: mcityToken()(address)
  is: '0x975f38bee41ff6823e130ce797aa58f33501dee1'
  says: the token the contract pays
  for:
  - evidence-2
  - what
- id: live
  nonce: '0xd0fa41ac8afbc3c686e88ff6166668281897cedb'
  is: 86
  says: the owner and signer account has sent 86 transactions
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c0f71dd0, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: claims need the stored signer''s signature, and the owner can replace it by a
    direct call'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims need the stored signer's signature; the live owner, itself the signer, replaces it and can withdraw the tokens: PQ-17, INFORMATIONAL."
  claims: "129215ebda837f438828f1c608c68d2680926a6d345a7f6b3a46cbf33eb6a79a"
related: []
---

## What happens

This contract pays MCITY reward claims that carry an ECDSA signature from one stored signer key, which is also its owner. If that account moves to real code, claims are refused until the owner sets a new signer; its EIP-7702 delegation of today keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xc0f71dd0b6d2ac248172687a553e5281e51e6338#code) recovers the signature with ECDSA and requires the stored signer before it pays.
- [setSigner](https://etherscan.io/address/0xc0f71dd0b6d2ac248172687a553e5281e51e6338#code) lets the owner replace the key; the owner can also withdraw the 6,680 MCITY the contract holds.

## Reviewer notes

### Mechanism

claim (MCITYRewardClaim.sol, lines 35-63) hashes the contract, chain id, caller, amount and nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 54, the ecrecover precompile) and requires it to equal the stored signer (line 56) before paying MCITY to the caller (line 60). setSigner (lines 65-72, onlyOwner) replaces the signer on a direct call. withdrawTokens (lines 82-88, onlyOwner) sends any amount of MCITY to any address. At block 26,438,999 signer and owner are the same account, which carries an EIP-7702 delegation (it still recovers under EIP-8151), and the contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claim calls only ECDSA.recover (line 54) and compares with the stored signer (line 56).
- Ruled out: a key that cannot be replaced: setSigner (lines 65-72) is onlyOwner and the owner at the block is a live account with an EIP-7702 delegation, nonce 86.
- Ruled out: locked funds: withdrawTokens (lines 82-88) lets the owner move the MCITY out without any signature; the contract holds no ETH.
- Ruled out: a paused or closed claim path: paused() is false at the block.
- Ruled out: activity: the gateway limits log reads to 2,000 blocks, so claims since deployment (block 25,175,130) were not counted; the card says nothing about use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
