---
id: contract-0e8544a7-7702-own-key-only
format: 2
title: Account's funds lock if it takes Antidrain logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-12-17
block: 26650000
contract:
  address: '0x0e8544a700b1a3f1da89ce94756da4cabccb5553'
  name: null
  project: antidrain
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x0e8544a700b1a3f1da89ce94756da4cabccb5553#code
  proxy_of: null
  copies: 28
  family: '0xbd007813545a1cfcd490d4d3b158c077add74226f45f3255df2a73ae0ec78941'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: source
sources:
- study: eip-8151-impact
  who: skylenet:T-01a287aa-6942-7241-a001-c92f756d59b4 (DeepSeek)
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-2db4625a-7702-own-key-only
checks:
- id: notice
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  lines:
  - 7
  - 9
  has: EIP-7702 rescue relay. Compromised EOAs delegate to this contract;
  says: the logic is a rescue relay for compromised accounts that delegate to it
  for:
  - what
- id: team
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 13
  has: '@custom:website https://antidrain.dev'
  says: the verified source names its team's website, antidrain.dev
  for:
  - project
- id: own
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 232
  has: if (_recover(hash, signature) == address(this)) return 0x1626ba7e;
  says: the ERC-1271 answer is yes only when the signature recovers the account itself
  for:
  - evidence-1
  - justification
  - what
- id: selfonly
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 231
  has: if (address(this) == _SELF) revert Unauthorized();
  says: isValidSignature runs only in a delegating account, never at this address
  for:
  - evidence-1
  - what
- id: ivshere
  call: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 0x
  reverts: true
  says: at this address isValidSignature reverts
  for:
  - evidence-1
- id: sigacct
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 533
  has: if (_recover(digest, signature) != account) revert InvalidSignature();
  says: rescue requires the signature to recover the account being rescued
  for:
  - evidence-2
  - what
  - justification
- id: relaydeleg
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  lines:
  - 546
  - 554
  has: valid := and(eq(first3, 0xef0100), eq(codeAddr, self))
  says: the relay accepts an account only if its code is a 23-byte EIP-7702 delegation to this address
  for:
  - evidence-2
  - what
  - justification
  - action
- id: delegcall
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 351
  has: _verifyDelegation(account);
  says: rescue checks the delegation before it recovers the signature
  for:
  - evidence-2
  - what
  - action
- id: execguard
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 406
  has: if (msg.sender != _SELF) revert Unauthorized();
  says: the account's sweep runs only when this relay calls it
  for:
  - evidence-2
  - what
  - action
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
  code: '0x0e8544a700b1a3f1da89ce94756da4cabccb5553'
  is: delegation
  target: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  says: the account's code is an EIP-7702 delegation to the logic at 0x0000…0000
  for:
  - what
  - justification
  - action
  - name
---
## What happens

This account delegates to Antidrain logic through EIP-7702, which keeps working. Antidrain's ERC-1271 answer and rescue accept only the account's own key. As real code the account's own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [Antidrain logic](https://etherscan.io/address/0x0000004a25e070e8ca902cb5d6cb7c90dfd00000#code) answers ERC-1271 yes only when the signature recovers the account itself.
- Its [rescue](https://etherscan.io/address/0x0000004a25e070e8ca902cb5d6cb7c90dfd00000#code) accepts only an account whose code is a delegation to it, and requires the account's signature.

## Reviewer notes

### Mechanism

The same code family as 0x2db4625a9ece077cb432d1a84b85b03c15721be6 (the same code), whose reviewed card (contract-2db4625a-7702-own-key-only) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,650,000 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check nonce and what rests on it (notes), because it gives FAIL: 92.
- Left out here: check usdt and what rests on it (evidence-3), because it gives FAIL: 0.
- Left out here: check usdc and what rests on it (notes), because it gives FAIL: 0.
- Left out here: check steth and what rests on it (notes), because it gives FAIL: 692093.
- Left out here: check susde and what rests on it (notes), because it gives FAIL: 0.
- Left out here: check weeth and what rests on it (notes), because it gives FAIL: 0.
- Left out here: check lbtc and what rests on it (notes), because it gives FAIL: 0.
- Left out here: check aave and what rests on it (notes), because it gives FAIL: 0.
- Left out here: check ezeth and what rests on it (notes), because it gives FAIL: 0.
- Left out here: check usd0 and what rests on it (notes), because it gives FAIL: 0.
- Left out with those parts: check logiccode.
- Left out with those parts: check recover.
- Left out with those parts: check bal.

### History

- 2026-12-18: Written by script from the reviewed card of the same code (contract-2db4625a-7702-own-key-only), by tools/copies.py; no reader has read this address.
