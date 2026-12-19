---
id: saunatoken-ca786824-signed-shortcut-lost
format: 2
title: 'Unminted SAUNA: holders whose accounts take real code lose delegateBySig'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; delegate stays, and no tokens exist today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  name: SaunaToken
  code: verified
  code_url: https://etherscan.io/address/0xca786824adafec4315ec5b5e5b52d0b305bc8536#code
  copies: 2
  family: 37f34c1e07defd2c6e001cab97fc95ec
  upgradeable: 'no'
  admin: '0x610acc5525d4d170dd8ad8b7ba9b6af5c4b083de'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If SAUNA is ever minted, tell holders to call delegate themselves, not sign, once their accounts take real
  code.
evidence_level: source
checks:
- id: name
  call: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  fn: name()(string)
  is: SaunaToken
  says: the token's name is SaunaToken
  for:
  - what
- id: symbol
  call: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  fn: symbol()(string)
  is: SAUNA
  says: the token's symbol is SAUNA
  for:
  - what
- id: supply
  call: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'the supply is 0: no tokens exist at the block'
  for:
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  fn: owner()(address)
  is: '0x610acc5525d4d170dd8ad8b7ba9b6af5c4b083de'
  says: the owner is 0x610acc55...
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0x610acc5525d4d170dd8ad8b7ba9b6af5c4b083de'
  is: empty
  says: the owner account has no code
  for:
  - evidence-3
  - what
- id: mint-src
  source: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  file: SaunaToken.sol
  lines:
  - 1124
  - 1127
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: mint creates tokens and is owner-only
  for:
  - evidence-3
  - what
- id: only-owner
  source: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  file: SaunaToken.sol
  line: 778
  has: 'require(_owner == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner admits only the stored owner
  for:
  - evidence-3
  - what
- id: mint-ok
  call: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  fn: mint(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000123'
  - '1'
  from: '0x610acc5525d4d170dd8ad8b7ba9b6af5c4b083de'
  is: ''
  says: a mint from the owner succeeds at the block
  for:
  - evidence-3
  - what
- id: mint-other
  call: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  fn: mint(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000123'
  - '1'
  from: '0x0000000000000000000000000000000000000123'
  reverts_with: 'Ownable: caller is not the owner'
  says: a mint from any other account reverts
  for:
  - what
- id: sig-src
  source: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  file: SaunaToken.sol
  lines:
  - 1194
  - 1236
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates the votes of the recovered signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  file: SaunaToken.sol
  line: 1230
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover and all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  file: SaunaToken.sol
  line: 1231
  has: 'require(signatory != address(0), "SAUNA::delegateBySig: invalid signature");'
  says: a zero recovery reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-call
  call: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000000b291fafc51b35e3ed5982f439270da1a47006a99f17e412de14e7443165321ae3982ca8db2fb8d2bc9d6d8d23715f5ffae76894aaf81d24ef2a20358840002d1'
  reverts_with: 'SAUNA::delegateBySig: invalid signature'
  says: a signature that recovers zero reverts at the block
  for:
  - action
  - evidence-1
  - what
- id: sig-ok
  call: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bb291fafc51b35e3ed5982f439270da1a47006a99f17e412de14e7443165321ae3982ca8db2fb8d2bc9d6d8d23715f5ffae76894aaf81d24ef2a20358840002d1'
  from: '0x0000000000000000000000000000000000000123'
  is: 0x
  says: 'a delegateBySig signed by a fresh key succeeds at the block: the signed path is open'
  for:
  - evidence-1
  - what
- id: delegate-src
  source: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  file: SaunaToken.sol
  lines:
  - 1181
  - 1183
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-ok
  call: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x0000000000000000000000000000000000000123'
  is: ''
  says: a direct delegate call succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0xca786824adafec4315ec5b5e5b52d0b305bc8536'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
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
- who: r-ca786824, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SaunaToken (SAUNA) 0xca786824: delegateBySig recovers the signer with ecrecover using all remaining
    gas, reverts on a zero result, then delegates that signer''s votes. delegate() does the same act for msg.sender
    directly. Neither ERC-1271 selector is in the code. At block 26438999 totalSupply is 0 and the owner 0x610acc55
    is an account with no code; an eth_call shows it can still mint (onlyOwner). A fresh-key delegateBySig and a
    direct delegate call both succeed in eth_call. Dormant but live: INFORMATIONAL PQ-19 notice. Holders whose accounts
    take real code lose only the signed path; an EIP-7702 delegation still recovers. whose=null because nobody holds
    any tokens. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm live delegateBySig, zero-recovery rejection, surviving direct delegate, zero supply and available owner minting; PQ-19 fits and no duplicate is listed."
  claims: "91480b268f83d098ebc2c8e9ed3f4898fc0e41ffcbeafaaa90de6a280a49febd"
related: []
---

## What happens

The SaunaToken (SAUNA) has a supply of 0; its owner, an account without code, can mint, and a holder could then delegate votes by signature or by a direct call. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xca786824adafec4315ec5b5e5b52d0b305bc8536#code) delegates the votes of the address ecrecover returns and reverts when it returns zero.
- [delegate](https://etherscan.io/address/0xca786824adafec4315ec5b5e5b52d0b305bc8536#code) delegates the caller's own votes with no signature.
- [The token](https://etherscan.io/address/0xca786824adafec4315ec5b5e5b52d0b305bc8536#readContract) has a supply of 0; its owner 0x610acc55 can mint.

## Reviewer notes

### Mechanism

delegateBySig (lines 1194-1236) builds the EIP-712 digest from the delegatee, nonce and expiry, calls ecrecover with all remaining gas (line 1230), requires a non-zero result (line 1231), uses and bumps that address's nonce, checks the expiry and calls _delegate for the recovered address. delegate (lines 1181-1183) calls _delegate for msg.sender with the same effect. Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so its signatures revert with "invalid signature"; an EIP-7702 delegated account still recovers. The code holds neither isValidSignature selector. At the block totalSupply is 0, so no votes exist to delegate; mint (lines 1124-1127) is onlyOwner, and owner() is 0x610acc55..., an account with no code that can still mint, as an eth_call from it shows.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and delegateBySig has no code-size branch.
- Ruled out: a closed path: a delegateBySig signed by a fresh key succeeds in an eth_call at the block, and the owner can still mint.
- Ruled out: unused implementation code: this address answers name(), symbol() and owner() from its own storage, so it is a standalone token in use as itself, not code run only behind a proxy.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and a delegation signature escrows nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
