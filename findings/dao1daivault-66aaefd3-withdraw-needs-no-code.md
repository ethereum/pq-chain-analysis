---
id: dao1daivault-66aaefd3-withdraw-needs-no-code
format: 2
title: Depositors whose accounts take code cannot withdraw their DAI
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a depositor's account takes code; then withdraw refuses it and the owner cannot return the DAI.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  name: "Dao1DAIVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x66aaefd332a3148f8d7892a6cc67b5228da88f9a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd8d18765c477bd6404732d50f264a1fe5c26a3cf"
value:
  usd: 65
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell depositors to withdraw their DAI before their accounts take code.
evidence_level: onchain
checks:
- id: gate-extcodesize
  source: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  file: "Dao1DAIVault.sol"
  line: 302
  has: "assembly { size := extcodesize(account) }"
  says: "isContract reads the code size of its argument"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  file: "Dao1DAIVault.sol"
  line: 549
  has: "require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, \"No Contracts Allowed!\");"
  says: "noContractsAllowed refuses a caller that has code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  file: "Dao1DAIVault.sol"
  line: 649
  has: "function withdraw(uint amountToWithdraw) external noContractsAllowed {"
  says: "withdraw carries noContractsAllowed"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: emergency-gated
  source: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  file: "Dao1DAIVault.sol"
  line: 672
  has: "function emergencyWithdraw(uint amountToWithdraw) external noContractsAllowed {"
  says: "emergencyWithdraw carries noContractsAllowed"
  for:
  - what
  - evidence-1
  - justification
- id: payout-withdraw
  source: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  file: "Dao1DAIVault.sol"
  line: 661
  has: "require(Token(trustedDepositTokenAddress).transfer(msg.sender, amountAfterFee), \"Could not transfer tokens.\");"
  says: "withdraw transfers the caller's deposited DAI back to it"
  for:
  - what
  - evidence-1
  - notes
- id: payout-emergency
  source: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  file: "Dao1DAIVault.sol"
  line: 687
  has: "require(Token(trustedDepositTokenAddress).transfer(msg.sender, amountAfterFee), \"Could not transfer tokens.\");"
  says: "emergencyWithdraw transfers the caller's deposited DAI back to it"
  for:
  - notes
- id: admin-no-deposit
  source: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  file: "Dao1DAIVault.sol"
  line: 770
  has: "require(_tokenAddr != trustedDepositTokenAddress, \"Admin cannot transfer out deposit tokens from this vault!\");"
  says: "the owner cannot transfer the deposit token out"
  for:
  - justification
  - action
  - notes
- id: admin-no-deposit-old
  source: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  file: "Dao1DAIVault.sol"
  line: 778
  has: "require(_tokenAddr != trustedDepositTokenAddress, \"Admin cannot transfer out deposit tokens from this vault!\");"
  says: "the old-token owner path also excludes the deposit token"
  for:
  - notes
- id: deposit-token
  call: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  fn: "trustedDepositTokenAddress()(address)"
  is: "0x6b175474e89094c44da98b954eedeac495271d0f"
  says: "the vault's deposit token is DAI"
  for:
  - evidence-3
  - notes
- id: holders
  call: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  fn: "getNumberOfHolders()(uint256)"
  is: 2
  says: "two accounts hold deposits in the vault"
  for:
  - notes
- id: holder-code
  code: "0xfb4367a1ccd4b6422ef3125f31a52b230aa555ff"
  is: "empty"
  says: "the depositor's account has no code today"
  for:
  - evidence-2
- id: holder-nonce
  nonce: "0xfb4367a1ccd4b6422ef3125f31a52b230aa555ff"
  is: 283
  says: "the depositor's key has sent transactions"
  for:
  - notes
- id: holder-deposit
  call: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  fn: "depositedTokens(address)(uint256)"
  args:
  - "0xfb4367a1ccd4b6422ef3125f31a52b230aa555ff"
  is: 45435112424453762023
  says: "the depositor has 45.435112424453762023 DAI deposited"
  for:
  - evidence-3
  - notes
- id: holder-time
  call: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  fn: "depositTime(address)(uint256)"
  args:
  - "0xfb4367a1ccd4b6422ef3125f31a52b230aa555ff"
  is: 1624914062
  says: "the depositor's lockup has expired at the block"
  for:
  - notes
