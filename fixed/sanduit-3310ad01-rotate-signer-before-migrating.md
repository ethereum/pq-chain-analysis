---
id: sanduit-3310ad01-rotate-signer-before-migrating
format: 2
title: Free accessory claims stop if the claim signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: The signer check fails only once the signer account takes real code; the admin can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  name: SANDUIT
  code: verified
  code_url: https://etherscan.io/address/0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7#code
  proxy_of: '0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7'
  copies: 2
  family: 9101ee9b1bb97a6a208200cf267a85c7
  upgradeable: 'yes'
value:
  usd: 445
  whose: operator
  basis: held
activity:
  txs_90d: 377
impact: liveness
action: Set a new claim signer with setSigner before the current signer's account moves to real code.
evidence_level: executed
checks:
- id: recover
  source: '0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7'
  file: src/SANDUIT.sol
  lines:
  - 584
  - 585
  has: if (recovered != $.signer) revert InvalidSignature();
  says: a claim signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: claimfree
  source: '0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7'
  file: src/SANDUIT.sol
  lines:
  - 476
  - 478
  has: // Claim = free, no cost added, doesn't count against cap
  says: an item with a signature is a free claim validated against the signer
  for:
  - what
- id: paid
  source: '0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7'
  file: src/SANDUIT.sol
  lines:
  - 479
  - 496
  has: totalCost += price * amount;
  says: an item without a signature is bought at the listed price, with no signer check
  for:
  - what
- id: setter
  source: '0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7'
  file: src/SANDUIT.sol
  lines:
  - 294
  - 297
  has: function setSigner(address _signer) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin role replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-read
  call: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  fn: getSigner()(address)
  is: '0xabf230df27e90be643cab1e175643818c7d0c64d'
  says: the stored claim signer at the block
  for:
  - action
  - what
- id: signer-eoa
  code: '0xabf230df27e90be643cab1e175643818c7d0c64d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
- id: paused
  call: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: tx
  tx: '0x0c68e2968b0aa5627a3a73792b84d60a0bd8a5ce04116a54b974a7c3494e8c0e'
  to: '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  ok: true
  says: a real acquire call with claim signatures succeeded
  for:
  - evidence-2
- id: replay-code
  replay: '0x0c68e2968b0aa5627a3a73792b84d60a0bd8a5ce04116a54b974a7c3494e8c0e'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the signer the claim reverts
  for:
  - evidence-2
  - what
- id: replay-deleg
  replay: '0x0c68e2968b0aa5627a3a73792b84d60a0bd8a5ce04116a54b974a7c3494e8c0e'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer the claim still succeeds
  for:
  - evidence-2
  - what
- id: proceeds
  source: '0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7'
  file: src/SANDUIT.sol
  line: 201
  has: _getUsdc().safeTransferFrom(msg.sender, address(this), totalCost);
  says: buyers pay USDC into the contract
  for:
  - whose
- id: withdraw
  source: '0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7'
  file: src/SANDUIT.sol
  lines:
  - 310
  - 313
  has: function withdrawUsdc() external nonReentrant onlyRole(WITHDRAWER_ROLE) {
  says: the operator's withdrawer role takes the whole USDC balance
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3310ad0117333f3b9d25857949df5a2e0856de3b'
  is: 445000000
  says: the contract holds 445 USDC of sale proceeds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3310ad01, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: claims do not break only on migration; real claim tx 0xe851... reverts under EIP-8151
    alone, so the card should drop ''breaks only if''; breaks-by-itself: a rated breaks-at-activation finding (PQ-18,
    a sender''s tight gas limit, LOW) is missing for this address; it needs an eip8151_more_gas replay of 0xe851...
    to confirm the cause (the card was edited after this answer)'
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SANDUIT free accessory claims need a signature from one stored signer, replaceable by the admin
    role with setSigner; a replay shows claims reverting with real code at the signer and working with a 7702 delegation.
    PQ-17, INFORMATIONAL (re-rated from LOW), candidate (open question: who holds DEFAULT_ADMIN_ROLE). Refuter''s
    objection (a claim with a tight gas limit reverts under EIP-8151 alone) is the separate, already filed card
    sanduit-3310ad01-sender-gas-limits; the justification now speaks only of the signer check.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SANDUIT.sol:584-585 refuses a claim unless ECDSA.recover equals the stored signer (an EOA at the block); setSigner (294-297) replaces it; paid items (479-496) need no operator signature."
  claims: "9f80da85d3f0a9b9ed76b75ebb77579198ac0bca1ca66b44f9c27f3000e1d363"
related: []
---

## What happens

SANDUIT sells SAN accessories for USDC and hands them out free against a claim signed by one stored signer key. If that key's account moves to real code, every claim is refused until the key is replaced; an EIP-7702 delegation keeps working. Paid purchases need no signature.

## Evidence

- [acquire](https://etherscan.io/address/0x45cdb53b4ecf214709eb7d6f4feeb4369260eab7#code) recovers each claim signature and refuses it unless it is the stored signer; setSigner replaces that key.
- [A real claim](https://etherscan.io/tx/0x0c68e2968b0aa5627a3a73792b84d60a0bd8a5ce04116a54b974a7c3494e8c0e) reverts when replayed with real code at the signer, and succeeds with an EIP-7702 delegation there.

## Reviewer notes

### Mechanism

acquire (SANDUIT.sol lines 178-203) runs _processAcquisitions; an item with a signature goes to _validateAndMarkClaimSignature (lines 572-593), which builds the EIP-712 Claim digest over msg.sender, token id, max amount and deadline, recovers it with ECDSA.recover (line 584) and reverts InvalidSignature unless the result equals the stored signer (line 585). The stored signer at the block is 0xabf230df27e90be643cab1e175643818c7d0c64d, an account without code. setSigner (lines 294-299) replaces it and is restricted to DEFAULT_ADMIN_ROLE, the same role that authorises upgrades (line 597). Items without a signature are paid purchases checked against price, listing and cap (lines 479-497), with no signature from the operator. The contract is not paused at the block. The replay of a real 15-claim acquire call (0x0c68…) reverts with real code at the signer and succeeds with a delegation; the call reaches only this proxy and its total cost is zero, so no USDC permit runs.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the claim check has none, only ECDSA.recover and an equality test (lines 584-585).
- Ruled out: a rated signature-rechecked finding: a grantee gives nothing for a claim signature before redeeming it, and the admin can already void every outstanding claim with setSigner, without the signer migrating.
- Ruled out: the USDC permit in acquire (line 199) is the buyer's own signature, checked by USDC inside try/catch, and transferFrom on an existing allowance still works (line 201); it is USDC's path, not this contract's key.
- Ruled out: a separate issue for the reader to link: the real transaction 0xe8510110441b5e3931a711c2e2adb7abdf7ff95aab9a26fc68fd281ae352bf72 (gas limit 182,302, 174,354 used today) fails in the EIP-8151 replay with nobody migrating, so a sender-gas-limits card may be due on this address; the dossier lists no more-gas run for it.
- Ruled out: admin candidates read with hasRole(DEFAULT_ADMIN_ROLE, …) at the block: the signer 0xabf2…, the senders 0xcd3a… and 0x9908…, and SANSWAP's owner 0x658f… all return false.

### Questions

- Which account holds DEFAULT_ADMIN_ROLE on 0x3310ad0117333f3b9d25857949df5a2e0856de3b at block 26,438,999 (its RoleGranted and RoleRevoked logs), and is that account live? Only it can call setSigner or upgrade, so the action depends on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
