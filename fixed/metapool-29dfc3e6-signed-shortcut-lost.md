---
id: metapool-29dfc3e6-signed-shortcut-lost
format: 2
title: MetaPool holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29dfc3e6edb63965cf35e343fa583a926f22410c'
  name: MetaPool
  code: verified
  code_url: https://etherscan.io/address/0x29dfc3e6edb63965cf35e343fa583a926f22410c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x163407fda1a93941358c1bfda39a868599553b6d'
value:
  usd: 1124
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x29dfc3e6edb63965cf35e343fa583a926f22410c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x29dfc3e6edb63965cf35e343fa583a926f22410c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x29dfc3e6edb63965cf35e343fa583a926f22410c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x29dfc3e6edb63965cf35e343fa583a926f22410c'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x29dfc3e6edb63965cf35e343fa583a926f22410c'
  file: contracts/ERC20.sol
  line: 135
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x29dfc3e6edb63965cf35e343fa583a926f22410c'
  file: contracts/ERC20.sol
  line: 137
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x29dfc3e6edb63965cf35e343fa583a926f22410c'
  file: contracts/ERC20.sol
  lines:
  - 84
  - 85
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-open
  source: '0x29dfc3e6edb63965cf35e343fa583a926f22410c'
  file: contracts/MetaPool.sol
  line: 118
  has: function mint(uint128 newLiquidity) external returns (uint256 mintAmount) {
  says: mint is external with no access modifier
  for:
  - what
- id: cap
  call: '0x29dfc3e6edb63965cf35e343fa583a926f22410c'
  fn: supplyCap()(uint256)
  is: '15000000000000000000000'
  says: the supply cap is above zero, so minting is not blocked by it
  for:
  - what
- id: supply
  call: '0x29dfc3e6edb63965cf35e343fa583a926f22410c'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at the block
  for:
  - what
- id: supply-earlier
  call: '0x29dfc3e6edb63965cf35e343fa583a926f22410c'
  fn: totalSupply()(uint256)
  is: '0'
  at: 22000000
  says: the token had no supply at block 22,000,000 either
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-29dfc3e6, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MetaPool holders whose accounts take real code lose permit. This LP token lets a holder approve a
    spender by ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit;
    an EIP-7702 delegation keeps working. Its supply is zero, as at block 22,000,000, but mint is open to any caller.
    Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20.sol:135-137 recovers via ecrecover and requires nonzero recovered==owner; no isValidSignature selector; direct approve (line 84) remains."
  claims: "eb70d6de4e1c1cf1ff50d07cd98e27d64c4c7906a920df6abc4f2ac32a4f2d63"
related: []
---

## What happens

This LP token lets a holder approve a spender by ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its supply is zero, as at block 22,000,000, but mint is open to any caller.

## Evidence

- [permit](https://etherscan.io/address/0x29dfc3e6edb63965cf35e343fa583a926f22410c#code) recovers the signer with ecrecover and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x29dfc3e6edb63965cf35e343fa583a926f22410c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/ERC20.sol, line 108) builds its digest and recovers the signer with ecrecover on line 135; the recovered address must be non-zero and equal the holder (line 137) before the allowance is set. approve (line 84) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. The token's supply is zero at the block and at block 22,000,000, so no holder has anything to approve today; mint (contracts/MetaPool.sol, line 118) has no access modifier and the supply cap is 15,000 tokens, so supply can start at any time.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and permit has no such branch (contracts/ERC20.sol, lines 108-141).
- Ruled out: another signed function: ecrecover appears only in permit.
- Ruled out: a closed path: mint has no access control and the cap is above zero, so the token can still gain holders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
