---
id: optionorder-41b8163f-claim-needs-no-code
format: 2
title: 'Traders whose account has code cannot claim their PAYA rewards'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a trader moves its account to code; then the only claim refuses it until the governor allows it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x41b8163f296581d5414ca2b85c92c145ec175b4b"
  name: "OptionOrder"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x41b8163f296581d5414ca2b85c92c145ec175b4b#code
  proxy_of: "0x25c62d54314a5e7702fc679c4da7bbb32febc950"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7fce1309d90de83569f2aca78a3329da6bf25be0"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Allow accounts with code with setConfig; a delegated trader can clear its delegation first and then claim.'
evidence_level: onchain
checks:
- id: impl
  storage: '0x41b8163f296581d5414ca2b85c92c145ec175b4b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000025c62d54314a5e7702fc679c4da7bbb32febc950'
  says: the proxy runs the code at 0x25c62d54
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: gate
  source: '0x25c62d54314a5e7702fc679c4da7bbb32febc950'
  file: OptionOrder.sol
  line: 2178
  has: require(!isContract || config[_allowContract_] != 0 || getConfig(_allowlist_, msg.sender) != 0, 'No allowContract');
  says: the claim refuses an account with code unless the governor allowed it
  for:
  - what
  - evidence-1
  - justification
  - action
- id: exit
  source: '0x25c62d54314a5e7702fc679c4da7bbb32febc950'
  file: OptionOrder.sol
  line: 2175
  has: function claim() virtual public returns (uint amt)
  says: claim pays the caller; getReward only calls it
  for:
  - what
  - evidence-1
- id: pay
  source: '0x25c62d54314a5e7702fc679c4da7bbb32febc950'
  file: OptionOrder.sol
  line: 2181
  has: IERC20(reward).safeTransferFrom(farm, msg.sender, amt);
  says: the reward goes to the caller
  for:
  - what
  - notes
- id: allow
  source: '0x25c62d54314a5e7702fc679c4da7bbb32febc950'
  file: OptionOrder.sol
  line: 849
  has: function setConfig(bytes32 key, uint value) external governance
  says: the governor can set allowContract
  for:
  - what
  - justification
  - action
  - notes
- id: plain-owed
  call: '0x41b8163f296581d5414ca2b85c92c145ec175b4b'
  fn: earned(address)(uint256)
  args:
  - '0x93340bc7699ea7734e05f6259db21fe4b79f4ada'
  is: 14167751446892178669342443
  says: 0x93340bc7 has 14,167,751.45 PAYA unclaimed
  for:
  - evidence-2
  - notes
- id: plain
  call: '0x41b8163f296581d5414ca2b85c92c145ec175b4b'
  data: '0x4e71d92d'
  from: '0x93340bc7699ea7734e05f6259db21fe4b79f4ada'
  is: '0x0000000000000000000000000000000000000000000bb823584b382cb1388eeb'
  says: a trader without code can claim through the proxy
  for:
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x41b8163f296581d5414ca2b85c92c145ec175b4b'
  data: '0x4e71d92d'
  from: '0x93340bc7699ea7734e05f6259db21fe4b79f4ada'
  override:
    '0x93340bc7699ea7734e05f6259db21fe4b79f4ada':
      code: '0x00'
  reverts_with: No allowContract
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - evidence-2
  - justification
  - action
- id: allow-off
  call: '0x41b8163f296581d5414ca2b85c92c145ec175b4b'
  fn: getConfig(bytes32)(uint256)
  args:
  - 616c6c6f77436f6e747261637400000000000000000000000000000000000000
  is: 0
  says: allowContract is off
  for:
  - what
  - justification
  - notes
- id: governor
  call: '0x41b8163f296581d5414ca2b85c92c145ec175b4b'
  fn: governor()(address)
  is: '0x479d0681a73762ca32a7dca902f44a1ae2e0dfd4'
  says: the contract has one governor
  for:
  - action
  - notes
- id: governor-sets
  call: '0x41b8163f296581d5414ca2b85c92c145ec175b4b'
  data: '0x15fe96dc616c6c6f77436f6e7472616374000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x479d0681a73762ca32a7dca902f44a1ae2e0dfd4'
  is: 0x
  says: the governor can allow accounts with code
  for:
  - what
  - action
  - notes
