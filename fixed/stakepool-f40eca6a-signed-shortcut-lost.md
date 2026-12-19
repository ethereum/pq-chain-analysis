---
id: stakepool-f40eca6a-signed-shortcut-lost
format: 2
title: Uninitialized StakePool permit and signed delegation stop for real-code accounts
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed shortcut, and only by moving its account to real code; approve and
  delegate stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  name: StakePool
  code: verified
  code_url: https://etherscan.io/address/0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff#code
  copies: 1
  upgradeable: 'no'
  admin: '0x54e7032579b327238057c3723a166fbb8705f5ea'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell whoever initializes this pool that holders whose accounts take real code keep approve and delegate,
  not permit.
evidence_level: source
checks:
- id: code
  code: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  is: contract
  bytes: 20959
  says: the address holds the 20,959-byte verified StakePool contract code
  for:
  - evidence-3
  - what
- id: cap-zero
  call: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  fn: cap()(uint256)
  is: '0'
  says: 'the pool''s cap reads 0: its hard cap was never set'
  for:
  - evidence-3
  - what
- id: capped-init
  source: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20CappedUpgradeable.sol'
  lines:
  - 25
  - 28
  has: 'require(cap_ > 0, "ERC20Capped: cap is 0");'
  says: the cap is set only by the initializer and must be above zero, so a zero cap means initialization never
    completed
  for:
  - evidence-3
  - what
- id: name-empty
  call: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  fn: name()(string)
  is: ''
  says: the token's name is the empty string
  for:
  - what
- id: owner-zero
  call: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the pool's owner reads the zero address
  for:
  - what
- id: supply-zero
  call: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'the receipt token''s supply is 0: no holder exists'
  for:
  - what
- id: stakers-zero
  call: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  fn: getNumberOfStakers()(uint256)
  is: '0'
  says: the pool lists 0 stakers
  for:
  - what
- id: init-open
  call: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  fn: initialize(string,string,(uint8,uint256,uint256,uint256,uint256,bool,uint256,bool,uint256,string),address,address,address,uint256)()
  args:
  - pool
  - STK
  - - 3
    - '0'
    - '1794970479'
    - '0'
    - '0'
    - true
    - '0'
    - true
    - '0'
    - ''
  - '0x0000000000000000000000000000000000000000'
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - '0x000000000000000000000000000000000000dEaD'
  - '1000000000000000000'
  from: '0x0000000000000000000000000000000000000123'
  is: null
  says: 'an initialize call from an arbitrary address does not revert at the block: anyone can still wire the pool'
  for:
  - action
  - evidence-3
  - what
- id: permit-body
  source: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the named holder
  for:
  - action
  - evidence-1
  - what
- id: delegatesig-fn
  source: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 148
  - 155
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - action
  - evidence-2
  - what
- id: recover-precompile
  source: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 157
  - 160
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with no gas argument and rejects a zero signer
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  has: '0x1626ba7e'
  absent: true
  says: the final isValidSignature selector is absent from the runtime code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  has: '0x20c13b0b'
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector is absent too
  for:
  - notes
- id: approve-fn
  source: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 144
  has: function approve(address spender, uint256 amount)
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-fn
  source: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 132
  - 134
  has: function delegate(address delegatee)
  says: delegate acts for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initialize-fn
  source: '0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff'
  file: contracts/stake/StakePool.sol
  lines:
  - 63
  - 71
  has: public initializer
  says: initialize is public and gated only by the once-only initializer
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
- who: r-0xf40eca6a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A stake pool: its permit and delegateBySig recover the holder or delegator with the precompile
    ecrecover and require the result to equal the named owner, with neither ERC-1271 selector in the runtime code,
    so a holder whose account takes real code loses the two signed paths while direct approve and delegate keep
    working; an EIP-7702 delegation still recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as
    a migration notice. Dormant, not closed: the pool is uninitialized (cap 0, which only the initializer writes,
    name/owner/supply zero, 0 stakers) and an initialize eth_call from an arbitrary address succeeds at the block,
    so anyone can still wire it and the notice applies once it has holders. No proxy, clone or other copy runs this
    code in the study''s tables; nothing is held and nothing is wired to move funds, so whose stays null and project
    unset. Author and refuter agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover via ecrecover (ECDSAUpgradeable.sol:157); approve (ERC20Upgradeable.sol:141) and delegate (ERC20VotesUpgradeable.sol:132) need no signature; all cited lines match."
  claims: "44dae08069bb95b2604856b7bf3e372b2c9212b7eaecfd3112d43c2cc0688a49"
