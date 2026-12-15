---
id: referralbonus-f40ea3fa-rotate-signer-before-migrating
format: 2
title: Referral bonus claims stop if the backend signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the backend signer moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf40ea3fab11aedf973365b2c757104e091e2ce96'
  name: ReferralBonus
  code: verified
  code_url: https://etherscan.io/address/0xf40ea3fab11aedf973365b2c757104e091e2ce96#code
  copies: 2
  family: 60e51c0d0ce7d50b91019390829370a8
  upgradeable: 'no'
  admin: '0x64df45518008e120c469720d4952dd893f17554e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the backend signer with setBackendSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0xf40ea3fab11aedf973365b2c757104e091e2ce96'
  file: contracts/ReferralBonus.sol
  lines:
  - 72
  - 75
  has: _verify(hashedData, signature) == backendSigner
  says: a claim needs a signature that recovers to the stored backendSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xf40ea3fab11aedf973365b2c757104e091e2ce96'
  file: contracts/ReferralBonus.sol
  line: 125
  has: return ECDSA.recover(data_, signature_);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf40ea3fab11aedf973365b2c757104e091e2ce96'
  file: contracts/ReferralBonus.sol
  lines:
  - 109
  - 112
  has: function setBackendSigner(address signer) external onlyOwner
  says: the owner can replace the backend signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xf40ea3fab11aedf973365b2c757104e091e2ce96'
  fn: owner()(address)
  is: '0x64df45518008e120c469720d4952dd893f17554e'
  says: the owner who can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x64df45518008e120c469720d4952dd893f17554e'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: signer
  call: '0xf40ea3fab11aedf973365b2c757104e091e2ce96'
  fn: backendSigner()(address)
  is: '0xbaa1c7001c345e03ca1092f63d4951b1e4f851f1'
  says: the stored backend signer
  for:
  - what
- id: signer-eoa
  code: '0xbaa1c7001c345e03ca1092f63d4951b1e4f851f1'
  is: empty
  says: the backend signer has no code yet
  for:
  - what
- id: token
  call: '0xf40ea3fab11aedf973365b2c757104e091e2ce96'
  fn: BONUS_TOKEN()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the bonus token is WETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf40ea3fab11aedf973365b2c757104e091e2ce96'
  is: '0'
  says: the contract holds no WETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f40ea3fa, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ReferralBonus: claimBonus pays only on a voucher ECDSA-recovered to the stored backendSigner,
    no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if that signer''s account
    takes real code, and the owner (live) can replace it with setBackendSigner. Holds 0 ETH and 0 WETH at the block.
    The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimBonus requires ECDSA.recover == backendSigner (ReferralBonus.sol:72-75,125); owner EOA can replace it via setBackendSigner (109-115); no ERC-1271 or pause path"
  claims: "78ceb61a07e5220b836347acc33055f98f085efe3fb1afc7c98bf38150c36dfb"
related: []
---

## What happens

It pays a WETH referral bonus to a referrer or guest named in a voucher signed by one stored key, recovered with ECDSA. If that key's account takes real code, vouchers fail until the owner sets a new key; an EIP-7702 delegation keeps working. It holds no WETH now; claims fail until it is funded.

## Evidence

- [claimBonus](https://etherscan.io/address/0xf40ea3fab11aedf973365b2c757104e091e2ce96#code) requires the ECDSA-recovered signer to equal the stored backendSigner.
- The [owner](https://etherscan.io/address/0x64df45518008e120c469720d4952dd893f17554e), an account without code, can replace the key with setBackendSigner.

## Reviewer notes

### Mechanism

claimBonus (ReferralBonus.sol, lines 66-90) hashes the Bonus struct (creator, guest, deadline) with EIP-712, recovers the signer with OpenZeppelin ECDSA.recover (_verify, line 125) and requires it to equal backendSigner (lines 72-75). It then checks the deadline, marks the guest or the creator as paid and transfers BONUS_AMOUNT (2e14 wei, 0.0002 WETH) of BONUS_TOKEN (WETH) to the caller. setBackendSigner (lines 109-115, onlyOwner) replaces the stored key. At block 26,438,999 backendSigner is 0xbaa1c7001c345e03ca1092f63d4951b1e4f851f1, an account without code; the owner is 0x64df45518008e120c469720d4952dd893f17554e, an account without code; the contract holds 0 WETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claimBonus calls only ECDSA.recover (lines 72-75, 125).
- Ruled out: a direct path without a signature: claimBonus is the only payout to users; withdrawTokens (line 97) is owner-only and pays the recipient the owner chooses.
- Ruled out: a key already unset or with code: backendSigner is set and its account has no code at the block.
- Ruled out: a path closed for good: the contract is not paused and has no end date; it holds no WETH, but anyone can fund it again.
- Ruled out: something breaking with nobody migrating: the recovery goes through OpenZeppelin ECDSA with the gas the caller forwards, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
