---
id: fryer-7e271eb0-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their USDC back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its deposit refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7e271eb034dfc47b041adf74b24fb88e687aba9c"
  name: "Fryer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7e271eb034dfc47b041adf74b24fb88e687aba9c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 47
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
  source: '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  file: chfry-mainnet/Fryer.sol
  line: 2119
  has: '!address(msg.sender).isContract() && msg.sender == tx.origin,'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  file: chfry-mainnet/Fryer.sol
  line: 134
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  file: chfry-mainnet/Fryer.sol
  line: 1919
  has: function withdraw(uint256 _amount)
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  file: chfry-mainnet/Fryer.sol
  line: 1933
  has: _withdrawFundsTo(msg.sender
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000000000010b0760'
  from: '0x2380cf674acefbc515891f1e47339f4179dcd163'
  is: '0x00000000000000000000000000000000000000000000000000000000010b076000000000000000000000000000000000000000000000000000000000010b0760'
  says: an account without code can call withdraw for 17.5 USDC
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000000000010b0760'
  from: '0x2380cf674acefbc515891f1e47339f4179dcd163'
  override:
    '0x2380cf674acefbc515891f1e47339f4179dcd163':
      code: '0x00'
  reverts_with: Sorry we do not accept contract!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: no-upgradeto
  selector: '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  fn: upgrade(address,address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
- id: no-impl-slot
  storage: '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: f4-in-data
  bytecode: '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  has: '74696fa264697066735822122066f0def471a66fd991c86eb45791a7529df030'
  says: the metadata's IPFS hash holds the 0xf4 byte the scaffold read as a DELEGATECALL
  for:
  - upgradeable
  - notes

- id: held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  is: 46792622
  says: the contract holds 46.7926 USDC
  for:
  - whose
  - notes

- id: holder-1
  code: '0x0dd6f2ade39b148208e6c9c8b9b217184930e73a'
  is: empty
  says: one of the seven depositors has no code
  for:
  - notes
- id: holder-2
  code: '0x2380cf674acefbc515891f1e47339f4179dcd163'
  is: empty
  says: one of the seven depositors has no code
  for:
  - notes
- id: holder-3
  code: '0x7b933624adb126ce3b0526f29b7d64f1e872d6a1'
  is: empty
  says: one of the seven depositors has no code
  for:
  - notes
- id: holder-4
  code: '0x800bca7021ca4e266841bdf8af9bc3f2bdf84add'
  is: empty
  says: one of the seven depositors has no code
  for:
  - notes
- id: holder-5
  code: '0xbdfcefa94e604a44d133007170049e02896d4042'
  is: empty
  says: one of the seven depositors has no code
  for:
  - notes
- id: holder-6
  code: '0xd81384319c55df634f916af4d436abb56edd056a'
  is: empty
  says: one of the seven depositors has no code
  for:
  - notes
- id: holder-7
  code: '0xdcd3b645690275c361d2085657ea5ec7de075534'
  is: empty
  says: one of the seven depositors has no code
  for:
  - notes
- id: impl-admin
  source: '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  file: chfry-mainnet/Fryer.sol
  line: 756
  has: require(msg.sender == impl, "FORBIDDEN");
  says: the implementation address can change settings
  for:
  - notes
- id: setter
  source: '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  file: chfry-mainnet/Fryer.sol
  line: 1763
  has: function setEmergencyExit(bool _emergencyExit) external requireImpl {
  says: a settings setter is gated to the implementation address
  for:
  - notes
- id: exit-repay
  source: '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  file: chfry-mainnet/Fryer.sol
  lines:
  - 1956
  - 1962
  has: noContractAllowed
  says: repay carries the same check
  for:
  - notes
- id: exit-liquidate
  source: '0x7e271eb034dfc47b041adf74b24fb88e687aba9c'
  file: chfry-mainnet/Fryer.sol
  lines:
  - 1988
  - 1994
  has: noContractAllowed
  says: liquidate carries the same check
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29e60-2bc9-75cb-99fd-2d11b440a26b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw, repay and liquidate, the implementation-gated setters, the held USDC and every depositor's code re-run at the block."
  claims: "031688f6bc64a5b50b5ae6570e5203955ec89dea707f6f53edb2d4e5a7adea43"
related: []
---

## What happens

Fryer keeps the USDC that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its USDC back.

## Evidence

- [withdraw](https://etherscan.io/address/0x7e271eb034dfc47b041adf74b24fb88e687aba9c#code) refuses a caller that has code. No other function returns a deposit to its owner.
- [The contract](https://etherscan.io/address/0x7e271eb034dfc47b041adf74b24fb88e687aba9c#code) lets 0x2380cf67 take out 17.5 USDC today, but not once that account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. An implementation admin can change settings, but no function pays one account's deposit for it.

At the block, 7 accounts have a deposit, 46.0009 USDC in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. repay and liquidate refuse an account with code too.

### Checks

- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata's IPFS hash, not in code. The code has no upgrade selector, and the EIP-1967 implementation slot is empty.
- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x2380cf67, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 7 accounts; none has code at 26,699,774.
