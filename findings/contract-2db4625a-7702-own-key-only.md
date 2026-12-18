---
id: contract-2db4625a-7702-own-key-only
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
  address: '0x2db4625a9ece077cb432d1a84b85b03c15721be6'
  name: null
  project: antidrain
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x0000004a25e070e8ca902cb5d6cb7c90dfd00000#code
  proxy_of: null
  copies: 28
  family: '0xbd007813545a1cfcd490d4d3b158c077add74226f45f3255df2a73ae0ec78941'
  upgradeable: null
  admin: null
value:
  usd: 1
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
reviews:
- who: "skylenet:T-01a287aa-6942-7241-a001-c92f756d59b4, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that re-ran at the block: the account's code is a 23-byte delegation to Antidrain; its ERC-1271 answer and rescue accept only the account's own key; the account holds $1 of priced tokens; as real code its own key recovers nothing and EIP-3607 stops it sending, so its funds lock. Candidate with no open question."
  claims: "fdeab549a72bfebfa3c2554985f777a88c5e260bd037e65fe4d31a84b8cdd742"
related: []
checks:
- id: logiccode
  code: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  is: contract
  says: the address holds real contract code, the Antidrain logic
  for:
  - notes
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
  - notes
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
- id: recover
  source: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  file: Antidrain.sol
  line: 717
  has: return ecrecover(hash, v, r, s);
  says: the recovery is the plain ecrecover builtin, with all remaining gas
  for:
  - notes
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
  code: '0x2db4625a9ece077cb432d1a84b85b03c15721be6'
  is: delegation
  target: '0x0000004a25e070e8ca902cb5d6cb7c90dfd00000'
  says: the account's code is an EIP-7702 delegation to the logic at 0x0000…0000
  for:
  - what
  - justification
  - action
  - evidence-3
  - name
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2db4625a9ece077cb432d1a84b85b03c15721be6'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: nonce
  nonce: '0x2db4625a9ece077cb432d1a84b85b03c15721be6'
  is: 1226
  says: the account has a nonce of 1226
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2db4625a9ece077cb432d1a84b85b03c15721be6'
  is: '100000'
  says: the account holds 0.1 USDT
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2db4625a9ece077cb432d1a84b85b03c15721be6'
  is: '99582'
  says: the account holds 0.099582 USDC
  for:
  - notes
- id: steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2db4625a9ece077cb432d1a84b85b03c15721be6'
  is: '1'
  says: the account holds 0.000000000000000001 stETH
  for:
  - notes
- id: susde
  call: '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2db4625a9ece077cb432d1a84b85b03c15721be6'
  is: '100000000000000000'
  says: the account holds 0.1 sUSDe
  for:
  - notes
- id: weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2db4625a9ece077cb432d1a84b85b03c15721be6'
  is: '140000000000000'
  says: the account holds 0.00014 weETH
  for:
  - notes
- id: lbtc
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2db4625a9ece077cb432d1a84b85b03c15721be6'
  is: '54'
  says: the account holds 0.00000054 LBTC
  for:
  - notes
- id: aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2db4625a9ece077cb432d1a84b85b03c15721be6'
  is: '220898008544079'
  says: the account holds 0.000220898008544079 AAVE
  for:
  - notes
- id: ezeth
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2db4625a9ece077cb432d1a84b85b03c15721be6'
  is: '17431800474568'
  says: the account holds 0.000017431800474568 ezETH
  for:
  - notes
- id: usd0
  call: '0x73a15fed60bf67631dc6cd7bc5b6e8da8190acf5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2db4625a9ece077cb432d1a84b85b03c15721be6'
  is: '200000000000000000'
  says: the account holds 0.2 USD0
  for:
  - notes
---
## What happens

This account delegates to Antidrain logic through EIP-7702, which keeps working. Antidrain's ERC-1271 answer and rescue accept only the account's own key. As real code the account's own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [Antidrain logic](https://etherscan.io/address/0x0000004a25e070e8ca902cb5d6cb7c90dfd00000#code) answers ERC-1271 yes only when the signature recovers the account itself.
- Its [rescue](https://etherscan.io/address/0x0000004a25e070e8ca902cb5d6cb7c90dfd00000#code) accepts only an account whose code is a delegation to it, and requires the account's signature.
- The [account](https://etherscan.io/address/0x2db4625a9ece077cb432d1a84b85b03c15721be6) delegates to this logic and holds $1 of priced tokens, including 0.1 USDT.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 delegation to Antidrain at 0x0000004a25e070e8ca902cb5d6cb7c90dfd00000 (verified). Antidrain is a rescue relay for compromised accounts: moveERC20 and rescue require the account's code to be a 23-byte delegation to this address (lines 546-554) and the signature to recover the account (line 533); isValidSignature returns 0x1626ba7e only when ecrecover recovers address(this) (line 232) and reverts at the logic address itself (line 231). As a delegation address(this) is the account and ecrecover still returns it under EIP-8151; an account that took this logic as real code would get nothing back from ecrecover and EIP-3607 stops it sending, so its funds lock. There is no stored key and no ERC-1271 branch for another signer.

### Checks

Header facts read at block 26,650,000 by tools/new_finding.py: the account's code is a 23-byte delegation to Antidrain; value $1 (0 ETH and nine priced tokens); nonce 1,226. The logic's source checks and the call check were re-run at the block. The study's delegate scan lists 28 accounts delegated to this logic at the block; this card is the one holding the most and the other 27 are its copies. Ruled out: a stored key or another ERC-1271 path (isValidSignature compares only with address(this)); a direct unsigned path (executeRescue and executeMoveERC20 accept only this relay, lines 406 and 378, and the relay checks the delegation and signature); a fixed gas amount (recover calls ecrecover with all remaining gas, line 717).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: re-filed on this delegating account from the delegate-logic card (task #3490); scaffolded at block 26,650,000.
