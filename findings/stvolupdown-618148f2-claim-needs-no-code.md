---
id: stvolupdown-618148f2-claim-needs-no-code
format: 2
title: Bettors whose accounts take code cannot claim their USDC
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a bettor's account takes code; then claim refuses it, and only the paused admin can redeem it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  name: "StVolUpDown"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x618148f2bb58c5c89737bb160070613d4e1b790a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5e6c12e083b1ad5fb7c7bf5582467eb74cd58a66"
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell bettors to claim their rounds before their accounts take code.
evidence_level: onchain
checks:
- id: gate-require
  source: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  file: "StVol.sol"
  line: 158
  has: "require(!_isContract(msg.sender), \"Contract not allowed\");"
  says: "notContract refuses a caller that has code"
  for:
  - what
  - evidence-1
  - justification
- id: gate-extcodesize
  source: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  file: "StVol.sol"
  line: 882
  has: "size := extcodesize(account)"
  says: "_isContract reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: claim-gated
  source: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  file: "StVol.sol"
  lines:
  - 290
  - 293
  has: ") external nonReentrant notContract {"
  says: "claim carries notContract"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: claimall-gated
  source: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  file: "StVol.sol"
  line: 339
  has: "function claimAll() external nonReentrant notContract {"
  says: "claimAll carries notContract"
  for:
  - what
  - evidence-1
- id: payout-claim
  source: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  file: "StVol.sol"
  line: 332
  has: "token.safeTransfer(msg.sender, reward);"
  says: "claim pays the caller's stake and winnings"
  for:
  - what
  - evidence-1
  - notes
- id: redeem-admin
  source: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  file: "StVol.sol"
  lines:
  - 347
  - 348
  has: "_trasferReward(_user);"
  says: "redeemAll lets the admin pay a user while paused"
  for:
  - justification
  - notes
- id: redeem-payout
  source: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  file: "StVol.sol"
  line: 566
  has: "token.safeTransfer(_user, reward);"
  says: "the admin path transfers the user's reward"
  for:
  - notes
- id: paused
  call: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  fn: "paused()(bool)"
  is: true
  says: "the contract is paused at the block"
  for:
  - justification
  - notes
- id: current-epoch
  call: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  fn: "currentEpoch()(uint256)"
  is: 14
  says: "the current epoch is 14"
  for:
  - notes
- id: admin-address
  call: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  fn: "adminAddress()(address)"
  is: "0x93072915e6fd257ca98ed80343d6fbc8e2426c9f"
  says: "the admin address is 0x93072915e6fd257ca98ed80343d6fbc8e2426c9f"
  for:
  - notes
- id: admin-code
  code: "0x93072915e6fd257ca98ed80343d6fbc8e2426c9f"
  is: "contract"
  says: "the admin address has contract code"
  for:
  - notes
- id: token
  call: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  fn: "token()(address)"
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "the staked token is USDC"
  for:
  - evidence-3
  - notes
- id: usdc-balance
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  is: 1970298
  says: "the contract holds 1.970298 USDC"
  for:
  - evidence-3
  - notes
- id: user-code
  code: "0x888318b0f0a494f9fe7842e3f04ef9ffba3938d8"
  is: "empty"
  says: "the bettor's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0x888318b0f0a494f9fe7842e3f04ef9ffba3938d8"
  is: 10
  says: "the bettor's key has sent transactions"
  for:
  - notes
- id: user-ledger
  call: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  fn: "ledger(uint256,uint8,address)(uint8,uint256,bool)"
  args:
  - 5
  - 0
  - "0x888318b0f0a494f9fe7842e3f04ef9ffba3938d8"
  is: [0, 1000000, false]
  says: "the bettor has 1 USDC on Over in epoch 5, unclaimed"
  for:
  - evidence-3
  - notes
- id: user-claimable
  call: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  fn: "claimable(uint256,uint8,address)(bool)"
  args:
  - 5
  - 0
  - "0x888318b0f0a494f9fe7842e3f04ef9ffba3938d8"
  is: true
  says: "the epoch 5 Over position is claimable"
  for:
  - evidence-3
  - notes
- id: caller-without-code
  call: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  data: "0x2faf3ea600000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000"
  from: "0x888318b0f0a494f9fe7842e3f04ef9ffba3938d8"
  is: "0x"
  says: "claim(5, Over) from the bettor succeeds"
  for:
  - evidence-2
  - justification
- id: caller-safe-code
  call: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  data: "0x2faf3ea600000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000"
  from: "0x888318b0f0a494f9fe7842e3f04ef9ffba3938d8"
  override:
    '0x888318b0f0a494f9fe7842e3f04ef9ffba3938d8':
      code: '0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032'
  reverts_with: "Contract not allowed"
  says: "claim reverts when the bettor's account carries a Safe's code"
  for:
  - evidence-2
  - justification
  - what
