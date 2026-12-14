---
id: contract-f303dda9-rotate-signer-before-migrating
format: 2
title: Payments stop if the quote signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Payments stop once the signer key's account takes real code; an admin can replace the key before
  that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf303dda9244102c7d2e9e0afb7aab7fc179834a2'
  code: bytecode
  code_url: https://etherscan.io/address/0xf303dda9244102c7d2e9e0afb7aab7fc179834a2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer key with updateSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xf303dda9244102c7d2e9e0afb7aab7fc179834a2'
  has: 6004546001600160a01b03161490
  says: the recovered address is compared with the address in storage slot 4
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  bytecode: '0xf303dda9244102c7d2e9e0afb7aab7fc179834a2'
  has: 6004546001600160a01b03811690828214610614576001600160a01b0319168217600455
  says: updateSigner writes a new, different signer into slot 4
  for:
  - action
  - evidence-1
  - justification
- id: admin
  bytecode: '0xf303dda9244102c7d2e9e0afb7aab7fc179834a2'
  has: 3360009081527fad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5602052604090205460ff161561
  says: updateSigner requires the caller to hold DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: pull
  bytecode: '0xf303dda9244102c7d2e9e0afb7aab7fc179834a2'
  has: 6323b872dd60e01b825233
  says: a token payment is pulled with transferFrom from the caller
  for:
  - what
  - whose
- id: eth
  bytecode: '0xf303dda9244102c7d2e9e0afb7aab7fc179834a2'
  has: 5b87340361044757344710610432576000808080348d5af1
  says: an ETH payment must equal msg.value and is forwarded at once
  for:
  - what
  - whose
- id: no1271
  bytecode: '0xf303dda9244102c7d2e9e0afb7aab7fc179834a2'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: signer
  call: '0xf303dda9244102c7d2e9e0afb7aab7fc179834a2'
  fn: getSigner()(address)
  is: '0x4ad64d637190b215f4810322b51246ffc51f0dc9'
  says: the stored signer key
  for:
  - action
  - evidence-1
  - what
- id: signercode
  code: '0x4ad64d637190b215f4810322b51246ffc51f0dc9'
  is: empty
  says: the signer's account has no code yet
  for:
  - what
- id: paused
  call: '0xf303dda9244102c7d2e9e0afb7aab7fc179834a2'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: use
  tx: '0x39d59c73317f2dabb35e5969f1b2c56e14b48497bd20a0044dcf7bdbe31f0aeb'
  to: '0xf303dda9244102c7d2e9e0afb7aab7fc179834a2'
  ok: true
  says: a signed payment succeeded at block 26,413,596
  for:
  - evidence-2
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf303dda9244102c7d2e9e0afb7aab7fc179834a2'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f303dda9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payment contract: payments need the stored signer''s ECDSA signature (slot 4), no
    ERC-1271; updateSigner needs DEFAULT_ADMIN_ROLE, which the refuter read is held by a 2-of-3 Safe. Live (payment
    in Nov 2026). Key-rotation notice: INFORMATIONAL (PQ-17), from LOW. Refuter agreed. Candidate: bytecode only.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "ecc66f2286650992ae44f14ed562784548a703717fc1b5297993da2ca82f3469"
related: []
---

## What happens

This unpaused contract sends a caller's ETH or tokens to a recipient only with an ECDSA signature from one stored signer key; it was used in November 2026. If that key's account takes real code, payments revert; an EIP-7702 delegation keeps working.

## Evidence

- [The contract's code](https://etherscan.io/address/0xf303dda9244102c7d2e9e0afb7aab7fc179834a2#code) recovers the signer with ECDSA and compares it with the stored key, which an admin replaces with updateSigner.
- [A payment in November 2026](https://etherscan.io/tx/0x39d59c73317f2dabb35e5969f1b2c56e14b48497bd20a0044dcf7bdbe31f0aeb) shows the signed path in use at this address.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Function 0xddede118 (payable) checks the quote at 0x09ec: the signature length must be a multiple of 65, the hash covers the quote fields and the caller, is prefixed with the Ethereum signed message header, recovered through the precompile at address 1 with all gas (0x0dd4) and compared with the address in storage slot 4 (0x0afc), which getSigner returns. A mismatch reverts. On success it either pulls the token with transferFrom(caller, recipient, amount) (0x02eb) or, for token zero, requires msg.value to equal the amount and forwards it (0x03fc), then increments the caller's nonce. updateSigner(address) (0x056a) requires DEFAULT_ADMIN_ROLE (hasRole slot keccak(account . 0xad3228b6...)), rejects zero and the same signer, and writes slot 4.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x0dd6), so the change does not break it with nobody migrating.
- Ruled out: pooled funds: the contract holds no ETH and passes payments straight from the caller to the recipient.
- Ruled out: the signer already having code: 0x4ad64d637190b215f4810322b51246ffc51f0dc9 has no code and nonce 0 at the block.
- Ruled out: code mismatch: the code read at the block hashes to the dossier's 0x09abe9fd...ac79.

### Questions

- Which addresses hold DEFAULT_ADMIN_ROLE at block 26,438,999 (RoleGranted/RoleRevoked logs of this contract since its deployment)? The tx senders 0x6fcebfea…, 0x3aa78367… and 0xa7bc9d8d… do not hold it.
- Who holds the signer key 0x4ad64d637190b215f4810322b51246ffc51f0dc9 (the team or a quoting service)? The code is unverified and no project is shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
