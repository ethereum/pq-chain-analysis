---
id: topbridge-b552deae-rotate-signer-before-migrating
format: 2
title: TopBridge payout signers must add a new key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Payouts stop for a signer whose account takes real code; any signer can add a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb552deaeb776bf76c9e94c87bf2759cd90468ce7'
  name: TopBridge
  code: verified
  code_url: https://etherscan.io/address/0xb552deaeb776bf76c9e94c87bf2759cd90468ce7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5e73a506f4c5f00845513ce9b84c3f4ed8209159'
value:
  usd: 101
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with addSigner before moving a signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb552deaeb776bf76c9e94c87bf2759cd90468ce7'
  file: contracts/topbridge.sol
  line: 237
  has: require(isSigner(ecrecover(toEthSignedMessageHash(hash), sig.v, sig.r, sig.s)), "Incorrect Signer");
  says: the payout signature is recovered with ecrecover and must come from a signer
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0xb552deaeb776bf76c9e94c87bf2759cd90468ce7'
  file: contracts/topbridge.sol
  lines:
  - 246
  - 247
  has: uint256 amount = _payToAddress(_user, toSwapAmount, pairs);
  says: after the signer check the contract pays the user
  for:
  - what
- id: add
  source: '0xb552deaeb776bf76c9e94c87bf2759cd90468ce7'
  file: contracts/topbridge.sol
  lines:
  - 62
  - 64
  has: function addSigner(address account) public onlySigner {
  says: any signer can add a signer by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xb552deaeb776bf76c9e94c87bf2759cd90468ce7'
  fn: isSigner(address)(bool)
  args:
  - '0x40fc5ca16ef50951149a5eeeee08ba372b8142cd'
  is: 'true'
  says: the address recovered in the known payout holds the signer role at the block
  for:
  - evidence-2
- id: signercode
  code: '0x40fc5ca16ef50951149a5eeeee08ba372b8142cd'
  is: empty
  says: that signer has no code at the block
  for:
  - notes
- id: paytx
  tx: '0x7a3c656e2386b5c75843e5964d97012537e77a948c669490ce62a548d02f2529'
  to: '0xb552deaeb776bf76c9e94c87bf2759cd90468ce7'
  ok: true
  says: a payout ran through this contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b552deae-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: payWithPermit (topbridge.sol, lines 220-250) hashes the payout fields, recovers the signer with
    ecrecover (line 237) and requires isSigner on the result, then pays the user from the contract''s stable token
    (lines 204-218). The signer role is a stored set: addSigner (lines 62-64) is callable by any signer directly,
    renounceSigner (66-68) removes the caller. At the block, 0x40fc5ca16ef50951149a5eeeee08ba372b8142cd, the address
    recovered in the one known payout, holds the role and has no code. The owner does not hold the role. INFORMATIONAL
    PQ-17 (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All six checks re-run true at the block: payWithPermit pays out only when ecrecover returns an address with the signer role, and any signer can call addSigner, which backs PQ-17, migration-notice, INFORMATIONAL, liveness and the addSigner action. The open question about the full signer set rightly keeps it a candidate."
  claims: "5228f270fdb39bd7ce4bc25726452f6baa5c805d946975a51cca25d8cb3b48d7"
related: []
---

## What happens

TopBridge pays out a bridged transfer only when the payout message is signed by an address that holds its signer role. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [payWithPermit](https://etherscan.io/address/0xb552deaeb776bf76c9e94c87bf2759cd90468ce7#code) recovers the signature with ecrecover and requires the recovered address to hold the signer role.
- [addSigner](https://etherscan.io/address/0xb552deaeb776bf76c9e94c87bf2759cd90468ce7#code) lets any signer give the role to another address by a direct call.

## Reviewer notes

### Mechanism

payWithPermit (topbridge.sol, lines 220-250) hashes the payout fields, recovers the signer with ecrecover (line 237) and requires isSigner on the result, then pays the user from the contract's stable token (lines 204-218). The signer role is a stored set: addSigner (lines 62-64) is callable by any signer directly, renounceSigner (66-68) removes the caller. At the block, 0x40fc5ca16ef50951149a5eeeee08ba372b8142cd, the address recovered in the one known payout, holds the role and has no code. The owner does not hold the role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: payWithPermit has none (line 237).
- Ruled out: a fixed gas amount for the recovery: it uses the ecrecover builtin, which forwards all gas (line 237).
- Ruled out: an upgrade path: the contract is not a proxy.

### Questions

- Which other addresses hold the signer role at the block? Only the SignerAdded and SignerRemoved logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
