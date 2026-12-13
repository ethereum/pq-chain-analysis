---
id: usd-f6a6ff0b-signed-shortcut-lost
format: 2
title: Permit stops for holders whose accounts take real code; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost for such holders; their own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf6a6ff0b5a3d1cfb8fbf26f732b52d57cada218b'
  name: USD
  code: verified
  code_url: https://etherscan.io/address/0xf6a6ff0b5a3d1cfb8fbf26f732b52d57cada218b#code
  copies: 1
  admin: '0x40ac3c5fcf61a66938a3a1cb8ec1eec7d897b6d2'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Grant allowances with approve instead of permit before moving an account to real code.
evidence_level: source
checks:
- id: psrc
  source: '0xf6a6ff0b5a3d1cfb8fbf26f732b52d57cada218b'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: ecr
  source: '0xf6a6ff0b5a3d1cfb8fbf26f732b52d57cada218b'
  file: '@openzeppelin/contracts@5.7.0/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA recovery calls ecrecover
  for:
  - evidence-1
  - what
- id: approve
  source: '0xf6a6ff0b5a3d1cfb8fbf26f732b52d57cada218b'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets the allowance from the caller's own account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xf6a6ff0b5a3d1cfb8fbf26f732b52d57cada218b'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: plive
  call: '0xf6a6ff0b5a3d1cfb8fbf26f732b52d57cada218b'
  data: '0xd505accf000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b4f648ab7fd8bad4e63065cd1973c0d07d3b9e0848f52a205fb087705550a888a5cb95461460fbdf834b8f1fddc681b2ca1ee238f4a0a03cc54a2f46f4102edf0'
  is: 0x
  says: a permit signed by a throwaway key for its own address passes
  for:
  - what
- id: stub
  call: '0xf6a6ff0b5a3d1cfb8fbf26f732b52d57cada218b'
  data: '0xd505accf000000000000000000000000555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001ce791115a9bfb657a42952f59cb314a9c7e59f0308b8e1caaca6214b39f347941246023fdff8ffd9542fe1c74f2edfaacc8e286050242d642f1d8eab75259e9f4'
  reverts_with: '0x4b800e46'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  says: with an owner whose code answers the ERC-1271 magic value, permit still reverts with the signer-mismatch
    error
  for:
  - action
  - justification
  - what
- id: appcall
  call: '0xf6a6ff0b5a3d1cfb8fbf26f732b52d57cada218b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  is: true
  says: a holder's own approve call succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xf6a6ff0b5a3d1cfb8fbf26f732b52d57cada218b'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the token has a supply at this address
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f6a6ff0b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled with value.whose filled, as the lead ruled 2026-12-13: holders'' own tokens are users
    (a totalSupply read backs it; the supply check was added to the draft where the card had none); one Safe with
    one owner is that operator''s own wallet (the getOwners read). The text and the other checks are unchanged from
    the accepted draft; a new reviewer verdict is recorded for the confirmed card.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover/ecrecover and reverts unless signer==owner (ERC20Permit.sol:59-61); stub shows a 1271 owner still reverts; approve works; not paused, live permit passes"
  claims: "10fcadc1c9cec0bdf2f407e554d0e69a7533d88a604d756550f1f000a9e8dbb4"
related: []
---

## What happens

The token lets a holder grant an allowance by calling approve or by signing a permit. Permit recovers the signer with ECDSA and never asks the owner's account. A holder whose account takes real code loses permit; approve still works. At the block it is not paused and a valid permit passes.

## Evidence

- [permit](https://etherscan.io/address/0xf6a6ff0b5a3d1cfb8fbf26f732b52d57cada218b#code) recovers the signer with ECDSA and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0xf6a6ff0b5a3d1cfb8fbf26f732b52d57cada218b#code) sets the allowance from the caller's own account, with no signature.

## Reviewer notes

### Mechanism

psrc: permit recovers the signer with ECDSA.recover and reverts unless it equals the owner. ecr: that recovery is ecrecover. stub: with an owner that has code answering the ERC-1271 magic value, permit still reverts with the signer-mismatch error, so the owner is never asked. approve: the holder's own call sets an allowance. paused and plive: the path runs at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: stub shows permit does not ask the owner's account.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
