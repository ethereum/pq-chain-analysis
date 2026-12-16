---
id: opentermfactory-4927ce34-rotate-signer-before-migrating
format: 2
title: Loan factory's KYC signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; the owner can then set another signer, so only creation
  stops.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4927ce3402035b801a1beddc498b7fb2fe9ea181'
  name: OpenTermFactory
  project: accountable
  code: verified
  code_url: https://etherscan.io/address/0x4927ce3402035b801a1beddc498b7fb2fe9ea181#code
  copies: 2
  family: 5adc4f58804810f37d7189750a652b4d
  admin: '0xd6e677392016c2eb7663da524c34bca5dba6127a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any signer key with setSigner before that account takes real code; no signer is set today.
evidence_level: source
checks:
- id: gate
  source: '0x4927ce3402035b801a1beddc498b7fb2fe9ea181'
  file: StrategyFactoryBase.sol
  lines:
  - 38
  - 43
  has: modifier onlyVerified() {
  says: loan creation checks a stored signer's signature only when one is set, and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: unset
  call: '0x4927ce3402035b801a1beddc498b7fb2fe9ea181'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the stored KYC signer is unset, so no signature is checked
  for:
  - action
  - justification
  - what
- id: creates
  source: '0x4927ce3402035b801a1beddc498b7fb2fe9ea181'
  file: OpenTermFactory.sol
  lines:
  - 49
  - 55
  has: strategyProxies.push(strategyProxy);
  says: the factory's entry point deploys a new loan strategy through a proxy and records it
  for:
  - what
- id: count
  call: '0x4927ce3402035b801a1beddc498b7fb2fe9ea181'
  fn: getStrategiesCount()(uint256)
  is: 0
  says: no loan strategy has been created through this factory
  for:
  - notes
- id: setsigner
  source: '0x4927ce3402035b801a1beddc498b7fb2fe9ea181'
  file: StrategyFactoryBase.sol
  lines:
  - 72
  - 74
  has: function setSigner(address signer_) public override onlyOwner {
  says: only the owner can set or replace the stored signer key
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x4927ce3402035b801a1beddc498b7fb2fe9ea181'
  fn: owner()(address)
  is: '0xd6e677392016c2eb7663da524c34bca5dba6127a'
  says: the owner that can set or replace the signer key
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pendingowner
  call: '0x4927ce3402035b801a1beddc498b7fb2fe9ea181'
  fn: pendingOwner()(address)
  is: '0x4b07aaa370189e5603df56c84f59c5a59181bfb1'
  says: a two-step owner change is pending to another address
  for:
  - notes
- id: ownereoa
  code: '0xd6e677392016c2eb7663da524c34bca5dba6127a'
  is: empty
  says: the owner is an externally owned account
  for:
  - notes
- id: recover
  source: '0x4927ce3402035b801a1beddc498b7fb2fe9ea181'
  file: Authorizable.sol
  line: 84
  has: if (!SignatureChecker.isValidSignatureNow(signer_, digest, signature)) revert InvalidSignature();
  says: the signature must verify against the stored signer, over the call data, caller, nonce and expiry
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x4927ce3402035b801a1beddc498b7fb2fe9ea181'
  file: SignatureChecker.sol
  lines:
  - 22
  - 27
  has: isValidERC1271SignatureNow(signer, hash, signature);
  says: ECDSA is tried first; a signer whose account has code is then asked through ERC-1271
  for:
  - evidence-2
  - what
- id: ercsel
  source: '0x4927ce3402035b801a1beddc498b7fb2fe9ea181'
  file: SignatureChecker.sol
  lines:
  - 41
  - 46
  has: abi.decode(result, (bytes32)) == bytes32(IERC1271.isValidSignature.selector));
  says: the ERC-1271 fallback accepts only the final selector's magic value
  for:
  - evidence-2
  - what
- id: plainrecover
  source: '0x4927ce3402035b801a1beddc498b7fb2fe9ea181'
  file: ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the compiler's plain call to the precompile, not a fixed-gas call
  for:
  - notes
- id: team
  source: '0x4927ce3402035b801a1beddc498b7fb2fe9ea181'
  file: Authorizable.sol
  line: 14
  has: /// @custom:security-contact security@accountable.capital
  says: the verified source names the team's security contact, accountable.capital
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4927ce34, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Accountable''s OpenTermFactory (verified source): createOpenTermLoan runs through an onlyVerified
    modifier whose check is OZ 5.0.2''s SignatureChecker — ECDSA first, then ERC-1271 for a signer with code (final
    selector) — against the single stored signer that only the owner''s setSigner replaces (it refuses the zero
    address, so it replaces but cannot unset); the refuter added the check binding the modifier to the entry point.
    Re-rated LOW to INFORMATIONAL: PQ-17 migration notice, dormant — at the block signer() is the zero address so
    nothing is verified today, and the live owner (an EOA with a pending 2-step change) can install a signer; once
    set, the signer stops counting only if its account takes code that does not answer ERC-1271 for these digests;
    an EIP-7702 delegation keeps working. Nothing in use here: getStrategiesCount() is 0, this address''s own 90-day
    read is 0 (the study''s 5 family transactions cover the 2-copy family), 0 ETH; child loans run their own signer
    checks at their own addresses. Author and refuter agree (the refuter re-ran everything and closed the modifier-binding
    gap); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled: signer unset, onlyOwner setSigner, plain ecrecover then ERC-1271 on the stored signer; only createOpenTermLoan is gated; I read paused()=false at the block; no duplicate filed."
  claims: "33ca1a543907004dfe4936fefbfe44efdf3c182f8b7470da8fc99c59ac7814dc"
related: []
---

## What happens

This factory creates open-term loan contracts. Its KYC signer address is unset, so no signature is checked today; only the owner can set one. A set signer whose account takes real code stops verifying unless its new code answers ERC-1271, and creation reverts until the owner sets another signer.

## Evidence

- [Loan creation](https://etherscan.io/address/0x4927ce3402035b801a1beddc498b7fb2fe9ea181#code) carries a KYC check: with a signer set, the call must end in a valid signature from it.
- The [checker](https://etherscan.io/address/0x4927ce3402035b801a1beddc498b7fb2fe9ea181#code) tries ECDSA first; a signer with code is then asked through ERC-1271; an EIP-7702 delegation recovers.
- [setSigner](https://etherscan.io/address/0x4927ce3402035b801a1beddc498b7fb2fe9ea181#code) replaces the stored signer and only the contract's owner can call it.

## Reviewer notes

### Mechanism

createOpenTermLoan is the only function behind onlyVerified (StrategyFactoryBase.sol, lines 38-43): when the stored signer is not the zero address, the call must end in an expiry and a 65-byte signature. _verify (Authorizable.sol, lines 54-87) hashes the call data, this factory's address, the caller, its per-caller nonce and the expiry as an EIP-712 TxAuthData digest and requires SignatureChecker.isValidSignatureNow(signer_, digest, signature) (line 84) to pass, reverting KYCNotVerified otherwise. That checker (SignatureChecker.sol, lines 22-27) recovers with ECDSA first; if that fails it staticcalls the signer's own account with the final ERC-1271 selector and accepts only its magic value (lines 36-47). Under EIP-8151 an account that takes real code stops recovering - an EIP-7702 delegation still recovers - so a migrated signer counts only while its new code answers ERC-1271 for these digests; every loan creation reverts until the owner sets another key. setSigner (StrategyFactoryBase.sol, lines 72-74, over Authorizable.sol lines 40-43 and 177-181) writes the stored key and is onlyOwner. At the block the stored signer is unset, paused() is false, the owner is an EOA, a two-step owner change is pending, and no strategy has been created through this factory (count 0), so the signed path is dormant and a live owner can open it. The loan strategies this factory would create run their own signer checks on their own addresses; they are not this card.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The signature has another path for a signer with code: the checker falls back to the signer's account through ERC-1271 (SignatureChecker.sol, lines 22-27 and 36-47), so the break is only for new code that does not answer for these digests; an EIP-7702 delegation keeps working because the precompile still recovers.
- Ruled out: No fixed gas amount: the recovery is the compiler's plain call to the precompile (ECDSA.sol, line 142), not a call with a constant gas amount, so the fixed-gas issue does not apply.
- Ruled out: Nothing else in this contract reaches _verify: onlyVerified guards only createOpenTermLoan, and _verifyMany (Authorizable.sol, line 93) has no caller, so no other signed path exists.
- Ruled out: The scaffold read no proxy at this address, and this address's own storage (owner, pending owner, signer) is live state, so this is not unused implementation code.
- Ruled out: The study's row stands for two addresses running this code; this card is this address alone, and its state was read at the block.
- Ruled out: The study's row counts 5 transactions in 90 days across the code family; this address's own 90-day read is 0 and no loan has been created through it, so no use of the signed path is claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
