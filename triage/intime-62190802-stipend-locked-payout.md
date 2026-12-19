---
id: intime-62190802-stipend-locked-payout
format: 2
title: Coded players cannot withdraw when their receive code refuses the stipend
status: candidate
severity: INFORMATIONAL
justification: Coded players cannot call safeWithdrawal; the team's helpWithdrawal pays by a 2,300-gas transfer their code can refuse.
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: "0x62190802001819f42cb2eda7017d3c617af431c1"
  name: "INTIME"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x62190802001819f42cb2eda7017d3c617af431c1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 9957
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Replace the transfers with call in a new deployment; a coded player's receive code blocks the team's helpWithdrawal.
evidence_level: onchain
sources:
- who: "skylenet:T-01a28f1f-7b1c-71f9-b11c-a24a16726d72, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- intime-62190802-withdraw-needs-no-code
checks:
- id: ishuman-size
  source: '0x62190802001819f42cb2eda7017d3c617af431c1'
  file: INTIME.sol
  line: 85
  has: assembly {_codeLength := extcodesize(_addr)}
  says: isHuman reads the code size of the caller
  for:
  - what
  - evidence-2
  - justification
- id: ishuman-revert
  source: '0x62190802001819f42cb2eda7017d3c617af431c1'
  file: INTIME.sol
  line: 86
  has: require(_codeLength == 0, "sorry humans only");
  says: isHuman refuses a caller whose account has code
  for:
  - what
  - evidence-2
  - justification
