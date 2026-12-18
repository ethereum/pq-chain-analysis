---
id: sidusdutchauction-ef71ded2-rotate-signer-before-migrating
format: 2
title: Auction purchases stop if an approved signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; an admin can approve another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef71ded22ed88f21fded0ac267a81489b226c746'
  name: SidusDutchAuction
  code: verified
  code_url: https://etherscan.io/address/0xef71ded22ed88f21fded0ac267a81489b226c746#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve a new signer with setSigner and remove the old one before the signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xef71ded22ed88f21fded0ac267a81489b226c746'
  file: contracts/sidusAuctionWithout1155.sol
  line: 49
  has: require(signers[_msgForSign.recover(signature)], "bad signer");
  says: buyItem recovers the signature with ECDSA and requires an approved signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xef71ded22ed88f21fded0ac267a81489b226c746'
  file: contracts/sidusAuctionWithout1155.sol
  lines:
  - 26
  - 31
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: setSigner, callable by the admin role, approves or removes a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xef71ded22ed88f21fded0ac267a81489b226c746'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: keeper-admin
  call: '0xef71ded22ed88f21fded0ac267a81489b226c746'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9fcb6dca9a09ca487d152805ce585396ea1ff053'
  is: false
  says: the payment keeper does not hold the admin role
  for:
  - notes
- id: keeper-signer
  call: '0xef71ded22ed88f21fded0ac267a81489b226c746'
  fn: signers(address)(bool)
  args:
  - '0x9fcb6dca9a09ca487d152805ce585396ea1ff053'
  is: false
  says: the payment keeper is not an approved signer
  for:
  - notes
- id: signer-set
  call: '0xef71ded22ed88f21fded0ac267a81489b226c746'
  fn: signers(address)(bool)
  args:
  - '0xcbcca1b18d947c7f0d5687f588f9874a4236b305'
  is: true
  says: 0xcbcca1b1...b305 is an approved signer at the block
  for:
  - action
  - what
- id: signer-eoa
  code: '0xcbcca1b18d947c7f0d5687f588f9874a4236b305'
  is: empty
  says: the approved signer has no code
  for:
  - notes
- id: setsigner-tx
  tx: '0xb325b3591e9bff2ee689cc9d4f3e89885afe1056b761d8d921bfa756fec77884'
  to: '0xef71ded22ed88f21fded0ac267a81489b226c746'
  ok: true
  says: the admin called setSigner(0xcbcca1b1...b305, true) on this address
  for:
  - notes
- id: admin-role
  call: '0xef71ded22ed88f21fded0ac267a81489b226c746'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x721d09419d625414b4fabcaae5313e73e7c3ddb2'
  is: true
  says: 0x721d...ddb2 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin-eoa
  code: '0x721d09419d625414b4fabcaae5313e73e7c3ddb2'
  is: empty
  says: the admin is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: admin-nonce
  nonce: '0x721d09419d625414b4fabcaae5313e73e7c3ddb2'
  min: 168
  says: the admin has sent at least 168 transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ef71ded2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a notice must say what to do first; it should read: approve a new signer key
    with setSigner and remove the old one before the signer''s account takes real code (the card was edited after
    this answer)'
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (whether buyItem was ever used not established): Sidus Dutch auction
    purchases need an approved signer''s ECDSA signature; the live admin can setSigner. Corrected after a refuter:
    the action now names the signer swap. LOW -> INFORMATIONAL.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "c9677ce53b392c5d1e39772c90c9616912607459d1e35a4618d01e330e907aae"
related: []
---

## What happens

This auction sells items only when a purchase carries an ECDSA signature from an address the admin approved as signer. If that signer's account takes real code, purchases revert; an EIP-7702 delegation keeps working. It is not paused.

## Evidence

- [buyItem](https://etherscan.io/address/0xef71ded22ed88f21fded0ac267a81489b226c746#code) recovers the signature with ECDSA and requires the result to be an approved signer.
- [setSigner](https://etherscan.io/address/0xef71ded22ed88f21fded0ac267a81489b226c746#code) lets the holder of the admin role approve or remove a signer.

## Reviewer notes

### Mechanism

buyItem (lines 38-66, whenNotPaused) hashes payType, amount, itemId, msg.sender and tokenAddress as an eth-signed message, recovers it with OpenZeppelin ECDSA (line 49) and requires signers[recovered]. It then forwards ETH to paymentKeeper with transfer, or pulls tokens from the buyer straight to paymentKeeper, so the contract keeps nothing. setSigner (lines 26-31, onlyRole(DEFAULT_ADMIN_ROLE)) sets or clears a signer. The constructor gives DEFAULT_ADMIN_ROLE and PAUSEMODE_ROLE to the deployer. At the block 0xcbcca1b18d947c7f0d5687f588f9874a4236b305 is an approved signer without code (set by the deployer in tx 0xb325b359), 0x721d09419d625414b4fabcaae5313e73e7c3ddb2, an account without code with 168 transactions, holds DEFAULT_ADMIN_ROLE, and the contract is not paused, holds no ETH or priced tokens, and had no calls in 90 days.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: buyItem only compares the ECDSA-recovered address with the signers mapping (line 49).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover through a plain staticcall to the precompile.
- Ruled out: the payment keeper 0x9fcb6dca9a09ca487d152805ce585396ea1ff053 as admin or signer: hasRole(DEFAULT_ADMIN_ROLE) and signers() both return false for it.
- Ruled out: a proxy or upgrade path: the tool read no proxy slots and no upgrade selector.
- Ruled out: the key being unset or already code: 0xcbcca1b1...b305 is approved and has no code; the admin 0x721d...ddb2 holds DEFAULT_ADMIN_ROLE, has no code and has sent 168 transactions.

### Questions

- Was buyItem ever called (buy events)? The contract had no calls in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
