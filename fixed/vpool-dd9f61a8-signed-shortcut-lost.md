---
id: vpool-dd9f61a8-signed-shortcut-lost
format: 2
title: vaRETH pool holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd9f61a85ffe73e41ef889817972f0b0aae6d6dd'
  name: VPool
  code: verified
  code_url: https://etherscan.io/address/0xd948ba1b50c474199db204ef128ba413c49fd9b8#code
  proxy_of: '0xd948ba1b50c474199db204ef128ba413c49fd9b8'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa924b6725f7ea2650c6e3f09eb0d36a76486c5b0'
value:
  usd: 42108
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0xd948ba1b50c474199db204ef128ba413c49fd9b8'
  file: vesper-pools/contracts/pool/PoolERC20Permit.sol
  line: 41
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd948ba1b50c474199db204ef128ba413c49fd9b8'
  file: vesper-pools/contracts/pool/PoolERC20Permit.sol
  line: 56
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd948ba1b50c474199db204ef128ba413c49fd9b8'
  file: vesper-pools/contracts/pool/PoolERC20Permit.sol
  line: 57
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xd948ba1b50c474199db204ef128ba413c49fd9b8'
  file: vesper-pools/contracts/pool/PoolERC20.sol
  lines:
  - 101
  - 102
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xd948ba1b50c474199db204ef128ba413c49fd9b8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd948ba1b50c474199db204ef128ba413c49fd9b8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: pname
  call: '0xdd9f61a85ffe73e41ef889817972f0b0aae6d6dd'
  fn: name()(string)
  is: vaRETH Pool
  says: the pool's share token is vaRETH Pool
  for:
  - what
- id: supply
  call: '0xdd9f61a85ffe73e41ef889817972f0b0aae6d6dd'
  fn: totalSupply()(uint256)
  is: 19180651089033010806
  says: the pool has shares outstanding
  for:
  - what
- id: paused
  call: '0xdd9f61a85ffe73e41ef889817972f0b0aae6d6dd'
  fn: paused()(bool)
  is: false
  says: the pool is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-dd9f61a8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Vesper pool proxy (vaRETH) running the implementation 0xd948ba1b (removed as never used alone):
    permit accepts only an ECDSA signature from the owner, with no ERC-1271 path, and approve sets the caller''s
    own allowance directly. A holder whose account takes real code loses only permit: a migration notice (PQ-19),
    INFORMATIONAL (a row added in review from the implementation''s removal). Not paused, about 19.18 shares outstanding.
    whose stays empty (the refuter noted the 19.85 rETH held is depositors''; leaving it empty is allowed). The
    refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner (PoolERC20Permit.sol:56-57); approve sets the caller's allowance directly (PoolERC20.sol:101-102); no 1271 selector"
  claims: "1b5c056e808cef68749c51ab63a0c40b37c49c0531aa6a534549bf59e743f364"
related: []
---

## What happens

The vaRETH pool lets a share holder approve a spender with an ECDSA-signed permit or with a direct approve call. It is not paused. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd948ba1b50c474199db204ef128ba413c49fd9b8#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xd948ba1b50c474199db204ef128ba413c49fd9b8#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to VPool (implementation 0xd948ba1b). permit (PoolERC20Permit.sol, lines 41-60) builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 56), requires it to equal owner (line 57) and sets the allowance. approve (PoolERC20.sol, lines 101-104) sets the caller's own allowance directly. No ERC-1271 call exists. Under EIP-8151 an owner whose account has real code recovers nothing, so only permit is lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the implementation's code.
- Ruled out: an unused proxy: totalSupply at this address is about 19.18 shares and the pool is not paused at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
