---
id: contract-92d81526-7702-own-key-only
format: 2
title: "Account's funds lock if it takes this batch-call logic as real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x92d8152682e88a3bad714f924d46ea8eff743b7e#code
  proxy_of:
  copies: 35
  family: '0xdbc8a3b08b8ecd394c552b26f5602b4b8065695e166d273e9aa16829946fca52'
  upgradeable:
  admin:
value:
  usd: 35966
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code."
evidence_level: onchain
checks:
- id: deleg
  code: "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: delegation
  target: "0x26ca1304cf40c1c3514dc38c8163e6806be73ae5"
  says: "the account's code is an EIP-7702 delegation to 0x26ca...3ae5"
  for:
  - what
  - whose
  - justification
  - evidence-2
- id: impl
  code: "0x26ca1304cf40c1c3514dc38c8163e6806be73ae5"
  is: contract
  bytes: 4248
  says: "the delegate is a 4,248-byte contract"
  for:
  - what
- id: nonce
  nonce: "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: 309
  says: "the account has sent 309 transactions"
  for:
  - whose
  - evidence-2
- id: sel-signed
  selector: "0x26ca1304cf40c1c3514dc38c8163e6806be73ae5"
  fn: "execute((address,uint256,bytes)[],bytes)"
  says: "the delegate has a signed batch entry point"
  for:
  - what
  - notes
- id: sel-self
  selector: "0x26ca1304cf40c1c3514dc38c8163e6806be73ae5"
  fn: "execute((address,uint256,bytes)[])"
  says: "the delegate has an unsigned batch entry point"
  for:
  - what
  - notes
- id: prec
  bytecode: "0x26ca1304cf40c1c3514dc38c8163e6806be73ae5"
  has: 5f6001888888886040515f8152602001604052604051610718949392919061101f565b6020604051602081039080840390855afa
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: own
  bytecode: "0x26ca1304cf40c1c3514dc38c8163e6806be73ae5"
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146102e8
  says: "the signed batch goes on only when the recovered address equals the account's own address"
  for:
  - action
  - what
  - evidence-1
- id: self
  bytecode: "0x26ca1304cf40c1c3514dc38c8163e6806be73ae5"
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461010a
  says: "the unsigned batch goes on only when the caller is the account itself"
  for:
  - action
  - what
  - evidence-1
- id: self-call
  call: "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  data: "0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "0x"
  says: "an empty unsigned batch called by the account itself succeeds"
  for:
  - evidence-1
  - notes
- id: other-call
  call: "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  data: "0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "Invalid authority"
  says: "the same batch from WETH reverts"
  for:
  - what
  - evidence-1
- id: bad-signature
  call: "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  data: "0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "0xf645eedf"
  says: "a signed batch whose signature recovers nothing reverts with OpenZeppelin's ECDSAInvalidSignature"
  for:
  - notes
- id: sel-nonce
  selector: "0x26ca1304cf40c1c3514dc38c8163e6806be73ae5"
  fn: "nonce()"
  says: "the delegate's third selector is the nonce() view"
  for:
  - notes
- id: eip
  ref: "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"
  says: "ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers"
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: "https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md"
  says: "an account with real code cannot send transactions"
  for:
  - what
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "21229063778081391426"
  says: "the account holds 21.23 ETH"
  for:
  - evidence-2
- id: bal-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "1550716506"
  says: "the account holds 1,550.716506 USDT"
  for:
  - evidence-2
- id: bal-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "1058331672"
  says: "the account holds 1,058.331672 USDC"
  for:
  - evidence-2
- id: bal-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "35354497102092966"
  says: "the account holds 0.035354497102092966 WETH"
  for:
  - evidence-2
- id: bal-steth
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "15163405294436594"
  says: "the account holds 0.015163405294436594 stETH"
  for:
  - evidence-2
- id: bal-aave
  call: "0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "25000000000000000"
  says: "the account holds 0.025 AAVE"
  for:
  - evidence-2
- id: bal-ldo
  call: "0x5a98fcbea516cf06857215779fd812ca3bef1b32"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "17988250000000000000"
  says: "the account holds 17.98825 LDO"
  for:
  - evidence-2
- id: bal-shib
  call: "0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "662137525000000000000000"
  says: "the account holds 662,137.525 SHIB"
  for:
  - evidence-2
