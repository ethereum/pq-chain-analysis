---
id: exquisiteagentmintextension-06d80491-rotate-signer-before-migrating
format: 2
title: Exquisite claim verifier key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims work until the verifier key moves to real code; the owner can replace that key with one call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06d804917290f3899515594acf5a0960c5bb238a'
  name: ExquisiteAgentMintExtension
  code: verified
  code_url: https://etherscan.io/address/0x06d804917290f3899515594acf5a0960c5bb238a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x287bc6999695f3769a11fac09081ddcdfd82be43'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the claim verifier with setClaimVerifier before moving the verifier key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x06d804917290f3899515594acf5a0960c5bb238a'
  file: src/ExquisiteAgentMintExtension.sol
  lines:
  - 676
  - 677
  has: if (recovered != verifier) revert InvalidClaimSignature(recovered, verifier);
  says: the voucher signature is recovered with ECDSA and must equal the stored claimVerifier
  for:
  - evidence-1
  - justification
  - what
- id: mintrecipient
  source: '0x06d804917290f3899515594acf5a0960c5bb238a'
  file: src/ExquisiteAgentMintExtension.sol
  line: 616
  has: _mintAndBindSourceAgent(voucher.recipient, voucher.sourceAgentId);
  says: a teleburn claim mints the token to the recipient named in the voucher
  for:
  - what
  - whose
- id: setter
  source: '0x06d804917290f3899515594acf5a0960c5bb238a'
  file: src/ExquisiteAgentMintExtension.sol
  lines:
  - 1024
  - 1030
  has: claimVerifier = newClaimVerifier;
  says: setClaimVerifier, owner-only, replaces the stored verifier key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verifier
  call: '0x06d804917290f3899515594acf5a0960c5bb238a'
  fn: claimVerifier()(address)
  is: '0xe2a76943a6a3c70e758d451d2abb5f44c44f8663'
  says: the verifier key at the block
  for:
  - evidence-2
  - what
- id: verifiercode
  code: '0xe2a76943a6a3c70e758d451d2abb5f44c44f8663'
  is: empty
  says: the verifier key's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x06d804917290f3899515594acf5a0960c5bb238a'
  fn: owner()(address)
  is: '0x287bc6999695f3769a11fac09081ddcdfd82be43'
  says: the owner is a live Safe at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x287bc6999695f3769a11fac09081ddcdfd82be43'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs two signatures
  for:
  - evidence-2
- id: safeowners
  call: '0x287bc6999695f3769a11fac09081ddcdfd82be43'
  fn: isOwner(address)(bool)
  args:
  - '0xe2a76943a6a3c70e758d451d2abb5f44c44f8663'
  is: 'true'
  says: the verifier key is one of the owner Safe's owners, so the team holds it
  for:
  - action
  - evidence-2
- id: paused
  call: '0x06d804917290f3899515594acf5a0960c5bb238a'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - evidence-3
- id: phase
  call: '0x06d804917290f3899515594acf5a0960c5bb238a'
  fn: currentPhase()(uint8)
  is: '4'
  says: the mint phase is Public
  for:
  - evidence-3
- id: reserve
  call: '0x06d804917290f3899515594acf5a0960c5bb238a'
  fn: claimReserveRemaining()(uint256)
  is: '4383'
  says: 4,383 claims are still reserved
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-06d80491, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ExquisiteAgentMintExtension. A claim needs a voucher signed by one stored verifier key; the owner,
    a 2-of-3 Safe, can replace it with setClaimVerifier. PQ-17, INFORMATIONAL. Not a signature relied on earlier:
    the burn comes before the voucher, which the backend can sign again. The refuter agrees; no correction made.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires ECDSA recovery to equal the stored verifier key, no ERC-1271; owner Safe replaces it with setClaimVerifier by a direct call: PQ-17, covered."
  claims: "6aaa4ce835e6aacb50f3e859b956229d56d84d70b673d58db134b750e1424240"
related: []
---

## What happens

This mint extension mints claimed Exquisite agents to the recipient named in a voucher signed by one stored verifier key. If that key's account takes real code, claims are refused until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyClaimVoucher](https://etherscan.io/address/0x06d804917290f3899515594acf5a0960c5bb238a#code) recovers the voucher signature with ECDSA and requires it to equal claimVerifier.
- [setClaimVerifier](https://etherscan.io/address/0x06d804917290f3899515594acf5a0960c5bb238a#code) lets the owner, a Safe that needs two signatures, replace the key; the verifier key is one of the Safe's owners.
- At the block the [contract](https://etherscan.io/address/0x06d804917290f3899515594acf5a0960c5bb238a#code) is unpaused in its public phase, with 4,383 claims still reserved.

## Reviewer notes

### Mechanism

claimTeleburn and claimForge (lines 605-638) call _verifyClaimVoucher (lines 657-678), which hashes the voucher with EIP-712, recovers the signer with OpenZeppelin ECDSA.recoverCalldata (the ecrecover builtin, all gas forwarded) and reverts unless it equals the stored claimVerifier. The token is then minted to voucher.recipient. The owner replaces claimVerifier with setClaimVerifier (lines 1024-1030) or proposeClaimVerifier/acceptClaimVerifier (lines 1034-1049). At block 26,438,999 claimVerifier is 0xe2a76943a6a3c70e758d451d2abb5f44c44f8663, an account without code (nonce 441); the owner is a Safe 1.4.1 with threshold 2 whose three owners include the verifier key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: _verifyClaimVoucher has none (lines 657-678).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls the ecrecover builtin (ECDSA.sol line 190), which forwards all gas.
- Ruled out: a signature others already relied on: the burn happens before the voucher is signed, and while the owner can set a new key the backend can sign the claim again with unused nonces, so a migrating verifier voids nothing for good.
- Ruled out: a dormant path: the contract is not paused, its phase is Public and 4,383 claims are still reserved at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
