---
id: contract-918e47a9-7702-own-key-only
format: 2
title: Leverage-helper account can no longer act if it moves to real code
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
  address: '0x918e47a9e5a0e40c47894a5c0b6cedc9faf67bc8'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x918e47a9e5a0e40c47894a5c0b6cedc9faf67bc8#code
  proxy_of: null
  copies: 1
  family: '0xc0997f96e6e55174385d89d7e2b03eb97f95a920d43a730697e2291556964449'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-255fbd77-7702-own-key-only
checks:
- id: own
  bytecode: '0xe5c067d6d8b74045e610afee612d091425045a10'
  has: 6001600160a01b03163014905081611ca156
  says: the code compares an address with ADDRESS (the account)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  selector: '0xe5c067d6d8b74045e610afee612d091425045a10'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the selector of isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xe5c067d6d8b74045e610afee612d091425045a10'
  has: 82805260015afa15611770
  says: the code makes a STATICCALL to the ecrecover precompile 0x01
  for:
  - evidence-1
- id: self
  bytecode: '0xe5c067d6d8b74045e610afee612d091425045a10'
  has: 6107f83033146120d356
  says: the code compares ADDRESS with CALLER before an action
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: deleg
  code: '0x918e47a9e5a0e40c47894a5c0b6cedc9faf67bc8'
  is: delegation
  target: '0xe5c067d6d8b74045e610afee612d091425045a10'
  says: the account's code is an EIP-7702 delegation to 0xe5c0…5a10
  for:
  - what
  - justification
  - action
  - evidence-3
- id: nonce
  nonce: '0x918e47a9e5a0e40c47894a5c0b6cedc9faf67bc8'
  is: 11
  says: the account's transaction nonce is 11
  for:
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x918e47a9e5a0e40c47894a5c0b6cedc9faf67bc8'
  is: 17752659435000
  says: the account holds 0.0000178 ETH
  for:
  - evidence-3
---

## What happens

This account runs an unverified leverage helper through an EIP-7702 delegation, which keeps working. Its actions run only when the account calls itself, and its ERC-1271 check accepts only the account's key. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0xe5c067d6d8b74045e610afee612d091425045a10#code) answers isValidSignature only when the recovered signer equals the account's own address.
- The [same code](https://etherscan.io/address/0xe5c067d6d8b74045e610afee612d091425045a10#code) runs its actions only when the caller is the account itself.
- The [account](https://etherscan.io/address/0x918e47a9e5a0e40c47894a5c0b6cedc9faf67bc8) delegates to this logic, has nonce 11 and holds 0.0000178 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to unverified logic. Its isValidSignature function calls ecrecover through the 0x01 precompile and compares the result with ADDRESS, and its actions require msg.sender == ADDRESS. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code it can no longer act.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0xe5c067d6d8b74045e610afee612d091425045a10; the delegate's runtime code is 12,829 bytes and its hash equals the carded twin delegate 0xe632ebbe86e3b46876e85de0547bdf08e460ec9d's code. The account holds 0.0000178 ETH and has nonce 11.
- Accounts on this delegate: 1. This is the only account on the delegate.
- The code reading is the carded twin's (contract-255fbd77-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (contract-255fbd77-7702-own-key-only).
