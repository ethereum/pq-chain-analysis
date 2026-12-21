---
id: pumpcard-2b520bf3-fixed-signer
format: 2
title: Free NFT mint stops if its fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; then the mint stops for good, since the key is fixed
  in code.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b520bf3d64f395c7050de27edfd8b70b2b5584e'
  name: PumpCard
  code: verified
  code_url: https://etherscan.io/address/0x2b520bf3d64f395c7050de27edfd8b70b2b5584e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code; only a new deployment can change the key.
evidence_level: source
checks:
- id: recover
  source: '0x2b520bf3d64f395c7050de27edfd8b70b2b5584e'
  file: contracts/PumpCard.sol
  lines:
  - 24
  - 35
  has: ECDSA.recover(
  says: _verifyMintRequest recovers the voucher with ECDSA and compares it with signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x2b520bf3d64f395c7050de27edfd8b70b2b5584e'
  file: contracts/PumpCard.sol
  line: 41
  has: require(_verifyMintRequest(msg.sender, signature), "Invalid signature");
  says: mint requires a voucher from signer for the caller
  for:
  - evidence-1
  - what
- id: cap
  source: '0x2b520bf3d64f395c7050de27edfd8b70b2b5584e'
  file: contracts/PumpCard.sol
  line: 40
  has: require(_totalMinted() < 777, "All minted");
  says: mint stops at 777 tokens
  for:
  - evidence-2
  - what
- id: immutable
  source: '0x2b520bf3d64f395c7050de27edfd8b70b2b5584e'
  file: contracts/PumpCard.sol
  line: 9
  has: address public immutable signer;
  says: the signer is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x2b520bf3d64f395c7050de27edfd8b70b2b5584e'
  file: contracts/PumpCard.sol
  lines:
  - 12
  - 14
  has: signer = _signer;
  says: the signer is set only in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x2b520bf3d64f395c7050de27edfd8b70b2b5584e'
  fn: signer()(address)
  is: '0x548e863ddd17f63342fe5d54c9f1b356ec608321'
  says: the fixed signer key
  for:
  - what
- id: minted
  call: '0x2b520bf3d64f395c7050de27edfd8b70b2b5584e'
  fn: totalMinted()(uint256)
  is: 5
  says: 5 tokens minted, below the cap of 777
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x548e863ddd17f63342fe5d54c9f1b356ec608321'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0x548e863ddd17f63342fe5d54c9f1b356ec608321'
  is: 0
  says: the signer key has sent no transaction; presumed live
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x2b520bf3, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-191, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PumpCard mints one NFT per address only on a voucher whose ECDSA signer is an immutable key; nothing
    replaces it and there is no other mint path. Kept as PQ-17 fixed-signer, INFORMATIONAL, impact liveness, unfixed
    third-party: users submit the signer''s vouchers and cannot make it vouch (owner''s rulings of 2026-12-19).
    The refuter agreed; the verifier read the ETH balance (0) behind ''holds nothing''. No corrections by the reader.'
- who: "reader-191"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (PumpCard.sol:38-44) needs ECDSA.recover == immutable signer set only in ctor (9-14); no other mint, owner or 1271 path; 5/777 minted, signer codeless, nonce 0"
  claims: "506418b9d86751ff085c52f7b101388fec865a7516ada16602f28ef7a49e2a53"
related: []
---

## What happens

PumpCard mints one free NFT per address, up to 777, for a voucher signed with ECDSA by a key fixed in its code; 5 are minted. If that key's account takes real code, vouchers fail and minting stops; users cannot make the key vouch, and nothing replaces it. An EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x2b520bf3d64f395c7050de27edfd8b70b2b5584e#code) needs a voucher whose ECDSA signer equals the immutable signer, set only in the constructor.
- [totalMinted](https://etherscan.io/address/0x2b520bf3d64f395c7050de27edfd8b70b2b5584e#code) returns 5 against the cap of 777, so the signed mint is open.

## Reviewer notes

### Mechanism

mint (PumpCard.sol, lines 38-44) requires that the caller has not minted, that fewer than 777 are minted, and that _verifyMintRequest passes. _verifyMintRequest (lines 20-36) recovers an EIP-712 MintRequest(userAddress = msg.sender) signature with OpenZeppelin 4.9 ECDSA.recover and compares the result with the immutable signer, written only in the constructor (lines 9-14). Under EIP-8151, once the signer's account has real code the recovery returns nothing, ECDSA.recover reverts, and every mint fails. The users who submit the vouchers cannot make the signer's code vouch in their transaction. The signer is 0x548e863ddd17f63342fe5d54c9f1b356ec608321, an account without code and with nonce 0 at the block, so it is presumed live; it is not migrated today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the source has none; ECDSA.recover is the only check (line 25).
- Ruled out: a way to replace the key: signer is immutable, set only in the constructor, the contract has no owner and is not a proxy (scaffold facts).
- Ruled out: a second mint path: mint is the only external function that calls _mint (line 43); there is no owner mint.
- Ruled out: a closed path: totalMinted is 5 of 777 at the block, and no flag or window guards mint.
- Ruled out: something that breaks with nobody migrating: no fixed gas amount; the recovery runs through the precompile with all gas.
- Ruled out: value at stake in the contract: it holds $0 and mint takes no payment; what users lose is the free mint.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