- id: caller-7702-code
  call: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  data: "0x2faf3ea600000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000"
  from: "0x888318b0f0a494f9fe7842e3f04ef9ffba3938d8"
  override:
    '0x888318b0f0a494f9fe7842e3f04ef9ffba3938d8':
      code: '0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b'
  reverts_with: "Contract not allowed"
  says: "claim reverts when the bettor's account carries an EIP-7702 designator"
  for:
  - evidence-2
  - justification
- id: admin-redeem
  call: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  fn: "redeemAll(address)()"
  args:
  - "0x888318b0f0a494f9fe7842e3f04ef9ffba3938d8"
  from: "0x93072915e6fd257ca98ed80343d6fbc8e2426c9f"
  is: "0x"
  says: "the paused admin can redeem the bettor's position"
  for:
  - justification
  - notes
- id: redeem-other
  call: "0x618148f2bb58c5c89737bb160070613d4e1b790a"
  fn: "redeemAll(address)()"
  args:
  - "0x888318b0f0a494f9fe7842e3f04ef9ffba3938d8"
  from: "0x888318b0f0a494f9fe7842e3f04ef9ffba3938d8"
  reverts_with: "Not admin"
  says: "a bettor cannot call redeemAll"
  for:
  - notes
- id: safe-code
  code: "0x690f0581ececcf8389c223170778cd9d029606f2"
  is: "contract"
  says: "the Safe code used in the override is deployed contract code"
  for:
  - evidence-2
sources:
- who: "skylenet:T-01a28ee0-cb82-7706-bbcd-69123624e557, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: notContract on claim and claimAll; admin's redeemAll pays a bettor while paused, so liveness is right; bettor's claim reverts with Safe code or a 7702 designator"
  claims: "fe870775e3eb0301759288f88a50d1b7eda9bdb401e27e6b81fd4aea06222bfc"
related: []
---

## What happens

StVolUpDown holds each bettor's USDC stake and pays winnings or refunds only through claim and claimAll, both guarded by notContract, which refuses an account with code. A bettor whose account takes code cannot claim, though the paused admin can still call redeemAll for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x618148f2bb58c5c89737bb160070613d4e1b790a#code) puts notContract on claim and claimAll and reads the caller's code size.
- Called from bettor [0x888318b0](https://etherscan.io/address/0x888318b0f0a494f9fe7842e3f04ef9ffba3938d8#code), claim(5, Over) succeeds; with a Safe's code or an EIP-7702 designator it reverts "Contract not allowed".
- The bettor has [1 USDC](https://etherscan.io/address/0x618148f2bb58c5c89737bb160070613d4e1b790a#code) unclaimed in epoch 5; the contract is paused and its admin can redeem it through redeemAll.

## Reviewer notes

### Mechanism

claim (lines 290-293) and claimAll (line 339) carry notContract, which calls _isContract(msg.sender) (line 158) and reads extcodesize (line 882), reverting with "Contract not allowed" when the caller has code. claim pays the caller's stake and winnings through token.safeTransfer(msg.sender, reward) (line 332); claimAll pays the same balance through _trasferReward(msg.sender) (line 340) and line 566. redeemAll (lines 347-348) is callable only by adminAddress while paused and calls _trasferReward(_user) (line 566), so the admin can pay a coded bettor while the contract is paused. The contract is paused at the block; currentEpoch is 14; the token is USDC.

### Checks

- Header facts: this address alone, at block 26,660,000. The owner is 0x5e6c12e083b1ad5fb7c7bf5582467eb74cd58a66; adminAddress is 0x93072915e6fd257ca98ed80343d6fbc8e2426c9f, which has contract code; paused() is true; currentEpoch is 14; token is USDC; the contract holds 1.970298 USDC.
- At block 26,660,000: bettor 0x888318b0f0a494f9fe7842e3f04ef9ffba3938d8 has no code and has sent 10 transactions. ledger(5, Over, bettor) is (Over, 1000000, false), and claimable(5, Over, bettor) is true.
- claim(5, Over) from the bettor succeeds. With the Safe proxy code from 0x690f0581ececcf8389c223170778cd9d029606f2 or the 0xef0100 designator for 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b placed on the bettor, the same call reverts with "Contract not allowed".
- redeemAll(bettor) from adminAddress 0x93072915e6fd257ca98ed80343d6fbc8e2426c9f succeeds while paused; from the bettor it reverts with "Not admin".

### History

- 2026-12-19: filed from the scan of #3514's non-token matches holding priced tokens (#3714).
- 2026-12-19: confirmed by a second reader (#3772).
