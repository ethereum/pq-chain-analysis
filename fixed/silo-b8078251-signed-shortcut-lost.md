---
id: silo-b8078251-signed-shortcut-lost
format: 2
title: Silo USDC deposit shares lose permit for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb807825185a7c599b082a2964456eb07517917ab'
  name: Silo
  code: verified
  code_url: https://etherscan.io/address/0xef1bc66e0ea9717a3f2c969633a989d6bf41024b#code
  proxy_of: '0xef1bc66e0ea9717a3f2c969633a989d6bf41024b'
  copies: 180
  family: 0d3d071c80162b9bc31a09c5f435fbe5
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Approve spenders with a direct approve call, not a permit, once your account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xef1bc66e0ea9717a3f2c969633a989d6bf41024b'
  file: gitmodules/openzeppelin-contracts-upgradeable-5/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 68
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xef1bc66e0ea9717a3f2c969633a989d6bf41024b'
  file: silo-core/contracts/utils/ShareToken.sol
  lines:
  - 151
  - 160
  has: result = ERC20Upgradeable.approve(spender, value);
  says: a holder can set the same allowance by a direct approve call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: asset
  call: '0xb807825185a7c599b082a2964456eb07517917ab'
  fn: asset()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the market's asset is USDC
  for:
  - what
- id: supply
  call: '0xb807825185a7c599b082a2964456eb07517917ab'
  fn: totalSupply()(uint256)
  is: '10000000000'
  says: deposit shares exist at the block; they belong to the depositors who hold them
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b8078251, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Silo deposit-share token (an EIP-1167 clone with its own state; USDC is its asset, share supply
    1e10): permit recovers the holder''s signature with OpenZeppelin ECDSA and reverts unless it is the owner; approve
    is the direct path. A holder whose account takes real code loses only permit: a migration notice (PQ-19), re-rated
    from the old LOW to INFORMATIONAL. No ERC-1271 selector. This address only, not its 180 copies. The refuter
    agreed and noted a clone cannot be upgraded, which the card leaves as not established (the scaffold''s reading,
    left as is). Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ShareToken.permit (ShareToken.sol:163-175) goes to OZ permit, ECDSA.recover == owner (ERC20PermitUpgradeable.sol:66-68); approve (151-160) sets the same allowance directly"
  claims: "2287a4527b358d89221cabf8170cb775ceba0d0f86235bee824658554880a538"
related: []
---

## What happens

This Silo market's USDC deposit share token lets a holder approve a spender with a signed permit, checked with ECDSA against the holder named in the call. A holder whose account takes real code loses permit; the direct approve keeps working, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xef1bc66e0ea9717a3f2c969633a989d6bf41024b#code) recovers the signer with ECDSA and reverts unless it is the owner; approve stays open beside it.

## Reviewer notes

### Mechanism

This address is a clone of the Silo implementation 0xef1b...024b. ShareToken.permit (lines 163-175) calls OpenZeppelin ERC20PermitUpgradeable.permit, which recovers the signer with ECDSA.recover (line 66) and reverts unless it equals owner (line 67), then sets the allowance. ShareToken.approve (lines 151-160) sets the same allowance for msg.sender by a direct call. At the block the share token is initialised: its name is Silo Finance Borrowable USDC Deposit, SiloId 175, its asset is USDC and its supply is 1e10 shares.

### Checks

- Header facts: this address alone, at block 26,438,999; 180 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: ERC20PermitUpgradeable.permit has none (lines 49-72).
- Ruled out: a lock: approve gives the same allowance by a direct call, so nothing is locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
