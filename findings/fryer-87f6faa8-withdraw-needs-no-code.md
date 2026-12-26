---
id: fryer-87f6faa8-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their DAI back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its deposit refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x87f6faa87358b628498e8dcd4e30b0378feafd07"
  name: "Fryer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x87f6faa87358b628498e8dcd4e30b0378feafd07#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1016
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
  source: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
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
  source: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  file: chfry-mainnet/Fryer.sol
  line: 134
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  file: chfry-mainnet/Fryer.sol
  lines:
  - 1919
  - 1923
  has: noContractAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  file: chfry-mainnet/Fryer.sol
  line: 1933
  has: _withdrawFundsTo(msg.sender
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000138400eca364a0000'
  from: '0x2380cf674acefbc515891f1e47339f4179dcd163'
  is: '0x00000000000000000000000000000000000000000000000138400eca364a000000000000000000000000000000000000000000000000000138400eca364a0000'
  says: an account without code can call withdraw for 22.5 DAI
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000138400eca364a0000'
  from: '0x2380cf674acefbc515891f1e47339f4179dcd163'
  override:
    '0x2380cf674acefbc515891f1e47339f4179dcd163':
      code: '0x00'
  reverts_with: Sorry we do not accept contract!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: token
  call: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  fn: 'token()(address)'
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: 'the deposit token is DAI'
  for:
  - notes
  - what
- id: held
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  is: 1015981700000000000229
  says: 'the contract holds 1,015.98 DAI'
  for:
  - whose
  - notes
- id: total
  call: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  fn: 'totalDeposited()(uint256)'
  is: 1015981700000000000002
  says: 'the contract records 1,015.98 DAI for depositors'
  for:
  - notes
  - whose
- id: no-upgradeto
  selector: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  fn: 'upgradeTo(address)'
  absent: true
  says: 'the code has no upgradeTo function'
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  fn: 'upgradeToAndCall(address,bytes)'
  absent: true
  says: 'the code has no upgradeToAndCall function'
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  fn: 'upgrade(address,address)'
  absent: true
  says: 'the code has no upgrade function'
  for:
  - upgradeable
- id: no-impl-slot
  storage: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: 'the EIP-1967 implementation slot is empty'
  for:
  - upgradeable
- id: f4-in-data
  bytecode: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  has: '74696fa264697066735822122066f0def471a66fd991c86eb45791a7529df030'
  says: 'the metadata IPFS hash holds the 0xf4 byte the scaffold read as a DELEGATECALL'
  for:
  - upgradeable
  - notes
- id: impl-admin
  source: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  file: 'chfry-mainnet/Fryer.sol'
  line: 756
  has: 'require(msg.sender == impl, "FORBIDDEN");'
  says: 'the implementation address can change settings'
  for:
  - notes
- id: setter
  source: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  file: 'chfry-mainnet/Fryer.sol'
  line: 1763
  has: 'function setEmergencyExit(bool _emergencyExit) external requireImpl {'
  says: 'a settings setter is gated to the implementation address'
  for:
  - notes
- id: repay
  source: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  file: 'chfry-mainnet/Fryer.sol'
  lines:
  - 1956
  - 1962
  has: 'noContractAllowed'
  says: 'repay carries the same check'
  for:
  - notes
- id: liquidate
  source: '0x87f6faa87358b628498e8dcd4e30b0378feafd07'
  file: 'chfry-mainnet/Fryer.sol'
  lines:
  - 1988
  - 1994
  has: 'noContractAllowed'
  says: 'liquidate carries the same check'
  for:
  - notes
- id: holder-1
  code: '0xf8dabb428c19f20d8c6b10e21f7d38fe4caad719'
  is: empty
  says: 'one of the seven depositors has no code'
  for:
  - notes
- id: holder-2
  code: '0x2380cf674acefbc515891f1e47339f4179dcd163'
  is: empty
  says: 'one of the seven depositors has no code'
  for:
  - notes
- id: holder-3
  code: '0xd95be34213b53e3ec51091a0c5de07641fc1728e'
  is: empty
  says: 'one of the seven depositors has no code'
  for:
  - notes
- id: holder-4
  code: '0x3cf08d6a9436a1798c18d24a70f5ad0bea31775e'
  is: empty
  says: 'one of the seven depositors has no code'
  for:
  - notes
- id: holder-5
  code: '0x7b933624adb126ce3b0526f29b7d64f1e872d6a1'
  is: empty
  says: 'one of the seven depositors has no code'
  for:
  - notes
- id: holder-6
  code: '0xbdfcefa94e604a44d133007170049e02896d4042'
  is: empty
  says: 'one of the seven depositors has no code'
  for:
  - notes
- id: holder-7
  code: '0xe7ed9a92ed356e73ebdfc8a7b130183a036e77f6'
  is: empty
  says: 'one of the seven depositors has no code'
  for:
  - notes

sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f53-5bfe-71d9-a198-59f55b8fb9b8, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: withdraw (line 1919) carries noContractAllowed on extcodesize(msg.sender), pays only msg.sender, and reverts with 'Sorry we do not accept contract!' once the caller has code; a no-code caller takes 22.5 DAI today. The contract holds 1,015.98 DAI for 1,015.98 DAI recorded, the seven depositor addresses listed have no code, the upgrade selectors are absent and the EIP-1967 slot is empty, and the 0xf4 byte is inside the metadata hash. No other card covers this address."
  claims: "af0c386f2e306a84bef40dfd65cbb1d2901536b35a705fcacee456b2b34a12d9"
- who: "skylenet:T-01a29f53-5bfe-71d9-a198-59f55b8fb9b8, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: withdraw (line 1919) carries noContractAllowed on extcodesize(msg.sender), pays only msg.sender, and reverts with 'Sorry we do not accept contract!' once the caller has code; a no-code caller takes 22.5 DAI today. The contract holds 1,015.98 DAI for 1,015.98 DAI recorded, the seven depositor addresses listed have no code, the upgrade selectors are absent and the EIP-1967 slot is empty, and the 0xf4 byte is inside the metadata hash. No other card covers this address."
  claims: "60daaef2fb20ae1eaa6bc8cfa7290a40514581cf7eb7c13a3fee6e89fd71fa15"
related: []
---

## What happens

This Fryer keeps the DAI that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DAI back.

## Evidence

- [withdraw](https://etherscan.io/address/0x87f6faa87358b628498e8dcd4e30b0378feafd07#code) refuses a caller that has code. No other function returns a deposit to its owner.
- [The contract](https://etherscan.io/address/0x87f6faa87358b628498e8dcd4e30b0378feafd07#code) lets 0x2380cf67 take out 22.5 DAI today, but not once that account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. Governance can change settings, but no function pays one account's deposit for it.

At the block, 7 accounts have a deposit, 1,015.98 DAI in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. repay and liquidate, which pay down a loan against the deposit, refuse an account with code too.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x2380cf67, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-22: #4619: upgradeability question resolved: no upgrade selector, empty EIP-1967 slot, the 0xf4 byte sits in the metadata.
- 2026-12-24: #5097: at 26,690,000, 7 accounts; none has code at 26,699,774.