- id: safe-gated
  source: '0x62190802001819f42cb2eda7017d3c617af431c1'
  file: INTIME.sol
  line: 369
  has: function safeWithdrawal() isHuman() public {
  says: safeWithdrawal carries isHuman
  for:
  - what
  - evidence-2
  - justification
- id: safe-pays
  source: '0x62190802001819f42cb2eda7017d3c617af431c1'
  file: INTIME.sol
  line: 376
  has: msg.sender.transfer(availableWithdrawal);
  says: safeWithdrawal pays the caller its own balance
  for:
  - notes
- id: help-gated
  source: '0x62190802001819f42cb2eda7017d3c617af431c1'
  file: INTIME.sol
  line: 380
  has: function helpWithdrawal(address userAddress) isHuman() public {
  says: helpWithdrawal also carries isHuman
  for:
  - what
  - notes
- id: help-team
  source: '0x62190802001819f42cb2eda7017d3c617af431c1'
  file: INTIME.sol
  line: 382
  has: require(msg.sender == teamAddress);
  says: helpWithdrawal can be called only by the team address
  for:
  - what
  - evidence-1
  - justification
- id: help-balance
  source: '0x62190802001819f42cb2eda7017d3c617af431c1'
  file: INTIME.sol
  line: 383
  has: uint256 availableWithdrawal = players[userAddress].balance - players[userAddress].withdrawal;
  says: helpWithdrawal reads the player's stored balance
  for:
  - whose
  - what
- id: help-pays
  source: '0x62190802001819f42cb2eda7017d3c617af431c1'
  file: INTIME.sol
  line: 392
  has: userAddress.transfer(availableWithdrawal * 95 / 100);
  says: helpWithdrawal pays the player by a 2,300-gas transfer
  for:
  - what
  - evidence-1
  - justification
  - action
  - whose
- id: team
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  fn: teamAddress()(address)
  is: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  says: the team address is 0xb15abd315e436616ffc1bdd042fe0114dea9279f
  for:
  - evidence-1
  - notes
- id: team-eoa
  code: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  is: empty
  says: the team address is an account with no code
  for:
  - evidence-1
  - notes
- id: team-nonce
  nonce: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  min: 1
  says: the team address has sent transactions
  for:
  - notes
- id: unlocked
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  fn: keyLocked()(bool)
  is: false
  says: keyLocked is false, so helpWithdrawal passes its lock check
  for:
  - notes
- id: player-eoa
  code: '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7'
  is: empty
  says: the player at 0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7 has no code at the block
  for:
  - notes
- id: help-succeeds
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  fn: helpWithdrawal(address)()
  args:
  - '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7'
  from: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  is: '0x'
  says: from the team address, helpWithdrawal succeeds for the player
  for:
  - what
  - evidence-3
  - whose
- id: help-revert-code
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  fn: helpWithdrawal(address)()
  args:
  - '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7'
  from: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  override:
    '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7':
      code: '0x600080fd'
  reverts: true
  says: with revert-only code at the player, the same helpWithdrawal reverts
  for:
  - what
  - evidence-3
  - justification
  - action
- id: help-revert-proxy
  call: '0x62190802001819f42cb2eda7017d3c617af431c1'
  fn: helpWithdrawal(address)()
  args:
  - '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7'
  from: '0xb15abd315e436616ffc1bdd042fe0114dea9279f'
  override:
    '0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7':
      code: '0x363d3d373d3d3d363d7300000000000000000000000000000000000000015af43d82803e903d91602b57fd5bf3'
  reverts: true
  says: with a proxy wallet at the player, the same helpWithdrawal reverts cold
  for:
  - what
  - evidence-3
  - justification
---

## What happens

INTIME holds players' deposits. safeWithdrawal refuses callers with code, and the team's helpWithdrawal pays the player by a 2,300-gas transfer. A player whose account has code that cannot take the stipend cannot withdraw, and the balance stays in the contract.

## Evidence

- [helpWithdrawal](https://etherscan.io/address/0x62190802001819f42cb2eda7017d3c617af431c1#code) pays the player with userAddress.transfer; only the team address can call it.
- [safeWithdrawal](https://etherscan.io/address/0x62190802001819f42cb2eda7017d3c617af431c1#code) carries isHuman, so a player whose account has code cannot call it.
- From the team address, [helpWithdrawal](https://etherscan.io/address/0x62190802001819f42cb2eda7017d3c617af431c1#code) succeeds; with revert-only code or a proxy at the player it reverts.

## Reviewer notes

### Mechanism

safeWithdrawal (INTIME.sol lines 369-379) is public with isHuman (lines 81-88: it reverts "sorry humans only" when extcodesize(msg.sender) > 0) and pays msg.sender.transfer(availableWithdrawal) (line 376). helpWithdrawal (lines 380-395) is also isHuman but requires msg.sender == teamAddress (line 382), reads the player's stored balance (line 383), credits the team 5% (line 390) and pays the player userAddress.transfer(availableWithdrawal * 95 / 100) (line 392). A player whose account has code cannot call safeWithdrawal; the team's helpWithdrawal is the only remaining exit, and its transfer gives the player's code 2,300 gas. If that code writes storage, forwards value or reverts, the transfer fails and the whole helpWithdrawal reverts, leaving the player's balance in the contract. A proxy wallet fails cold because the implementation access costs more than the stipend. The team is an EOA (0xb15abd315e436616ffc1bdd042fe0114dea9279f, nonce 23); it sends helpWithdrawal and does not lose by its failure. The contract is not upgradeable, keyLocked is false at the block, and no other function pays a player's balance.

The player at 0x0a0a6e7988bb0d7aa79ef4be35e27f7e1b582bf7 has a stored balance of about 0.0517 ETH and no code at the block; the team's helpWithdrawal succeeds for it. The same call with revert-only code or a 1,167-style proxy wallet at the player reverts. The existing card intime-62190802-withdraw-needs-no-code covers the isHuman gate under PQ-26; this card covers the 2,300-gas transfer in the team's helpWithdrawal under PQ-40.

### Checks

- Header facts: this address alone, at block 26,663,900.
- The team address is an EOA with nonce 23; keyLocked is false.
- helpWithdrawal from the team succeeds for the player at the block; with revert-only code or a proxy wallet at the player it reverts.
- Ruled out: safeWithdrawal is not a path for a coded player (isHuman).
- Ruled out: the team cannot choose another recipient for this balance; helpWithdrawal pays the player's stored balance to that player.
- Ruled out: no upgrade path and no other function pays a player's balance.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: filed as a candidate under PQ-40.
