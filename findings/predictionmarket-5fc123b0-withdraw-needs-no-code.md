---
id: predictionmarket-5fc123b0-withdraw-needs-no-code
format: 2
title: 'Bettors whose account has code cannot claim their wins or refunds'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a bettor moves its account to code; then the only call that pays its win or refund refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5fc123b01f341c31415b7e015775832c17c2d8e0"
  name: "PredictionMarket"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5fc123b01f341c31415b7e015775832c17c2d8e0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x25c02ac0e11fc0499678b5e6878222de220a8e9e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Claim before the account moves to code; a delegated account can clear its delegation first and then claim.'
evidence_level: onchain
checks:
- id: gate
  source: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  file: contracts/PredictionMarket.sol
  line: 117
  has: require(!_isContract(msg.sender), "Contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  file: contracts/PredictionMarket.sol
  line: 665
  has: size := extcodesize(account)
  says: _isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-claim
  source: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  file: contracts/PredictionMarket.sol
  line: 214
  has: function claim(uint256[] calldata epochs) external nonReentrant notContract
  says: claim carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  file: contracts/PredictionMarket.sol
  line: 242
  has: token.safeTransfer(msg.sender, reward);
  says: a win or a refund is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000071'
  from: '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  is: 0x
  says: an account without code can claim its refund for round 113
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000071'
  from: '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  override:
    '0x8848d8d478ce6ceda7e512255986b263c9c9794f':
      code: '0x00'
  reverts_with: Contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: bet
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: ledger(uint256,address)(uint8,uint256,bool)
  args:
  - 113
  - '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  is:
  - 1
  - 7970000000000000000000
  - false
  says: 0x8848d8d4 bet 7,970 HILO in round 113 and has not claimed
  for:
  - evidence-2
  - notes
- id: refundable
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: refundable(uint256,address)(bool)
  args:
  - 113
  - '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  is: true
  says: round 113 is refundable to it
  for:
  - evidence-2
  - notes
- id: held
  call: '0xbb9fd9fa4863c03c574007ff3370787b9ce65ff6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  is: 90341293938020659780085
  says: the contract holds 90,341.29 HILO
  for:
  - whose
  - evidence-2
  - notes
- id: owner-fn
  source: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  file: contracts/PredictionMarket.sol
  line: 315
  has: function claimTreasury(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: owner
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: owner()(address)
  args: []
  is: '0x25c02ac0e11fc0499678b5e6878222de220a8e9e'
  says: the owner is 0x25c02ac0
  for:
  - notes
- id: admin
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: adminAddress()(address)
  args: []
  is: '0x25c02ac0e11fc0499678b5e6878222de220a8e9e'
  says: the admin is the same account
  for:
  - notes
- id: operator
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: operatorAddress()(address)
  args: []
  is: '0x25c02ac0e11fc0499678b5e6878222de220a8e9e'
  says: the operator is the same account
  for:
  - notes
- id: owner-code
  code: '0x25c02ac0e11fc0499678b5e6878222de220a8e9e'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x25c02ac0e11fc0499678b5e6878222de220a8e9e'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: paused
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: paused()(bool)
  args: []
  is: true
  says: the market is paused
  for:
  - notes
- id: token
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: token()(address)
  args: []
  is: '0xbb9fd9fa4863c03c574007ff3370787b9ce65ff6'
  says: the bet token is HILO at 0xbb9fd9fa
  for:
  - notes
- id: treasury
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: treasuryAmount()(uint256)
  args: []
  is: 0
  says: the treasury holds nothing
  for:
  - notes
- id: epoch
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: currentEpoch()(uint256)
  args: []
  is: 137
  says: the current epoch is 137
  for:
  - notes
- id: claim-treasury
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x003bdc74'
  from: '0x25c02ac0e11fc0499678b5e6878222de220a8e9e'
  is: 0x
  says: the admin can call claimTreasury, which pays only the treasury amount
  for:
  - notes
- id: treasury-pay
  source: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  file: contracts/PredictionMarket.sol
  line: 318
  has: token.safeTransfer(adminAddress, currentTreasuryAmount);
  says: claimTreasury pays the admin only the treasury amount
  for:
  - notes
- id: recover-hilo
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: recoverToken(address,uint256)
  args:
  - '0xbb9fd9fa4863c03c574007ff3370787b9ce65ff6'
  - 1
  from: '0x25c02ac0e11fc0499678b5e6878222de220a8e9e'
  reverts_with: Cannot be prediction token address
  says: the owner's recoverToken refuses the HILO token
  for:
  - notes
- id: recover-fn
  source: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  file: contracts/PredictionMarket.sol
  line: 416
  has: require(_token != address(token), "Cannot be prediction token address");
  says: recoverToken refuses the prediction token
  for:
  - notes
- id: claim-paused
  source: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  file: contracts/PredictionMarket.sol
  line: 214
  has: function claim(uint256[] calldata epochs) external nonReentrant notContract {
  says: claim has no pause check, so it works while paused
  for:
  - what
  - evidence-1
  - notes
- id: code-1
  code: '0x1b8f6a5ee5aaf535d085244f6accb49a327d6d5a'
  is: empty
  says: 0x1b8f6a5e has no code
  for:
  - notes
- id: nonce-1
  nonce: '0x1b8f6a5ee5aaf535d085244f6accb49a327d6d5a'
  min: 1
  says: 0x1b8f6a5e has sent transactions
  for:
  - notes
- id: code-2
  code: '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  is: empty
  says: 0x8848d8d4 has no code
  for:
  - notes
- id: nonce-2
  nonce: '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  min: 1
  says: 0x8848d8d4 has sent transactions
  for:
  - notes
- id: code-3
  code: '0xa775f09a6c40d946588f7a7bcc83912f57a0018f'
  is: empty
  says: 0xa775f09a has no code
  for:
  - notes
- id: nonce-3
  nonce: '0xa775f09a6c40d946588f7a7bcc83912f57a0018f'
  min: 1
  says: 0xa775f09a has sent transactions
  for:
  - notes
- id: code-4
  code: '0xc0073823d29e37ceab971dec61f1569d7b707492'
  is: empty
  says: 0xc0073823 has no code
  for:
  - notes
- id: nonce-4
  nonce: '0xc0073823d29e37ceab971dec61f1569d7b707492'
  min: 1
  says: 0xc0073823 has sent transactions
  for:
  - notes
- id: bet-112
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: ledger(uint256,address)(uint8,uint256,bool)
  args:
  - 112
  - '0x1b8f6a5ee5aaf535d085244f6accb49a327d6d5a'
  is:
  - 0
  - 7188000000000000000000
  - false
  says: 0x1b8f6a5e bet 7,188 HILO in round 112 and has not claimed
  for:
  - notes
  - evidence-2
- id: refund-112
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: refundable(uint256,address)(bool)
  args:
  - 112
  - '0x1b8f6a5ee5aaf535d085244f6accb49a327d6d5a'
  is: true
  says: round 112 is refundable to it
  for:
  - notes
  - evidence-2
- id: bet-118
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: ledger(uint256,address)(uint8,uint256,bool)
  args:
  - 118
  - '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  is:
  - 1
  - 5000000000000000000000
  - false
  says: 0x8848d8d4 bet 5,000 HILO on Bear in round 118 and has not claimed
  for:
  - notes
  - evidence-2
- id: claim-118
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: claimable(uint256,address)(bool)
  args:
  - 118
  - '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  is: true
  says: round 118 is claimable by it
  for:
  - notes
  - evidence-2
- id: round-118
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: rounds(uint256)(uint256,uint256,uint256,uint256,int256,int256,uint80,uint80,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 118
  is:
  - 118
  - 1675034975
  - 1675038575
  - 1675042187
  - 163865000000
  - 163719128645
  - 92233720368547798714
  - 92233720368547798716
  - 10000000000000000000000
  - 5000000000000000000000
  - 5000000000000000000000
  - 5000000000000000000000
  - 9900000000000000000000
  - true
  says: round 118 paid 9,900 HILO for a 5,000 HILO winning bet
  for:
  - notes
  - evidence-2
- id: bet-136
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: ledger(uint256,address)(uint8,uint256,bool)
  args:
  - 136
  - '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  is:
  - 0
  - 5100000000000000000000
  - false
  says: 0x8848d8d4 bet 5,100 HILO in round 136 and has not claimed
  for:
  - notes
  - evidence-2
- id: refund-136
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: refundable(uint256,address)(bool)
  args:
  - 136
  - '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  is: true
  says: round 136 is refundable to it
  for:
  - notes
  - evidence-2
- id: bet-68
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: ledger(uint256,address)(uint8,uint256,bool)
  args:
  - 68
  - '0xa775f09a6c40d946588f7a7bcc83912f57a0018f'
  is:
  - 0
  - 5000000000000000000000
  - false
  says: 0xa775f09a bet 5,000 HILO on Bull in round 68 and has not claimed
  for:
  - notes
- id: claim-68
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: claimable(uint256,address)(bool)
  args:
  - 68
  - '0xa775f09a6c40d946588f7a7bcc83912f57a0018f'
  is: true
  says: round 68 is claimable by it
  for:
  - notes
- id: round-68
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: rounds(uint256)(uint256,uint256,uint256,uint256,int256,int256,uint80,uint80,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 68
  is:
  - 68
  - 1674837635
  - 1674841235
  - 1674844847
  - 158867000000
  - 160111000000
  - 92233720368547798618
  - 92233720368547798622
  - 15000000000000000000000
  - 10000000000000000000000
  - 5000000000000000000000
  - 10000000000000000000000
  - 14850000000000000000000
  - true
  says: round 68 pays 7,425 HILO for its 5,000 HILO winning bet
  for:
  - notes
- id: bet-72
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: ledger(uint256,address)(uint8,uint256,bool)
  args:
  - 72
  - '0xa775f09a6c40d946588f7a7bcc83912f57a0018f'
  is:
  - 1
  - 5000000000000000000000
  - false
  says: 0xa775f09a bet 5,000 HILO on Bear in round 72 and has not claimed
  for:
  - notes
- id: claim-72
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: claimable(uint256,address)(bool)
  args:
  - 72
  - '0xa775f09a6c40d946588f7a7bcc83912f57a0018f'
  is: true
  says: round 72 is claimable by it
  for:
  - notes
- id: round-72
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: rounds(uint256)(uint256,uint256,uint256,uint256,int256,int256,uint80,uint80,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 72
  is:
  - 72
  - 1674852083
  - 1674855683
  - 1674859295
  - 159840000000
  - 158960000000
  - 92233720368547798628
  - 92233720368547798631
  - 53910000000000000000000
  - 23900000000000000000000
  - 30010000000000000000000
  - 30010000000000000000000
  - 53370900000000000000000
  - true
  says: round 72 pays 8,892.19 HILO for its 5,000 HILO winning bet
  for:
  - notes
- id: bet-71
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: ledger(uint256,address)(uint8,uint256,bool)
  args:
  - 71
  - '0xc0073823d29e37ceab971dec61f1569d7b707492'
  is:
  - 1
  - 5000000000000000000000
  - false
  says: 0xc0073823 bet 5,000 HILO on Bear in round 71 and has not claimed
  for:
  - notes
- id: claim-71
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: claimable(uint256,address)(bool)
  args:
  - 71
  - '0xc0073823d29e37ceab971dec61f1569d7b707492'
  is: true
  says: round 71 is claimable by it
  for:
  - notes
- id: round-71
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: rounds(uint256)(uint256,uint256,uint256,uint256,int256,int256,uint80,uint80,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 71
  is:
  - 71
  - 1674848471
  - 1674852071
  - 1674855683
  - 161055202000
  - 159840000000
  - 92233720368547798626
  - 92233720368547798628
  - 46546000000000000000000
  - 21546000000000000000000
  - 25000000000000000000000
  - 25000000000000000000000
  - 46080540000000000000000
  - true
  says: round 71 pays 9,216.11 HILO for its 5,000 HILO winning bet
  for:
  - notes
- id: round-73
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: rounds(uint256)(uint256,uint256,uint256,uint256,int256,int256,uint80,uint80,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 73
  is:
  - 73
  - 1674855695
  - 1674859295
  - 1674862907
  - 158960000000
  - 159284208522
  - 92233720368547798631
  - 92233720368547798632
  - 15000000000000000000000
  - 0
  - 15000000000000000000000
  - 0
  - 14850000000000000000000
  - true
  says: round 73 had no winning bets and keeps 14,850 HILO
  for:
  - notes
- id: round-108
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: rounds(uint256)(uint256,uint256,uint256,uint256,int256,int256,uint80,uint80,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 108
  is:
  - 108
  - 1674985619
  - 1674989219
  - 1674992843
  - 160964829500
  - 160160000000
  - 92233720368547798686
  - 92233720368547798688
  - 15000000000000000000000
  - 15000000000000000000000
  - 0
  - 0
  - 14850000000000000000000
  - true
  says: round 108 had no winning bets and keeps 14,850 HILO
  for:
  - notes
- id: round-117
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  fn: rounds(uint256)(uint256,uint256,uint256,uint256,int256,int256,uint80,uint80,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 117
  is:
  - 117
  - 1675031363
  - 1675034963
  - 1675038575
  - 165255776644
  - 163865000000
  - 92233720368547798711
  - 92233720368547798714
  - 5000000000000000000000
  - 5000000000000000000000
  - 0
  - 0
  - 4950000000000000000000
  - true
  says: round 117 had no winning bets and keeps 4,950 HILO
  for:
  - notes
- id: claim-112-plain
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000070'
  from: '0x1b8f6a5ee5aaf535d085244f6accb49a327d6d5a'
  is: 0x
  says: 0x1b8f6a5e is claimable without code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: claim-112-coded
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000070'
  from: '0x1b8f6a5ee5aaf535d085244f6accb49a327d6d5a'
  override:
    '0x1b8f6a5ee5aaf535d085244f6accb49a327d6d5a':
      code: '0x00'
  reverts_with: Contract not allowed
  says: the round 112 claim is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: claim-118-plain
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000076'
  from: '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  is: 0x
  says: 0x8848d8d4 is claimable without code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: claim-118-coded
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000076'
  from: '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  override:
    '0x8848d8d478ce6ceda7e512255986b263c9c9794f':
      code: '0x00'
  reverts_with: Contract not allowed
  says: the round 118 claim is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: claim-136-plain
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000088'
  from: '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  is: 0x
  says: 0x8848d8d4 is claimable without code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: claim-136-coded
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000088'
  from: '0x8848d8d478ce6ceda7e512255986b263c9c9794f'
  override:
    '0x8848d8d478ce6ceda7e512255986b263c9c9794f':
      code: '0x00'
  reverts_with: Contract not allowed
  says: the round 136 claim is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: claim-68-plain
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000044'
  from: '0xa775f09a6c40d946588f7a7bcc83912f57a0018f'
  is: 0x
  says: 0xa775f09a is claimable without code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: claim-68-coded
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000044'
  from: '0xa775f09a6c40d946588f7a7bcc83912f57a0018f'
  override:
    '0xa775f09a6c40d946588f7a7bcc83912f57a0018f':
      code: '0x00'
  reverts_with: Contract not allowed
  says: the round 68 claim is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: claim-72-plain
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000048'
  from: '0xa775f09a6c40d946588f7a7bcc83912f57a0018f'
  is: 0x
  says: 0xa775f09a is claimable without code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: claim-72-coded
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000048'
  from: '0xa775f09a6c40d946588f7a7bcc83912f57a0018f'
  override:
    '0xa775f09a6c40d946588f7a7bcc83912f57a0018f':
      code: '0x00'
  reverts_with: Contract not allowed
  says: the round 72 claim is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: claim-71-plain
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000047'
  from: '0xc0073823d29e37ceab971dec61f1569d7b707492'
  is: 0x
  says: 0xc0073823 is claimable without code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: claim-71-coded
  call: '0x5fc123b01f341c31415b7e015775832c17c2d8e0'
  data: '0x6ba4c138000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000047'
  from: '0xc0073823d29e37ceab971dec61f1569d7b707492'
  override:
    '0xc0073823d29e37ceab971dec61f1569d7b707492':
      code: '0x00'
  reverts_with: Contract not allowed
  says: the round 71 claim is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 7 open payouts, the rounds behind them, the 55,691.29 HILO open, the 34,650 HILO with no winners, the admin's reach and the 4 holders' codes re-run at the block."
  claims: "c8b5cc9b0a2a4575bb3497447fad4025d63afdc0b59742b045f0a08422fc544b"
related: []
---

## What happens

This HILO prediction market pays a win or a refund only to the bettor itself, in a call that refuses an account with code. 4 accounts have 7 payouts open, 55,691.29 HILO in all. One whose account moves to code first can no longer collect.

## Evidence

- [claim](https://etherscan.io/address/0x5fc123b01f341c31415b7e015775832c17c2d8e0#code) refuses a caller that has code. No other function pays a bettor; claimTreasury pays the admin only the treasury amount, which is zero.
- [The contract](https://etherscan.io/address/0x5fc123b01f341c31415b7e015775832c17c2d8e0#code) holds 90,341.29 HILO. 0x8848d8d4 can claim a 9,900 HILO win for round 118 and refunds of 7,970 and 5,100 HILO today, but not once its account has code.

## Reviewer notes

### Mechanism

claim carries a check that reads the caller's code size, and pays only the caller. It works while the market is paused, as it is at the block. The admin can take only the treasury amount with claimTreasury, which is zero at the block, and recoverToken refuses the HILO token.

At the block, 4 accounts have 7 payouts open: 4 wins (9,900, 7,425, 8,892.19 and 9,216.11 HILO) and 3 refunds (7,188, 7,970 and 5,100 HILO), 55,691.29 HILO in all; none of these accounts has code. The rest of the balance is 34,650 HILO in three resolved rounds whose winning side had no bets (73, 108 and 117) and 10 wei of rounding dust. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block, for each of the 7 open payouts: without code the claim succeeds, and with one byte of code it reverts. Every account that ever bet was asked for all its rounds, and the 4 with open payouts have no code.
- The balance was reconciled against every round: 55,691.29 HILO is open, 34,650 HILO sits in three rounds whose winning side had no bets, and 10 wei is rounding dust.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; all 7 open payouts, the rounds behind them, the admin's reach and every holder's code added.
- 2026-12-24: #5097: at 26,690,000, 4 accounts; none has code at 26,699,774.
