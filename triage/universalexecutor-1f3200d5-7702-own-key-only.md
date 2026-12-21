---
id: universalexecutor-1f3200d5-7702-own-key-only
format: 2
title: UniversalExecutor account's funds lock if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x1f3200d54eed176484339e46f2ac26a43510a9bf'
  name: UniversalExecutor
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xab747decdd1c51c3abea8a8c91ea4e4a089abe8e#code
  proxy_of: null
  copies: 44
  family: '0x6a085a53be047e2b493c506d2319243619b419ca0a01cffbd887fc5330031f69'
  upgradeable: null
  admin: null
value:
  usd: 47
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- universalexecutor-de210b21-7702-own-key-only
checks:
- id: name
  source: '0x74b02e949024b3cc3473215a6175de48b90c92f4'
  file: Universal.sol
  has: contract UniversalExecutor {
  says: the verified logic is UniversalExecutor
  for:
  - name
  - what
  line: 8
- id: own
  source: '0x74b02e949024b3cc3473215a6175de48b90c92f4'
  file: Universal.sol
  has: require(signer == address(this), "Invalid signature");
  says: a signed batch must recover to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 43
- id: self
  source: '0x74b02e949024b3cc3473215a6175de48b90c92f4'
  file: Universal.sol
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch runs only when the account calls itself
  for:
  - evidence-2
  - what
  line: 53
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: gas
  source: '0x74b02e949024b3cc3473215a6175de48b90c92f4'
  file: Universal.sol
  has: return ecrecover(messageHash, v, r, s);
  says: recoverSigner calls ecrecover with no fixed gas budget
  for:
  - notes
  line: 133
- id: deleg
  code: '0x1f3200d54eed176484339e46f2ac26a43510a9bf'
  is: delegation
  target: '0xab747decdd1c51c3abea8a8c91ea4e4a089abe8e'
  says: the account's code is an EIP-7702 delegation to the verified UniversalExecutor logic
  for:
  - what
  - justification
  - action
  - evidence-3
  - whose
- id: nonce
  nonce: '0x1f3200d54eed176484339e46f2ac26a43510a9bf'
  is: 7
  says: the account's transaction nonce is 7
  for:
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1f3200d54eed176484339e46f2ac26a43510a9bf'
  is: 25021535063280
  says: the account holds 0.000025 ETH
  for:
  - evidence-3
- id: tok-usd1
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1f3200d54eed176484339e46f2ac26a43510a9bf'
  is: 47000000000000000000
  says: the account holds 47 USD1
  for:
  - evidence-3
  - notes
- id: impl
  code: '0xab747decdd1c51c3abea8a8c91ea4e4a089abe8e'
  is: contract
  bytes: 5929
  says: the delegate is a 5,929-byte contract
  for:
  - what
  - evidence-2
- id: byte-own
  bytecode: '0xab747decdd1c51c3abea8a8c91ea4e4a089abe8e'
  has: 496e76616c6964207369676e6174757265
  says: the delegate holds the revert text 'Invalid signature'
  for:
  - evidence-2
- id: byte-self
  bytecode: '0xab747decdd1c51c3abea8a8c91ea4e4a089abe8e'
  has: 496e76616c696420617574686f72697479
  says: the delegate holds the revert text 'Invalid authority'
  for:
  - evidence-2
- id: byte-rec
  bytecode: '0xab747decdd1c51c3abea8a8c91ea4e4a089abe8e'
  has: 6020604051602081039080840390855afa
  says: the delegate calls the ecrecover precompile
  for:
  - evidence-2
- id: byte-start
  bytecode: '0xab747decdd1c51c3abea8a8c91ea4e4a089abe8e'
  has: 608060405260043610610058575f3560e01c806306a41d091461006357806320
  says: the delegate's code starts with the same bytes as the verified logic
  for:
  - notes
---

## What happens

This account runs UniversalExecutor through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x74b02e949024b3cc3473215a6175de48b90c92f4#code) runs a signed batch only when ecrecover returns the account's own address.
- The [delegate's code](https://etherscan.io/address/0xab747decdd1c51c3abea8a8c91ea4e4a089abe8e#code) is the same 5,929 bytes: a signed batch requires the recovered address to be the account, and an unsigned one requires the account's own call.
- The [account](https://etherscan.io/address/0x1f3200d54eed176484339e46f2ac26a43510a9bf) delegates to this logic, has nonce 7 and holds 0.000025 ETH and 47 USD1.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 5,929 bytes of code whose hash equals the verified UniversalExecutor logic at 0x74b02e949024b3cc3473215a6175de48b90c92f4. In that logic, executeBatch(transactions, signature) requires the recovered signer to equal address(this) (line 43); executeBatch(transactions) and executeTransaction require msg.sender == address(this) (lines 53, 107). Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code neither path can run.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0xab747decdd1c51c3abea8a8c91ea4e4a089abe8e; the delegate's runtime code is 5,929 bytes and its hash equals the carded twin delegate 0x74b02e949024b3cc3473215a6175de48b90c92f4's code. The account holds 0.000025 ETH and 47 USD1 and has nonce 7.
- Accounts on this delegate: 44. This account holds the most on the delegate (by USD value, then ETH); the other 43 accounts are its copies.
- The code reading is the carded twin's (universalexecutor-de210b21-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (universalexecutor-de210b21-7702-own-key-only).
