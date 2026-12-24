---
id: voxelvilleavatars-c6199ec2-fixed-signer
format: 2
title: 'VoxelVilleAvatars: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f'
  name: VoxelVilleAvatars
  code: verified
  code_url: https://etherscan.io/address/0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6dd3299ebdc0aa3a54d880d73e4483b564de2e03'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f'
  file: contracts/VoxelVilleAvatars.sol
  line: 175
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: _isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f'
  file: contracts/VoxelVilleAvatars.sol
  line: 176
  has: 'require(signer != address(0), ''ECDSA: invalid signature'');'
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f'
  file: contracts/VoxelVilleAvatars.sol
  line: 55
  has: _adminSigner = _adminSignerAddress;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x96bf6fb47df093908cb6b0d630776249601500ca'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f'
  file: '/contracts/VoxelVilleAvatars.sol'
  line: 121
  has: 'abi.encode(couponType, msg.sender)'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "77d0f41f28a01af3d6482797d2646ca6ba5f4b7495058679bbacbea3706dd839"
related: []
---

## What happens

VoxelVilleAvatars checks an ECDSA signature in _isVerifiedCoupon and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. The verified source has no function that replaces the signer. Minters can't make the key vouch.

## Evidence

- [_isVerifiedCoupon](https://etherscan.io/address/0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x96bf…00ca](https://etherscan.io/address/0x96bf6fb47df093908cb6b0d630776249601500ca), an account without code.

## Reviewer notes

### Mechanism

_isVerifiedCoupon (contracts/VoxelVilleAvatars.sol, line 170) recovers a signer on line 175 and tests it on line 176 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _adminSigner is written on line 55 of contracts/VoxelVilleAvatars.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2022-05-31, recovering 0x96bf…00ca; 2 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
