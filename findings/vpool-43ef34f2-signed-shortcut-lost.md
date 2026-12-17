---
id: vpool-43ef34f2-signed-shortcut-lost
format: 2
title: Vesper vDAI Pool's permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The pool code holds permit beside a direct approve; a holder whose account takes real code loses
  permit only.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43ef34f296afe23b654bda084de43ccbec34f841'
  name: VPool
  code: verified
  code_url: https://etherscan.io/address/0x43ef34f296afe23b654bda084de43ccbec34f841#code
  copies: 9
  family: 835385482fc22d36809ac3b6b09866c8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: State that permit stops once a holder's account takes real code and that approve keeps working, before the
  pool goes live here.
evidence_level: source
checks:
- id: setup-accountant
  call: '0x43ef34f296afe23b654bda084de43ccbec34f841'
  fn: poolAccountant()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the pool accountant value reads zero at this address (a completed setup would leave it nonzero)
  for:
  - what
- id: setup-line
  source: '0x43ef34f296afe23b654bda084de43ccbec34f841'
  file: contracts/pool/VPoolBase.sol
  lines:
  - 32
  - 37
  has: poolAccountant = _poolAccountant;
  says: the one-time setup requires a nonzero accountant and assigns it last, so a completed setup would leave a
    nonzero accountant
  for:
  - notes
- id: keepers-unset
  call: '0x43ef34f296afe23b654bda084de43ccbec34f841'
  fn: keepers()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the keeper value reads zero at this address
  for:
  - what
- id: supply-zero
  call: '0x43ef34f296afe23b654bda084de43ccbec34f841'
  fn: totalSupply()(uint256)
  is: 0
  says: no pool share exists at this address
  for:
  - justification
  - what
- id: no-collateral
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x43ef34f296afe23b654bda084de43ccbec34f841'
  is: 0
  says: the address holds none of its collateral token (DAI)
  for:
  - notes
- id: deposit-fails
  call: '0x43ef34f296afe23b654bda084de43ccbec34f841'
  fn: deposit(uint256)
  args:
  - 1000
  reverts: true
  says: 'a deposit cannot run at this address: the share price divides by a conversion factor the setup never set'
  for:
  - notes
- id: permit-recovers
  source: '0x43ef34f296afe23b654bda084de43ccbec34f841'
  file: contracts/pool/PoolERC20Permit.sol
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the code recovers permit signatures with ECDSA, as the row claimed
  for:
  - evidence-1
  - justification
  - what
- id: permit-matches-owner
  source: '0x43ef34f296afe23b654bda084de43ccbec34f841'
  file: contracts/pool/PoolERC20Permit.sol
  line: 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x43ef34f296afe23b654bda084de43ccbec34f841'
  file: contracts/pool/PoolERC20.sol
  line: 93
  has: _approve(_msgSender(), spender, amount);
  says: 'approve sets the caller''s own allowance without a signature: the direct path beside permit'
  for:
  - evidence-1
  - justification
  - what
- id: vdai-proxy-impl
  storage: '0xb4edcefd59750144882170fcc52ffed40bfd5f7d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003ceddef5cbe54674fcbe1b4368a68b8d6a20fc46'
  says: the vDAI token in use is a proxy whose implementation is another address, not this one
  for:
  - notes
- id: vdai-proxy-alive
  call: '0xb4edcefd59750144882170fcc52ffed40bfd5f7d'
  fn: symbol()(string)
  is: vDAI
  says: that proxy's token is vDAI, the pool this code was built for
  for:
  - notes
- id: vdai-proxy-supply
  call: '0xb4edcefd59750144882170fcc52ffed40bfd5f7d'
  fn: totalSupply()(uint256)
  is: 6192127082843828759876
  says: the proxy has holders (supply above zero), while this address's supply is zero
  for:
  - notes
- id: setup-fn
  call: '0x43ef34f296afe23b654bda084de43ccbec34f841'
  data: '0xdb0ed6a000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000b5abdabe50b5193d4db92a16011792b22ba3ef51000000000000000000000000ded8217de022706a191ee7ee0dc9df1185fb5da300000000000000000000000000000000000000000000000000000000000000097644414920506f6f6c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000047644414900000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: a stateless call of the public one-time setup succeeds at the block, so a pool can still be created at this
    address
  for:
  - action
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
- who: r-43ef34f2-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the reads show the one-time setup never ran, not that it can never run - initialize
    is public with its guard unconsumed and an eth_call of it succeeds at the block, so anyone can still activate
    this pool; keep the row as a dormant PQ-19 notice that states the setup is open (permit dies for accounts with
    code once it is live; approve and deposit stay).; disproof: the signed path does not revert at this address
    - a simulated permit with a fresh signature succeeds - so by the 2026-12-11 l (the card was edited after this
    answer)'
- who: reader-152, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vesper''s vDAI Pool code (a never-used-at-this-address deployment of the pool with permit beside
    a direct approve): first drafted as a removal because no pool exists here — accountant, keepers, supply all
    read zero and deposit reverts — but the second refuter disagreed with a decisive check: the one-time setup is
    public with an unconsumed guard and a simulated call of it succeeds at the block, so a pool can still be created
    at this address and the row is a dormant PQ-19 notice (INFORMATIONAL; the study''s LOW was the bulk rule''s),
    not a removal. I corrected the draft to that notice myself, re-ran it to ACCEPTED, and dropped the removal;
    the first refuter''s agreement applied to the removal and no third refuter was run. The vDAI proxy holders use
    runs a different build, so that pool is its own row, not a copy row here. Wording corrections in the checks''
    says lines: state the zero values instead of describing the setup as not having happened.'
- who: "reader-152"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers a plain ECDSA signature matched to the holder with no ERC-1271 path, the pool reads empty at the block, and the simulated setup call succeeds"
  claims: "1f21155a6adbc2c57bb74631dfecd87258ae1c7f8f6527290719e04448ba7740"
related: []
---

## What happens

This Vesper vDAI Pool sets allowances by a permit signature that must recover the holder, beside a direct approve. A holder whose account takes real code loses permit and keeps approve. No pool exists here at the block; a simulated call of the one-time setup succeeds, so one can still be created.

## Evidence

- [permit](https://etherscan.io/address/0x43ef34f296afe23b654bda084de43ccbec34f841#code) recovers the signature with ECDSA and requires it to equal the holder; [approve](https://etherscan.io/address/0x43ef34f296afe23b654bda084de43ccbec34f841#code) acts for the caller with no signature.

## Reviewer notes

### Mechanism

permit (PoolERC20Permit.sol, lines 55-56) recovers the signature with ECDSA and requires it to equal the holder named in the call; approve (PoolERC20.sol, line 93) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the code, so a holder's account is never asked. Under EIP-8151, ecrecover returns nothing when the recovered account has real code, so permit fails for such a holder while approve keeps working; an EIP-7702 delegation still recovers. The one-time setup (PoolAccountant/keeper values, checks setup-accountant and keepers-unset) has written nothing here at the block: both values read zero and the supply is 0, so no holder exists yet; a simulated call of the setup succeeds (check setup-fn), so a pool can still be created at this address, and the notice is prospective until one is.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit's only check is the plain recovery.
- Ruled out: the removal first drafted here: the second refuter's simulated call of the one-time setup succeeds at the block and its guard is unconsumed, so the address can still become a live pool and the row is a dormant notice instead.
- Ruled out: a live pool here: the accountant and keeper values read zero and the supply is 0 at the block, so the notice has no holder to serve yet.
- Ruled out: the vDAI proxy holders use (0xb4edcefd): its implementation slot names a different build, so that pool is its own row, not this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
