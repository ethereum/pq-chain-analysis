---
id: yieldtoken-09bbfaa4-signed-shortcut-lost
format: 2
title: Napier StETH yield token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  name: YieldToken
  project: napier-finance
  code: verified
  code_url: https://etherscan.io/address/0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  source: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 49
  has: function permit(
  says: the token has an EIP-2612 permit
  for:
  - what
- id: deadline
  source: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 58
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit reverts only past the signed deadline, with no pause or flag
  for:
  - what
- id: ecrecover
  source: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with the ecrecover precompile, and a zero result is an invalid signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  file: src/YieldToken.sol
  lines:
  - 77
  - 79
  has: return super.transfer(to, amount);
  says: holders move their own balances
  for:
  - whose
- id: supply
  call: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  fn: totalSupply()(uint256)
  is: '39159727851961660181'
  says: holders hold yield tokens at the block
  for:
  - what
  - whose
- id: zero
  call: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: none of the supply sits at the zero address, so holders hold it
  for:
  - what
  - whose
- id: maturity
  call: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  fn: maturity()(uint256)
  is: '1735541589'
  says: the series matured at timestamp 1735541589, before the block
  for:
  - what
- id: napier-name
  call: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  fn: name()(string)
  is: Napier Yield Token Napier StETH Adapter@30-12-2024
  says: on chain the token names itself a Napier yield token of the StETH adapter series
  for:
  - project
  - what
- id: napier-src
  source: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  file: src/YieldToken.sol
  line: 46
  has: ERC20("Napier Yield Token", "eYT")
  says: the verified source names the token a Napier yield token
  for: [project]
- id: tranche
  call: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  fn: tranche()(address)
  is: '0xdafff5445581906aec91f4b26d7f15351dd2964b'
  says: the tranche contract that mints and burns this token
  for:
  - notes
- id: tranche-names-yt
  call: '0xdafff5445581906aec91f4b26d7f15351dd2964b'
  fn: yieldToken()(address)
  is: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  says: the tranche names this address as its yield token
  for:
  - notes
- id: no-1271
  selector: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - justification
- id: no-1271-legacy
  bytecode: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector is not in the code
  for:
  - evidence-1
- id: no-upgrade
  selector: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: no-owner
  selector: '0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a'
  fn: owner()
  absent: true
  says: the token has no owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-09bbfaa4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Napier YieldToken (YT-eStETH@30-12-2024) running the same source as the removed 0xb178026c with
    different baked immutables: permit recovers the holder ECDSA signature and requires it to equal the holder,
    with no ERC-1271 path, beside a direct approve that needs no signature. The series is past maturity (2024-12-30)
    but the supply (39,159,727,851,961,660,181 base units, none at the zero address) is still held and permit answers
    at the block, guarded only by its deadline. PQ-19, INFORMATIONAL: a holder whose account takes real code loses
    permit, approve keeps working, nothing is locked. No correction; the refuter agreed with a fresh permit passing,
    a flipped-v reverting, and approve returning true from a code-bearing account.'
- who: "reader-91"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: permit recovers the holder's signature with the ecrecover precompile and requires it to equal the holder, with neither isValidSignature selector in the verified code, no owner and no upgrade path, while approve sets the caller's own allowance with no signature; the supply (39,159,727,851,961,660,181 wei, none at the zero address) is held past the series' December 2024 maturity, and the tranche names this token as its yield token, so the address is in use. PQ-19 fits by the decision order (a signed shortcut beside a direct same-act call) and the holder loses only by moving its own account to real code, so migration-notice INFORMATIONAL is right. Nothing voids it: no other card covers this contract, whose=users rests on the supply, zero-address and transfer checks, and the refuter's independent execution of a fresh permit, a flipped-v revert and a code-bearing approve matches the card."
  claims: "2d447b957c5a13236ad775773bdeb65bfe32580bcc82503e1eae413248cf74ec"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Project napier-finance is named by the verified source and on-chain name 'Napier Yield Token'; permit's ecrecover/owner check, its deadline-only liveness and the direct approve path all hold."
  claims: "2d447b957c5a13236ad775773bdeb65bfe32580bcc82503e1eae413248cf74ec"
related: []
---

## What happens

A holder approves a spender by an ECDSA-signed permit or by a direct approve call. The series matured in December 2024, but holders still hold the supply, and permit is live: only its deadline guards it. A holder whose account takes real code loses permit; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x09bbfaa4ce683eceb137a42b811e7fe2096b3c8a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, line 49) reverts past the signed deadline (line 58), builds the EIP-712 digest (line 62) and recovers the signature with ECDSA.recover (line 64), which calls the ecrecover precompile (ECDSA.sol, line 139) and treats a zero result as an invalid signature (lines 140-142); permit then requires the recovered signer to equal the holder (line 65) before it sets the allowance. approve (ERC20.sol, lines 136-138) sets the caller's own allowance with no signature, and transfer moves a holder's balance from its own account (YieldToken.sol, line 79). Nothing on the permit path asks the holder's account: neither isValidSignature selector is in the code. The token has no owner and no upgrade function, so nobody can change its code; only its tranche (0xdafff5445581906aec91f4b26d7f15351dd2964b) can mint and burn it (YieldToken.sol, lines 26-28, 57, 62). Under EIP-8151 a holder whose account has real code no longer recovers, so its permits fail; an EIP-7702 delegation still recovers. At the block the series is past maturity (1735541589) and the supply is held by holders, none of it at the zero address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither the final nor the legacy isValidSignature selector is in the code, and permit has no such branch (lines 49-68).
- Ruled out: a pause or owner that closes permit: permit has only the deadline guard (line 58), and the code has no owner() and no upgrade function.
- Ruled out: an unused address: totalSupply() is 39,159,727,851,961,660,181 base units at the block, none of it at the zero address, and the tranche names this address as its yield token.
- Ruled out: a fixed gas amount: the recovery is the Solidity ecrecover builtin, which forwards all remaining gas (ECDSA.sol, line 139); nothing on the permit path sets a gas amount.
- Ruled out: another signed path: the verified source has no other function that recovers a signature; BaseToken and YieldToken add only mint, burn and the name helpers.
- Ruled out: a second contract that checks the signature: the permit path calls no other contract; transfers only tell the tranche to update unclaimed yield (YieldToken.sol, lines 78 and 91).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
