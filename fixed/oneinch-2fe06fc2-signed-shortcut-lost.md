---
id: oneinch-2fe06fc2-signed-shortcut-lost
format: 2
title: Permit stops for holders with real code on a second 1INCH-named token
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fe06fc2308159d0b0d1f89777fa783bc031e873'
  name: OneInch
  code: verified
  code_url: https://etherscan.io/address/0x2fe06fc2308159d0b0d1f89777fa783bc031e873#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf4c8916a6e722b52415c1866edc3cb09e15671ef'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to set allowances with approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x2fe06fc2308159d0b0d1f89777fa783bc031e873'
  fn: name()(string)
  is: 1INCH Token
  says: the token at this address calls itself 1INCH Token
  for:
  - what
- id: main-1inch
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: name()(string)
  is: 1INCH Token
  says: the main 1INCH token at another address has the same name
  for:
  - what
- id: supply
  call: '0x2fe06fc2308159d0b0d1f89777fa783bc031e873'
  fn: totalSupply()(uint256)
  is: '1500000000000000000000000000'
  says: the supply is 1.5 billion tokens
  for:
  - what
- id: owner
  call: '0x2fe06fc2308159d0b0d1f89777fa783bc031e873'
  fn: owner()(address)
  is: '0xf4c8916a6e722b52415c1866edc3cb09e15671ef'
  says: the owner is 0xf4c8...71ef
  for:
  - what
- id: owner-balance
  call: '0x2fe06fc2308159d0b0d1f89777fa783bc031e873'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf4c8916a6e722b52415c1866edc3cb09e15671ef'
  is: '1500000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
- id: owner-code
  code: '0xf4c8916a6e722b52415c1866edc3cb09e15671ef'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, which still recovers
  for:
  - notes
- id: no-proxy
  storage: '0x2fe06fc2308159d0b0d1f89777fa783bc031e873'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: permit-body
  source: '0x2fe06fc2308159d0b0d1f89777fa783bc031e873'
  file: .sol
  line: 1012
  has: function permit(address owner, address spender, uint256 value, uint256 deadline
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2fe06fc2308159d0b0d1f89777fa783bc031e873'
  file: .sol
  line: 1029
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x2fe06fc2308159d0b0d1f89777fa783bc031e873'
  file: .sol
  line: 1030
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2fe06fc2308159d0b0d1f89777fa783bc031e873'
  file: .sol
  line: 851
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve-body
  source: '0x2fe06fc2308159d0b0d1f89777fa783bc031e873'
  file: .sol
  lines:
  - 400
  - 401
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2fe06fc2308159d0b0d1f89777fa783bc031e873'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x2fe06fc2308159d0b0d1f89777fa783bc031e873'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-2fe06fc21, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A second token named ''1INCH Token'', not the 1inch token at 0x1111: permit is ECDSA only, approve
    stays open: PQ-19 INFORMATIONAL notice. The owner holds the whole supply at the block and can mint more. Refuter
    agreed; the reader made no correction.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (.sol:1012-1033) requires ECDSA.recover == owner with only deadline and nonce guards, approve (400-401) stays direct; no 1271 selector; name, supply, owner reads pass"
  claims: "b54097e9014eebe98d6ba4ab4810a01b05e7b1dac1fa94ec4721d669f14bbab9"
related: []
---

## What happens

This token is named 1INCH Token but is not the main 1INCH token; its owner's account holds the whole supply. A holder can set an allowance with permit, an ECDSA signature, or by calling approve. Permit stops for a holder whose account takes real code; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2fe06fc2308159d0b0d1f89777fa783bc031e873#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the caller's allowance directly.

## Reviewer notes

### Mechanism

permit (line 1012) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 1029, which calls ecrecover on line 851 and rejects a zero result) and requires it to equal the holder (line 1030) before setting the allowance. No guard besides the deadline argument and the nonce. approve (lines 400-401) sets the caller's own allowance with no signature. The code has no ERC-1271 selector, so a holder with real code is never asked. At the block the owner (an EOA with an EIP-7702 delegation, which still recovers) holds the whole 1.5 billion supply and can mint more with mint (line 1067), which takes no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or clone running this code: the EIP-1967 implementation slot is empty and the study's run table lists no proxy, copy or 7702 account running it.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: another signed function: ECDSA.recover is called only in permit (line 1029); mint, burn, transfer and approve take no signature.
- Ruled out: a break with nobody migrating: permit forwards all gas to the precompile through Solidity's ecrecover, so no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
