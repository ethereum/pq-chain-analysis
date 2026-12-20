---
id: contract-283c48b4-7702-own-key-only
format: 2
title: This account's signatures stop counting if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account's key holder gives it real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x283c48b40c12431f4ce779c343bb60f876b969a2'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/0x1e9facf34cf4714fddf51f7954e48d5f9aa3243d530d5585ddaab30c6dc736ee.sol
  proxy_of: null
  copies: 1
  family: '0x13e0bf1afc1c58fdfab0acfd802f2ee0f19aed6a23abe17b82da9d5d428bfccb'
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
action: Keep the EIP-7702 delegation, or move to logic that accepts another key, before giving this account real
  code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: account is 0xef0100+delegate; delegate code byte-identical to twin contract-4063d5c9-7702-own-key-only (confirmed); all checks re-run ok; one card per delegate"
  claims: "b4d8c3f23dbb87260ff78c229ce423b556b66a2df3ca1432eda6ad4ffbf4e1a8"
related:
- contract-4063d5c9-7702-own-key-only
checks:
- id: erc1271
  selector: '0x44818f5e4a55316b1fef10339435af48e1b518d1'
  fn: isValidSignature(bytes32,bytes)
  says: the delegate code has the ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x44818f5e4a55316b1fef10339435af48e1b518d1'
  has: 60015afa15
  says: the delegate code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: self-compare
  bytecode: '0x44818f5e4a55316b1fef10339435af48e1b518d1'
  has: 159081611cf2575b5015611ce2576020630b135d3f60e11b5b6040516001600160e01b03199091168152f35b60206001600160e01b0319611ccf565b6001600160a01b03163014
  says: isValidSignature returns 0x1626ba7e only when the recovered address equals ADDRESS, else 0xffffffff
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deleg
  code: '0x283c48b40c12431f4ce779c343bb60f876b969a2'
  is: delegation
  target: '0x44818f5e4a55316b1fef10339435af48e1b518d1'
  says: the account's code is an EIP-7702 delegation to 0x4481…18d1
  for:
  - what
  - justification
  - action
  - evidence-2
- id: nonce
  nonce: '0x283c48b40c12431f4ce779c343bb60f876b969a2'
  is: 11
  says: the account's transaction nonce is 11
  for:
  - evidence-2
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x283c48b40c12431f4ce779c343bb60f876b969a2'
  is: 5535297894000
  says: the account holds 0.00000554 ETH
  for:
  - evidence-2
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
---

## What happens

This account delegates to code that answers other contracts' signature checks (ERC-1271) only when the signature recovers to the account itself. As an EIP-7702 delegation it keeps working; if the account takes this logic as real code, its signatures stop counting.

## Evidence

- The [delegate code](https://etherscan.io/address/0x44818f5e4a55316b1fef10339435af48e1b518d1#code) returns the ERC-1271 magic value only when the recovered address equals the account's own address.
- The [account](https://etherscan.io/address/0x283c48b40c12431f4ce779c343bb60f876b969a2) delegates to this logic, has nonce 11 and holds 0.00000554 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to unverified logic that implements ERC-1271 isValidSignature. The function calls the ecrecover precompile (address 1) with all remaining gas, compares the recovered address with ADDRESS, and returns 0x1626ba7e only on a match, else 0xffffffff. Under EIP-8151 a recovery of an address with real code returns nothing, so as real code the account's signatures stop counting.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0x44818f5e4a55316b1fef10339435af48e1b518d1; the delegate's runtime code is 12,858 bytes and its hash equals the carded twin delegate 0xa25230ed5172346a9b9e00b13ce3f860d661a127's code. The account holds 0.00000554 ETH and has nonce 11.
- Accounts on this delegate: 1. This is the only account on the delegate.
- The code reading is the carded twin's (contract-4063d5c9-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (contract-4063d5c9-7702-own-key-only).
- 2026-12-19: confirmed by a second reader (#3769): account code is 0xef0100 + the delegate, the delegate's runtime code is byte-identical to the twin's, the twin is a confirmed card, no other card names this delegate, and the account sent or received transactions in the 90 days to block 26,664,000.
