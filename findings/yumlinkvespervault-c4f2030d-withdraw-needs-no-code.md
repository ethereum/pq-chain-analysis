---
id: yumlinkvespervault-c4f2030d-withdraw-needs-no-code
format: 2
title: 'Depositors whose account has code cannot get their LINK back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its deposit refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc4f2030ded976f45fbb23b702ba725d6f88ef142"
  name: "YumLinkVesperVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc4f2030ded976f45fbb23b702ba725d6f88ef142#code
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
  source: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  file: contracts/vault.sol
  line: 3355
  has: '"Sorry we do not accept contract!"'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  file: contracts/vault.sol
  line: 134
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  file: contracts/vault.sol
  line: 3151
  has: function withdraw(uint256 _amount) external nonReentrant noContractAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  file: contracts/vault.sol
  line: 3168
  has: _withdrawFundsTo(msg.sender
  says: the deposit is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000000000e8d4a51000'
  from: '0x0536875720bb7cf9fe9a93caae834ff281beaf7c'
  is: '0x000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000e8d4a51000'
  says: an account without code can withdraw 0.000001 LINK
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000000000e8d4a51000'
  from: '0x0536875720bb7cf9fe9a93caae834ff281beaf7c'
  override:
    '0x0536875720bb7cf9fe9a93caae834ff281beaf7c':
      code: '0x00'
  reverts_with: Sorry we do not accept contract!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: no-upgradeto
  selector: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  fn: upgrade(address,address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
- id: no-impl-slot
  storage: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: f4-in-data
  bytecode: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  has: '2212202c696dca15596e3abd18da69a0f4eb148bf866bd99df8225d6f4e36b75'
  says: the metadata's IPFS hash holds the 0xf4 byte the scaffold read as a DELEGATECALL
  for:
  - upgradeable
  - notes

- id: held
  call: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  fn: totalDeposited()(uint256)
  is: 31529033386866511860
  says: the vault records 31.529 LINK for depositors
  for:
  - whose
  - notes

- id: holder-1
  code: '0x0536875720bb7cf9fe9a93caae834ff281beaf7c'
  is: empty
  says: one of the six depositors has no code
  for:
  - notes
- id: holder-2
  code: '0x13806bfe7e30ee8df521e2361b83267de347fa51'
  is: empty
  says: one of the six depositors has no code
  for:
  - notes
- id: holder-3
  code: '0x49ed69ad6e8c3bf11313886ffe1e71f67d64b36f'
  is: empty
  says: one of the six depositors has no code
  for:
  - notes
- id: holder-4
  code: '0x577be3ed9a71e1c355f519bbdf5f09ba2018b1cc'
  is: empty
  says: one of the six depositors has no code
  for:
  - notes
- id: holder-5
  code: '0xa60f27dd8ce6bed2f45a8a5334fe174c26e69544'
  is: empty
  says: one of the six depositors has no code
  for:
  - notes
- id: holder-6
  code: '0xb8550d56d982085087b7afbc5e45dda9cddb500e'
  is: empty
  says: one of the six depositors has no code
  for:
  - notes
- id: exit-repay
  source: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  file: contracts/vault.sol
  line: 3187
  has: function repay(uint256 _parentAmount, uint256 _childAmount) external nonReentrant noContractAllowed
  says: repay carries the same check
  for:
  - notes
- id: exit-liquidate
  source: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  file: contracts/vault.sol
  line: 3212
  has: function liquidate(uint256 _amount) external nonReentrant noContractAllowed
  says: liquidate carries the same check
  for:
  - notes
- id: exit-mint
  source: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  file: contracts/vault.sol
  line: 3238
  has: function mint(uint256 _amount) external nonReentrant noContractAllowed
  says: mint carries the same check
  for:
  - notes
- id: vault-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  is: 10001966511385
  says: the contract itself holds 0.00000000000001 LINK
  for:
  - notes
- id: from-vault
  source: '0xc4f2030ded976f45fbb23b702ba725d6f88ef142'
  file: contracts/vault.sol
  line: 3439
  has: _activeVault.withdraw(
  says: a withdrawal pulls the remaining LINK from the active vault adapter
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw, repay, liquidate and mint, the held LINK and every depositor's code re-run at the block; the executed withdraw moves LINK and is refused once the account has code."
  claims: "15d768d18a69777e0163e8fa182be29315fdb245b1a54e16d4d339dcf7712c75"
related: []
---

## What happens

YumLinkVesperVault keeps the LINK that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its LINK back.

## Evidence

- [withdraw](https://etherscan.io/address/0xc4f2030ded976f45fbb23b702ba725d6f88ef142#code) refuses a caller that has code. No other function returns a deposit to its owner.
- [The contract](https://etherscan.io/address/0xc4f2030ded976f45fbb23b702ba725d6f88ef142#code) lets 0x05368757 take out 0.000001 LINK today, but not once that account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. repay, liquidate and mint carry the same check, so an account with code can neither withdraw nor pay down its loan. The code is not upgradeable.

At the block, 6 accounts have a deposit, 31.529 LINK in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. The contract itself holds almost no LINK (0.00000000000001 LINK); the deposits sit in the active vault adapter.

### Checks

- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata's IPFS hash, not in code. The code has no upgrade selector, and the EIP-1967 implementation slot is empty.
- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x05368757, which has no code, can call withdraw for 0.000001 LINK, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its deposit and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 6 accounts; none has code at 26,699,774.
