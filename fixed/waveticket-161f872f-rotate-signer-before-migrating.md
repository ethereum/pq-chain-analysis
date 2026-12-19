---
id: waveticket-161f872f-rotate-signer-before-migrating
format: 2
title: Wave Ticket sales stop if the sale signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the sale signer moves to real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x161f872fa9edd0f760c5cc8268fe4fda9e4d7fbb'
  name: WaveTicket
  code: verified
  code_url: https://etherscan.io/address/0x161f872fa9edd0f760c5cc8268fe4fda9e4d7fbb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x27f787f904d1c288fc6da3527d052518fb88f298'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setProtectedSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x161f872fa9edd0f760c5cc8268fe4fda9e4d7fbb'
  file: contracts/WaveProtectedSale.sol
  line: 48
  has: return ECDSA.recover(digest, signature);
  says: the signed purchase digest is recovered with ECDSA alone
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x161f872fa9edd0f760c5cc8268fe4fda9e4d7fbb'
  file: contracts/WaveProtectedSale.sol
  line: 16
  has: == PROTECTED_SIGNER, "Invalid signature"
  says: the recovered address must equal the stored signer or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x161f872fa9edd0f760c5cc8268fe4fda9e4d7fbb'
  file: contracts/WaveProtectedSale.sol
  lines:
  - 23
  - 25
  has: function setProtectedSigner(address signerAddress) external onlyOwner {
  says: the owner can replace the stored signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: purchase
  source: '0x161f872fa9edd0f760c5cc8268fe4fda9e4d7fbb'
  file: contracts/WaveTicket.sol
  line: 36
  has: isTransactionAuthorized(ticketInfo, signedPrice, nonce, signature)
  says: purchase requires the signer's signature
  for:
  - what
- id: upgrade
  source: '0x161f872fa9edd0f760c5cc8268fe4fda9e4d7fbb'
  file: contracts/WaveTicket.sol
  line: 74
  has: isTransactionAuthorized(ticketInfo, signedPrice, nonce, signature)
  says: upgrade requires the signer's signature
  for:
  - what
- id: signer
  storage: '0x161f872fa9edd0f760c5cc8268fe4fda9e4d7fbb'
  slot: '0x7'
  is: '0x000000000000000000010079836563f68a7f3cc0361d9f2db3ce897210aefaac'
  says: slot 7 holds the signer 0x836563f6...aefaac, set and non-zero
  for:
  - action
  - what
- id: signer-code
  code: '0x836563f68a7f3cc0361d9f2db3ce897210aefaac'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: owner
  call: '0x161f872fa9edd0f760c5cc8268fe4fda9e4d7fbb'
  fn: owner()(address)
  is: '0x27f787f904d1c288fc6da3527d052518fb88f298'
  says: the owner who can call setProtectedSigner is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x27f787f904d1c288fc6da3527d052518fb88f298'
  min: 140
  says: the owner account has sent 140 transactions, a live key
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-161f872f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WaveTicket: purchase and upgrade need an ECDSA signature of one stored signer (slot 7, no code, nonce
    0, presumed live), no ERC-1271; the live owner (140 transactions) can replace it with setProtectedSigner. Migration
    notice, PQ-17, INFORMATIONAL (re-rated from the study''s LOW). Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase and upgrade require ECDSA.recover == PROTECTED_SIGNER (WaveProtectedSale.sol:16,48); onlyOwner setProtectedSigner (23-25), owner live at nonce 140; no pause guard"
  claims: "ec26c02dffe308d939a072638ad0a11e581e974e09a08fb2023fb9885cc7a615"
related: []
---

## What happens

Wave Ticket sells and upgrades its tickets when one stored signer key has signed the buyer's price with ECDSA. If that signer's account moves to real code, new sales and upgrades are refused; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- [getSigner](https://etherscan.io/address/0x161f872fa9edd0f760c5cc8268fe4fda9e4d7fbb#code) recovers the signature with ECDSA and requires it to equal the stored signer.
- [setProtectedSigner](https://etherscan.io/address/0x161f872fa9edd0f760c5cc8268fe4fda9e4d7fbb#code) lets the owner replace the signer key at any time.

## Reviewer notes

### Mechanism

purchase (WaveTicket.sol line 36) and upgrade (line 74) run the isTransactionAuthorized modifier (WaveProtectedSale.sol lines 14-19), which builds an EIP-712 digest of buyer, ticket info, price and nonce and calls OpenZeppelin ECDSA.recover (line 48), then requires the result to equal PROTECTED_SIGNER (line 16). Storage slot 7 holds PROTECTED_SIGNER 0x836563f68a7f3cc0361d9f2db3ce897210aefaac, packed with nextTicketId (0x79) and transferControlEnabled (true). The signer has no code and nonce 0 at the block. setProtectedSigner (lines 23-25) is onlyOwner; owner() is 0x27f787f9...f298, an account with no code and nonce 140, so a live key can rotate the signer. Under EIP-8151 a signer with real code recovers nothing, ECDSA.recover reverts, and purchase and upgrade revert. renew needs no signature and keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: getSigner calls ECDSA.recover alone (WaveProtectedSale.sol line 48).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA uses the ecrecover builtin, which forwards all gas.
- Ruled out: a direct path that sells without a signature: no other function mints; renew extends a ticket already held and needs no signature.
- Ruled out: a closed path: the contract has no pause, the signer is set to a non-zero account, and the owner is a live account.
- Ruled out: not in use or a proxy: the address is not a proxy and the dossier lists no copies of its code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
