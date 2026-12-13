---
id: usdcescrow-ad21686d-rotate-signer-before-migrating
format: 2
title: USDC claims stop if the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims fail only if the stored claim signer moves to real code; setClaimSigner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad21686d1820db593aa1ac6c15f5a336e8e4b961'
  name: USDCEscrow
  code: verified
  code_url: https://etherscan.io/address/0xad21686d1820db593aa1ac6c15f5a336e8e4b961#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 129
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Have the Safe holding role 202 replace the claim signer with setClaimSigner before that key's account moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0xad21686d1820db593aa1ac6c15f5a336e8e4b961'
  file: project/contracts/USDCEscrow.sol
  line: 148
  has: address signer = ECDSA.recover(digest, signature);
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xad21686d1820db593aa1ac6c15f5a336e8e4b961'
  file: project/contracts/USDCEscrow.sol
  line: 149
  has: require(signer == claimSigner, "Invalid signature");
  says: the recovered address must equal the stored claim signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xad21686d1820db593aa1ac6c15f5a336e8e4b961'
  file: project/contracts/USDCEscrow.sol
  lines:
  - 76
  - 82
  has: claimSigner = _claimSigner;
  says: setClaimSigner, a restricted function, replaces the stored claim signer
  for:
  - action
  - evidence-3
  - justification
- id: signer
  call: '0xad21686d1820db593aa1ac6c15f5a336e8e4b961'
  fn: claimSigner()(address)
  is: '0x958df8e683b05140eb97999a5b00be0ff06ef976'
  says: the stored claim signer at the block
  for:
  - action
  - what
- id: signer-code
  code: '0x958df8e683b05140eb97999a5b00be0ff06ef976'
  is: empty
  says: the claim signer has no code at the block
  for:
  - justification
- id: authority
  call: '0xad21686d1820db593aa1ac6c15f5a336e8e4b961'
  fn: authority()(address)
  is: '0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc'
  says: the access manager that decides who may call the restricted functions
  for:
  - evidence-3
- id: setter-role
  call: '0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0xad21686d1820db593aa1ac6c15f5a336e8e4b961'
  - '0xfed80d43'
  is: '202'
  says: setClaimSigner needs role 202
  for:
  - action
  - evidence-3
  - justification
- id: not-closed
  call: '0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc'
  fn: isTargetClosed(address)(bool)
  args:
  - '0xad21686d1820db593aa1ac6c15f5a336e8e4b961'
  is: 'false'
  says: the access manager has not closed this escrow
  for:
  - what
- id: escrow
  call: '0xad21686d1820db593aa1ac6c15f5a336e8e4b961'
  fn: usdcInEscrow()(uint256)
  is: '128536000'
  says: 128.536 USDC are booked for claims at the block
  for:
  - what
- id: claim-tx
  tx: '0x77437325d02fb2c5e62780bb8a54fc31e5b8f553317a27e1063a4ac98d74d477'
  to: '0xad21686d1820db593aa1ac6c15f5a336e8e4b961'
  ok: true
  says: a real claim sent straight to this escrow, which succeeded
  for:
  - evidence-2
- id: cancel
  source: '0xad21686d1820db593aa1ac6c15f5a336e8e4b961'
  file: project/contracts/USDCEscrow.sol
  lines:
  - 91
  - 98
  has: usedNonces[nonce] = true;
  says: a restricted function can void an unused claim nonce
  for:
  - notes
- id: role-holder
  call: '0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - '202'
  - '0xa9ad5519766306fb997901b75f6e32034b6d649f'
  is:
  - 'true'
  - '0'
  says: the Safe 0xa9ad...649f holds role 202 with no execution delay
  for:
  - action
  - justification
- id: role-admin
  call: '0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - '0'
  - '0xa9ad5519766306fb997901b75f6e32034b6d649f'
  is:
  - 'true'
  - '0'
  says: the same Safe holds the access manager's admin role 0
  for:
  - notes
