---
id: intdestcoin-f6ebcb5d-signed-shortcut-lost
format: 2
title: INTDESTCOIN holders with real-code accounts lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its own account to real code; both direct
  calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf6ebcb5d174c087e5af84b18060850a79052509b'
  name: INTDESTCOIN
  code: verified
  code_url: https://etherscan.io/address/0xf6ebcb5d174c087e5af84b18060850a79052509b#code
  copies: 3
  family: 83cf8711614f481aee1a3712a6426fd4
  upgradeable: 'no'
  admin: '0xbe9d5717fc272f37121b5d5caebcbdd1ee0dabfa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and signed delegation stop once their account takes real code; approve and delegate
  still work by direct call.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf6ebcb5d174c087e5af84b18060850a79052509b'
  file: INTDESTCOIN.sol
  line: 1023
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xf6ebcb5d174c087e5af84b18060850a79052509b'
  file: INTDESTCOIN.sol
  line: 1024
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to equal the holder named in the call
  for:
  - evidence-1
  - what
- id: delegatebysig-recover
  source: '0xf6ebcb5d174c087e5af84b18060850a79052509b'
  file: INTDESTCOIN.sol
  line: 1113
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers its signer with ECDSA too
  for:
  - action
  - evidence-2
  - what
- id: delegatebysig-match
  source: '0xf6ebcb5d174c087e5af84b18060850a79052509b'
  file: INTDESTCOIN.sol
  lines:
  - 1119
  - 1120
  has: 'require(nonce == _useNonce(signer), "ERC20Votes: invalid nonce"); _delegate(signer, delegatee);'
  says: delegateBySig checks the signer's nonce and delegates the votes of the address it recovered
  for:
  - evidence-2
  - what
- id: approve-direct
  source: '0xf6ebcb5d174c087e5af84b18060850a79052509b'
  file: INTDESTCOIN.sol
  lines:
  - 826
  - 830
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount); return true; }
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct
  source: '0xf6ebcb5d174c087e5af84b18060850a79052509b'
  file: INTDESTCOIN.sol
  lines:
  - 1100
  - 1102
  has: function delegate(address delegatee) public virtual override { _delegate(_msgSender(), delegatee); }
  says: delegate sets the caller's own voting delegate with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0xf6ebcb5d174c087e5af84b18060850a79052509b'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xf6ebcb5d174c087e5af84b18060850a79052509b'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xf6ebcb5d174c087e5af84b18060850a79052509b'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: owner
  call: '0xf6ebcb5d174c087e5af84b18060850a79052509b'
  fn: owner()(address)
  is: '0xbe9d5717fc272f37121b5d5caebcbdd1ee0dabfa'
  says: the token's owner is that account
  for:
  - what
- id: owner-balance
  call: '0xf6ebcb5d174c087e5af84b18060850a79052509b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbe9d5717fc272f37121b5d5caebcbdd1ee0dabfa'
  is: '10000000000000000000000000000'
  says: the token's owner account holds the token's whole supply
  for:
  - what
- id: paused
  call: '0xf6ebcb5d174c087e5af84b18060850a79052509b'
  fn: paused()(bool)
  is: false
  says: the token is not paused at this block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xf6ebcb5d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INTDESTCOIN, a live OpenZeppelin ERC20Permit + ERC20Votes token: its permit and delegateBySig
    recover with raw ecrecover and no ERC-1271 fallback or code-size branch, so a holder whose account takes real
    code loses both signed paths while direct approve and delegate keep working; an EIP-7702 delegation still recovers.
    PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice. Live: the whole 10B supply
    sits at the token''s owner account (read at the block), unpaused, so the notice lands there first. The row''s
    90-day figure had no study leads behind it and the card claims no activity; no project could be verified from
    source or chain, so project stays empty. Author and refuter agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks re-ran ok at block 26438999 and the source matches: permit and delegateBySig recover with ECDSA only, approve and delegate stay direct; PQ-19 fits, no duplicate filed."
  claims: "15f88d4ca15577b0685c15ceeb26bf1e44a0bf14ba8a18acb19ddd66f75b4ae6"
related: []
---

## What happens

A holder approves a spender by signed permit or a direct approve call. A holder sets its voting delegate with a signed delegateBySig or a direct delegate call. Its owner account holds the whole supply. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf6ebcb5d174c087e5af84b18060850a79052509b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0xf6ebcb5d174c087e5af84b18060850a79052509b#code) recovers the signer the same way and delegates the votes of the address it recovers.
- [approve and delegate](https://etherscan.io/address/0xf6ebcb5d174c087e5af84b18060850a79052509b#code) set the caller's own allowance or delegate without a signature.

## Reviewer notes

### Mechanism

permit (line 1008) builds its EIP-712 digest and recovers the signer with ECDSA.recover (line 1023); the recovered address must equal the owner the call names (line 1024) before the allowance is set. delegateBySig (line 1104) recovers the same way (line 1113), checks the signer's nonce (line 1119) and delegates the votes of the address it recovered (line 1120). approve (lines 826-830) and delegate (lines 1100-1102) act on the caller with no signature. The runtime code holds neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) and the source has no branch that asks the holder's account, so a signer whose account has real code is never consulted. Under EIP-8151 the recovery returns no address for such an account, so permit and delegateBySig revert with "ECDSA: invalid signature"; an account holding an EIP-7702 delegation still recovers. The token's whole supply sits with its owner account, so the signed paths serve that account today and whoever it transfers to later.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the runtime code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: the only recoveries in the verified source are permit (line 1023) and delegateBySig (line 1113); every other ECDSA use is the library itself.
- Ruled out: an unused or retired token: totalSupply() at this address is 10,000,000,000 tokens and the owner account holds all of it.
- Ruled out: a closed path: paused() is false at this block, so the token runs and both signed paths are reachable today.
- Ruled out: a rated finding instead of a notice: each signed path is checked in the same call that uses it, and no party holds a signature this contract checks later, so a migrated signer cannot void anything another party already relied on.
- Ruled out: a gas failure with nobody migrating: the recoveries run through Solidity's ecrecover builtin, which forwards all remaining gas to the precompile, and the study's replay record holds no transaction of this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
