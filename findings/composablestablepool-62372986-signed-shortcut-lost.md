---
id: composablestablepool-62372986-signed-shortcut-lost
format: 2
title: TBY-feb1924-USDC-BPT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x623729861bc3837c503708f995b93d317c3c1d7c'
  name: ComposableStablePool
  code: verified
  code_url: https://etherscan.io/address/0x623729861bc3837c503708f995b93d317c3c1d7c#code
  copies: 95
  family: 3b9b0b0b28e4a3f652660f2e96d7fa08
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  source: '0x623729861bc3837c503708f995b93d317c3c1d7c'
  file: contracts/ComposableStablePool.sol
  line: 52
  has: contract ComposableStablePool is
  says: the verified contract is ComposableStablePool
  for:
  - name
- id: permit
  source: '0x623729861bc3837c503708f995b93d317c3c1d7c'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 51
  has: _ensureValidSignature(owner, structHash, _toArraySignature(v, r, s), deadline, Errors.INVALID_SIGNATURE);
  says: permit checks the holder's signature before approving
  for:
  - evidence-1
  - what
- id: recover
  source: '0x623729861bc3837c503708f995b93d317c3c1d7c'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 88
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signer is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x623729861bc3837c503708f995b93d317c3c1d7c'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 91
  has: return (recoveredAddress != address(0) && recoveredAddress == account);
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x623729861bc3837c503708f995b93d317c3c1d7c'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  lines:
  - 148
  - 149
  has: _approve(msg.sender, spender, amount);
  says: approve sets the allowance by a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x623729861bc3837c503708f995b93d317c3c1d7c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x623729861bc3837c503708f995b93d317c3c1d7c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x623729861bc3837c503708f995b93d317c3c1d7c'
  fn: symbol()(string)
  is: TBY-feb1924-USDC-BPT
  says: the pool token's symbol
  for:
  - what
- id: recovery
  call: '0x623729861bc3837c503708f995b93d317c3c1d7c'
  fn: inRecoveryMode()(bool)
  is: 'true'
  says: the pool is in recovery mode at the block
  for:
  - what
- id: actual
  call: '0x623729861bc3837c503708f995b93d317c3c1d7c'
  fn: getActualSupply()(uint256)
  is: '2000049'
  says: 2,000,049 units (2e-12 pool tokens) are in circulation outside the Vault
  for:
  - what
  - whose
- id: zero-held
  call: '0x623729861bc3837c503708f995b93d317c3c1d7c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000000'
  says: 1,000,000 of those units are the minimum held by the zero address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-62372986, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Balancer ComposableStablePool token: permit ECDSA only (EOASignaturesValidator), approve direct;
    pool in recovery mode with near-zero supply. PQ-19 INFORMATIONAL. 94 other addresses run this code (not judged
    here). Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified Balancer source: permit recovers with ecrecover and requires the holder, no 1271; approve direct; recovery mode and near-zero supply stated. PQ-19 INFORMATIONAL fits."
  claims: "94008323cdbb9b5513d41b71ecf360a75b8fc16f1c2c07bc4383e4d18e48e137"
related: []
---

## What happens

This Balancer pool token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The pool is in recovery mode, with almost no pool tokens in circulation.

## Evidence

- [permit](https://etherscan.io/address/0x623729861bc3837c503708f995b93d317c3c1d7c#code) recovers the signer with ecrecover and accepts only the holder's own address; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x623729861bc3837c503708f995b93d317c3c1d7c#code) sets the same allowance by a direct call from the holder.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 38-54) hashes the permit with the holder's nonce and calls _ensureValidSignature(owner, ...) (line 51). _isValidSignature (EOASignaturesValidator.sol, lines 69-92) recovers the signer with the ecrecover builtin (line 88), which forwards all gas, and returns true only when the recovered address is nonzero and equals the holder (line 91); then _approve sets the allowance. Under EIP-8151 a holder whose account has real code recovers to nothing and permit reverts with INVALID_SIGNATURE. approve (ERC20.sol, lines 148-151) sets the same allowance from msg.sender, and transferFrom lets a holder move its own tokens and gives the Vault an unlimited allowance (BalancerPoolToken.sol, lines 58-74). At the block the pool is in recovery mode, unpaused, and getActualSupply is 2,000,049 units (1,000,000 of them held by the zero address).

### Checks

- Header facts: this address alone, at block 26,438,999; 95 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and _isValidSignature only compares the recovered address.
- Ruled out: a fixed gas amount: the recovery uses the ecrecover builtin with all gas, so nothing breaks under the change with nobody migrating.
- Ruled out: another signed path: permit is the only caller of _ensureValidSignature in the verified source.
- Ruled out: a lost right: approve, increaseAllowance and the holder's own transferFrom stay open by direct call; the Vault needs no allowance.
- Ruled out: the address not being in use: it is a deployed pool with its own supply and pool id, not an implementation; 94 other addresses run the same code and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