- id: allowance
  call: '0xe172500462dcd407f2e42590c4ed21b926c2cc60'
  fn: allowance(address,address)(uint256)
  args:
  - '0x2c238c61e6b0f9a2c0310c1b8edf1955424de083'
  - '0x41b8163f296581d5414ca2b85c92c145ec175b4b'
  is: 64348122085796584125424030
  says: the rewards contract lets this contract take 64.3 million PAYA
  for:
  - notes
- id: balance
  call: '0xe172500462dcd407f2e42590c4ed21b926c2cc60'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c238c61e6b0f9a2c0310c1b8edf1955424de083'
  is: 75725509905317004300767899
  says: the rewards contract holds 75.7 million PAYA
  for:
  - notes
- id: no-new
  call: '0x41b8163f296581d5414ca2b85c92c145ec175b4b'
  fn: begin()(uint256)
  is: 0
  says: no new rewards accrue
  for:
  - notes
- id: owed
  call: '0x41b8163f296581d5414ca2b85c92c145ec175b4b'
  fn: earned(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 47065404388851320895895589
  says: the contract records 47,065,404.39 PAYA as owed in all
  for:
  - notes
- id: symbol
  call: '0xe172500462dcd407f2e42590c4ed21b926c2cc60'
  fn: symbol()(string)
  is: PAYA
  says: the reward token is PAYA
  for:
  - what
  - evidence-2
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a1e6-13f3-72b2-b931-13870a8721d5, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the proxy runs the gated code, claim refuses a caller with code unless the governor sets allowContract or the allowlist (run through the proxy), the governor can set it, and no other card covers this address"
  claims: "b03fe9eeef1ec108dac42e93ea7268e3e1a3dd9beca525cf21d6d49e82703303"
related: []
---

## What happens

This market for option tokens pays its traders rewards in PAYA. A trader collects them with one call, which refuses an account that has code. A trader whose account moves to code cannot collect what it earned until the contract's governor allows it.

## Evidence

- [claim](https://etherscan.io/address/0x25c62d54314a5e7702fc679c4da7bbb32febc950#code) refuses an account that has code, unless the governor has allowed it. No other function pays these rewards.
- [The contract](https://etherscan.io/address/0x41b8163f296581d5414ca2b85c92c145ec175b4b#code) lets 0x93340bc7 claim its 14,167,751 PAYA today, but refuses it once its account has code.

## Reviewer notes

### Mechanism

This is a proxy; it runs the code at 0x25c62d54. claim reads the caller's code hash and pays only the caller, out of the rewards contract 0x2c238c61; getReward calls it. Before paying it refuses a blocklisted caller, and a caller with code unless allowContract is set or the caller is on the allowlist. Nobody can claim for someone else. Unclaimed rewards stay recorded per account. Selling, buying and cancelling an order have no such check, so option tokens on offer can be taken back. The governor can allow every account with code (allowContract) or a single one (allowlist) with setConfig, and the proxy's admin can replace the code; nothing obliges either to.

### Checks

- eth_getCode at block 26,660,000: 2,307 bytes
- EIP-1967 implementation slot at block 26,660,000: 0x25c62d54314a5e7702fc679c4da7bbb32febc950
- EIP-1967 admin slot at block 26,660,000: 0x7fce1309d90de83569f2aca78a3329da6bf25be0
- Sourcify for 0x41b8163f296581d5414ca2b85c92c145ec175b4b: verified, name InitializableAdminUpgradeabilityProxy
- Sourcify for 0x25c62d54314a5e7702fc679c4da7bbb32febc950: verified, name OptionOrder
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Every account that ever sent the contract a transaction was listed, and its unclaimed rewards and code read at the block: eight traders have 42,272,924.18 PAYA in all, and the ecosystem account the contract also credits (0xd9700f6c) has 4,792,480.21. Together that is all the contract records as owed. None of the nine has code. Each claim succeeds when it is run alone. The rewards contract holds enough PAYA, and lets this contract take enough, for all of them.
- allowContract is 0, and none of the eight traders is on the blocklist or the allowlist. No new rewards accrue: begin is 0.
- PAYA has no price source here, so the value on this card leaves it out.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4766: filed as a PQ-26 candidate: found by listing the proxies that delegate-call the 291 implementations left out on #4710.
- 2026-12-24: #5097: at 26,690,000, 9 accounts; no refused account is established at 26,699,774.
