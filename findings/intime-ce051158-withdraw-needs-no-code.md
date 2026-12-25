---
id: intime-ce051158-withdraw-needs-no-code
format: 2
title: The team address cannot withdraw its balance once it moves to code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the team address moves to code; then safeWithdrawal and helpWithdrawal refuse it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: '0xce051158b8edfb00ae72b3418a80369728e17536'
  name: INTIME
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xce051158b8edfb00ae72b3418a80369728e17536#code
  proxy_of:
  copies: 1
  upgradeable: 'no'
  admin:
value:
  usd: 1570
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell the team address to withdraw its balance before it moves to code.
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman gate on safeWithdrawal and helpWithdrawal; the team address is the only holder and both refuse it once it has code (help-team-code)"
  claims: "4a12fd88b7e2ca31a6f70ed4388848a0ce6a9d0b2903d454820f8969d56bf192"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: both participants read again; whose users to mixed, by the operator's part."
  claims: "4aa06a526c05e5d2d7fa775d15b828eb26f863601b174cfc4bdef6d36e3df49d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "821e59c93e233e9bebc250f717efa35a53bf179a1ca303b0082531fef3f03eca"
related: []
checks:
- id: gate-size
  source: '0xce051158b8edfb00ae72b3418a80369728e17536'
  file: INTIME.sol
  line: 85
  has: extcodesize(_addr)
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-1
- id: gate-revert
  source: '0xce051158b8edfb00ae72b3418a80369728e17536'
  file: INTIME.sol
  line: 86
  has: require(_codeLength == 0, "sorry humans only");
  says: isHuman reverts with sorry humans only unless the caller has no code
  for:
  - what
  - evidence-1
  - justification
- id: safewithdrawal-gated
  source: '0xce051158b8edfb00ae72b3418a80369728e17536'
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
  source: '0xce051158b8edfb00ae72b3418a80369728e17536'
  file: INTIME.sol
  line: 376
  has: msg.sender.transfer(availableWithdrawal);
  says: safeWithdrawal pays the caller its own balance
  for:
  - what
  - evidence-1
  - notes