related: []
---

## What happens

A holder can approve by permit and delegate votes by signature; approve and delegate also work by direct call. A holder whose account takes real code loses them; an EIP-7702 delegation still recovers. The pool is uninitialized: nothing is wired, no tokens exist, and anyone can still initialize it.

## Evidence

- [permit](https://etherscan.io/address/0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff#code) recovers the signer and requires it to equal the holder; approve needs no signature.
- [delegateBySig](https://etherscan.io/address/0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff#code) recovers the signer and delegates its votes; delegate acts for the caller directly.
- The [pool](https://etherscan.io/address/0xf40eca6a1573fd2a98488d81b1bebdd5afed98ff#code) was never initialized: its cap is zero, and an initialize call from an arbitrary address does not revert.

## Reviewer notes

### Mechanism

permit (draft-ERC20PermitUpgradeable.sol lines 65-72) hashes over the named holder, spender, value, nonce and deadline, recovers the signer (line 71) and requires it to equal the named holder (line 72). delegateBySig (ERC20VotesUpgradeable.sol lines 147-155) recovers the same way over the delegation hash and delegates the recovered signer. Both run through tryRecover, which calls the ecrecover precompile with no gas argument (line 157 of ECDSAUpgradeable.sol) and returns InvalidSignature when it comes back zero (lines 158-160): under EIP-8151 an account with real code reverts both, while an EIP-7702 delegation still recovers. approve (ERC20Upgradeable.sol lines 141-144) and delegate (ERC20VotesUpgradeable.sol lines 132-134) act for the caller with no signature, and no isValidSignature selector is in the runtime code. State at block 26,438,999: cap() reads 0, and __ERC20Capped_init_unchained (ERC20CappedUpgradeable.sol lines 25-28) is the only writer of the cap and requires one above zero, so initialize (StakePool.sol lines 63-88) never completed; name, symbol and owner read empty or zero, supply is 0 and no staker is listed. An eth_call of initialize from an arbitrary address succeeds at the block, so anyone can still wire the pool; while it stays uninitialized the signed paths serve nobody, and afterwards the notice applies to its holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit and delegateBySig never call the holder's account, and neither isValidSignature selector is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: tryRecover calls the ecrecover precompile with no gas argument, so nothing fails with nobody migrating.
- Ruled out: a zero recovery matching the pool's zero owner: recover() reverts on a zero signer.
- Ruled out: a rechecked voucher: permit sets the allowance in the call that checks the signature.
- Ruled out: a closed path: initialize stays open to any address (an eth_call from one succeeds), so the signed paths can still come into use.
- Ruled out: another signed function: the verified source holds one ecrecover call (line 157), reached only from permit and delegateBySig.
- Ruled out: an implementation behind a proxy, a clone or another copy: no proxy kind, no DELEGATECALL, no upgrade selectors; the study's tables hold run_by_proxy, run_by_delegate, run_by_7702 and copies_direct all 0 and copies 1.
- Ruled out: wrong code: the runtime code matches the tool's 20,959-byte read of the verified StakePool source.
- Ruled out: value here: the tool's read at the block is 0.00 ETH and no priced tokens, supply is 0 and nothing is wired to move funds in.
- Ruled out: a sender gas limit failure: no transaction called this address in the 90 days before the block and no replay exists.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
