---
id: farmprorata-350f3fe9-withdraw-needs-no-code
format: 2
title: 'Farmers whose account has code cannot get their LP tokens back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x350f3fe979bfad4766298713c83b387c2d2d7a7a"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x350f3fe979bfad4766298713c83b387c2d2d7a7a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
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
  source: '0x350f3fe979bfad4766298713c83b387c2d2d7a7a'
  file: browser/staking16.sol
  line: 759
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: size
  source: '0x350f3fe979bfad4766298713c83b387c2d2d7a7a'
  file: browser/staking16.sol
  line: 303
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x350f3fe979bfad4766298713c83b387c2d2d7a7a'
  file: browser/staking16.sol
  line: 941
  has: function withdraw(uint amountToWithdraw) public noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x350f3fe979bfad4766298713c83b387c2d2d7a7a'
  file: browser/staking16.sol
  line: 960
  has: function emergencyWithdraw(uint amountToWithdraw) public noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x350f3fe979bfad4766298713c83b387c2d2d7a7a'
  file: browser/staking16.sol
  line: 949
  has: transfer(msg.sender, amountToWithdraw)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x350f3fe979bfad4766298713c83b387c2d2d7a7a'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000000000a8312b9e4379'
  from: '0x949e43fc153b4b6b04c270594bf864ecd25d8c36'
  is: 0x
  says: an account without code can call emergencyWithdraw for 0.000184929 WBTC/DYP LP tokens
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x350f3fe979bfad4766298713c83b387c2d2d7a7a'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000000000a8312b9e4379'
  from: '0x949e43fc153b4b6b04c270594bf864ecd25d8c36'
  override:
    '0x949e43fc153b4b6b04c270594bf864ecd25d8c36':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x44b77e9ce8a20160290fcbaa44196744f354c1b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x350f3fe979bfad4766298713c83b387c2d2d7a7a'
  is: 433937636106297
  says: the contract holds 0.000433938 WBTC/DYP LP tokens
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  source: '0x350f3fe979bfad4766298713c83b387c2d2d7a7a'
  file: browser/staking16.sol
  line: 1189
  has: function transferAnyERC20Token(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: holders
  call: '0x350f3fe979bfad4766298713c83b387c2d2d7a7a'
  fn: 'getNumberOfHolders()(uint256)'
  is: 5
  says: '5 accounts have a stake'
  for:
  - notes
- id: owner-only
  source: '0x350f3fe979bfad4766298713c83b387c2d2d7a7a'
  file: browser/staking16.sol
  line: 1189
  has: 'onlyOwner'
  says: 'only the owner can call transferAnyERC20Token'
  for:
  - notes
- id: owner-refuse
  source: '0x350f3fe979bfad4766298713c83b387c2d2d7a7a'
  file: browser/staking16.sol
  line: 1190
  has: 'require(_tokenAddr != trustedDepositTokenAddress, "Admin cannot transfer out deposit tokens from this vault!");'
  says: 'transferAnyERC20Token refuses the deposited token'
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a058-257d-7426-8d64-497c13c8880c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: the gate refuses an account with code, exits pay only the caller, stakers and coded stakers match the block, no other return path; no duplicate card."
  claims: "4062390cf08f0fb5ffaa67438d42a4259bad769024e11e626277448bf8152724"
related: []
---

## What happens

This DYP farm keeps the WBTC/DYP LP tokens that users put in and gives them back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get them back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x350f3fe979bfad4766298713c83b387c2d2d7a7a#code) refuse every account with code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x350f3fe979bfad4766298713c83b387c2d2d7a7a#code) holds 0.000433938 WBTC/DYP LP tokens. 0x949e43fc can take out 0.000184929 WBTC/DYP LP tokens today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The check also requires the caller to be the transaction's origin, which a migrated account that sends its own transactions passes. The owner can't move the deposited tokens out: transferAnyERC20Token refuses them.

At the block, 5 accounts have a stake, 0.000433938 WBTC/DYP LP tokens in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x949e43fc, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 5 stakers, none with code.
- 2026-12-24: #5097: at 26,690,000, 5 accounts; none has code at 26,699,774.