- id: helpwithdrawal-gated
  source: '0xce051158b8edfb00ae72b3418a80369728e17536'
  file: INTIME.sol
  line: 380
  has: function helpWithdrawal(address userAddress) isHuman() public {
  says: helpWithdrawal also carries isHuman
  for:
  - what
  - evidence-1
  - notes
- id: helpwithdrawal-team
  source: '0xce051158b8edfb00ae72b3418a80369728e17536'
  file: INTIME.sol
  line: 382
  has: require(msg.sender == teamAddress);
  says: helpWithdrawal can be called only by the team address
  for:
  - what
  - notes
- id: helpwithdrawal-pays
  source: '0xce051158b8edfb00ae72b3418a80369728e17536'
  file: INTIME.sol
  line: 392
  has: userAddress.transfer(availableWithdrawal * 95 / 100);
  says: helpWithdrawal pays the user 95% of its balance
  for:
  - what
  - notes
- id: key-locked
  call: '0xce051158b8edfb00ae72b3418a80369728e17536'
  fn: keyLocked()(bool)
  is: false
  says: keyLocked is false, so safeWithdrawal passes its lock check
  for:
  - notes
- id: team-address
  call: '0xce051158b8edfb00ae72b3418a80369728e17536'
  fn: teamAddress()(address)
  is: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  says: the team address is 0xb15abd315e436616ffc1bdd042fe0114dea9279f
  for:
  - what
  - evidence-2
  - notes
- id: team-record
  call: '0xce051158b8edfb00ae72b3418a80369728e17536'
  fn: players(address)(uint256,uint256,uint256,string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  is:
  - 1
  - 0
  - 1
  - ''
  - 100020000000
  - 950656557172830600
  - 0
  - 0
  - 180198295046861400
  - 0
  - 770458262125969200
  - 0
  says: the team address has 0.9506565571728306 ETH owed
  for:
  - evidence-2
  - notes
- id: caller-weth
  call: '0xce051158b8edfb00ae72b3418a80369728e17536'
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
- id: caller-team
  call: '0xce051158b8edfb00ae72b3418a80369728e17536'
  data: '0xfd6b7ef8'
  from: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  is: 0x
  says: safeWithdrawal called from the team address, which has no code, succeeds
  for:
  - what
  - evidence-2
  - justification
- id: caller-team-code
  call: '0xce051158b8edfb00ae72b3418a80369728e17536'
  data: '0xfd6b7ef8'
  from: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  override:
    '0xb15abd315e436616ffc1bdd042fe0114dea9279f':
      code: '0x00'
  reverts_with: sorry humans only
  says: safeWithdrawal reverts at the check once the team address has code
  for:
  - what
  - evidence-2
  - justification
- id: team-code
  code: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  is: empty
  says: the team address has no code today
  for:
  - evidence-2
- id: team-nonce
  nonce: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  is: 23
  says: the team address's key has sent transactions
  for:
  - notes
- id: help-weth
  call: '0xce051158b8edfb00ae72b3418a80369728e17536'
  fn: helpWithdrawal(address)()
  args:
  - '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: sorry humans only
  says: helpWithdrawal called from a contract reverts at the code-size check
  for:
  - notes
- id: help-team
  call: '0xce051158b8edfb00ae72b3418a80369728e17536'
  fn: helpWithdrawal(address)()
  args:
  - '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  from: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  is: 0x
  says: helpWithdrawal called by the team address pays it 95%
  for:
  - what
  - notes
- id: help-team-code
  call: '0xce051158b8edfb00ae72b3418a80369728e17536'
  fn: helpWithdrawal(address)()
  args:
  - '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  from: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  override:
    '0xb15abd315e436616ffc1bdd042fe0114dea9279f':
      code: '0x00'
  reverts_with: sorry humans only
  says: helpWithdrawal reverts once the team address has code
  for:
  - what
  - notes
---

## What happens

This INTIME copy keeps its team address's balance and pays it in safeWithdrawal, which refuses a caller that has code. Once the team address has code, helpWithdrawal refuses it too, so nothing pays it out.

## Evidence

- The [verified source](https://etherscan.io/address/0xce051158b8edfb00ae72b3418a80369728e17536#code) gates safeWithdrawal and helpWithdrawal on isHuman, which reverts unless the caller has no code.
- Called from a contract, safeWithdrawal reverts with "sorry humans only"; the [team address owed 0.9507 ETH](https://etherscan.io/address/0xb15abd315e436616ffc1bdd042fe0114dea9279f), which has no code, succeeds; with code it reverts too.

## Reviewer notes

### Mechanism

isHuman reads extcodesize of the caller (INTIME.sol lines 81-88) and reverts with "sorry humans only" unless it is zero. safeWithdrawal (lines 369-379) carries isHuman and pays msg.sender its balance minus its withdrawal total (line 376). helpWithdrawal (lines 380-395) also carries isHuman, requires msg.sender == teamAddress (line 382), and pays the given user 95% (line 392). Here the only participant with a balance is the team address, 0xb15abd315e436616ffc1bdd042fe0114dea9279f; once it has code, both functions refuse it. The main deployment at 0x62190802001819f42cb2eda7017d3c617af431c1 runs the same source; its runtime code differs only in the metadata hash.

### Checks

- At block 26,663,900: keyLocked is false; teamAddress is 0xb15abd315e436616ffc1bdd042fe0114dea9279f; participantsLength is 2. The team address's player record has balance 0.9506565571728306 ETH and withdrawal 0, so 0.9507 ETH is owed. safeWithdrawal called from WETH reverts with "sorry humans only"; from the team address, which has no code and has sent 23 transactions, it succeeds; from the team address with a state override that gives it one byte of code it reverts with "sorry humans only". helpWithdrawal(team) called from WETH reverts with "sorry humans only"; from the team address it succeeds; from the team address with one byte of code it reverts with "sorry humans only".
- Whose: both participants were read; only the team address is owed anything, 0.9507 of the 1.0021 ETH held (94.9%), and the rest is recorded for nobody, so mixed.

### History

- 2026-12-19: read on #3690 from the gist of #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-23: #4849: both participants read again; `whose` users to mixed, by the operator's part.
- 2026-12-24: copies 2 -> 1 (#3670): no other address has this exact code; the earlier count took near copies.
