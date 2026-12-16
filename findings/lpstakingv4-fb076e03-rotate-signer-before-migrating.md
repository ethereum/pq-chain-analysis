---
id: lpstakingv4-fb076e03-rotate-signer-before-migrating
format: 2
title: LP staking stops if its validator key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator key's account moves to real code; the owner can set a new validator
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb076e034198511505574def0b399be5309ace55'
  name: LPStakingV4
  code: verified
  code_url: https://etherscan.io/address/0x225544e79b08fb1d461c263df519e195ff78447a#code
  proxy_of: '0x225544e79b08fb1d461c263df519e195ff78447a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x89109d3c2fe1e56ee3c83a442883b12c3042bd62'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new validator with setValidator before the current validator's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0x225544e79b08fb1d461c263df519e195ff78447a'
  file: contracts/rewards/LPStakingV4.sol
  lines:
  - 660
  - 661
  has: return messageSender == validator;
  says: the stake signature is recovered with ECDSA and must equal the stored validator
  for:
  - evidence-1
  - justification
  - what
- id: verifyw
  source: '0x225544e79b08fb1d461c263df519e195ff78447a'
  file: contracts/rewards/LPStakingV4.sol
  lines:
  - 678
  - 679
  has: address messageSender = messageHash.recover(_signature);
  says: the withdraw signature is recovered with ECDSA and must equal the stored validator
  for:
  - evidence-1
  - justification
  - what
- id: stakegate
  source: '0x225544e79b08fb1d461c263df519e195ff78447a'
  file: contracts/rewards/LPStakingV4.sol
  line: 530
  has: require(_verify(msg.sender, nftId, amount, ethUSD, mpwrUSD, totalLpStaked, signature), "invalidated");
  says: stake requires the validator's signature
  for:
  - evidence-1
  - what
- id: withdrawgate
  source: '0x225544e79b08fb1d461c263df519e195ff78447a'
  file: contracts/rewards/LPStakingV4.sol
  lines:
  - 584
  - 586
  has: _verifyWithdraw(msg.sender, details.NFTId, _dId, _stake, _ethUSD, _mpwrUSD, _totalLpStaked, _signature),
  says: withdraw requires the validator's signature before it returns the NFT
  for:
  - evidence-1
  - what
- id: setter
  source: '0x225544e79b08fb1d461c263df519e195ff78447a'
  file: contracts/rewards/LPStakingV4.sol
  lines:
  - 165
  - 166
  has: function setValidator(address _validator) external onlyOwner {
  says: the owner can replace the validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xfb076e034198511505574def0b399be5309ace55'
  fn: owner()(address)
  is: '0x5bd131c0dbbb8a610c574b1f8c0da5739430245b'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x5bd131c0dbbb8a610c574b1f8c0da5739430245b'
  is: 243
  says: the owner is an account that has sent transactions
  for:
  - evidence-2
- id: validator
  call: '0xfb076e034198511505574def0b399be5309ace55'
  fn: validator()(address)
  is: '0x9e57779542337740063c0903980d8ca8714418bb'
  says: the validator key at the block
  for:
  - action
  - what
- id: valcode
  code: '0x9e57779542337740063c0903980d8ca8714418bb'
  is: empty
  says: the validator account has no code yet
  for:
  - justification
  - what
- id: nfts
  call: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfb076e034198511505574def0b399be5309ace55'
  is: 17
  says: the contract holds 17 Uniswap V3 position NFTs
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
- who: r-fb076e03, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: validator is a live EOA the owner can replace; 17 positions held.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stake (line 530) and withdraw (lines 584-586) require a signature equal to the stored validator, which setValidator (line 165, onlyOwner) replaces; the owner and validator have no code at the block"
  claims: "2e5dccaa8ea1602b0776478abc4f6c606caa698c1ced6dbf47ddb7baf325ecff"
related: []
---

## What happens

Staking or withdrawing a Uniswap V3 position here needs an ECDSA signature from one stored validator key. If that key's account moves to real code, both stop until the owner sets a new validator; an EIP-7702 delegation keeps working. It holds 17 staked positions.

## Evidence

- The [verified source](https://etherscan.io/address/0x225544e79b08fb1d461c263df519e195ff78447a#code) recovers each stake and withdraw signature with ECDSA and compares it with the stored validator.
- The [owner](https://etherscan.io/address/0x5bd131c0dbbb8a610c574b1f8c0da5739430245b) can replace the validator with setValidator.

## Reviewer notes

### Mechanism

The proxy runs LPStakingV4. stake (line 530) and withdraw (lines 584-587) require _verify / _verifyWithdraw, which hash the call's parameters, apply the Ethereum signed-message prefix, recover the signer with OpenZeppelin ECDSA (ecrecover with all gas) and require it to equal the stored validator (lines 660-661, 678-679). withdraw is the function that returns a staked Uniswap V3 position NFT to its staker (line 630). setValidator (lines 165-166, onlyOwner) replaces the validator. At block 26,438,999 the validator is 0x9e57...18bb, an account without code that has sent no transaction; the owner is 0x5bd1...245b, an account without code with nonce 243; the contract is not paused and has 3 pools. The EIP-1967 admin is a ProxyAdmin whose owner is an account without code, so the code can also be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a validator with code: _verify and _verifyWithdraw compare the ECDSA result only (lines 660-661, 678-679).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas, so nothing fails under EIP-8151 unless the validator migrates.
- Ruled out: a signature checked later on chain: each validator signature is checked once in the call that uses it, so this is a notice, not a rated finding.
- Ruled out: an owner function that returns staked NFTs without the validator: none in the source; withdrawRewardfromPool moves only the reward token, and an upgrade through the ProxyAdmin is the other way out.
- Ruled out: the implementation 0x225544e7 is used only through this proxy (copies table and its EIP-1967 slot here); the old note says it was never set up itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
