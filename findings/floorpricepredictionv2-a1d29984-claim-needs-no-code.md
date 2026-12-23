---
id: floorpricepredictionv2-a1d29984-claim-needs-no-code
format: 2
title: Bettors who move their account to code cannot claim their winnings
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a bettor moves its account to code; then only the admin Safe can free the claim by an upgrade.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: '0xa1d2998472cfc74d05bd457d1a00f0b019165e6c'
  name: FloorPricePredictionV2
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa1d2998472cfc74d05bd457d1a00f0b019165e6c#code
  proxy_of: '0x9b38b63d31e043f1808d7198810f0cb08a49728f'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x96d0e738e475787e204e6c577ff310bec5c484f0'
value:
  usd: 1043
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell bettors to claim their winnings before they move their accounts to code; an upgrade can free the rest.
evidence_level: onchain
sources:
- who: skylenet:T-01a28e6e-b292-71a7-84a1-0cd6786ecf97, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: notContract reads extcodesize (418-424) on claim (82-150) and claimReferralRewards; admin Safe can upgrade, which the card states"
  claims: "e9acb11b7b1ad822a062600c8ec92fb0fea582f4eaff58e04e4bf44badbbb54c"
related: []
checks:
- id: gate-size
  source: '0x9b38b63d31e043f1808d7198810f0cb08a49728f'
  file: FloorPricePredictionV2.sol
  line: 421
  has: size := extcodesize(account)
  says: _isContract reads the code size of the account
  for:
  - what
  - evidence-1
- id: gate-cna
  source: '0x9b38b63d31e043f1808d7198810f0cb08a49728f'
  file: FloorPricePredictionV2.sol
  line: 33
  has: require(!_isContract(msg.sender), "CNA");
  says: notContract reverts with CNA unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: gate-origin
  source: '0x9b38b63d31e043f1808d7198810f0cb08a49728f'
  file: FloorPricePredictionV2.sol
  line: 35
  has: require(msg.sender == tx.origin, "PCNA");
  says: notContract also requires the caller to be the transaction sender
  for:
  - what
  - notes
- id: claim-gated
  source: '0x9b38b63d31e043f1808d7198810f0cb08a49728f'
  file: FloorPricePredictionV2.sol
  line: 82
  has: function claim(BetInfo[] memory betInfos) external nonReentrant notContract {
  says: claim carries notContract
  for:
  - what
  - evidence-1
  - justification
  - action
- id: claim-pays
  source: '0x9b38b63d31e043f1808d7198810f0cb08a49728f'
  file: FloorPricePredictionV2.sol
  line: 148
  has: _safeTransfer(address(msg.sender), reward);
  says: claim pays the caller its reward
  for:
  - what
  - evidence-1
  - notes
- id: safe-transfer
  source: '0x9b38b63d31e043f1808d7198810f0cb08a49728f'
  file: FloorPricePredictionV2.sol
  line: 568
  has: '(bool success, ) = to.call{ value: value }("");'
  says: the payout sends ETH to the caller's address
  for:
  - evidence-1
  - notes
- id: claimable-bear
  source: '0x9b38b63d31e043f1808d7198810f0cb08a49728f'
  file: FloorPricePredictionV2.sol
  line: 559
  has: (round.closePrice < round.lockPrice && bet.isBear == true));
  says: a bear bet wins when the close price is below the lock price
  for:
  - what
  - notes
- id: house-bet-pays
  source: '0x9b38b63d31e043f1808d7198810f0cb08a49728f'
  file: FloorPricePredictionV2.sol
  line: 128
  has: addedReward = addedRewardsFromHouse + bet.amount;
  says: a winning bet with an empty side pays its stake plus a house reward
  for:
  - what
  - notes
