---
id: sstax-c5ce0932-signed-shortcut-lost
format: 2
title: sStax holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5ce0932154473d0fab4f9dd01d1891d1d3e95f7'
  name: sStax
  code: verified
  code_url: https://etherscan.io/address/0xc5ce0932154473d0fab4f9dd01d1891d1d3e95f7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts move to real code to call approve directly; permit stops working for them.
evidence_level: source
checks:
- id: permit-recover
  source: '0xc5ce0932154473d0fab4f9dd01d1891d1d3e95f7'
  file: sStax.sol
  line: 843
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the ECDSA-recovered signer to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xc5ce0932154473d0fab4f9dd01d1891d1d3e95f7'
  file: sStax.sol
  line: 845
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve
  source: '0xc5ce0932154473d0fab4f9dd01d1891d1d3e95f7'
  file: sStax.sol
  lines:
  - 1309
  - 1310
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init-gons
  source: '0xc5ce0932154473d0fab4f9dd01d1891d1d3e95f7'
  file: sStax.sol
  lines:
  - 1202
  - 1207
  has: _gonBalances[stakingContract] = TOTAL_GONS;
  says: initialize sets the staking contract and gives it the whole supply
  for:
  - evidence-2
  - what
- id: staking-unset
  call: '0xc5ce0932154473d0fab4f9dd01d1891d1d3e95f7'
  fn: stakingContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no staking contract is set, so initialize has not run
  for:
  - evidence-2
  - what
- id: initializer
  storage: '0xc5ce0932154473d0fab4f9dd01d1891d1d3e95f7'
  slot: '0x6'
  is: '0x0000000000000000000000000000078f546728fe64f2be119881032d0616625a'
  says: the initializer slot still holds the deployer's address
  for:
  - what
- id: initializer-eoa
  code: '0x0000078f546728fe64f2be119881032d0616625a'
  is: empty
  says: the initializer is an account without code
  for:
  - what
- id: initializer-nonce
  nonce: '0x0000078f546728fe64f2be119881032d0616625a'
  is: 18
  says: the initializer has sent transactions
  for:
  - what
- id: init-sender
  source: '0xc5ce0932154473d0fab4f9dd01d1891d1d3e95f7'
  file: sStax.sol
  line: 1181
  has: initializer = msg.sender;
  says: the deploying account becomes the initializer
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
- who: r-c5ce0932, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "99118f285ba2032c662f52390c6312ab2e06619cbcc4f3e214ede7ceaf3c3014"
related: []
---

## What happens

sStax lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps both. Its setup never ran, so no account holds sStax yet; the deployer can still run it.

## Evidence

- [permit](https://etherscan.io/address/0xc5ce0932154473d0fab4f9dd01d1891d1d3e95f7#code) requires the ECDSA-recovered signer to equal the owner; approve beside it takes no signature.
- The [contract](https://etherscan.io/address/0xc5ce0932154473d0fab4f9dd01d1891d1d3e95f7#readContract) has no staking contract set: initialize, which issues the supply, never ran.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 827-846) checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA (ecrecover at line 215, zero result rejected) and requires signer == owner (line 843), then calls sStax._approve (line 1353), which sets _allowedValue. approve (lines 1309-1310) sets the same allowance for msg.sender with no signature. No ERC-1271 path. Balances live in _gonBalances; the only place that creates them is initialize (lines 1202-1215), which gives TOTAL_GONS to the staking contract and clears the initializer. At the block stakingContract() is zero and storage slot 6 (initializer) still holds 0x0000078f...625a, an account without code with nonce 18, so initialize has not run and that key can still run it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: permit has no code-size branch and no isValidSignature call (lines 827-846).
- Ruled out: a gas cost fixed in code: ECDSA.recover calls ecrecover with all gas (line 215), so nothing breaks with nobody migrating.
- Ruled out: path closed for good: the contract is dormant but its initializer is still set to an account without code (nonce 18), which can call initialize.
- Ruled out: unused implementation: the address is not a proxy target; it is a standalone token whose setup a live key can still complete.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
