---
id: staticatokenv3lm-0adc6904-signed-shortcut-lost
format: 2
title: Static Aave USDC wrapper loses signed deposits for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Signed permit, deposit and withdrawal stop for a holder whose account takes real code; direct calls
  stay.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0adc69041a2b086f8772acce2a754f410f211bed'
  name: StaticATokenV3LM
  code: verified
  code_url: https://etherscan.io/address/0x0adc69041a2b086f8772acce2a754f410f211bed#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to call deposit, redeem and approve directly instead of
  signing.
evidence_level: source
checks:
- id: meta-deposit
  source: '0x0adc69041a2b086f8772acce2a754f410f211bed'
  file: contracts/plugins/assets/aave-v3/vendor/StaticATokenV3LM.sol
  line: 165
  has: depositor == ecrecover(digest, sigParams.v, sigParams.r, sigParams.s)
  says: metaDeposit requires ecrecover to return the named depositor
  for:
  - evidence-1
  - justification
  - what
- id: meta-withdraw
  source: '0x0adc69041a2b086f8772acce2a754f410f211bed'
  file: contracts/plugins/assets/aave-v3/vendor/StaticATokenV3LM.sol
  line: 222
  has: owner == ecrecover(digest, sigParams.v, sigParams.r, sigParams.s)
  says: metaWithdraw requires ecrecover to return the named owner
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x0adc69041a2b086f8772acce2a754f410f211bed'
  file: contracts/plugins/assets/aave-v3/vendor/ERC20.sol
  line: 158
  has: recoveredAddress == owner, "INVALID_SIGNER"
  says: permit requires the ECDSA-recovered address to be the owner
  for:
  - evidence-2
  - justification
  - what
- id: direct-deposit
  source: '0x0adc69041a2b086f8772acce2a754f410f211bed'
  file: contracts/plugins/assets/aave-v3/vendor/StaticATokenV3LM.sol
  line: 121
  has: _deposit(msg.sender, receiver, 0, assets, referralCode, depositToAave)
  says: deposit pulls the assets from the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-withdraw
  source: '0x0adc69041a2b086f8772acce2a754f410f211bed'
  file: contracts/plugins/assets/aave-v3/vendor/StaticATokenV3LM.sol
  line: 543
  has: if (msg.sender != owner) {
  says: an owner calling redeem or withdraw itself needs no allowance and no signature
  for:
  - action
  - justification
  - what
- id: approve
  source: '0x0adc69041a2b086f8772acce2a754f410f211bed'
  file: contracts/plugins/assets/aave-v3/vendor/ERC20.sol
  line: 71
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-receiver
  source: '0x0adc69041a2b086f8772acce2a754f410f211bed'
  file: contracts/plugins/assets/aave-v3/vendor/StaticATokenV3LM.sol
  line: 510
  has: _mint(receiver, shares);
  says: deposits mint shares to the depositor's receiver
  for:
  - whose
- id: withdraw-owner
  source: '0x0adc69041a2b086f8772acce2a754f410f211bed'
  file: contracts/plugins/assets/aave-v3/vendor/StaticATokenV3LM.sol
  line: 549
  has: _burn(owner, shares);
  says: withdrawals burn the holder's own shares
  for:
  - whose
- id: held
  call: '0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0adc69041a2b086f8772acce2a754f410f211bed'
  is: '346186152675'
  says: the wrapper holds 346,186.15 aEthUSDC backing its holders' shares
  for:
  - whose
- id: supply
  call: '0x0adc69041a2b086f8772acce2a754f410f211bed'
  fn: totalSupply()(uint256)
  is: '289834750091'
  says: 289,834.75 shares are outstanding
  for:
  - whose
- id: asset
  call: '0x0adc69041a2b086f8772acce2a754f410f211bed'
  fn: asset()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the wrapped asset is USDC
  for:
  - what
- id: no-1271
  bytecode: '0x0adc69041a2b086f8772acce2a754f410f211bed'
  has: 1626ba7e
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0adc6904, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Static Aave Ethereum USDC wrapper (StaticATokenV3LM, not a proxy): permit, metaDeposit and metaWithdraw
    accept ECDSA only; deposit, redeem and approve stay open by direct call. 289,834.75 shares backed by 346,186.15
    aEthUSDC (unpriced). INFORMATIONAL PQ-19. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: metaDeposit/metaWithdraw (lines 165, 222) and permit (ERC20.sol:158) need ecrecover, no 1271; direct deposit (121), owner redeem (543), approve (ERC20.sol:71) remain"
  claims: "dea2324114ce182972c2695242af1af7a7e377a35f71d5c7b730066077615c46"
related: []
---

## What happens

This wrapper turns Aave USDC deposits into shares and accepts ECDSA signatures for permit, deposits and withdrawals. A holder whose account takes real code loses these signed paths; an EIP-7702 delegation keeps working. That holder can still deposit, redeem and approve by direct call.

## Evidence

- [metaDeposit and metaWithdraw](https://etherscan.io/address/0x0adc69041a2b086f8772acce2a754f410f211bed#code) require the named user to equal the address ecrecover returns.
- [permit](https://etherscan.io/address/0x0adc69041a2b086f8772acce2a754f410f211bed#code) requires the recovered signer to be the owner; approve and deposit take the caller.

## Reviewer notes

### Mechanism

Not a proxy: the address runs StaticATokenV3LM itself (Static Aave Ethereum USDC, saEthUSDC), wrapping aEthUSDC 0x98c23e9d of Aave's V3 pool 0x87870bca. metaDeposit (lines 126-184) and metaWithdraw (lines 186-227) build an EIP-712 digest with a per-user nonce and a deadline and require ecrecover to return the named depositor or owner (lines 165, 222). permit (ERC20.sol lines 120-164) requires the recovered address to be the owner (line 158). No path asks an account with code through ERC-1271. Direct paths: deposit (line 121, and the ERC-4626 deposit and mint) pulls from msg.sender; redeem and withdraw let the owner act as msg.sender with no allowance (line 543); approve (ERC20.sol line 71) sets the caller's allowance. Guards on the signed path at block 26,438,999: deadline and nonce only; the wrapper has no pause of its own, and maxDeposit is above zero. 289,834.75 shares are outstanding against 346,186.15 aEthUSDC held.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: the recoveries are plain Solidity ecrecover calls, which forward all gas.
- Ruled out: the path closed: 289,834.75 shares are outstanding and maxDeposit is 762,710,096.65 USDC at the block.
- Ruled out: an unused implementation: the address is not a proxy target; it was initialized and holds aEthUSDC itself.
- Ruled out: project: the source names BGD Labs as author and is vendored under a contracts/plugins/assets path, but nothing read names who deployed or runs this address; left empty. Aave's own stataEthUSDC 0x73eddfa8 is a different address running other code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