- id: claimref-gated
  source: '0x9b38b63d31e043f1808d7198810f0cb08a49728f'
  file: FloorPricePredictionV2.sol
  line: 152
  has: function claimReferralRewards() external nonReentrant notContract {
  says: claimReferralRewards carries notContract
  for:
  - notes
- id: treasury-admin
  source: '0x9b38b63d31e043f1808d7198810f0cb08a49728f'
  file: FloorPricePredictionV2.sol
  line: 246
  has: function claimTreasury(RoundInfo[] calldata houseWinRounds) external nonReentrant onlyAdmin {
  says: claimTreasury can be called only by admin
  for:
  - notes
- id: house-fund-admin
  source: '0x9b38b63d31e043f1808d7198810f0cb08a49728f'
  file: FloorPricePredictionV2.sol
  line: 403
  has: function withdrawHouseBetFund(uint256 amount) external onlyAdmin {
  says: withdrawHouseBetFund can be called only by admin
  for:
  - notes
- id: predict-gated
  source: '0x9b38b63d31e043f1808d7198810f0cb08a49728f'
  file: FloorPricePredictionV2.sol
  line: 76
  has: public payable whenNotPaused(market) nonReentrant notContract {
  says: predict, the entry function, also carries notContract
  for:
  - notes
- id: admin-address
  call: '0xa1d2998472cfc74d05bd457d1a00f0b019165e6c'
  fn: adminAddress()(address)
  is: '0x597c856840c36f617c7847ecead6b8929069508c'
  says: adminAddress is the Safe 0x597c856840c36f617c7847ecead6b8929069508c
  for:
  - notes
- id: proxy-admin-owner
  call: '0x96d0e738e475787e204e6c577ff310bec5c484f0'
  fn: owner()(address)
  is: '0x597c856840c36f617c7847ecead6b8929069508c'
  says: the ProxyAdmin's owner is the Safe 0x597c856840c36f617c7847ecead6b8929069508c
  for:
  - justification
  - action
  - admin
  - upgradeable
  - notes
- id: proxy-admin-code
  code: '0x96d0e738e475787e204e6c577ff310bec5c484f0'
  is: contract
  says: the admin slot holds a ProxyAdmin contract
  for:
  - admin
  - upgradeable
  - notes
- id: safe-code
  code: '0x597c856840c36f617c7847ecead6b8929069508c'
  is: contract
  says: the admin is a Safe contract
  for:
  - notes
- id: safe-threshold
  call: '0x597c856840c36f617c7847ecead6b8929069508c'
  fn: getThreshold()(uint256)
  is: 1
  says: the Safe threshold is 1
  for:
  - notes
- id: safe-owners
  call: '0x597c856840c36f617c7847ecead6b8929069508c'
  fn: getOwners()(address[])
  is:
  - '0x131e89bc1896c8f295dfe4ae1f136725bebba41d'
  says: the Safe has one owner, 0x131e89bc1896c8f295dfe4ae1f136725bebba41d
  for:
  - notes
- id: safe-owner-code
  code: '0x131e89bc1896c8f295dfe4ae1f136725bebba41d'
  is: empty
  says: the Safe's owner is an EOA
  for:
  - notes
- id: safe-owner-nonce
  nonce: '0x131e89bc1896c8f295dfe4ae1f136725bebba41d'
  is: 2
  says: the Safe's owner has sent transactions
  for:
  - notes
- id: oracle
  call: '0xa1d2998472cfc74d05bd457d1a00f0b019165e6c'
  fn: oracle()(address)
  is: '0xccc11b67e5513aa27759f4f49292611cc7b48087'
  says: the oracle is 0xccc11b67e5513aa27759f4f49292611cc7b48087
  for:
  - notes
- id: impl-slot
  storage: '0xa1d2998472cfc74d05bd457d1a00f0b019165e6c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x9b38b63d31e043f1808d7198810f0cb08a49728f'
  says: the contract runs the implementation
  for:
  - what
  - notes
- id: admin-slot
  storage: '0xa1d2998472cfc74d05bd457d1a00f0b019165e6c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x96d0e738e475787e204e6c577ff310bec5c484f0'
  says: the EIP-1967 admin slot holds the ProxyAdmin
  for:
  - justification
  - action
  - admin
  - upgradeable
  - notes
- id: master-copy
  call: '0x597c856840c36f617c7847ecead6b8929069508c'
  fn: masterCopy()(address)
  is: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  says: the admin is a Gnosis Safe proxy
  for:
  - notes
- id: house-fund
  call: '0xa1d2998472cfc74d05bd457d1a00f0b019165e6c'
  fn: houseBetFund()(uint256)
  is: 484257130632230521
  says: houseBetFund is 0.4843 ETH
  for:
  - whose
  - notes
- id: treasury-amount
  call: '0xa1d2998472cfc74d05bd457d1a00f0b019165e6c'
  fn: treasuryAmount()(uint256)
  is: 11700332466985580
  says: treasuryAmount is 0.0117 ETH
  for:
  - whose
  - notes
- id: house-bet-amounts
  call: '0xa1d2998472cfc74d05bd457d1a00f0b019165e6c'
  fn: getHouseBetAmount(address,uint256,uint256)(uint256,uint256)
  args:
  - '0xbc4ca0eda7647a8ab7c2061c2e118a18a936f13d'
  - 86400
  - 1
  is:
  - 5689417616610501
  - 5964307345314835
  says: the house bet for the round is 0.005689 ETH bull and 0.005964 ETH bear
  for:
  - notes
- id: price-lock
  call: '0xccc11b67e5513aa27759f4f49292611cc7b48087'
  fn: getNftPriceByOracleId(address,uint256,uint256)(bool,uint256)
  args:
  - '0xbc4ca0eda7647a8ab7c2061c2e118a18a936f13d'
  - 864
  - 1660780800
  is:
  - true
  - 77000000000000000000
  says: the lock price for BAYC epoch 1 is 77 ETH
  for:
  - evidence-2
  - notes
- id: price-close
  call: '0xccc11b67e5513aa27759f4f49292611cc7b48087'
  fn: getNftPriceByOracleId(address,uint256,uint256)(bool,uint256)
  args:
  - '0xbc4ca0eda7647a8ab7c2061c2e118a18a936f13d'
  - 872
  - 1660867200
  is:
  - true
  - 72000000000000000000
  says: the close price for BAYC epoch 1 is 72 ETH
  for:
  - evidence-2
  - notes
- id: round-bet
  call: '0xa1d2998472cfc74d05bd457d1a00f0b019165e6c'
  fn: getRounds(address,address,uint256,uint256,uint256)((uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool)[],(bool,bool,uint256)[][],uint256)
  args:
  - '0x72dcba8dff35cb1c7bdc58eabd16aa2ada92f23a'
  - '0xbc4ca0eda7647a8ab7c2061c2e118a18a936f13d'
  - 86400
  - 1
  - 1
  override:
    '0xccc11b67e5513aa27759f4f49292611cc7b48087':
      code: '0x602a60005260206000f3'
  is:
  - - - 1
      - 1660752000
      - 1660780800
      - 1660867200
      - 42
      - 42
      - 0
      - 1000000000000000
      - false
      - false
  - - - - true
        - false
        - 1000000000000000
  - 0
  says: the bettor's 0.001 ETH bear bet in epoch 1 is unclaimed and the round has 0.001 ETH on bear
  for:
  - evidence-2
  - notes
- id: ref-funds
  call: '0xa1d2998472cfc74d05bd457d1a00f0b019165e6c'
  fn: _referralFunds(address)(uint256)
  args:
  - '0x72dcba8dff35cb1c7bdc58eabd16aa2ada92f23a'
  is: 0
  says: the bettor has no referral rewards
  for:
  - notes
- id: caller-weth
  call: '0xa1d2998472cfc74d05bd457d1a00f0b019165e6c'
  fn: claim((address,uint256,uint256,uint256,uint256,uint256,uint256)[])()
  args:
  - &id001
    - - '0xbc4ca0eda7647a8ab7c2061c2e118a18a936f13d'
      - 86400
      - 28800
      - 1
      - 0
      - 864
      - 872
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003434e4100000000000000000000000000000000000000000000000000000000'
  says: claim called from a contract reverts at the code-size check
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: contract
  says: the calling address of the previous check has code
  for:
  - evidence-2
- id: caller-bettor
  call: '0xa1d2998472cfc74d05bd457d1a00f0b019165e6c'
  fn: claim((address,uint256,uint256,uint256,uint256,uint256,uint256)[])()
  args:
  - *id001
  from: '0x72dcba8dff35cb1c7bdc58eabd16aa2ada92f23a'
  is: 0x
  says: claim called from the bettor, which has no code, succeeds
  for:
  - what
  - evidence-2
  - justification
- id: caller-bettor-code
  call: '0xa1d2998472cfc74d05bd457d1a00f0b019165e6c'
  fn: claim((address,uint256,uint256,uint256,uint256,uint256,uint256)[])()
  args:
  - *id001
  from: '0x72dcba8dff35cb1c7bdc58eabd16aa2ada92f23a'
  override:
    '0x72dcba8dff35cb1c7bdc58eabd16aa2ada92f23a':
      code: '0x00'
  reverts_with: '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003434e4100000000000000000000000000000000000000000000000000000000'
  says: claim reverts at the check once the bettor's account has code
  for:
  - what
  - evidence-2
  - justification
- id: bettor-code
  code: '0x72dcba8dff35cb1c7bdc58eabd16aa2ada92f23a'
  is: empty
  says: the bettor's account has no code today
  for:
  - evidence-2
- id: bettor-nonce
  nonce: '0x72dcba8dff35cb1c7bdc58eabd16aa2ada92f23a'
  is: 12
  says: the bettor's key has sent transactions
  for:
  - notes
- id: claimref-weth
  call: '0xa1d2998472cfc74d05bd457d1a00f0b019165e6c'
  data: '0x05eaab4b'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003434e4100000000000000000000000000000000000000000000000000000000'
  says: claimReferralRewards called from a contract reverts at the code-size check
  for:
  - notes
- id: claimref-bettor
  call: '0xa1d2998472cfc74d05bd457d1a00f0b019165e6c'
  data: '0x05eaab4b'
  from: '0x72dcba8dff35cb1c7bdc58eabd16aa2ada92f23a'
  is: 0x
  says: claimReferralRewards called from the bettor succeeds with no reward
  for:
  - notes
---

## What happens

FloorPricePredictionV2 keeps bettors' stakes and winnings and pays a winning bet only in claim, which refuses a caller that has code. A bettor whose account moves to code can no longer claim its unclaimed winnings.

## Evidence

- The [implementation source](https://etherscan.io/address/0x9b38b63d31e043f1808d7198810f0cb08a49728f#code) gates claim on notContract, which reverts unless the caller has no code and is the transaction sender.
- Called from a contract, claim reverts with "CNA"; the [bettor](https://etherscan.io/address/0x72dcba8dff35cb1c7bdc58eabd16aa2ada92f23a), whose unclaimed bet is owed 0.001817 ETH, succeeds.

## Reviewer notes

### Mechanism

notContract checks _isContract(msg.sender), which reads extcodesize (FloorPricePredictionV2.sol lines 418-424), and requires msg.sender == tx.origin (lines 31-37); it reverts with "CNA" for a caller with code and "PCNA" for a relayed call. claim(BetInfo[]) (lines 82-150) carries notContract, reads the bet from the ledger at [epoch][msg.sender][nth] (line 114), verifies the lock and close prices from the oracle (lines 101-112), and pays msg.sender with _safeTransfer (lines 147-149). claimReferralRewards (lines 152-159) also carries notContract; the bettor has no referral rewards. When one side of the round has no bets, a winning bet pays its stake plus a house reward (lines 117-130). The contract is a TransparentUpgradeableProxy: its EIP-1967 admin slot is the ProxyAdmin 0x96d0e738e475787e204e6c577ff310bec5c484f0, owned by the 1-of-1 Safe 0x597c856840c36f617c7847ecead6b8929069508c that is also adminAddress; the Safe can upgrade the implementation or reconfigure the oracle and markets. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: the contract's EIP-1967 implementation slot is 0x9b38b63d31e043f1808d7198810f0cb08a49728f and its admin slot is the ProxyAdmin 0x96d0e738e475787e204e6c577ff310bec5c484f0. The ProxyAdmin's owner() is the Safe 0x597c856840c36f617c7847ecead6b8929069508c (threshold 1, owner 0x131e89bc1896c8f295dfe4ae1f136725bebba41d, an EOA with nonce 2), which is also adminAddress. For BAYC (0xbc4ca0eda7647a8ab7c2061c2e118a18a936f13d) interval 86400 epoch 1, the oracle verifies a lock price of 77 ETH at oracle id 864 and a close price of 72 ETH at id 872. getRounds with the oracle code replaced by a stub that returns 42 shows the round has 0.001 ETH on bear and no bull, and the bettor 0x72dcba8dff35cb1c7bdc58eabd16aa2ada92f23a holds one unclaimed bear bet of 0.001 ETH at nth 0. The house bet for the round is 5,689,417,616,610,501 wei bull and 5,964,307,345,314,835 wei bear; houseBetFund is 0.484257130632230521 ETH, so the claim pays 0.001816939479335012 ETH (the 0.001 ETH stake plus 0.000816939479335012 ETH). claim from WETH reverts with "CNA"; from the bettor, which has no code and has sent 12 transactions, it succeeds; from the bettor with a state override that gives the account one byte of code it reverts with "CNA". claimReferralRewards from WETH reverts with "CNA" and from the bettor succeeds with 0 reward. houseBetFund is 0.4843 ETH and treasuryAmount is 0.0117 ETH.

### History

- 2026-12-19: read on #3690 from the gist of #3658; scaffolded by tools/new_finding.py at block 26663900.