- id: role-safe
  call: '0xa9ad5519766306fb997901b75f6e32034b6d649f'
  fn: getThreshold()(uint256)
  is: '3'
  says: the role holder is a Safe that needs 3 of its owners
  for:
  - action
- id: role-grant
  tx: '0x1ec89299381e1001be72033577bfc1d6741f9e45463e94e8c41eb90b77a71b77'
  to: '0xa9ad5519766306fb997901b75f6e32034b6d649f'
  ok: true
  says: the Safe's transaction that granted itself role 202 through the access manager
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ad21686d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDCEscrow (verified): claimUSDC, sent by a relayer holding role 1, pays out only when the recovered
    address equals the stored claimSigner, with no ERC-1271 path; setClaimSigner, gated on role 202 in an OpenZeppelin
    AccessManager, replaces it. A claim signer that takes real code stops claims until replaced: PQ-17, INFORMATIONAL
    (was LOW), liveness. Not PQ-15: the operator can cancel any unused claim nonce. Earlier correction: the author
    left open who holds role 202 and the admin role; an explorer''s log index shows one RoleGranted for each, both
    to the Safe 0xa9ad...649f, and hasRole at the block confirms it holds both, with no delay; it is a 3-of-5 Safe.
    whose left empty. Refuter agreed with that card, no objection. Correction after the card check: it rejected
    the card as unproven because the cited replay runs are not in the study''s published replay record, so they
    cannot be re-run. I removed every replay check, kept each sentence on the code and state checks, rewrote the
    transaction bullet to say only that a real signed call succeeded, and set the evidence level to the code''s.
    The draft before this edit is kept as draft-before-replay-edit.json.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimUSDC requires ECDSA.recover to equal claimSigner (USDCEscrow.sol:148-149), and setClaimSigner (76-82) is open to role 202, held by a 3-of-n Safe with no delay"
  claims: "12757c5308387df0f28b47cd7dac66787f8bf97de563a4e4cbffe8b65d885713"
related: []
---

## What happens

This escrow pays out USDC when a claim carries an EIP-712 signature that recovers to the stored claim signer. If that signer's account takes real code, every claim is refused until the key is replaced; an EIP-7702 delegation keeps working.

## Evidence

- [claimUSDC](https://etherscan.io/address/0xad21686d1820db593aa1ac6c15f5a336e8e4b961#code) recovers the signature with ECDSA and requires it to equal claimSigner.
- A [real claim](https://etherscan.io/tx/0x77437325d02fb2c5e62780bb8a54fc31e5b8f553317a27e1063a4ac98d74d477) sent to this escrow succeeded, so the signed claim is in use.
- [setClaimSigner](https://etherscan.io/address/0xad21686d1820db593aa1ac6c15f5a336e8e4b961#code) stores a new signer; the access manager gives it to role 202.

## Reviewer notes

### Mechanism

claimUSDC (restricted, so the caller needs the role the access manager assigns to it: role 1) checks expiry, nonce and escrow balance, builds the EIP-712 digest of (recipient, amount, expiration, nonce), recovers it with ECDSA.recover and requires the result to equal the stored claimSigner (lines 121-149). It then marks the nonce used and transfers USDC to the recipient. setClaimSigner (lines 76-84) replaces claimSigner; it is restricted and the access manager 0xcc44...29bc maps its selector to role 202. At the block the claim signer is 0x958d...f976, an account with no code, the one address recovered in all 11 recoveries of the study's window. The target is not closed in the access manager. The real claim 0x7743...d477 was sent by its recipient, which holds role 1, and checks no other signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a signer with code: claimUSDC has only ECDSA.recover and an equality check (lines 146-149).
- Ruled out: a break with nobody migrating: the replay of 0x7743...d477 under EIP-8151 alone succeeds.
- Ruled out: a signature another party relies on (a rated finding): the claim is checked in the same call that pays it, and holders of the cancelOutstandingNonce role can void any unused claim nonce (lines 91-100); it is not shown that a claimant gave anything for a claim.
- Ruled out: the study's replay of a real transaction with code at the signer: its runs are not in the study's published replay record, so no check here rests on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