- id: caller-without-code
  call: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  data: "0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  from: "0xfb4367a1ccd4b6422ef3125f31a52b230aa555ff"
  is: "0x"
  says: "withdraw of 1 DAI from the depositor succeeds"
  for:
  - evidence-2
  - justification
- id: caller-safe-code
  call: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  data: "0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  from: "0xfb4367a1ccd4b6422ef3125f31a52b230aa555ff"
  override:
    '0xfb4367a1ccd4b6422ef3125f31a52b230aa555ff':
      code: '0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032'
  reverts_with: "No Contracts Allowed!"
  says: "withdraw reverts when the depositor's account carries a Safe's code"
  for:
  - evidence-2
  - justification
  - what
- id: caller-7702-code
  call: "0x66aaefd332a3148f8d7892a6cc67b5228da88f9a"
  data: "0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  from: "0xfb4367a1ccd4b6422ef3125f31a52b230aa555ff"
  override:
    '0xfb4367a1ccd4b6422ef3125f31a52b230aa555ff':
      code: '0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b'
  reverts_with: "No Contracts Allowed!"
  says: "withdraw reverts when the depositor's account carries an EIP-7702 designator"
  for:
  - evidence-2
  - justification
- id: safe-code
  code: "0x690f0581ececcf8389c223170778cd9d029606f2"
  is: "contract"
  says: "the Safe code used in the override is deployed contract code"
  for:
  - evidence-2
sources:
- who: "skylenet:T-01a28ee0-cb82-7706-bbcd-69123624e557, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: noContractsAllowed on withdraw and emergencyWithdraw; owner sweeps refuse DAI (770, 778); depositor's 45.4 DAI withdraw reverts with Safe code or a 7702 designator"
  claims: "5c2b5ee630654788a5996caaec8ab3c06826edfc43a7be5a57b6733f93b11924"
related: []
---

## What happens

Dao1DAIVault holds each depositor's DAI and pays it back only through withdraw or emergencyWithdraw, both of which refuse an account that has code. A depositor whose account takes code can no longer withdraw, and the owner cannot move the deposit token out.

## Evidence

- The [verified source](https://etherscan.io/address/0x66aaefd332a3148f8d7892a6cc67b5228da88f9a#code) puts noContractsAllowed on withdraw and emergencyWithdraw and reads the caller's code size.
- Called from depositor [0xfb4367a1](https://etherscan.io/address/0xfb4367a1ccd4b6422ef3125f31a52b230aa555ff#code), withdraw of 1 DAI succeeds; with a Safe's code or an EIP-7702 designator it reverts "No Contracts Allowed!".
- The same depositor has [45.435 DAI](https://etherscan.io/address/0x66aaefd332a3148f8d7892a6cc67b5228da88f9a#code) recorded in depositedTokens, and the owner cannot transfer DAI out.

## Reviewer notes

### Mechanism

withdraw (line 649) and emergencyWithdraw (line 672) carry noContractsAllowed, which calls isContract(msg.sender) (line 549) and reads extcodesize (line 302), reverting with "No Contracts Allowed!" when the caller has code. withdraw pays the caller's deposited DAI through trustedDepositTokenAddress.transfer(msg.sender, amountAfterFee) (line 661); emergencyWithdraw pays the same balance at line 687. The owner's transferAnyERC20Token and transferAnyOldERC20Token refuse the deposit token (lines 770 and 778), so the owner cannot return it. claim() is not gated, but it pays only pending rewards in the reward token (line 698 calls updateAccount, which transfers at line 587), not deposited DAI.

### Checks

- Header facts: this address alone, at block 26,660,000.
- At block 26,660,000: the deposit token is DAI (0x6b17...); getNumberOfHolders returns 2. The depositor 0xfb4367a1ccd4b6422ef3125f31a52b230aa555ff has 45.435112424453762023 DAI deposited since timestamp 1624914062, has no code, and has sent 283 transactions.
- withdraw(1 DAI) from the depositor succeeds at the block. With the Safe proxy code from 0x690f0581ececcf8389c223170778cd9d029606f2 or the 0xef0100 designator for 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b placed on the depositor, the same call reverts with "No Contracts Allowed!".
- The owner is 0xd8d18765c477bd6404732d50f264a1fe5c26a3cf; no other function pays the deposit token to a user.

### History

- 2026-12-19: filed from the scan of #3514's non-token matches holding priced tokens (#3714).
- 2026-12-19: confirmed by a second reader (#3772).
