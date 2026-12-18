---
id: contract-7876fef9-7702-own-key-only
format: 2
title: Account's own-key-only logic locks its funds if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x7876fef947958dd98d836fe1f592c4e7db782b68"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7876fef947958dd98d836fe1f592c4e7db782b68#code
  proxy_of:
  copies: 10
  family: '0x4093c558b37114ac9389947bacf5a27de02363b94d85132344dc8586a55ecc0a'
  upgradeable:
  admin:
value:
  usd: 805
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x7876fef947958dd98d836fe1f592c4e7db782b68'
  is: delegation
  target: '0x34bda329c6718d03ad3c423a03b20a23e4c4d95b'
  says: the account's code is an EIP-7702 delegation to unverified account logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x7876fef947958dd98d836fe1f592c4e7db782b68'
  is: 12
  says: 'the account''s transaction nonce is 12: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7876fef947958dd98d836fe1f592c4e7db782b68'
  is: '562456229117408692'
  says: the account holds 0.562 ETH
  for:
  - evidence-3
- id: sel-exec
  selector: '0x34bda329c6718d03ad3c423a03b20a23e4c4d95b'
  fn: execute(bytes,bytes)
  says: the logic has the signed execute(bytes,bytes) entry
  for:
  - what
- id: sel-2
  bytecode: '0x34bda329c6718d03ad3c423a03b20a23e4c4d95b'
  has: 63dda39d6a14
  says: the dispatcher compares the call's selector with 0xdda39d6a, another signed entry
  for:
  - notes
- id: sel-3
  bytecode: '0x34bda329c6718d03ad3c423a03b20a23e4c4d95b'
  has: 63653ce02114
  says: the dispatcher compares the call's selector with 0x653ce021, another signed entry
  for:
  - notes
- id: keep
  bytecode: '0x34bda329c6718d03ad3c423a03b20a23e4c4d95b'
  has: 306001600160a01b0316610cd4
  says: ADDRESS, masked to 20 bytes, is kept for the code at 0x0cd4 before the signature routine runs
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x34bda329c6718d03ad3c423a03b20a23e4c4d95b'
  has: 5b6001600160a01b031614610cfa576040516282b42960e81b
  says: at 0x0cd4 the routine's result is compared (EQ) with the kept value; otherwise the call reverts with error 0x82b42900
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0x34bda329c6718d03ad3c423a03b20a23e4c4d95b'
  has: 5b3330146109d4576040516282b42960e81b
  says: a gate requires CALLER to equal ADDRESS, else error 0x82b42900
  for:
  - evidence-2
  - what
- id: zero-caller
  bytecode: '0x34bda329c6718d03ad3c423a03b20a23e4c4d95b'
  has: 507f00000000000000000000000000000000000000000000000000000000000000006001600160a01b03161580159061053c57
  says: the alternative caller is pushed as a 32-byte zero, and the branch tests whether it is zero
  for:
  - evidence-2
- id: no-1271
  selector: '0x34bda329c6718d03ad3c423a03b20a23e4c4d95b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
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
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account delegates to account logic that runs a signed call only when the signature recovers the account itself; its other entries need the account to call itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [logic](https://etherscan.io/address/0x34bda329c6718d03ad3c423a03b20a23e4c4d95b#code) (unverified) compares the recovered signer with the address the code runs at, and reverts otherwise.
- Its batch, sweep and nonce entries run only when the [account](https://etherscan.io/address/0x7876fef947958dd98d836fe1f592c4e7db782b68) calls itself; a second allowed caller is set to zero in this build.
- The [account](https://etherscan.io/address/0x7876fef947958dd98d836fe1f592c4e7db782b68) delegates to this logic, has nonce 12 and holds 0.562 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x34bda329 (unverified, 12,165 bytes). Three signed entries (execute(bytes,bytes) 0x1f6a1eb9, 0xdda39d6a, 0x653ce021) keep ADDRESS (pc 0x0c8c, 0x0e42, 0x19a1), call the signature routine (ecrecover at pc 0x2197) and compare its result with ADDRESS (EQ at 0x0cde, 0x0e94, 0x19f3), else Unauthorized (0x82b42900). sweep, executeBatch and the nonce setters require CALLER == ADDRESS (pc 0x09b7, 0x0a0c), or CALLER == an immutable AUTHORIZED_CALLER that is zero in this build (PUSH32 0 at pc 0x04dd and 0x0519), so that branch cannot pass. No stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 10 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x34bda329c6718d03ad3c423a03b20a23e4c4d95b)
- the delegate 0x34bda329c6718d03ad3c423a03b20a23e4c4d95b is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x7876fef947958dd98d836fe1f592c4e7db782b68: not verified
- Sourcify/Blockscout/Routescan for 0x34bda329c6718d03ad3c423a03b20a23e4c4d95b: not verified
- value at block 26,650,000: 0.56 ETH + 0 priced tokens = $805
- Read: the disassembly of the delegate's runtime code at block 26,650,000; the three signed comparisons share one shape (kept ADDRESS, routine, EQ, revert 0x82b42900).
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent.
- Ruled out: the AUTHORIZED_CALLER branch: its immutable is pushed as zero, and CALLER is never zero.
- Copies: 10 accounts delegate to 0x34bda329c6718d03ad3c423a03b20a23e4c4d95b at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The names of the signed entries 0xdda39d6a and 0x653ce021 are not known; their comparisons were read, not what they do.
