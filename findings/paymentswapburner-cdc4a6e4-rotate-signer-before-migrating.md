---
id: paymentswapburner-cdc4a6e4-rotate-signer-before-migrating
format: 2
title: IMPT payment burner stops if its back-end signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the back-end key moves to real code, and the admin can grant the role to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdc4a6e40f749d4445565f53d5e9678c031e98e5'
  name: PaymentSwapBurner
  code: verified
  code_url: https://etherscan.io/address/0xb76a65de9cae1df779b9bb3b328e48dc0864c73c#code
  proxy_of: '0xb76a65de9cae1df779b9bb3b328e48dc0864c73c'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the back-end role to a new key and revoke the old one before moving the back-end signer's account
  to real code.
evidence_level: source
checks:
- id: paycalls
  source: '0xb76a65de9cae1df779b9bb3b328e48dc0864c73c'
  file: contracts/PaymentSwapBurner.sol
  line: 174
  has: _verifySignature(_params);
  says: pay checks the back-end signature before swapping and burning
  for:
  - what
- id: verify
  source: '0xb76a65de9cae1df779b9bb3b328e48dc0864c73c'
  file: contracts/PaymentSwapBurner.sol
  lines:
  - 263
  - 268
  has: if (!hasRole(IMPT_BACKEND_ROLE, recovered)) revert InvalidSignature();
  says: the recovered address must hold the back-end role, else the payment reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb76a65de9cae1df779b9bb3b328e48dc0864c73c'
  file: contracts/libraries/SigRecovery.sol
  line: 48
  has: recoveredAddress = ecrecover(hashOfMessage, v, r, s);
  says: the signer is recovered with the ecrecover precompile only
  for:
  - evidence-1
  - justification
  - what
- id: kms
  source: '0xb76a65de9cae1df779b9bb3b328e48dc0864c73c'
  file: contracts/PaymentSwapBurner.sol
  lines:
  - 42
  - 43
  has: back-end KMS signer
  says: the back-end role is meant for the team's own back-end signer
  for:
  - action
- id: grant
  source: '0xb76a65de9cae1df779b9bb3b328e48dc0864c73c'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role can grant that role
  for:
  - action
  - justification
  - what
- id: roleadmin
  call: '0xcdc4a6e40f749d4445565f53d5e9678c031e98e5'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the back-end role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: admin
  call: '0xcdc4a6e40f749d4445565f53d5e9678c031e98e5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xecc836e406029ba3c99b2007286e705a7d58bc0a'
  is: true
  says: 0xecc836e4...bc0a holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: admincode
  code: '0xecc836e406029ba3c99b2007286e705a7d58bc0a'
  is: empty
  says: the admin is an account without code, able to send transactions
  for:
  - justification
- id: backend
  call: '0xcdc4a6e40f749d4445565f53d5e9678c031e98e5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  - '0x0f904c1c2ce72a62564174f6e7ad7eff507192d8'
  is: true
  says: 0x0f904c1c...92d8 holds the back-end role
  for:
  - evidence-2
  - what
- id: backendcode
  code: '0x0f904c1c2ce72a62564174f6e7ad7eff507192d8'
  is: empty
  says: the back-end key's account has no code yet
  for:
  - evidence-2
  - what
- id: notpaused
  call: '0xcdc4a6e40f749d4445565f53d5e9678c031e98e5'
  fn: paused()(bool)
  is: false
  says: payments are open at the block
  for:
  - what
- id: tx
  tx: '0xc3fa0d4893aeb02dbd8a2092a9201395a063f1c7e17dd76875aab4b2156b8a85'
  to: '0xcdc4a6e40f749d4445565f53d5e9678c031e98e5'
  ok: true
  says: a signed payment to this address succeeded
  for:
  - evidence-2
