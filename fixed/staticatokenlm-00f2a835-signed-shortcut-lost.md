---
id: staticatokenlm-00f2a835-signed-shortcut-lost
format: 2
title: Aave's static PYUSD wrapper loses signed deposits for accounts with real code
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
  address: '0x00f2a835758b33f3ac53516ebd69f3dc77b0d152'
  name: StaticATokenLM
  code: verified
  code_url: https://etherscan.io/address/0xf487b5787f79e2284ba755f094f1f8feb17b5e79#code
  proxy_of: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  copies: 29
  family: 68bf3508a0af6f622c47ce3eb3340f3a
  upgradeable: 'yes'
  admin: '0xd3cf979e676265e4f6379749dece4708b9a22476'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call deposit, redeem and approve directly instead of
  signing.
evidence_level: source
checks:
- id: meta-deposit
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/StaticATokenLM.sol
  line: 155
  has: depositor == ecrecover(digest, sigParams.v, sigParams.r, sigParams.s)
  says: metaDeposit requires ecrecover to return the named depositor
  for:
  - evidence-1
  - justification
  - what
- id: meta-withdraw
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/StaticATokenLM.sol
  line: 214
  has: owner == ecrecover(digest, sigParams.v, sigParams.r, sigParams.s)
  says: metaWithdraw requires ecrecover to return the named owner
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/ERC20.sol
  line: 135
  has: require(signer == owner, 'INVALID_SIGNER');
  says: permit requires the ECDSA-recovered signer to be the owner
  for:
  - evidence-2
  - justification
  - what
- id: direct-deposit
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/StaticATokenLM.sol
  line: 111
  has: _deposit(msg.sender, receiver, 0, assets, referralCode, depositToAave)
  says: deposit pulls the assets from the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-withdraw
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/StaticATokenLM.sol
  line: 515
  has: if (msg.sender != owner) {
  says: an owner calling redeem or withdraw itself needs no allowance and no signature
  for:
  - action
  - justification
  - what
- id: approve
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/ERC20.sol
  line: 63
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-receiver
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/StaticATokenLM.sol
  line: 482
  has: _mint(receiver, shares);
  says: deposits mint shares to the depositor's receiver
  for:
  - whose
- id: withdraw-owner
  source: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  file: src/StaticATokenLM.sol
  line: 521
  has: _burn(owner, shares);
  says: withdrawals burn the holder's own shares
  for:
  - whose
- id: held
  call: '0x00f2a835758b33f3ac53516ebd69f3dc77b0d152'
  fn: totalAssets()(uint256)
  is: '3574511'
  says: the wrapper holds aPYUSD backing its holders' shares
  for:
  - whose
- id: factory
  call: '0x411d79b8cc43384fde66cabf9b6a17180c842511'
  fn: getStaticAToken(address)(address)
  args:
  - '0x6c3ea9036406852006290770bedfcaba0e23a0e8'
  is: '0x00F2a835758B33f3aC53516Ebd69f3dc77B0D152'
  says: Aave's static aToken factory maps PYUSD to this wrapper
  for:
  - what
- id: no-1271
  bytecode: '0xf487b5787f79e2284ba755f094f1f8feb17b5e79'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00f2a835, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aave static aToken wrapper (stataEthPYUSD, implementation 0xf487...5e79) in use: permit, metaDeposit
    and metaWithdraw accept an ECDSA signature from the user, with no ERC-1271 path, while deposit, redeem and approve
    stay open by direct call. A holder that takes real code loses only the signed shortcuts: INFORMATIONAL PQ-19
    (re-rated from LOW). 27 other wrappers run the same implementation; project left empty (only a BGD Labs @author
    line). Author and refuter agree; no corrections.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: meta-deposit, meta-withdraw and permit (StaticATokenLM.sol:155,214; ERC20.sol:135) recover by ECDSA only; direct-deposit, direct-withdraw and approve stay open"
  claims: "0385b4ae9826fd540ae6a9be4b53aed09f6e21fad781904f0c42929ffe41fe73"
related: []
---

## What happens

This wrapper turns Aave PYUSD deposits into shares and accepts ECDSA signatures for permit, deposits and withdrawals. A holder whose account takes real code loses these signed paths; an EIP-7702 delegation keeps working. That holder can still deposit, redeem and approve by direct call.

## Evidence

- [metaDeposit and metaWithdraw](https://etherscan.io/address/0xf487b5787f79e2284ba755f094f1f8feb17b5e79#code) require the named user to equal the address ecrecover returns.
- [permit](https://etherscan.io/address/0xf487b5787f79e2284ba755f094f1f8feb17b5e79#code) requires the recovered signer to be the owner; approve and deposit take the caller.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to StaticATokenLM 0xf487b578. metaDeposit (lines 116-175) and metaWithdraw (lines 178-219) build an EIP-712 digest with a per-user nonce and a deadline and require ecrecover to return the named depositor or owner; permit (ERC20.sol lines 108-141, not overridden in StaticATokenLM) requires ECDSA.recover to return the owner. No path asks an account with code through ERC-1271. The direct paths stay: deposit (lines 105-113, 404-407) pulls from msg.sender, redeem and withdraw (lines 417-446) let the owner act as msg.sender without allowance (line 515), and approve (ERC20.sol line 62-63) sets the caller's allowance. Guards on the signed path at block 26,438,999: deadline and nonce only; the wrapper has no pause of its own. Deposits into Aave are open: maxDeposit returns 3,121,379,029,228. Aave's static aToken factory 0x411d79b8 maps PYUSD to this address. The proxy admin 0xd3cf979e is owned by 0x5300a1a1, a contract, which could upgrade the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 29 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the implementation's runtime code.
- Ruled out: a fixed gas amount: the recoveries are plain ecrecover calls in Solidity, which forward all gas.
- Ruled out: the path closed: the factory lists this address for PYUSD, it has 3,251,421 shares outstanding and maxDeposit is above zero at the block.
- Ruled out: copies: the factory's getStaticATokens lists 27 other wrappers, each an EIP-1967 proxy whose implementation slot reads 0xf487b5787f79e2284ba755f094f1f8feb17b5e79 at the block; the one holding the most aTokens of value is stataEthWETH 0x252231882fb38481497f3c767469106297c8d93b (totalAssets 159.80 aWETH), then stataEthUSDC 0x73eddfa87c71addc275c2b9890f5c3a8480bc9e6 (636,547 aUSDC) and stataEthDAI 0xaf270c38ff895ea3f95ed488ceace2386f038249 (86,041 aDAI). The others: 0x862c57d4 (USDT), 0x322aa5f5 (wstETH), 0xdbf5e365 (LUSD), 0xee66abd4 (FRAX), 0x84810749 (crvUSD), 0x048459e4 (GHO), 0x149ee123 (CRV), 0xb07e357c (WBTC), 0x95ef7cb3 (RPL), 0x46e5d6a3 (USDe), 0x867cf025 (rETH), 0x57bd8c73 (LINK), 0xfeb859a5 (AAVE), 0xfa7e3571 (sDAI), 0xe2a6863c (cbETH), 0x78fb5e79 (UNI), 0x7cc6694c (ETHx), 0x1ea6e1ba (LDO), 0xe5248968 (osETH), 0x2767c27e (ENS), 0xaecebdfe (SNX), 0x54d612b0 (sUSDe), 0xb490ff18 (1INCH), 0x867b0cdc (weETH). The study counts 29 addresses; the 29th is not in the factory list.
- Ruled out: project: the source's @author line names BGD labs, the authors, but not who acts for this deployment; left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
