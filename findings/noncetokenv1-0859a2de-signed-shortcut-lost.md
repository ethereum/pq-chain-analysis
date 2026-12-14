---
id: noncetokenv1-0859a2de-signed-shortcut-lost
format: 2
title: Token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost; approve by the holder still works, so the holder can migrate safely.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0859a2de625d64149b9a9f745985b15ac3d7eeee'
  name: NonceTokenV1
  code: verified
  code_url: https://etherscan.io/address/0x0859a2de625d64149b9a9f745985b15ac3d7eeee#code
  copies: 14
  family: 7bcfec2289039fbb23d003f4d60b04fc
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve from the account itself, not with permit, before moving that account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x0859a2de625d64149b9a9f745985b15ac3d7eeee'
  file: src/NonceTokenV1.sol
  line: 146
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0859a2de625d64149b9a9f745985b15ac3d7eeee'
  file: src/NonceTokenV1.sol
  line: 147
  has: if (signer != owner_) revert InvalidPermitSigner(signer, owner_);
  says: permit requires the recovered signer to equal the owner named in the call
  for:
  - evidence-1
  - what
- id: init
  call: '0x0859a2de625d64149b9a9f745985b15ac3d7eeee'
  fn: initialized()(bool)
  is: true
  says: the token is initialized
  for:
  - what
- id: supply
  call: '0x0859a2de625d64149b9a9f745985b15ac3d7eeee'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: supply has been minted
  for:
  - what
- id: valid
  call: '0x0859a2de625d64149b9a9f745985b15ac3d7eeee'
  data: '0xd505accf0000000000000000000000006cc40542a519bad18dae33fcef721372d578da7c0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c0931962330056044501a618bfa09d1966a7a644bc0985a4d9c204d7c60c5dbda23ae27a949a25b178270e2b3d0b1b694bafbfa2eee2d74c9e7283d3bbc197e9e'
  is: 0x
  says: a permit signed by the owner's own throwaway key executes without reverting
  for:
  - what
- id: wrong
  call: '0x0859a2de625d64149b9a9f745985b15ac3d7eeee'
  data: '0xd505accf0000000000000000000000006cc40542a519bad18dae33fcef721372d578da7c0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b13806cb79ec53fe30da42872a91c5ffb834f74c001d359554818bdb15ba3fb4a2ccbe3a645f8250dc9792451b912f9b027128bfaeaab45a93f52cc80be4754a7'
  reverts_with: '0x32b13588'
  says: the same permit signed by another key reverts with the signer mismatch error
  for:
  - what
- id: stub
  call: '0x0859a2de625d64149b9a9f745985b15ac3d7eeee'
  data: '0xd505accf00000000000000000000000055555555555555555555555555555555555555550000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b723d98c25589f26e12dc5526d91419d95002ad900ab46311581f94168e345f3e2060a77ae87741d82ea5dc7d22dc340ae501a1cf1aa9491a795744f702fed4e4'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x631626ba7e60e01b5f5260205ff3'
  reverts_with: '0x32b13588'
  says: 'with code at the owner answering the magic value, permit still reverts: that code is never asked'
  for:
  - evidence-1
  - what
- id: approve
  call: '0x0859a2de625d64149b9a9f745985b15ac3d7eeee'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x32bee6885EFAC492C3d92999837E5bE25b2413c9'
  is: true
  says: an account approves a spender by calling approve itself, with no signature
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
reviews:
- who: r-0859a2de, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: permit accepts only an ECDSA signer equal to the named owner
    and never asks an owner with code; live as read; a direct approve still works.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner_ (NonceTokenV1.sol:146-147); stub shows no ERC-1271 path, valid shows it runs now, approve is the direct path."
  claims: "6281e1ec6ee9c650faf3be7059ef1f93f39743fbe76c6ed910a69c67e0b4bd95"
related: []
---

## What happens

The token's permit recovers the signer with ECDSA and requires it to equal the named owner. An owner whose account takes real code can no longer sign permits, but can still call approve. The permit runs today.

## Evidence

- [permit](https://etherscan.io/address/0x0859a2de625d64149b9a9f745985b15ac3d7eeee#code) recovers with ECDSA and reverts unless the signer is the owner; no contract-signature path.

## Reviewer notes

### Mechanism

permit (check recover, compare) recovers the signer from v, r, s and reverts unless it equals the named owner, then approves. Differential: stub shows an owner with real code answering the contract-signature magic value is not asked.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: a contract-signature path for owners with code: stub shows the call still reverts with the ECDSA signer mismatch even when the owner has code that answers the magic value.
- Ruled out: a pause or sale flag: valid shows the signed path runs now.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
