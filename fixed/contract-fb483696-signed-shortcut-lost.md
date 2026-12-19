---
id: contract-fb483696-signed-shortcut-lost
format: 2
title: Token holders lose permit approvals once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  code: bytecode
  code_url: https://etherscan.io/address/0xfb483696e9885de7a4d205fb8faf6ab972af4181#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that will move their accounts to real code to approve spenders with approve instead of permit.
evidence_level: bytecode
checks:
- id: code
  code: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  is: contract
  bytes: 9355
  says: the address holds 9,355 bytes of contract code, the code read for this card
  for:
  - evidence-3
- id: supply
  call: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: the token has a supply of one billion tokens at the block
  for:
  - what
- id: permit-sel
  selector: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the standard EIP-2612 Permit type
  for:
  - what
- id: recover
  bytecode: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  has: 60208060805f60015afa93853d510361050757
  says: permit calls the ecrecover precompile with all gas and jumps to the revert unless the recovered address
    equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: invalid-permit
  bytecode: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  has: 63ddafbaef5f526004601cfd
  says: the jump target reverts with InvalidPermit()
  for:
  - evidence-1
  - what
- id: deadline
  bytecode: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  has: '82421161051457'
  says: permit reverts when block.timestamp is past the signed deadline
  for:
  - evidence-3
- id: no-1271
  bytecode: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  has: 0b135d3f
  absent: true
  says: nor is its shifted form
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  fn: approve(address,uint256)
  says: the code has the approve function
  for:
  - action
  - evidence-2
  - what
- id: approve-caller
  bytecode: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  has: 602052637f5e9f20600c52335f52806034600c2055
  says: approve stores the allowance under the caller's own address, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-owner
  selector: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - evidence-3
- id: no-paused
  selector: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - evidence-3
- id: permit-entry
  bytecode: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  has: 5b3461022f5760e036600319011261022f57610368611824565b61037061183a565b604435916064356084359260ff8416840361022f576001600160a01b0316936e22d473030f116ddee9f6b43ac78ba3851881191517156105e0577f4cdb3bcb41f0953b630e8f12ef15970f0ef49492a042063dafb60aaaf42bde04908115610521575b
  says: 'permit''s entry: no ETH, a Permit2 rule (max value only), a constant name hash; it reads no storage'
  for:
  - evidence-3
- id: permit-digest
  bytecode: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  has: 824211610514576040519360018060a01b03169465383775081901600e52855f5260c06020600c20958654957f8b73c3c69bb8fe3d512ecc4cf759cc79239f7b179b0ffacaa9a75d522b39400f8252602082019586528660408301967fc89efdaa54c0f20c7adf612882df0950f5a951637e0307cdcb4c672f298b8bc688528b6060850198468a528c608087019330855260a08820602e527f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9885252528688525260a082015220604e526042602c205f5260ff1660205260a43560405260c43560605260208060805f60015afa93853d510361050757
  says: 'permit body: deadline, the owner''s nonce (its only storage read), the digest, ecrecover with all gas,
    revert unless owner'
  for:
  - evidence-3
- id: permit-write
  bytecode: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  has: 7f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b92594602094019055856303faf4f960a51b176040526034602c2055a300
  says: 'permit''s end: increments the nonce, writes the allowance and logs Approval, with no further condition'
  for:
  - evidence-3
- id: permit2-revert
  bytecode: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  has: 633f68539a5f526004601cfd
  says: the Permit2 branch reverts with Permit2AllowanceIsFixedAtInfinity()
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xfb483696e9885de7a4d205fb8faf6ab972af4181'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fb483696, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Token holders whose accounts take real
    code lose permit approvals. The refuter agreed; after its answer (kept as refute-before-edit.json) the first
    card check asked for backing of the live path, so bytecode checks of the permit body were added and unbacked
    notes dropped; the second card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks all pass: permit ecrecovers vs owner with no ERC-1271 (all three selectors absent), approve writes caller's allowance, no owner/paused and only deadline gates permit"
  claims: "69ecfdb440ae8a9688b8a302d8ea0875492bf994c442956cf1572ee4ed9787c4"
related: []
---

## What happens

This ERC-20 token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xfb483696e9885de7a4d205fb8faf6ab972af4181#code) of permit recovers the signer with ecrecover and reverts unless it is the owner; it never asks ERC-1271.
- In the same [code](https://etherscan.io/address/0xfb483696e9885de7a4d205fb8faf6ab972af4181#code), approve sets the caller's own allowance and takes no signature.
- Permit is live: the [code](https://etherscan.io/address/0xfb483696e9885de7a4d205fb8faf6ab972af4181#code) has no owner() or paused() function, and permit's one time limit is the signer's deadline.

## Reviewer notes

### Mechanism

Judged from runtime bytecode (no verified source). permit (selector 0xd505accf) rejects a spender of Permit2 with a value below the maximum (a constant address), reverts PermitExpired when the deadline has passed, builds the EIP-712 digest from a constant name hash, version 1, chain id, its own address and the standard Permit type with the owner's nonce, and calls the ecrecover precompile with all remaining gas. If the returned address is not the owner argument it reverts InvalidPermit; otherwise it increments the nonce, sets the allowance and logs Approval. From entry to the allowance write the only storage read is the owner's nonce, so no stored flag, pause, cap or role gates it: it is live for every holder without real code. approve (0x095ea7b3) writes the allowance of the caller with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for holders with code: neither 0x1626ba7e, its shifted form 0x0b135d3f nor the legacy 0x20c13b0b is in the code.
- Ruled out: A fixed gas amount: the call to the precompile in permit forwards all remaining gas.
- Ruled out: Not in use: the address is a token with a supply of one billion at the block, not an implementation or a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
