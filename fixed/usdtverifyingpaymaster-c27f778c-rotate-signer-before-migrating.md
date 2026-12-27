---
id: usdtverifyingpaymaster-c27f778c-rotate-signer-before-migrating
format: 2
title: Paymaster stops sponsoring gas if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc27f778c107e1c42cd3d0f39575624a12254b22e'
  name: USDTVerifyingPaymaster
  code: verified
  code_url: https://etherscan.io/address/0xc27f778c107e1c42cd3d0f39575624a12254b22e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa633753ab7fcaff1a467032d4dfdd6c59a894f1f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Set a new signer key with setVerifyingSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc27f778c107e1c42cd3d0f39575624a12254b22e'
  file: contracts/Production/USDTVerifyingPaymaster.sol
  line: 272
  has: ECDSA.tryRecover(ethSignedHash, signature);
  says: the paymaster signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc27f778c107e1c42cd3d0f39575624a12254b22e'
  file: contracts/Production/USDTVerifyingPaymaster.sol
  lines:
  - 273
  - 278
  has: recovered != verifyingSigner
  says: a recovered address other than the stored signer makes validation fail
  for:
  - evidence-1
  - justification
  - what
- id: sponsored
  source: '0xc27f778c107e1c42cd3d0f39575624a12254b22e'
  file: contracts/Production/USDTVerifyingPaymaster.sol
  lines:
  - 284
  - 292
  has: // For verifying mode, we sponsor the gas
  says: a matching signature makes the paymaster sponsor the gas
  for:
  - what
  - whose
- id: usdtmode
  source: '0xc27f778c107e1c42cd3d0f39575624a12254b22e'
  file: contracts/Production/USDTVerifyingPaymaster.sol
  lines:
  - 293
  - 306
  has: // Regular mode - check balance and allowance
  says: the unsigned mode charges USDT and checks no signature
  for:
  - what
- id: setter
  source: '0xc27f778c107e1c42cd3d0f39575624a12254b22e'
  file: contracts/Production/USDTVerifyingPaymaster.sol
  lines:
  - 161
  - 165
  has: function setVerifyingSigner(address _verifyingSigner) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xc27f778c107e1c42cd3d0f39575624a12254b22e'
  fn: owner()(address)
  is: '0xa633753ab7fcaff1a467032d4dfdd6c59a894f1f'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xc27f778c107e1c42cd3d0f39575624a12254b22e'
  fn: verifyingSigner()(address)
  is: '0xa633753ab7fcaff1a467032d4dfdd6c59a894f1f'
  says: the stored signer at the block is the owner's address
  for:
  - action
  - evidence-2
  - what
- id: signercode
  code: '0xa633753ab7fcaff1a467032d4dfdd6c59a894f1f'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc27f778c107e1c42cd3d0f39575624a12254b22e'
  is: '162949418104969'
  says: the paymaster's own deposit at EntryPoint, from which sponsored gas is paid
  for:
  - whose
- id: tx
  tx: '0x07d6a30aabe4fe15a37d49d0f177732397b2b744586ecf80f218f9d16f4240f2'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a bundle through EntryPoint that used this paymaster succeeded
  for:
  - evidence-3
- id: sponsoredlog
  logs: '0xc27f778c107e1c42cd3d0f39575624a12254b22e'
  topic: '0x44444674e9b055080dcf15ab8e110ecf38cc750bfe258f1deb6d3f2181d40ac5'
  from: 26426416
  to: 26426416
  min: 1
  says: the paymaster emitted SponsoredOperation, so a signature matched the stored signer
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0xc27f778c107e1c42cd3d0f39575624a12254b22e'
  fn: setVerifyingSigner(address)()
  args: &id001
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xa633753ab7fcaff1a467032d4dfdd6c59a894f1f'
  is: []
  says: the owner can replace the signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0xc27f778c107e1c42cd3d0f39575624a12254b22e'
  fn: setVerifyingSigner(address)()
  args: *id001
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: anyone else is refused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-c27f778c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; ZenX USDTVerifyingPaymaster sponsors only with its stored ECDSA
    signer, which the owner can replace (setVerifyingSigner). Live: sponsored op 2026-11-16. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers and matches verifyingSigner, owner setVerifyingSigner; live: sponsored op tx 2026-11-16; USDT mode unaffected"
  claims: "2a8696f3b2b99cf7086f9c4fdc9e56b30795b7b555332222a14a8f64e4949af8"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "f2c2ed87d4167ac50b63a71c62b39eeee2325d976f59169c5db5a8b40bc6e3a2"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: setVerifyingSigner is onlyOwner (source 161-165) and the live owner replaces the signer by a direct call; owner call returns empty, a stranger reverts (new checks ok)."
  claims: "af521e997174483281564d82ec7f83912c41f454de9902a497121b49a2626753"
related: []
---

## What happens

This paymaster pays users' gas from its own deposit when a stored signer key signs the operation with ECDSA. If that key's account takes real code, sponsoring stops: the recovery runs before any code of the signer. Users who pay in USDT are not affected.

## Evidence

- [validatePaymasterUserOp](https://etherscan.io/address/0xc27f778c107e1c42cd3d0f39575624a12254b22e#code) recovers the signature with ECDSA and sponsors only if it matches verifyingSigner.
- The [owner](https://etherscan.io/address/0xa633753ab7fcaff1a467032d4dfdd6c59a894f1f), which is also the signer, can replace the signer with setVerifyingSigner.
- A [sponsored operation](https://etherscan.io/tx/0x07d6a30aabe4fe15a37d49d0f177732397b2b744586ecf80f218f9d16f4240f2) was accepted on 2026-11-16, so the signed path is live.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (lines 236-308), called only by EntryPoint v0.6, takes the verifying mode when paymasterAndData is longer than 20 bytes: it hashes the operation, calls ECDSA.tryRecover (line 272) and, unless the result equals verifyingSigner (line 273), returns SIG_VALIDATION_FAILED. On a match it marks the nonce, emits SponsoredOperation and the gas is paid from the paymaster's EntryPoint deposit (postOp collects nothing when sponsored). The other mode (lines 293-307) needs no signature: the account pays in USDT after a balance and allowance check. setVerifyingSigner (lines 161-165) is onlyOwner; owner and verifyingSigner are both 0xa633...4f1f, an EOA with nonce 32, and no ownership transfer is pending.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the source has no isValidSignature call; tryRecover uses the ecrecover builtin, which forwards all gas, so no fixed gas amount (ECDSA.sol line 148).
- Ruled out: key-state: the signer is set, is the owner, and has no code at the block.
- Ruled out: path-closed: the signed path was used at block 26,426,416 (SponsoredOperation log); the price feed and USDT mode are settings, not guards of the signed path.
- Ruled out: copies and proxies: the dossier lists no copies, proxies or dependents; the address is not a proxy and is called directly by EntryPoint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: #5704 ruling (AGENTS.md ruling 1 of 2026-12-23): the live owner replaces the signer by a direct call behind onlyOwner, so the card is covered; unfixed dropped.
