---
id: offertory-9d2ad3ce-withdraw-needs-no-code
format: 2
title: 'Lottery players whose account has code cannot claim their PROPHET'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its balance refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9d2ad3ce2f670fc2d3c2af317848fe897c1cbd25"
  name: "Offertory"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9d2ad3ce2f670fc2d3c2af317848fe897c1cbd25#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xca670bc7d254c2a4b050dbb05ad8f3db57fd43cd"
value:
  usd: 0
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
  source: '0x9d2ad3ce2f670fc2d3c2af317848fe897c1cbd25'
  file: Offertory.sol
  line: 849
  has: require(Address.isContract(account) == false, "Contracts are not allowed to interact with the Offertory");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x9d2ad3ce2f670fc2d3c2af317848fe897c1cbd25'
  file: Offertory.sol
  line: 305
  has: size := extcodesize(account)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-claim
  source: '0x9d2ad3ce2f670fc2d3c2af317848fe897c1cbd25'
  file: Offertory.sol
  line: 1105
  has: function claim() external nonReentrant noContract(msg.sender)
  says: claim carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x9d2ad3ce2f670fc2d3c2af317848fe897c1cbd25'
  file: Offertory.sol
  line: 1120
  has: IERC20(prophetContract).transfer(
  says: the balance is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x9d2ad3ce2f670fc2d3c2af317848fe897c1cbd25'
  data: '0x4e71d92d'
  from: '0xe4fd4de76c36b403776815ff80078e6e9642923f'
  is: 0x
  says: an account without code can call claim for 388 PROPHET
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x9d2ad3ce2f670fc2d3c2af317848fe897c1cbd25'
  data: '0x4e71d92d'
  from: '0xe4fd4de76c36b403776815ff80078e6e9642923f'
  override:
    '0xe4fd4de76c36b403776815ff80078e6e9642923f':
      code: '0x00'
  reverts_with: Contracts are not allowed to interact with the Offertory
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x8d5db0c1f0681071cb38a382ae6704588d9da587'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d2ad3ce2f670fc2d3c2af317848fe897c1cbd25'
  is: 630311074460
  says: the contract holds 630.311 PROPHET
  for:
  - whose
  - notes
  - evidence-2
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f89-b152-75ad-822a-5dce49778d0e, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on claim, the players' balances and the PROPHET balance re-run at the block; no other function pays a player's balance."
  claims: "7c1f1b97453c32d21c7c4405cd26abd1a0ede8a049649768d050603de14f9a50"
related: []
---

## What happens

This lottery credits players with PROPHET and pays it out only when the player itself calls claim. That call refuses an account that has code. A player whose account moves to code can no longer get its PROPHET.

## Evidence

- [claim](https://etherscan.io/address/0x9d2ad3ce2f670fc2d3c2af317848fe897c1cbd25#code) refuses a caller that has code. No other function returns a balance to its owner.
- [The contract](https://etherscan.io/address/0x9d2ad3ce2f670fc2d3c2af317848fe897c1cbd25#code) holds 630.311 PROPHET. 0xe4fd4de7 can take out 388 PROPHET today, but not once its account has code.

## Reviewer notes

### Mechanism

claim carries a check that reads the caller's code size, and pays only the caller. The call is open only while no game is in progress, as at the block. The owner has no function that pays out one player's balance.

At the block, 3 accounts have a balance, 582 PROPHET in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xe4fd4de7, which has no code, can call claim, and is refused once it has one byte of code.
- Every player in the contract's player list was read at the block, and its balance and code read.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 3 accounts; none has code at 26,699,774.
