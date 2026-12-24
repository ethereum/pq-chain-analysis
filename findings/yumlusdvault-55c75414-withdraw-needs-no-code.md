---
id: yumlusdvault-55c75414-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their LUSD back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its deposit refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x55c75414f525ef9ccbb8105ce083edbda0075fb5"
  name: "YumLUSDVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x55c75414f525ef9ccbb8105ce083edbda0075fb5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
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
  source: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  file: yumlusd.sol
  line: 3280
  has: '"Sorry we do not accept contract!"'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  file: yumlusd.sol
  line: 134
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  file: yumlusd.sol
  line: 3100
  has: function withdraw(uint256 _amount) external nonReentrant noContractAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  file: yumlusd.sol
  line: 3107
  has: _withdrawFundsTo(msg.sender
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x1ca1d9b9f7f0b35f8b4355ac26c1ce61a16aab27'
  is: '0x00000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000001bf750404240fdf26'
  says: an account without code can withdraw 0.001 LUSD
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000038d7ea4c68000'
  from: '0x1ca1d9b9f7f0b35f8b4355ac26c1ce61a16aab27'
  override:
    '0x1ca1d9b9f7f0b35f8b4355ac26c1ce61a16aab27':
      code: '0x00'
  reverts_with: Sorry we do not accept contract!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: no-upgradeto
  selector: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  fn: upgrade(address,address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
- id: no-impl-slot
  storage: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: f4-in-data
  bytecode: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  has: '2666413baa384b40ade08bfb86922280f42fcb64736f6c634300060c0033'
  says: the metadata's IPFS hash holds the 0xf4 byte the scaffold read as a DELEGATECALL
  for:
  - upgradeable
  - notes

- id: held
  call: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  fn: totalDeposited()(uint256)
  is: 50961377017171961344436
  says: the vault records 50,961.38 LUSD for depositors
  for:
  - whose
  - notes

- id: holder-1
  code: '0x105f96c0c874df7720ad8dc7d5907f1a38c1490f'
  is: empty
  says: one of the fifteen depositors has no code
  for:
  - notes
- id: holder-2
  code: '0x1ca1d9b9f7f0b35f8b4355ac26c1ce61a16aab27'
  is: empty
  says: one of the fifteen depositors has no code
  for:
  - notes
- id: holder-3
  code: '0x68284083acbabcb6da84f62ea341dd8c30500eee'
  is: empty
  says: one of the fifteen depositors has no code
  for:
  - notes
- id: holder-4
  code: '0x6f69388f225220a7d91ce9cb52b0e9fe95ae1e12'
  is: empty
  says: one of the fifteen depositors has no code
  for:
  - notes
- id: holder-5
  code: '0x7578379a4786e5c7374a99c7448f2df6e9cf9cab'
  is: empty
  says: one of the fifteen depositors has no code
  for:
  - notes
- id: holder-6
  code: '0x8391e2472ab71c71cf2d9028a870655aa804c143'
  is: empty
  says: one of the fifteen depositors has no code
  for:
  - notes
- id: holder-7
  code: '0x906d4a7d0020e64d4d28a7d1c55bb5d03fd7007e'
  is: empty
  says: one of the fifteen depositors has no code
  for:
  - notes
- id: holder-8
  code: '0xa675e4d5b553ee2eed5df9d4f7234d9cc69e2781'
  is: empty
  says: one of the fifteen depositors has no code
  for:
  - notes
- id: holder-9
  code: '0xa92fb6ddcfa8c71d2cc9dc2c6e141dcd385397fc'
  is: empty
  says: one of the fifteen depositors has no code
  for:
  - notes
- id: holder-10
  code: '0xa9abb153ef27478e2cc30bcd3e8a965a967897a7'
  is: empty
  says: one of the fifteen depositors has no code
  for:
  - notes
- id: holder-11
  code: '0xae86201c431166837f720c3a11c956312ee98412'
  is: empty
  says: one of the fifteen depositors has no code
  for:
  - notes
- id: holder-12
  code: '0xb2f5cc1504cdb992f64541248ee853538558665b'
  is: empty
  says: one of the fifteen depositors has no code
  for:
  - notes
- id: holder-13
  code: '0xb6bd7fc21c5c07984c04873c25b82582429ae629'
  is: empty
  says: one of the fifteen depositors has no code
  for:
  - notes
- id: holder-14
  code: '0xd11c5c54a6bcf74b1fcf8246ca85a42139d02c35'
  is: empty
  says: one of the fifteen depositors has no code
  for:
  - notes
- id: holder-15
  code: '0xd203917f6252732ff919f9da4b8b1ed2a6fe230d'
  is: empty
  says: one of the fifteen depositors has no code
  for:
  - notes
- id: exit-repay
  source: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  file: yumlusd.sol
  line: 3120
  has: function repay(uint256 _parentAmount, uint256 _childAmount) external nonReentrant noContractAllowed
  says: repay carries the same check
  for:
  - notes
- id: exit-liquidate
  source: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  file: yumlusd.sol
  line: 3145
  has: function liquidate(uint256 _amount) external nonReentrant noContractAllowed
  says: liquidate carries the same check
  for:
  - notes
- id: exit-mint
  source: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  file: yumlusd.sol
  line: 3171
  has: function mint(uint256 _amount) external nonReentrant noContractAllowed
  says: mint carries the same check
  for:
  - notes
- id: vault-lusd
  call: '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  is: 0
  says: the contract itself holds no LUSD
  for:
  - notes
- id: from-vault
  source: '0x55c75414f525ef9ccbb8105ce083edbda0075fb5'
  file: yumlusd.sol
  line: 3364
  has: _activeVault.withdraw(
  says: a withdrawal pulls the remaining LUSD from the active vault adapter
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw, repay, liquidate and mint, the held LUSD and every depositor's code re-run at the block; the executed withdraw moves LUSD and is refused once the account has code."
  claims: "96c502c3a547473176e1950ac79402f8562982a5ebea20a4cd178199499998c9"
related: []
---

## What happens

YumLUSDVault keeps the LUSD that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its LUSD back.

## Evidence

- [withdraw](https://etherscan.io/address/0x55c75414f525ef9ccbb8105ce083edbda0075fb5#code) refuses a caller that has code. No other function returns a deposit to its owner.
- [The contract](https://etherscan.io/address/0x55c75414f525ef9ccbb8105ce083edbda0075fb5#code) lets 0x1ca1d9b9 take out 0.001 LUSD today, but not once that account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. repay, liquidate and mint carry the same check, so an account with code can neither withdraw nor pay down its loan. The code is not upgradeable.

At the block, 15 accounts have a deposit, 50,961.38 LUSD in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. The contract itself holds no LUSD; the deposits sit in the active vault adapter.

### Checks

- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata's IPFS hash, not in code. The code has no upgrade selector, and the EIP-1967 implementation slot is empty.
- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x1ca1d9b9, which has no code, can call withdraw for 0.001 LUSD, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 15 accounts; none has code at 26,699,774.
