---
id: contract-c14db08a-7702-own-key-only
format: 2
title: This account's logic accepts only its own key, so real code would lock it
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder gives the account this logic as real code; the delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc14db08a71928e14aff08de1d662680ebce60d95'
  code: bytecode
  code_url: https://etherscan.io/address/0xc14db08a71928e14aff08de1d662680ebce60d95#code
  copies: 1
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the ETH, USDT and USDC out before giving this account real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xc14db08a71928e14aff08de1d662680ebce60d95'
  is: delegation
  target: '0x9cabf48196f6d966e02d0173445b0a7a5f59a67f'
  says: the account holds an EIP-7702 delegation to the logic
  for:
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xc14db08a71928e14aff08de1d662680ebce60d95'
  is: 808
  says: the account's key has sent 808 transactions, so a person holds it
  for:
  - whose
- id: ecrecover
  bytecode: '0x9cabf48196f6d966e02d0173445b0a7a5f59a67f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: self-sig
  bytecode: '0x9cabf48196f6d966e02d0173445b0a7a5f59a67f'
  has: 6001600160a01b0381163014
  says: the recovered address is compared with the address the code runs at
  for:
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x9cabf48196f6d966e02d0173445b0a7a5f59a67f'
  has: 630b135d3f60e11b
  says: on a match the logic returns the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
  - justification
  - what
- id: sel-1271
  selector: '0x9cabf48196f6d966e02d0173445b0a7a5f59a67f'
  fn: isValidSignature(bytes32,bytes)
  says: the logic answers ERC-1271 isValidSignature
  for:
  - evidence-1
- id: self-call
  bytecode: '0x9cabf48196f6d966e02d0173445b0a7a5f59a67f'
  has: 3330146103ed57
  says: execute continues only when the caller is the account itself
  for:
  - action
  - evidence-2
  - what
- id: no-storage
  bytecode: '0x9cabf48196f6d966e02d0173445b0a7a5f59a67f'
  has: '54'
  absent: true
  says: the logic has no SLOAD byte, so it keeps no stored key
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc14db08a71928e14aff08de1d662680ebce60d95'
  is: 39929865130415
  says: the account holds about 0.00004 ETH
  for:
  - action
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc14db08a71928e14aff08de1d662680ebce60d95'
  is: 882163
  says: the account holds 0.88 USDT
  for:
  - action
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc14db08a71928e14aff08de1d662680ebce60d95'
  is: 98196
  says: the account holds 0.098 USDC
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c14db08a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-20), candidate (bytecode only): the account (808 transactions sent) delegates
    by EIP-7702 to logic 0x9cabf481, whose isValidSignature accepts only a signature recovering to the account itself
    and whose one fund-moving function needs a self-call; the logic reads no storage. With this logic as real code
    its ~$1 would lock; the delegation keeps working. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: the delegated logic's isValidSignature accepts only signatures recovering to the account, its fund-moving function needs a self-call, and the account holds what real code would lock. PQ-20 at INFORMATIONAL with funds-locked impact, candidate on bytecode evidence."
  claims: "1fc190edc1e62db87e655d7c9c06739607b1343089644d430eeae45bdc191265"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegated logic answers isValidSignature only when the recovered address equals the account itself. All 11 checks re-ran ok on the node at block 26,438,999."
  claims: "8f694b8f17ffaaa4ff0d0f69b3b7f450b358b7a1b1999a22bc9054838a4e0d98"
related: []
---

## What happens

This account's EIP-7702 logic signs for it only when a signature recovers to the account's own address. It moves funds only by calling itself, and keeps no other key. If the account takes this logic as real code, its signatures stop counting and its ETH, USDT and USDC are locked.

## Evidence

- The [delegated logic](https://etherscan.io/address/0x9cabf48196f6d966e02d0173445b0a7a5f59a67f#code) answers isValidSignature only when the recovered address equals the account itself.
- Its only function that moves funds (selector 0xdb190ea1) reverts unless the caller is the account itself ([logic code](https://etherscan.io/address/0x9cabf48196f6d966e02d0173445b0a7a5f59a67f#code)).

## Reviewer notes

### Mechanism

The account (nonce 808) holds a 23-byte EIP-7702 delegation to 0x9cabf481 (2,204 bytes, unverified). isValidSignature(bytes32,bytes) (0x1626ba7e) takes a 65-byte signature, calls the ecrecover precompile with all gas (offset 0x352-0x368), and returns the magic value 0x1626ba7e only if the recovered address is non-zero and equals ADDRESS (0x385-0x3a3); otherwise 0xffffffff. Selector 0xdb190ea1 (name unknown; arguments address, uint256, bytes, uint256) reverts with NotSelf unless CALLER == ADDRESS (0x3ce-0x3d4), then calls the target with value and data and optionally pays a tip to COINBASE. The other selectors are token receiver hooks and supportsInterface. The code holds no 0x54 byte, so it reads no storage: no stored key, owner or guardian. Under EIP-8151 a delegated account still recovers, so nothing breaks today. If the account took this logic as real code, the recovery of its own key would return nothing, isValidSignature would fail, EIP-3607 would stop its transactions, and 0xdb190ea1 could not be reached.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-4337 path: validateUserOp (0x19822f7c) is absent from the logic.
- Ruled out: a stored or second key: the logic has no SLOAD (no 0x54 byte in its code).
- Ruled out: a break with nobody migrating: the recovery gets all gas and the account is a delegation, which EIP-8151 still recovers.
- Ruled out: the old note calls the logic removed: it holds 2,204 bytes of code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
