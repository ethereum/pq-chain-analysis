---
id: yieldtoken-a7543936-signed-shortcut-lost
format: 2
title: Napier yield token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  name: YieldToken
  project: napier-finance
  code: verified
  code_url: https://etherscan.io/address/0xa754393650a7cce57a1025d370885a3d0eb7d88e#code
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
- id: napier-src
  source: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  file: src/YieldToken.sol
  line: 101
  has: string.concat("Napier Yield Token ", tokenName, "@", _toDateString(maturity))
  says: the verified source builds the token's name from the Napier prefix
  for: [project]
- id: name
  call: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  fn: name()(string)
  is: Napier Yield Token Napier ynETH Adapter@30-12-2024
  says: on chain the token names itself a Napier yield token over the Napier ynETH adapter
  for:
  - project
- id: permit-fn
  source: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 49
  has: function permit(
  says: the token has an EIP-2612 permit
  for:
  - what
- id: deadline
  source: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 58
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit reverts only past the signed deadline, with no pause or flag
  for:
  - what
- id: ecdsa
  source: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder, else permit reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  fn: totalSupply()(uint256)
  is: '18980745490620110899'
  says: holders hold 18,980,745,490,620,110,899 base units of the yield token at the block
  for:
  - whose
- id: zero-balance
  call: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: none of the supply sits at the zero address, so holders hold it
  for:
  - whose
- id: maturity
  call: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  fn: maturity()(uint256)
  is: '1735541589'
  says: the token's maturity is 1735541589, 30-12-2024 UTC, in the past at the block
  for:
  - what
- id: tranche-yt
  call: '0x00041a81e413e4c02f26561c890f2b863a5fb06a'
  fn: yieldToken()(address)
  is: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  says: the tranche that mints and burns this token names it as its yield token
  for:
  - notes
- id: no-1271
  selector: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector is not in the code
  for:
  - what
- id: no-upgrade
  selector: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: no-owner
  selector: '0xa754393650a7cce57a1025d370885a3d0eb7d88e'
  fn: owner()
  absent: true
  says: the token has no owner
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
- who: r-a7543936, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Napier YieldToken (YT-eYnETH@30-12-2024) running the same source as the removed 0xb178026c with
    different baked immutables: permit recovers the holder ECDSA signature and requires it to equal the holder,
    with no ERC-1271 path, no owner and no upgrade, beside a direct approve that needs no signature. The series
    is past maturity but the supply (18,980,745,490,620,110,899 base units, none at the zero address) is still held,
    and a fresh permit executed at the block two years past maturity, guarded only by its deadline; neither path
    checks maturity. PQ-19, INFORMATIONAL: a holder whose account takes real code loses permit, approve keeps working,
    nothing is locked. No correction; the refuter agreed and re-ran the deciding reads itself.'
- who: "reader-91"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: permit recovers the holder's signature with the ecrecover precompile and requires it to equal the holder, guarded only by the signed deadline, with neither isValidSignature selector, no owner and no upgrade function in the verified code, while approve sets the caller's own allowance with no signature; the supply (18,980,745,490,620,110,899 wei, none at the zero address) is held two years past the 30 December 2024 maturity, which neither path checks. PQ-19 fits by the decision order (a signed shortcut beside a direct same-act call) and the holder loses only by moving its own account to real code, so migration-notice INFORMATIONAL is right. Nothing voids it: no other card covers this contract, the refuter's independent execution of a fresh permit past maturity and a direct approve matches the card, and the node answers matched every check."
  claims: "b8da27e9d8c4ebdc3b172f7e2321dd35e6ab85dd046a6f523f626edd9742714f"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Project napier-finance is named by the verified source and on-chain name 'Napier Yield Token'; permit's ecrecover/owner check, deadline-only guard and direct approve path all hold at the block."
  claims: "b8da27e9d8c4ebdc3b172f7e2321dd35e6ab85dd046a6f523f626edd9742714f"
related: []
---

## What happens

This Napier yield token lets a holder approve a spender by a signed permit or by a direct approve call. Permit is live and nobody can change the code; the token matured on 30-12-2024, which neither path checks. A holder whose account takes real code loses permit; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0xa754393650a7cce57a1025d370885a3d0eb7d88e#code) recovers the signer with ecrecover and requires it to equal the holder; the code never asks the account.
- [approve](https://etherscan.io/address/0xa754393650a7cce57a1025d370885a3d0eb7d88e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 49-68) reverts past the signed deadline (line 58), hashes the permit struct with the EIP-712 domain and the holder's nonce, and recovers the signer with Solidity's ecrecover builtin (ECDSA.sol, line 139), which forwards all remaining gas to the precompile. It requires the recovered address to equal the holder (line 65) before setting the allowance. Nothing asks the holder's account: neither ERC-1271 selector (0x1626ba7e final, 0x20c13b0b legacy) is in the code, and permit has no branch for a holder with code. approve (ERC20.sol, lines 136-140) sets the caller's own allowance with no signature and calls nothing outside the token. The token has no owner and no upgrade function and is not a proxy, so its code cannot change. Only the tranche can mint and burn (onlyTranche, YieldToken.sol lines 26-28); the tranche names this token as its yield token. State at block 26,438,999: 18,980,745,490,620,110,899 base units of YT-eYnETH@30-12-2024 exist, none at the zero address; maturity 1735541589 (2024-12-30 06:53 UTC) is in the past. Under EIP-8151 the precompile returns nothing for an account with real code, so that holder's permit reverts 'ERC20Permit: invalid signature'; an EIP-7702 delegation still recovers. The holder can always approve directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) isValidSignature selector is in the code, and permit has no branch that asks the holder's account (ERC20Permit.sol, lines 49-68).
- Ruled out: an owner or upgrade path that could change the code: owner() and upgradeToAndCall(address,bytes) are absent from the code, and the address is not a proxy.
- Ruled out: an unused address: totalSupply() is 18,980,745,490,620,110,899 base units at the block, none of it at the zero address, and the tranche names this token as its yield token.
- Ruled out: a fixed 3,000-gas call to the precompile: the recovery is Solidity's ecrecover builtin (ECDSA.sol, line 139), which forwards all remaining gas, so the change's extra recovery price is the only gas effect.
- Ruled out: a maturity guard on either path: nothing in permit (lines 49-68) or approve (lines 136-140) reads maturity, 1735541589 (30-12-2024), which is in the past at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
