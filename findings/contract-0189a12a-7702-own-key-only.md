---
id: contract-0189a12a-7702-own-key-only
format: 2
title: Account's signed batches stop if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account moves to real code; as an EIP-7702 delegation its signatures still count.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0189a12a710bf5d100886b487459266110721955'
  code: bytecode
  code_url: https://etherscan.io/address/0x0189a12a710bf5d100886b487459266110721955#code
  copies: 35
  family: '0x2132a05e62e7d92622762e245b0a5430e7619dcc19965b8591bec456a1f98711'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x0189a12a710bf5d100886b487459266110721955'
  is: delegation
  target: '0xe4fa9f2a3373608d6180c837fa0b1ad2c90845fd'
  says: the account's code is an EIP-7702 delegation to 0xe4fa9f2a
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x0189a12a710bf5d100886b487459266110721955'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0189a12a710bf5d100886b487459266110721955'
  is: 0
  says: the account holds 0 ETH
  for:
  - evidence-3
  - what
- id: own
  bytecode: '0xe4fa9f2a3373608d6180c837fa0b1ad2c90845fd'
  has: 306001600160a01b039091160361038857
  says: the batch function compares the recovered address with ADDRESS and jumps to the revert when they differ
  for:
  - action
  - evidence-1
  - what
- id: badsig
  bytecode: '0xe4fa9f2a3373608d6180c837fa0b1ad2c90845fd'
  has: 6c626164207369676e617475726560981b
  says: the revert reason is "bad signature"
  for:
  - evidence-1
- id: ec
  bytecode: '0xe4fa9f2a3373608d6180c837fa0b1ad2c90845fd'
  has: 82805260015afa
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
- id: own1271
  bytecode: '0xe4fa9f2a3373608d6180c837fa0b1ad2c90845fd'
  has: 6001600160a01b03163014905038610a95
  says: isValidSignature(bytes32,bytes) accepts only when the recovered address is ADDRESS
  for:
  - what
- id: dispatch
  bytecode: '0xe4fa9f2a3373608d6180c837fa0b1ad2c90845fd'
  has: 63f698da251461007d57600080fd
  says: after the last known selector the dispatcher reverts, so no other function exists
  for:
  - evidence-2
  - what
  - whose
- id: junk-exec
  call: '0x0189a12a710bf5d100886b487459266110721955'
  from: '0x0189a12a710bf5d100886b487459266110721955'
  data: '0x5df4c23900000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000075bcd150000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: bad signature
  says: a batch signed by another key is refused even when the account itself calls
  for:
  - evidence-1
  - evidence-2
  - what
- id: junk-1271
  call: '0x0189a12a710bf5d100886b487459266110721955'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the ERC-1271 check refuses a signature not from the account's key
  for:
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
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0189a12a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-20: an EIP-7702 delegated account whose logic accepts only its own key;
    it locks only if the account takes that logic as real code. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the delegate's batch and isValidSignature compare the ecrecover result with ADDRESS (own, own1271 bytecode); junk-signed batch reverts \"bad signature\", junk 1271 returns 0xffffffff; delegation confirmed"
  claims: "2200c1692cd0c4d767c5ea4dbc48b44969cd59c05b9b89a6153f90c774626546"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executed: a batch and both ERC-1271 checks refuse a foreign signature; the dispatcher reverts on unknown selectors; 0 ETH read; with real code the delegate is gone and nothing runs."
  claims: "60030738201ea5ad4f12b1ccffcdb7a73988811d00851a9d834f35a76893ca70"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 35, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "6db62339f2a7debb918318ecd0ab1b85ac340cd3ca0c2e787e9abf9ac0d7c603"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. It runs a batch, or approves a signature, only when ECDSA returns the account's own address. As real code its own key would recover nothing; it holds nothing at the block.

## Evidence

- [The delegate](https://etherscan.io/address/0xe4fa9f2a3373608d6180c837fa0b1ad2c90845fd#code) runs a signed batch only when the recovered address is the account itself, else reverts with "bad signature".
- [The account](https://etherscan.io/address/0x0189a12a710bf5d100886b487459266110721955) refuses a batch or an ERC-1271 check signed by another key, and has no other function that runs calls.
- [The account](https://etherscan.io/address/0x0189a12a710bf5d100886b487459266110721955) delegates to this code, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to unverified 0xe4fa9f2a3373608d6180c837fa0b1ad2c90845fd (2,910 bytes, no proxy, no owner). Its dispatcher knows eight selectors and reverts on any other and on calldata shorter than four bytes. 0x5df4c239 takes (address,uint256,bytes)[] calls, nonce, validAfter, validUntil and a signature from any caller: it refuses a used nonce and a time outside the window, builds an EIP-712 digest over the calls hash, nonce and window with a domain holding the chain id and ADDRESS, recovers it with the ecrecover precompile (all gas forwarded) and requires the result to equal ADDRESS, else reverts with "bad signature"; then it marks the nonce used and runs the calls. isValidSignature(bytes32,bytes) returns 0x1626ba7e and isValidSignature(bytes,bytes) returns 0x20c13b0b only when the recovered address is ADDRESS, else 0xffffffff. The rest are views (supportsInterface, isNonceUsed, usedNonces, hashCalls, domainSeparator). There is no stored key, no caller gate and no ERC-1271 call to another signer. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, so every batch would revert, and EIP-3607 would stop it sending transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 35 accounts delegate to this code.
- Ruled out: funds-locked as the impact: the account holds 0 ETH and no priced tokens at the block, so liveness.
- Ruled out: a second path that runs calls without the account's signature: the dispatcher reverts on every selector it does not know, and the known ones other than 0x5df4c239 only read.
- Ruled out: another signer accepted through ERC-1271: both isValidSignature functions compare the recovered address with ADDRESS only; a junk signature returns 0xffffffff.
- Ruled out: the old rating LOW: a change that needs the account to move to real code first is a migration notice, INFORMATIONAL.
- Ruled out: copy rows: other accounts delegated to the same logic are their own accounts, and EIP-7702 accounts get no copy rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 36 -> 35, every account on the delegate at block 26,438,999 (#3670).
