---
id: intime-62190802-withdraw-needs-no-code
format: 2
title: Players who move their account to code cannot withdraw their balance
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then only the team's 95% push pays, and a Safe refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: '0x62190802001819f42cb2eda7017d3c617af431c1'
  name: INTIME
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x62190802001819f42cb2eda7017d3c617af431c1#code
  proxy_of:
  copies: 1
  upgradeable: 'no'
  admin:
value:
  usd: 9957
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw before they move their accounts to code; the team's 95% push reaches only code that takes 2,300 gas.
evidence_level: onchain
sources:
- who: skylenet:T-01a28e6e-b292-71a7-84a1-0cd6786ecf97, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a28f1f-7b1c-71f9-b11c-a24a16726d72, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  pattern: PQ-26
  note: "Reported the same lock separately at block 26,639,900; its executed checks show the team's helpWithdrawal push also reverts with revert-only code at the player and with a proxy wallet at the player, adding receiver-code evidence for the 2,300-gas push."
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman gate on safeWithdrawal; the team's helpWithdrawal 2,300-gas push reaches a 7702 delegate (help-7702) and reverts for a Safe (help-safe), as corrected"
  claims: "9f3399148410cf368ce54837aac20918386c839ef0e53aadfa5e1d3d5c973338"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "d67fa96c03c36af85d409dddb7bb702a581924b6d44b4709e3ef80472545ae01"
