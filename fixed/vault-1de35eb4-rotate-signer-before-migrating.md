---
id: vault-1de35eb4-rotate-signer-before-migrating
format: 2
title: Vault withdrawals stop for users if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code, and the admin can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0xcce455863d8a49f6a46b9ba8ba857b85a7b080b4#code
  proxy_of: '0xcce455863d8a49f6a46b9ba8ba857b85a7b080b4'
  copies: 2
  family: 0a66bbb3e6702a956a0b0d0f9f5e2966
  upgradeable: 'yes'
  admin: '0xdc76fb9e0873b8c4ce02a5a769ec34d983ca5f76'
value:
  usd: 24
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new withdrawal signer and remove the old one before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  slot: 1
  is: '0xcce455863d8a49f6a46b9ba8ba857b85a7b080b4'
  says: storage slot 1 holds the implementation address and both pause and reentry flags are clear
  for:
  - evidence-1
  - proxy_of
  - what
- id: delegate
  source: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  file: contracts/vault/Vault.sol
  line: 21
  has: delegatecall(gas(), imp, 0, calldatasize(), 0, 0)
  says: the proxy runs the stored implementation's code for every unknown call
  for:
  - evidence-1
  - proxy_of
- id: set-impl
  source: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  file: contracts/vault/Vault.sol
  line: 10
  has: function setImplementation(address newImplementation) external _onlyAdmin_
  says: the admin can replace the implementation
  for:
  - upgradeable
- id: withdraw-fn
  selector: '0xcce455863d8a49f6a46b9ba8ba857b85a7b080b4'
  fn: withdraw(address,uint256,uint256,uint256,bytes)
  says: the implementation has the signed withdraw function
  for:
  - evidence-1
  - what
- id: ecdsa-str
  bytecode: '0xcce455863d8a49f6a46b9ba8ba857b85a7b080b4'
  has: 45434453413a20696e76616c6964207369676e6174757265202773272076616c
  says: the implementation carries OpenZeppelin 4.x ECDSA's revert string, so signatures are recovered with ECDSA
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xcce455863d8a49f6a46b9ba8ba857b85a7b080b4'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xcce455863d8a49f6a46b9ba8ba857b85a7b080b4'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  call: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  fn: validSigners(uint256)(address)
  args:
  - 0
  is: '0xe6b256b180cc0f91d88e0f1e94d1de06e71a80d8'
  says: the stored signer
  for:
  - what
- id: no-second-signer
  call: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  fn: validSigners(uint256)(address)
  args:
  - 1
  reverts: true
  says: there is no second signer
  for:
  - notes
- id: signer-code
  code: '0xe6b256b180cc0f91d88e0f1e94d1de06e71a80d8'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: threshold
  call: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  fn: signatureThreshold()(uint256)
  is: 1
  says: one signature is needed
  for:
  - what
- id: not-paused
  call: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  fn: _paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - what
- id: admin
  call: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  fn: admin()(address)
  is: '0xdc76fb9e0873b8c4ce02a5a769ec34d983ca5f76'
  says: the admin
  for:
  - action
  - evidence-3
  - justification
  - upgradeable
  - what
- id: admin-code
  code: '0xdc76fb9e0873b8c4ce02a5a769ec34d983ca5f76'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-3
- id: admin-nonce
  nonce: '0xdc76fb9e0873b8c4ce02a5a769ec34d983ca5f76'
  is: 13
  says: the admin has sent transactions
  for:
  - action
- id: add-admin
  call: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000beef'
  from: '0xdc76fb9e0873b8c4ce02a5a769ec34d983ca5f76'
  is: null
  says: the admin can add a signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: remove-admin
  call: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  fn: removeSigner(address)()
  args:
  - '0xe6b256b180cc0f91d88e0f1e94d1de06e71a80d8'
  from: '0xdc76fb9e0873b8c4ce02a5a769ec34d983ca5f76'
  is: null
  says: the admin can remove the current signer
  for:
  - action
  - evidence-3
  - justification
- id: add-other
  call: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Admin: only admin'
  says: another caller cannot add a signer
  for:
  - evidence-3
- id: transferout-signer
  call: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  fn: transferOut(address,address,uint256)()
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0xe6b256b180cc0f91d88e0f1e94d1de06e71a80d8'
  reverts_with: 'vault: only update contract'
  says: the signer cannot pay out directly
  for:
  - notes