- id: bal-lusd
  call: "0x5f98805a4e8be255a32880fdec7f6728c6568ba0"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "17008713346607690"
  says: "the account holds 0.01700871334660769 LUSD"
  for:
  - evidence-2
- id: bal-xaut
  call: "0x68749665ff8d2d112fa859aa293f07a622782f38"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "478"
  says: "the account holds 0.000478 XAUt"
  for:
  - evidence-2
- id: bal-comp
  call: "0xc00e94cb662c3520282e6f5717214004a7f26888"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "50900000000000000"
  says: "the account holds 0.0509 COMP"
  for:
  - evidence-2
- id: bal-grt
  call: "0xc944e90c64b2c07662a292be6244bdf05cda44a7"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "28251750000000000000"
  says: "the account holds 28.25175 GRT"
  for:
  - evidence-2
- id: bal-ape
  call: "0x4d224452801aced8b2f0aebe155379bb5d594381"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "1000000000000000000"
  says: "the account holds 1 APE"
  for:
  - evidence-2
- id: bal-wlfi
  call: "0xda5e1988097297dcdc1f90d4dfe7909e847cbef6"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "1872191735359566112793"
  says: "the account holds 1,872.191735359566112793 WLFI"
  for:
  - evidence-2
sources:
- who: "CPerezz:01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28e67-c024-76ed-9ca2-da62879e8cc3, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delegate's bytecode has only execute(calls), execute(calls, signature) and nonce(); both batch paths require the account's own call or a recovery equal to ADDRESS, and the account holds 21.23 ETH plus 13 priced tokens."
  claims: "c4166b93150f447a670c01df85a2c4e09e8fab1127e7aed04209d4e9ec6c2fe5"
related: []
---

## What happens

This account delegates through EIP-7702 to batch-call logic that runs a batch only when the account calls itself or when the signature recovers the account. As real code its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0x26ca1304cf40c1c3514dc38c8163e6806be73ae5#code) runs a signed batch only when the signer is the account itself, and an unsigned one only when the account calls itself.
- This [account](https://etherscan.io/address/0x92d8152682e88a3bad714f924d46ea8eff743b7e) delegates to that code, has sent 309 transactions and holds 21.23 ETH plus 13 priced tokens.

## Reviewer notes

### Mechanism

The delegate (4,248 bytes, no verified source) has two batch entry points. execute((address,uint256,bytes)[]) compares the caller with ADDRESS and reverts "Invalid authority" otherwise. execute((address,uint256,bytes)[],bytes) recovers the batch's signer through the 0x01 precompile (a signature that recovers nothing reverts with OpenZeppelin's ECDSAInvalidSignature) and goes on only when it equals ADDRESS. No stored key and no ERC-1271 call stand beside these comparisons in the code. The dispatcher holds one more selector, nonce() (0xaffed0e0), a view of slot 0. Read from a disassembly: the only CALL is inside the batch loop after both guards, the only STATICCALL is the recovery, the only SSTORE is the nonce, and there is no DELEGATECALL, CREATE or SELFDESTRUCT. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code neither entry point can run for this account.

### Checks

- At block 26,663,900: an empty unsigned batch called by the account itself succeeds; from WETH it reverts with "Invalid authority"; a signed batch with a 65-byte signature that recovers nothing reverts with 0xf645eedf.
- The account holds 21.23 ETH and 13 priced tokens at the block; each balance is a check. The delegate's code hash is 0x238cb71d... and its source is not verified on Sourcify or Etherscan.
- Accounts: 35 accounts carry the code 0xef0100 + this delegate at block 26,663,900, counted by the designator as #3450 ruled (the accounts on it at block 26,438,999, each re-read at this block); this one holds the most ETH. The family is the hash of that code. An account that first delegated to it after block 26,438,999 is not counted.

### History

- 2026-12-19: found by the own-key-only class of delegate code and read on #3659; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: #3687: confirmed on a second reading from the delegate's bytecode and calls at the block: every value-moving path accepts only a recovery equal to the account or the account's own call; the only other selector is nonce(); ETH and the 13 priced token balances are checks; copies counted by the designator.
- 2026-12-24: copies stay 35, every account on the delegate at block 26,663,900 (#3670).