- id: recov
  call: '0x0000000000000000000000000000000000000001'
  data: '0x2ca9d57c7ce5291f821873b6a01030f9af050a1f3de7450182ca029e4d765e18000000000000000000000000000000000000000000000000000000000000001bd89abe0946102fc9b5b689b2bbc83184d859bbc71e590e8fb4f197aefffd8abe230683cb6900cf1bc0e5844255b35c5bcf2ecd1adb94d9f3fa494cf4561deacd'
  is: '0x0000000000000000000000000f904c1c2ce72a62564174f6e7ad7eff507192d8'
  says: the signature in that payment, over its prefixed digest, recovers 0x0f904c1c...92d8
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cdc4a6e4, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Payment-burner proxy: accepts a payment only if ecrecover returns a key holding the back-end
    role, no ERC-1271 path; a live admin can grant the role to a new key first. A key-rotation notice: INFORMATIONAL
    (PQ-17). Refuter agreed. Candidate: other role holders and whose open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "16a2c8072670dc1788f78b21797fe38b08dac6981fec5323bee15436a6a687b7"
related: []
---

## What happens

Each payment here is swapped to IMPT and burned only if a key holding the back-end role signed it. If that key's account moves to real code, its signatures stop counting and its payments revert; an EIP-7702 delegation keeps working. The admin can grant the role to a new key.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xb76a65de9cae1df779b9bb3b328e48dc0864c73c#code) recovers the signer with ecrecover and reverts unless it holds the back-end role.
- [A payment](https://etherscan.io/tx/0xc3fa0d4893aeb02dbd8a2092a9201395a063f1c7e17dd76875aab4b2156b8a85) was signed by 0x0f904c1c…92d8, an account without code that holds the back-end role.

## Reviewer notes

### Mechanism

pay (PaymentSwapBurner.sol line 174) calls _verifySignature first. That function (lines 249-271) ABI-encodes requestId, expiry, msg.sender, tokenIn, amountIn, swapPath and minImptOut, wraps the keccak hash in the eth_sign prefix and recovers it with the ecrecover precompile in SigRecovery (line 48), then reverts with InvalidSignature unless the recovered address holds IMPT_BACKEND_ROLE (line 268). There is no ERC-1271 path. Under EIP-8151 a back-end key whose account has real code recovers nothing, so its payments revert. The role's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin is zero), held at the block by 0xecc836e4...bc0a, an account without code with nonce 7, which can grantRole and revokeRole (AccessControlUpgradeable lines 151 and 166). The recovery check takes the digest rebuilt from the calldata of transaction 0xc3fa0d48... (sent by 0x0f904c1c...92d8 itself, block 26,398,199) and its 65-byte signature; the precompile returns 0x0f904c1c...92d8, which holds the back-end role and has no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a back-end signer with code: _verifySignature has none (lines 249-271), and SigRecovery only calls ecrecover (line 48).
- Ruled out: unused implementation: this address is the initialized ERC-1967 proxy (initialized slot 1, IMPT, WETH and router set, not paused) that real payments call; the implementation 0xb76a65de... is the separate row already removed.
- Ruled out: a direct path without the signature: pay always runs _verifySignature; admin functions (fees, router, pause, rescue) do not make payments.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's builtin, which forwards all gas.
- Ruled out: a rechecked signature held by another party: each signature authorises one payment that its payer submits at once, and the back-end can stop signing without migrating.

### Questions

- Does any account other than 0x0f904c1c2ce72a62564174f6e7ad7eff507192d8 hold IMPT_BACKEND_ROLE, or any other than 0xecc836e406029ba3c99b2007286e705a7d58bc0a hold DEFAULT_ADMIN_ROLE or IMPT_ADMIN_ROLE? Only the RoleGranted and RoleRevoked logs of 0xcdc4a6e40f749d4445565f53d5e9678c031e98e5 show it.
- Whose money passes through it: pay pulls the payer's tokens (line 197), and the payments seen on the explorer were sent by the back-end key's own address; whether outside users pay through it is not established, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
