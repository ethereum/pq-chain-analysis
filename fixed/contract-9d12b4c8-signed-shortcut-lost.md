---
id: contract-9d12b4c8-signed-shortcut-lost
format: 2
title: Token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve still does the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  code: bytecode
  code_url: https://etherscan.io/address/0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737#code
  copies: 7
  family: 8adcf041df3f2885720f8891ca29f332
  upgradeable: 'no'
  admin: '0xe757fb168a653ec85109de57313b408f991259ee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders that an account with real code must call approve itself; its permit signatures stop counting.
evidence_level: bytecode
checks:
- id: code
  code: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  is: contract
  bytes: 4067
  says: the address holds the 4,067-byte runtime code read for this card
  for:
  - notes
- id: name
  call: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: name()(string)
  args: []
  is: Ethereum
  says: the token names itself Ethereum
  for:
  - what
- id: symbol
  call: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: symbol()(string)
  args: []
  is: ETH
  says: the token's symbol is ETH
  for:
  - what
- id: supply
  call: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: totalSupply()(uint256)
  args: []
  is: '100000000000000000000000000000000000000000000'
  says: tokens are in circulation at the block
  for:
  - notes
- id: domain
  call: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: DOMAIN_SEPARATOR()(bytes32)
  args: []
  is: '0xe4a0c8fa3b4d9865c241b4f2dd39c58510e2ce02845bde32b22e4bfab891f5b3'
  says: the permit domain answers at the block
  for:
  - what
- id: owner
  call: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: owner()(address)
  args: []
  is: '0xe757fb168a653ec85109de57313b408f991259ee'
  says: the owner at the block
  for:
  - notes
- id: sel-permit
  selector: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an ERC-2612 permit function
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - evidence-2
  - what
- id: precompile-call
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 0x01 that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: permit-cmp
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 146104fc576040516325c0072360e11b8152
  says: permit requires the recovered address to equal the owner, else reverts ERC2612InvalidSigner (0x4b800e46
    as 0x25c00723 << 1)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector, plain or shifted
  for:
  - evidence-1
  - what
- id: permit-approve
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 6105078a8a8a61055056
  says: after the signer check, permit jumps to the internal approve step at 0x0550
  for:
  - evidence-2
  - justification
  - what
- id: approve-caller
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 5f3361030d81858561055056
  says: approve jumps to the same internal step at 0x0550 with the caller (CALLER) as owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-internal
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 5b61055d838383600161089356
  says: the internal step at 0x0550 calls _approve with the Approval event on
  for:
  - evidence-2
- id: deadline
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 4211156104015760405163313c898160e11b
  says: permit reverts ERC2612ExpiredSignature once block.timestamp passes the signed deadline
  for:
  - what
- id: nonce
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: '600760205260409020805460018101909155'
  says: permit uses and increments the owner's nonce in mapping slot 7
  for:
  - what
- id: no-1271-shifted
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 0b135d3f
  absent: true
  says: the one-bit-shifted ERC-1271 selector is not in the code either
  for:
  - what
- id: dispatcher
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 80fd5b50600436106100fb575f3560e01c80637ecebe0011610093578063a9059cbb11610063578063a9059cbb146101ff578063d505accf14610212578063dd62ed3e14610225578063f2fde38b1461025d575f80fd5b80637ecebe00146101ae57806384b0196e146101c15780638da5cb5b146101dc57806395d89b41146101f7575f80fd5b8063313ce567116100ce578063313ce567146101655780633644e5151461017457806370a082311461017c578063715018a6146101a4575f80fd5b806306fdde03146100ff578063095ea7b31461011d57806318160ddd1461014057806323b872dd1461015257
  says: 'the whole dispatcher: 16 selectors (ERC-20, permit, nonces, domain, owner and its two setters) and a revert
    fallback'
  for:
  - what
- id: only-owner
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 5b6008546001600160a01b0316331461035b5760405163118cdaa760e01b81523360048201526024016103f856
  says: onlyOwner at 0x0763 compares slot 8 with the caller, else reverts OwnableUnauthorizedAccount
  for:
  - what
- id: owner-renounce
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 5b610352610763565b61035b5f610790
  says: renounceOwnership calls onlyOwner, then sets the owner to zero
  for:
  - what
- id: owner-transfer
  bytecode: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  has: 5b61051b61076356
  says: transferOwnership calls onlyOwner
  for:
  - what
- id: no-pause
  selector: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: pause()
  absent: true
  says: the code has no pause()
  for:
  - what
- id: no-unpause
  selector: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: unpause()
  absent: true
  says: the code has no unpause()
  for:
  - what
- id: no-paused
  selector: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: paused()
  absent: true
  says: the code has no paused()
  for:
  - what
- id: no-mint
  selector: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: mint(address,uint256)
  absent: true
  says: the code has no mint(address,uint256)
  for:
  - what
- id: no-burn
  selector: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: burn(uint256)
  absent: true
  says: the code has no burn(uint256)
  for:
  - what
- id: no-burnfrom
  selector: '0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737'
  fn: burnFrom(address,uint256)
  absent: true
  says: the code has no burnFrom(address,uint256)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d12b4c8, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Reopened and confirmed: permit is live and ECDSA-only, backed by selector-absence and dispatcher
    checks; the card check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover-equals-owner check and approve's CALLER path into the same 0x0550 step pass in bytecode; no 1271, pause or setter in a 16-selector dispatcher"
  claims: "1eaea1f056411f351dabed4966eb0e6c03cfe424361723bbed88c034dfa1c617"
related: []
---

## What happens

This ERC-20 token, named Ethereum (ETH), lets a holder approve a spender by ECDSA permit signature or by calling approve. Permit is live: nothing can pause or change it. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737#code) recovers the signer with ecrecover and requires it to equal the holder; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x9d12b4c892a2c0f80bdde5f4147fa90ae3384737#code) sets the same allowance for the caller through the same internal step, with no signature.

## Reviewer notes

### Mechanism

Unverified code (4,067 bytes), read from the runtime bytecode. permit (0xd505accf, entry 0x03d8) reverts with ERC2612ExpiredSignature when block.timestamp > deadline (0x03da), increments nonces[owner] (mapping slot 7, 0x0438-0x0449), builds the EIP-712 digest, and ECDSA.tryRecover calls precompile 0x01 by STATICCALL with all remaining gas (0x0b99-0x0baf). The result must equal the owner argument, else ERC2612InvalidSigner (0x04cc-0x04de); then it calls the internal _approve at 0x0550 (0x04fd). approve (0x095ea7b3) calls the same 0x0550 with CALLER as owner (0x0301-0x030c). _approve (0x0893) only rejects a zero owner or spender. The per-call guards read are the deadline argument and the owner's own nonce. The dispatcher has 16 functions and no pause, mint, burn or setter; onlyOwner (0x0763, slot 8) is reached only from renounceOwnership and transferOwnership, so no stored flag or owner action stops permit: live at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor its one-bit-shifted form 0b135d3f is in the code; the recovered address is compared with the owner argument only.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x0bae), so EIP-8151's higher price breaks nothing with nobody migrating.
- Ruled out: a signature re-checked later (PQ-15): the permit signature is checked in the same call that uses it.
- Ruled out: an implementation used only by proxies: the dispatcher has no delegatecall and the token's own state (name, supply) is read at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
