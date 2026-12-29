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
- id: still-runs
  call: '0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f'
  data: '0x348ec3830000000000000000000000007e57000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: "Voxel Ville Avatars: Invalid Coupon"
  says: "an airdrop mint with a wrong signature stops at the signature"
  for: [notes]
- id: state-1
  call: '0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f'
  fn: totalSupplyRemaining()(uint16)
  is: "9321"
  says: "9,321 tokens left"
  for: [notes]
- id: state-2
  call: '0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f'
  fn: MAX_SUPPLY()(uint16)
  is: "9999"
  says: "the cap, 9,999 tokens"
  for: [notes]
- id: guard-1
  source: '0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f'
  file: "/contracts/VoxelVilleAvatars.sol"
  line: 161
  has: "require(airdroppedTokens[to] + count <= allocated, 'Voxel Ville Avatars: Cannot exceed max airdrops permitted by this Coupon');"
  says: "the counter per account, set by the coupon"
  for: [notes]
- id: full-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/445367fc9a05aeaf906524e9c6e9f3e32e71f928/signed-path-runs/README.md'
  says: "the run of the whole signed function at the block, with the signature test answered as the signer would"
  for: [notes]
- id: mint-locked
  call: "0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f"
  fn: getCurrentPhase()(uint8)
  is: 0
  says: "the sale phase is Locked at the block, so mint is closed"
  for: [notes]
- id: mint-reopen
  source: "0xc6199ec2ab82ef96764499b7b8ccc0c823a1848f"
  file: contracts/VoxelVilleAvatars.sol
  line: 60
  has: "function setSalePhase(SalePhase salePhase) public onlyOwner {"
  says: "only the owner can open mint again"
  for: [notes]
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
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: airdropMint passes on a fork of the block with ecrecover answered as the signer; mint, the other coupon function, stops there at the Locked phase, which only the owner sets"
  claims: "4144da7272908bc7e7732725c8ac9aaa8cf79f8de1f89bc63ace4e1e9a2fdbd5"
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
- A signed function can still run: airdropMint has no flag, window or pause. mint, the other function that takes a coupon, is closed at the block: the phase is Locked, and only the owner can open it (setSalePhase). 9,321 of 9,999 tokens are left, and an account can take what its coupon says. With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2022-05-31, recovering 0x96bf…00ca; 2 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
