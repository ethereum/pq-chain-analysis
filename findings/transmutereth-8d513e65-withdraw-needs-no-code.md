---
id: transmutereth-8d513e65-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their alETH back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the calls that return its alETH refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f"
  name: "TransmuterEth"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 117
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  file: contracts/TransmuterEth.sol
  line: 234
  has: require(!address(msg.sender).isContract() && msg.sender == tx.origin, "no contract calls");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  file: '@openzeppelin/contracts/utils/Address.sol'
  line: 33
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  file: contracts/TransmuterEth.sol
  line: 352
  has: function unstake(uint256 amount) public noContractAllowed()
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: exit-exit
  source: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  file: contracts/TransmuterEth.sol
  line: 484
  has: function exit() public noContractAllowed()
  says: exit carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  file: contracts/TransmuterEth.sol
  line: 358
  has: IERC20Burnable(alToken).safeTransfer(sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  data: '0x2e17de7800000000000000000000000000000000000000000000000000cf1921efce38e7'
  from: '0x7f1574d79c5791f98a57ffc1a46833197ee1e908'
  is: 0x
  says: an account without code can call unstake for 0.058293 alETH
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  data: '0x2e17de7800000000000000000000000000000000000000000000000000cf1921efce38e7'
  from: '0x7f1574d79c5791f98a57ffc1a46833197ee1e908'
  override:
    '0x7f1574d79c5791f98a57ffc1a46833197ee1e908':
      code: '0x00'
  reverts_with: no contract calls
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x0100546f2cd4c9d97f798ffc9755e47865ff7ee6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  is: 78363094836549245
  says: the contract holds 0.0783631 alETH
  for:
  - whose
  - notes
  - evidence-2
- id: governance
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  fn: governance()(address)
  args: []
  is: '0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9'
  says: governance is 0x9e2b6378
  for:
  - notes
- id: governance-code
  code: '0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9'
  is: contract
  says: governance is a contract, a Safe
  for:
  - notes
- id: governance-threshold
  call: '0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9'
  fn: getThreshold()(uint256)
  args: []
  is: 3
  says: the Safe needs 3 of its 7 owners to act
  for:
  - notes
- id: governance-owners
  call: '0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9'
  fn: getOwners()(address[])
  args: []
  is:
  - '0xf0daaa720286868c8c7b235f450429c197cd579b'
  - '0x22d77fc3b7e87bfd6d8ca57071cbfc71e8da5213'
  - '0xf2a980f072b14cf1b9b464f37fd5a95390f1064d'
  - '0x5788f90196954a272347aee78c3b3f86f548d0a9'
  - '0xb9f256128aef64459ce9558826f6466bc010b687'
  - '0xf872703f1c8f93fa186869bac83bac5a0c87c3c8'
  - '0xffaa3cda4f169d33291dd9ddbea8578d1398430e'
  says: the Safe has 7 owners
  for:
  - notes
- id: sentinel
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  fn: sentinel()(address)
  args: []
  is: '0xf4b5b84b8f39bc556ed230fa91a0a89bb5e8559b'
  says: the sentinel is 0xf4b5b84b
  for:
  - notes
- id: sentinel-code
  code: '0xf4b5b84b8f39bc556ed230fa91a0a89bb5e8559b'
  is: empty
  says: the sentinel has no code
  for:
  - notes
- id: sentinel-nonce
  nonce: '0xf4b5b84b8f39bc556ed230fa91a0a89bb5e8559b'
  min: 1
  says: the sentinel has sent transactions
  for:
  - notes
- id: pause
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  fn: pause()(bool)
  args: []
  is: true
  says: the contract is paused, which stops stake and distribute
  for:
  - notes
- id: pause-fn
  source: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  file: contracts/TransmuterEth.sol
  lines:
  - 860
  - 861
  has: require(msg.sender == governance || msg.sender == sentinel
  says: governance or the sentinel can set pause
  for:
  - notes
- id: pause-stake
  source: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  file: contracts/TransmuterEth.sol
  line: 371
  has: require(!pause, "emergency pause enabled");
  says: pause stops stake, not the exits
  for:
  - notes
- id: token
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  fn: token()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the base token is WETH
  for:
  - notes
- id: al-token
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  fn: alToken()(address)
  args: []
  is: '0x0100546f2cd4c9d97f798ffc9755e47865ff7ee6'
  says: the staked token is alETH at 0x0100546f
  for:
  - notes
- id: total
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  fn: totalSupplyAltokens()(uint256)
  args: []
  is: 78363094836549245
  says: the contract records 0.0783631 alETH staked in all
  for:
  - notes
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  is: 78363094836549245
  says: the contract holds 0.0783631 WETH to pay it
  for:
  - whose
  - evidence-2
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: vault-count
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  fn: vaultCount()(uint256)
  args: []
  is: 1
  says: the contract has one vault adapter
  for:
  - notes
- id: vault-dep
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  fn: getVaultTotalDeposited(uint256)(uint256)
  args:
  - 0
  is: 1
  says: the one vault holds 1 wei of WETH
  for:
  - notes
- id: holder-1
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  fn: userInfo(address)(uint256,uint256,uint256,uint256)
  args:
  - '0x59bbf8a27e2fa8bce0478c73ae653dab1ae7b46d'
  is:
  - 70141109558678
  - 0
  - 4152548036354870940690
  - 0
  says: 0x59bbf8a2 deposited 0.0000701411 alETH with 4,150.65 in its bucket
  for:
  - notes
- id: code-1
  code: '0x59bbf8a27e2fa8bce0478c73ae653dab1ae7b46d'
  is: empty
  says: 0x59bbf8a2 has no code
  for:
  - notes
- id: force-1
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  data: '0xbff170b900000000000000000000000059bbf8a27e2fa8bce0478c73ae653dab1ae7b46d'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: an EOA can call forceTransmute on 0x59bbf8a2, which is overfilled
  for:
  - what
  - evidence-1
  - notes
- id: holder-2
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  fn: userInfo(address)(uint256,uint256,uint256,uint256)
  args:
  - '0x4d302879bd999e42c65d75ddd13031aef9c895e1'
  is:
  - 20000000000000000
  - 0
  - 545830033553913285176
  - 0
  says: 0x4d302879 deposited 0.02 alETH with 545.83 in its bucket
  for:
  - notes
- id: code-2
  code: '0x4d302879bd999e42c65d75ddd13031aef9c895e1'
  is: empty
  says: 0x4d302879 has no code
  for:
  - notes
- id: force-2
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  data: '0xbff170b90000000000000000000000004d302879bd999e42c65d75ddd13031aef9c895e1'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: an EOA can call forceTransmute on 0x4d302879, which is overfilled
  for:
  - what
  - evidence-1
  - notes
- id: holder-3
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  fn: userInfo(address)(uint256,uint256,uint256,uint256)
  args:
  - '0x7f1574d79c5791f98a57ffc1a46833197ee1e908'
  is:
  - 58292953726990567
  - 0
  - 1576221915457347814805
  - 0
  says: 0x7f1574d7 deposited 0.058293 alETH with 1,576.22 in its bucket
  for:
  - notes
  - evidence-2
- id: code-3
  code: '0x7f1574d79c5791f98a57ffc1a46833197ee1e908'
  is: empty
  says: 0x7f1574d7 has no code
  for:
  - notes
  - evidence-2
- id: force-3
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  data: '0xbff170b90000000000000000000000007f1574d79c5791f98a57ffc1a46833197ee1e908'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: an EOA can call forceTransmute on 0x7f1574d7, which is overfilled
  for:
  - what
  - evidence-1
  - notes
- id: force-code
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  data: '0xbff170b90000000000000000000000007f1574d79c5791f98a57ffc1a46833197ee1e908'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x7f1574d79c5791f98a57ffc1a46833197ee1e908':
      code: '0x00'
  is: 0x
  says: forceTransmute still pays a coded staker whose code takes the 2,300-gas transfer
  for:
  - what
  - justification
  - notes
- id: force-sstore
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  data: '0xbff170b90000000000000000000000007f1574d79c5791f98a57ffc1a46833197ee1e908'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x7f1574d79c5791f98a57ffc1a46833197ee1e908':
      code: '0x600060005500'
  reverts: true
  says: forceTransmute reverts once the staker's code writes storage, over the 2,300-gas stipend
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: force-caller
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  data: '0xbff170b90000000000000000000000007f1574d79c5791f98a57ffc1a46833197ee1e908'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x00'
  reverts_with: no contract calls
  says: a contract cannot call forceTransmute
  for:
  - notes
- id: migrate-excess
  source: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  file: contracts/TransmuterEth.sol
  line: 906
  has: uint256 migratableFunds = totalFunds.sub(totalSupplyAltokens
  says: migrateFunds moves only what exceeds the staked alETH
  for:
  - notes
- id: recover-lost
  source: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  file: contracts/TransmuterEth.sol
  line: 916
  has: payable(governance).transfer(address(this).balance);
  says: governance can take only the contract's ETH, which is zero
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: The gates on unstake, claim, transmute and exit, the forceTransmute path and its 2,300-gas transfer, governance, sentinel, pause and all 3 stakers re-run at the block."
  claims: "e2fac37adfc75243c7695da07804af21002181762af2b8a5ed2130fbe59419b4"
related: []
---

## What happens

TransmuterEth keeps the alETH that users put in and returns it only to the account itself: unstake, exit, claim and transmute refuse an account that has code. An EOA can call forceTransmute to pay an overfilled staker in ETH, but the 2,300-gas transfer fails if the account's code needs more gas.

## Evidence

- [unstake, exit, claim and transmute](https://etherscan.io/address/0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f#code) refuse a caller that has code. forceTransmute pays an overfilled staker in ETH with a 2,300-gas transfer.
- [The contract](https://etherscan.io/address/0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f#code) holds 0.0783631 alETH for 3 stakers. 0x7f1574d7 can take out 0.058293 alETH today, but not once its account has code.

## Reviewer notes

### Mechanism

unstake, claim and transmute carry a check that reads the caller's code size and pay only the caller; exit calls transmute and unstake, so it is refused too. An EOA can call forceTransmute for an overfilled account: it burns that account's alETH and sends the account its deposit in ETH with a 2,300-gas transfer. At the block all 3 stakers are overfilled (each bucket holds over 500 WETH against a deposit of at most 0.058293 alETH); the transfer succeeds with one byte of code at the staker and reverts once the staker's code writes storage, so a coded account that needs more than the stipend cannot be paid that way.

Governance is a 3-of-7 Safe (0x9e2b6378) and the sentinel is an EOA (0xf4b5b84b, nonce 64); either can set pause, which is true at the block and stops stake and distribute, not the exits. migrateFunds leaves totalSupplyAltokens behind (the WETH balance equals it, so nothing is migratable) and recoverLostFunds sends the contract's ETH (zero) to governance; no function pays one account's alETH for it. The one vault holds 1 wei.

At the block, 3 accounts have a stake, 0.0783631 alETH in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x7f1574d7, without code, can call unstake, and is refused once it has one byte of code; forceTransmute succeeds for each of the 3 holders from an EOA, and for one of them with one byte of code, but reverts once the holder's code writes storage.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; governance, sentinel, pause, vault, holders and the forceTransmute path added.
- 2026-12-24: #5097: at 26,690,000, 3 accounts; none has code at 26,699,774.