related: []
checks:
- id: gate-size
  source: '0x62190802001819f42cb2eda7017d3c617af431c1'
  file: INTIME.sol
  line: 85
  has: extcodesize(_addr)
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-revert
  source: '0x62190802001819f42cb2eda7017d3c617af431c1'
  file: INTIME.sol
  line: 86
  has: require(_codeLength == 0, "sorry humans only");
  says: isHuman reverts with sorry humans only unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: safewithdrawal-gated
  source: '0x62190802001819f42cb2eda7017d3c617af431c1'
  file: INTIME.sol
  line: 369
  has: function safeWithdrawal() isHuman() public {
  says: safeWithdrawal carries isHuman
  for:
  - what
  - evidence-1
  - justification
  - action
- id: safewithdrawal-pays
  source: '0x62190802001819f42cb2eda7017d3c617af431c1'
  file: INTIME.sol
  line: 376
  has: msg.sender.transfer(availableWithdrawal);
  says: safeWithdrawal pays the caller its own balance
  for:
  - what
  - evidence-1
  - notes
- id: helpwithdrawal-gated
  source: '0x62190802001819f42cb2eda7017d3c617af431c1'
  file: INTIME.sol
  line: 380
  has: function helpWithdrawal(address userAddress) isHuman() public {
  says: helpWithdrawal also carries isHuman
  for:
  - what
  - evidence-1
  - notes
- id: helpwithdrawal-team
  source: '0x62190802001819f42cb2eda7017d3c617af431c1'
  file: INTIME.sol
  line: 382
  has: require(msg.sender == teamAddress);
  says: helpWithdrawal can be called only by the team address
  for:
  - what
  - notes
- id: helpwithdrawal-pays
  source: '0x62190802001819f42cb2eda7017d3c617af431c1'
  file: INTIME.sol
  line: 392
  has: userAddress.transfer(availableWithdrawal * 95 / 100);
  says: helpWithdrawal pays the user 95% of its balance
  for:
  - what
  - notes
- id: key-locked
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  fn: keyLocked()(bool)
  is: false
  says: keyLocked is false, so safeWithdrawal passes its lock check
  for:
  - notes
- id: team-address
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  fn: teamAddress()(address)
  is: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  says: the team address is 0xb15abd315e436616ffc1bdd042fe0114dea9279f
  for:
  - what
  - evidence-2
  - notes
- id: player-record
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  fn: players(address)(uint256,uint256,uint256,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7'
  is:
  - 5
  - 0
  - 1
  - ''
  - 200000000000
  - 1639504400000000000
  - 1587805800000000000
  - 0
  - 0
  - 0
  - 1639504400000000000
  - 0
  says: player 0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7 has 1.6395044 ETH balance and 1.5878058 ETH withdrawn, so 0.0516986 ETH is owed
  for:
  - evidence-2
  - notes
- id: team-record
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  fn: players(address)(uint256,uint256,uint256,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  is:
  - 1
  - 33
  - 1
  - ''
  - 13439999518
  - 13201949150861768888
  - 13200210555242917024
  - 0
  - 0
  - 0
  - 13201949150861768888
  - 0
  says: the team address has 0.001738595618851864 ETH owed
  for:
  - notes
- id: caller-weth
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  data: '0xfd6b7ef8'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: safeWithdrawal called from a contract reverts at the code-size check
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
- id: caller-player
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  data: '0xfd6b7ef8'
  from: '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7'
  is: 0x
  says: safeWithdrawal called from the player, which has no code, succeeds
  for:
  - what
  - evidence-2
  - justification
- id: caller-player-code
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  data: '0xfd6b7ef8'
  from: '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7'
  override:
    '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7':
      code: '0x00'
  reverts_with: sorry humans only
  says: safeWithdrawal reverts at the check once the player's account has code
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7'
  is: empty
  says: the player's account has no code today
  for:
  - evidence-2
- id: player-nonce
  nonce: '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7'
  is: 199
  says: the player's key has sent transactions
  for:
  - notes
- id: help-weth
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  fn: helpWithdrawal(address)()
  args:
  - '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: helpWithdrawal called from a contract reverts at the code-size check
  for:
  - notes
- id: help-team
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  fn: helpWithdrawal(address)()
  args:
  - '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7'
  from: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  is: 0x
  says: helpWithdrawal called by the team address pays the player 95%
  for:
  - what
  - notes
- id: help-7702
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  fn: helpWithdrawal(address)()
  args:
  - '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7'
  from: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  override:
    '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7':
      code: '0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b'
  is: 0x
  says: the team's 95% push still reaches the player once it is an EIP-7702 delegate
  for:
  - what
  - justification
  - action
- id: help-safe
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  fn: helpWithdrawal(address)()
  args:
  - '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7'
  from: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  override:
    '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7':
      code: '0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea264697066735822122003d1488ee65e08fa41e58e888a9865554c535f2c77126a82cb4c0f917f31441364736f6c63430007060033'
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a'
  reverts: true
  says: the team's 2,300-gas push reverts once the player runs a Safe proxy's code
  for:
  - what
  - justification
  - action
  - notes
- id: help-team-code
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  fn: helpWithdrawal(address)()
  args:
  - '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7'
  from: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  override:
    '0xb15abd315e436616ffc1bdd042fe0114dea9279f':
      code: '0x00'
  reverts_with: sorry humans only
  says: helpWithdrawal reverts once the team address has code
  for:
  - what
  - notes
- id: team-code
  code: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  is: empty
  says: the team address has no code today
  for:
  - notes
- id: team-nonce
  nonce: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  is: 23
  says: the team address's key has sent transactions
  for:
  - notes
---

## What happens

INTIME keeps each player's balance and pays it in safeWithdrawal, which refuses a caller that has code. A player with code cannot withdraw; the team can pay 95% through helpWithdrawal, a 2,300-gas push that reaches a 7702 delegate but not a Safe.

## Evidence

- The [verified source](https://etherscan.io/address/0x62190802001819f42cb2eda7017d3c617af431c1#code) gates safeWithdrawal on isHuman, which reverts unless the caller has no code; helpWithdrawal lets the team pay 95%.
- Called from a contract, safeWithdrawal reverts with "sorry humans only"; a [player owed 0.0517 ETH](https://etherscan.io/address/0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7) succeeds.

## Reviewer notes

### Mechanism

isHuman reads extcodesize of the caller (INTIME.sol lines 81-88) and reverts with "sorry humans only" unless it is zero. safeWithdrawal (lines 369-379) carries isHuman and pays msg.sender its balance minus its withdrawal total (line 376). helpWithdrawal (lines 380-395) also carries isHuman, requires msg.sender == teamAddress (line 382), and pays the given user 95% of its balance (line 392) while keeping 5% for the team. The team address is 0xb15abd315e436616ffc1bdd042fe0114dea9279f, which has no code today. Once the team address has code, helpWithdrawal refuses it too; a player with code then has no path here. An EIP-7702 delegation reads as 23 bytes of code and is refused too. The second deployment at 0xce051158b8edfb00ae72b3418a80369728e17536 runs the same source; its runtime code differs only in the metadata hash, and it is filed as its own entry.

### Checks

- At block 26,663,900: keyLocked is false; teamAddress is 0xb15abd315e436616ffc1bdd042fe0114dea9279f. Player 0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7 has balance 1.6395044 ETH and withdrawal 1.5878058 ETH, so 0.0516986 ETH is owed (players mapping). safeWithdrawal called from WETH reverts with "sorry humans only"; from the player, which has no code and has sent 199 transactions, it succeeds; from the player with a state override that gives the account one byte of code it reverts with "sorry humans only". helpWithdrawal(player) called from WETH reverts with "sorry humans only"; from the team address, which has no code and has sent 23 transactions, it succeeds; from the team address with one byte of code it reverts with "sorry humans only". The contract has 150 participants; many hold small balances on the same path.

### History

- 2026-12-19: read on #3690 from the gist of #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: review set impact to funds-locked: helpWithdrawal pays with a 2,300-gas transfer the team sends, which reaches a 7702 delegate but reverts for a Safe proxy (#3455's B, first leg).
- 2026-12-24: copies 2 -> 1 (#3670): no other address has this exact code; the earlier count took near copies.