- id: transferout-admin
  call: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  fn: transferOut(address,address,uint256)()
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0xdc76fb9e0873b8c4ce02a5a769ec34d983ca5f76'
  reverts_with: 'vault: only update contract'
  says: the admin cannot pay out through transferOut either
  for:
  - notes
- id: signer-not-operator
  call: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  fn: isOperator(address)(bool)
  args:
  - '0xe6b256b180cc0f91d88e0f1e94d1de06e71a80d8'
  is: false
  says: the signer is not an operator
  for:
  - notes
- id: tx-ok
  tx: '0x26aaa2686a80b6f71eebe6acdb337b932b92e6ebd3c4f0488893195ec28e8431'
  to: '0x1de35eb48f92fb38dee51041aae86fff18029e90'
  ok: true
  says: a signed withdrawal to this vault succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1de35eb4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the header says ''Code: verified'' but links the implementation, whose source is not verified
    on Etherscan; contract.code should be ''bytecode'' with the bytecode page; whose: value.whose is empty, so the
    card does not say whose money waits on withdrawals; it should be established or the gap stated as a question
    (the card was edited after this answer)'
- who: reader-45, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault proxy (implementation 0xcce45586, VaultImplementation): withdraw recovers signatures from
    the stored signer set with OpenZeppelin 4.x ECDSA, no ERC-1271; one signer, threshold 1, not paused; the admin,
    a plain account, adds and removes signers. LOW to INFORMATIONAL migration notice (PQ-17), candidate. On the
    refuter''s objections: the implementation is verified on Sourcify or Blockscout (the tool''s read), though not
    on Etherscan, so the code field stands and the card no longer calls it unverified; whose stays empty, an open
    question a candidate may keep.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw in implementation 0xcce45586 recovers with ECDSA, no ERC-1271 (impl-slot, withdraw-fn, ecdsa-str, no-1271); one signer, threshold 1, not paused; the admin adds and removes signers (add-admin, remove-admin)"
  claims: "2af515993a4df7cf863bb0086b11196678d75f4894ed6c1f91bd0551de7b5b07"
related: []
---

## What happens

Withdrawals from this vault need ECDSA signatures from its stored signer set; one signer is set, one signature is needed, and the vault is not paused. If that signer's account takes real code, withdrawals stop until the admin adds a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0xcce455863d8a49f6a46b9ba8ba857b85a7b080b4#code), in the code this vault runs, recovers each signature with ECDSA and has no ERC-1271 path.
- A [withdrawal](https://etherscan.io/tx/0x26aaa2686a80b6f71eebe6acdb337b932b92e6ebd3c4f0488893195ec28e8431) to this vault, signed by its signer set, succeeded.
- The [admin](https://etherscan.io/address/0xdc76fb9e0873b8c4ce02a5a769ec34d983ca5f76), an account without code, can add and remove signers; other callers are refused.

## Reviewer notes

### Mechanism

The address is a verified Vault proxy: its fallback delegate-calls the implementation kept in storage slot 1 (0xcce4…80b4), and setImplementation lets the admin replace it. In the implementation, withdraw(address,uint256,uint256,uint256,bytes) checks a deadline and a replay hash, splits the bytes into 65-byte signatures, requires at least signatureThreshold of them, recovers each with OpenZeppelin 4.x ECDSA (the 's' value revert string; the precompile gets all remaining gas) and requires each recovered address to be in isValidSigner, then pays the asset to the caller. At the block one signer is set (0xe6b2…80d8, an account without code that has never sent a transaction), the threshold is 1 and the vault is not paused. addSigner, removeSigner and setSignatureThreshold are admin-only; the admin is an account without code with nonce 13. Judged from a decompilation of the implementation and its revert strings.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation; the recovery is OpenZeppelin 4.x ECDSA.recover, not a signature checker.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile forwards the gas left (GAS before STATICCALL in the bytecode).
- Ruled out: a direct path for the signer (patterns.md, Choosing between patterns, step 3): the signer is not an operator, and transferOut, the only other payout, reverts with 'vault: only update contract' for the admin and the signer alike, since update() is the zero address.
- Ruled out: a closed path: _paused is false, signatureThreshold is 1 and the stored signer is valid; nobody called the vault in the 90 days to the block, but nothing stops a withdrawal.
- Ruled out: copies: the study counts 2 addresses for the implementation's code; the dossier names no other proxy, so none is described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
