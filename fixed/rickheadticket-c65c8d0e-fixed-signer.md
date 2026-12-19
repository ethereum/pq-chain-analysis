---
id: rickheadticket-c65c8d0e-fixed-signer
format: 2
title: Ticket raffle coupons fail if the signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the coupon signer moves its own account to real code; the contract names that address
  itself.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  name: RickHeadTicket
  code: verified
  code_url: https://etherscan.io/address/0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3fda6ddbce8d7826560beb152c215d1b5134f494'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
evidence_level: source
checks:
- id: recover
  source: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  file: contracts/RickHeadTicket.sol
  line: 297
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: the coupon is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  file: contracts/RickHeadTicket.sol
  line: 298
  has: require(signer != address(0), "016");
  says: a recovery that returns nothing reverts the mint
  for:
  - what
- id: compare
  source: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  file: contracts/RickHeadTicket.sol
  line: 299
  has: return signer == _adminSigner;
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: decl
  source: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  file: contracts/RickHeadTicket.sol
  line: 58
  has: address private _adminSigner = 0xdf68A62aBB6B05C7b2b3BB8d1eF8898E4e3556D8;
  says: the signer address is written in the contract's source
  for:
  - justification
  - what
- id: modifier
  source: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  file: contracts/RickHeadTicket.sol
  lines:
  - 305
  - 313
  has: if(phase == SalePhase.Phase_Raffle){
  says: mint is let through only after a coupon check in the raffle phase
  for:
  - evidence-3
  - what
- id: setphase
  source: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  file: contracts/RickHeadTicket.sol
  lines:
  - 81
  - 87
  has: function setPhase(uint64 phasePrice_, SalePhase phase_)
  says: the owner can set the phase
  for:
  - what
- id: withdraw
  source: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  file: contracts/RickHeadTicket.sol
  lines:
  - 254
  - 258
  has: function withdraw() public onlyOwner {
  says: the owner withdraws what the contract holds
  for:
  - notes
- id: phase
  call: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  fn: phase()(uint8)
  is: 1
  says: the sale is in the public phase (1), not the raffle (0)
  for:
  - evidence-3
  - what
- id: owner
  call: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  fn: owner()(address)
  is: '0x3fda6ddbce8d7826560beb152c215d1b5134f494'
  says: the owner at the block
  for:
  - what
- id: slot
  storage: '0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa'
  slot: '0x0d'
  is: '0x000000000000000000000000df68a62abb6b05c7b2b3bb8d1ef8898e4e3556d8'
  says: storage slot 13 holds the signer address
  for:
  - evidence-2
  - justification
- id: signer-code
  code: '0xdf68a62abb6b05c7b2b3bb8d1ef8898e4e3556d8'
  is: empty
  says: the signer is a plain account today
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c65c8d0e, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Ticket raffle coupons fail if the signer''s account moves to real code. In the raffle phase, mint
    needs a coupon signed by the signer address the contract names. If that account takes real code, no coupon verifies;
    an EIP-7702 delegation still works. The sale is in its public phase now; the owner can set the raffle phase
    again. INFORMATIONAL PQ-17 (confirmed), moved from the old entry. Refuter agree. Reader (overnight rule): whose
    set to null (no check shows whose money it is).'
related: []
---

## What happens

In the raffle phase, mint needs a coupon signed by the signer address the contract names. If that account takes real code, no coupon verifies; an EIP-7702 delegation still works. The sale is in its public phase now; the owner can set the raffle phase again.

## Evidence

- [isVerifiedCoupon](https://etherscan.io/address/0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa#code) recovers the coupon with ecrecover and compares it with the stored signer.
- The [signer](https://etherscan.io/address/0xdf68A62aBB6B05C7b2b3BB8d1eF8898E4e3556D8) sits in storage slot 13 and has no code at the block.
- [The coupon check](https://etherscan.io/address/0xc65c8d0ec91692c7c5db6947e5fb6e5cdc1b62fa#code) runs only in the raffle phase; the sale is in the public phase.

## Reviewer notes

### Mechanism

mint is gated by the verifyCoupon modifier (RickHeadTicket.sol 305-313): in Phase_Raffle it hashes (couponType, msg.sender), calls isVerifiedCoupon, which ecrecovers the coupon (line 297), rejects the zero address (298) and returns signer == _adminSigner (299). _adminSigner is a plain state variable set in its declaration (line 58, storage slot 13); a text search of the verified source (contract, ERC721A, OpenZeppelin) finds no other reference to it, so nothing writes it after deployment. The contract is not a proxy (upgradeable: no). Under EIP-8151 ecrecover returns nothing for an account with real code, so the zero-address require reverts every raffle mint. In any other phase the modifier body is not entered. The owner (an EOA, nonce 47) can setPhase back to the raffle.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: isVerifiedCoupon has none (lines 293-300).
- Ruled out: a function that replaces the signer: the name _adminSigner appears only at lines 58 and 299 of the verified source; the contract is not upgradeable.
- Ruled out: other uses of ecrecover: the contract has one (line 297); the dossier shows no recoveries in its latest transactions (two safeTransferFrom calls).
- Ruled out: who holds the signer key: the source and the chain do not show it, so the action is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
