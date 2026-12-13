---
id: pendleerc4626noredeemnodepositupgsy-c9950c55-signed-shortcut-lost
format: 2
title: Permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder whose account takes real code; approve still works, so the holder can prepare.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9950c55126c125173e9319077253d633221283a'
  name: PendleERC4626NoRedeemNoDepositUpgSY
  code: verified
  code_url: https://etherscan.io/address/0x6240c66e7c287c9b5b4db0a3e3490d427c17cbc6#code
  proxy_of: '0x6240c66e7c287c9b5b4db0a3e3490d427c17cbc6'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x6240c66e7c287c9b5b4db0a3e3490d427c17cbc6'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xc9950c55126c125173e9319077253d633221283a'
  data: '0xd505accf000000000000000000000000eb4665750b1382df4aebf49e04b429aaac4d992900000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c09ae588d5f7a54d410be6e9bab9236cb42b8f7d6554def2230c6dd9f0aa129f90e2c44d984e898fee3c72c0efd0ce8c53587d5d650f9bdfc59b43cee2ce07143'
  is: ''
  says: permit passes for a valid signature of the owner
  for:
  - what
- id: permit-bad
  call: '0xc9950c55126c125173e9319077253d633221283a'
  data: '0xd505accf000000000000000000000000eb4665750b1382df4aebf49e04b429aaac4d992900000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000003e9000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c09ae588d5f7a54d410be6e9bab9236cb42b8f7d6554def2230c6dd9f0aa129f90e2c44d984e898fee3c72c0efd0ce8c53587d5d650f9bdfc59b43cee2ce07143'
  reverts_with: invalid signature
  says: permit reverts when the signed value is altered
  for:
  - what
- id: no-1271
  call: '0xc9950c55126c125173e9319077253d633221283a'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000c300000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c09ae588d5f7a54d410be6e9bab9236cb42b8f7d6554def2230c6dd9f0aa129f90e2c44d984e898fee3c72c0efd0ce8c53587d5d650f9bdfc59b43cee2ce07143'
  override:
    '0x00000000000000000000000000000000000000c3':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: invalid signature
  says: an owner with code answering the ERC-1271 magic value is refused
  for:
  - action
  - justification
  - what
- id: approve
  call: '0xc9950c55126c125173e9319077253d633221283a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  from: '0xEB4665750b1382DF4AeBF49E04B429AAAc4d9929'
  is: 'true'
  says: an owner can approve directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xc9950c55126c125173e9319077253d633221283a'
  fn: totalSupply()(uint256)
  is: '3888962645258486048'
  says: tokens exist
  for:
  - what
  - whose
- id: paused
  call: '0xc9950c55126c125173e9319077253d633221283a'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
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
- who: r-c9950c55, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): the proxy''s permit requires the ECDSA-recovered
    signer to equal the owner with no ERC-1271 branch; live as read (supply, not paused); a direct approve works.'
- who: "reader-84"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover signer == owner (PendleERC20PermitUpg.sol:51-52), no ERC-1271 branch (no-1271 reverts); approve works; supply>0 and not paused, so live."
  claims: "e5042cbf2e34d7cf5e852c20c6a036d30079390060d5de9a5fe6d014eda0465e"
related: []
---

## What happens

Holders approve a spender by signing a permit, accepted only if the signature recovers to the holder's own address. It never asks the holder's account, so a holder whose account takes real code loses permit; approve still works. The token is live: supply is above zero and it is not paused.

## Evidence

- [permit](https://etherscan.io/address/0x6240c66e7c287c9b5b4db0a3e3490d427c17cbc6#code) accepts a signature only if ECDSA recovery returns the owner.

## Reviewer notes

### Mechanism

recover: permit recovers the signer with ECDSA and requires it equals owner. permit-ok: a valid signature passes; permit-bad: an altered value reverts. no-1271: an owner with code answering the ERC-1271 magic value is still refused, so no contract-signature branch. approve: the direct call works. supply, paused: live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: no-1271 shows an owner answering the magic value is refused.
- Ruled out: Dormant or closed: supply and paused show the token is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
