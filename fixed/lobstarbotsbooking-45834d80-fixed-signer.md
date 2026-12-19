---
id: lobstarbotsbooking-45834d80-fixed-signer
format: 2
title: Lobstarbots booking stops if its fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Bookings need a signature from a key fixed in the code; nothing can replace it if that key takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45834d801dfdf136a17abce0e5738fc600ec6989'
  name: LobstarbotsBooking
  code: verified
  code_url: https://etherscan.io/address/0x45834d801dfdf136a17abce0e5738fc600ec6989#code
  copies: 1
  upgradeable: 'no'
  admin: '0x61d910d6332f23b39d4c727eaf8f1dd288406e94'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the booking signer key as a plain account, or deploy a booking contract with a replaceable signer before
  migrating it.
evidence_level: source
checks:
- id: signer
  source: '0x45834d801dfdf136a17abce0e5738fc600ec6989'
  file: LobstarsBot_Booking.sol
  line: 42
  has: address private constant _signerAddress = 0x542eA56F66bbCe7A7704b96fB130f08C03306061;
  says: the signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x45834d801dfdf136a17abce0e5738fc600ec6989'
  file: LobstarsBot_Booking.sol
  line: 106
  has: return _signerAddress == ECDSA.recover(hash, signature);
  says: the recovered address must equal the fixed signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: book
  source: '0x45834d801dfdf136a17abce0e5738fc600ec6989'
  file: LobstarsBot_Booking.sol
  line: 57
  has: if (!_isTrustedSigner(hash, signature)) revert UntrustedSigner();
  says: bookSlot reverts unless the fixed signer signed
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x45834d801dfdf136a17abce0e5738fc600ec6989'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-45834d80, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Lobstar bots booking (verified): booking a slot needs a signature from a signer fixed in the
    code (0x542e...6061, plain, nonce 0), with no setter or upgrade. Re-rated from MEDIUM to INFORMATIONAL PQ-17;
    holds no ETH. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bookSlot (line 57) requires ECDSA.recover to equal the constant _signerAddress (lines 42, 106); no setter, no ERC-1271 path, only owner function is setBookingSlotsCount"
  claims: "9ea7eea4a6c1daf7bd541b8aacb8ce29c41b994288ed51137f5f73e7f5cf2504"
related: []
---

## What happens

Lobstarbots holders book a time slot with bookSlot, which needs a signature recovered with ECDSA from one signer address fixed in the code. If that key moves its account to real code, every booking fails; an EIP-7702 delegation keeps working. The contract holds no ETH.

## Evidence

- [_isTrustedSigner](https://etherscan.io/address/0x45834d801dfdf136a17abce0e5738fc600ec6989#code) compares the recovered address with the constant _signerAddress.

## Reviewer notes

### Mechanism

bookSlot (lines 50-69) checks the slot, token ownership and expiry, rebuilds the hash, then requires _isTrustedSigner (line 57). _isTrustedSigner (line 106) compares ECDSA.recover(hash, signature) with _signerAddress, a constant set at line 42 (0x542eA56F66bbCe7A7704b96fB130f08C03306061). No function changes it; the only owner function is setBookingSlotsCount (line 72). The contract cannot be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: none, it is a constant (line 42) and the only owner setter is setBookingSlotsCount (line 72)
- Ruled out: an ERC-1271 path: _isTrustedSigner uses ECDSA.recover only (line 106)
- Ruled out: the signer already has code: none at the block, nonce 0 (an off-chain signing key)

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
