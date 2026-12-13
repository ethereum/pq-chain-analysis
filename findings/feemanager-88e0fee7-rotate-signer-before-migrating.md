---
id: feemanager-88e0fee7-rotate-signer-before-migrating
format: 2
title: Fee collection stops if its quote signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer's account moves to real code; a signer admin can trust a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88e0fee76fe71f467009dfddcfa759ddc6b1a575'
  name: FeeManager
  project: circle
  code: verified
  code_url: https://etherscan.io/address/0x3efbd12c6be0f0603f144b86097922230af89157#code
  proxy_of: '0x3efbd12c6be0f0603f144b86097922230af89157'
  copies: 1
  upgradeable: 'yes'
  admin: '0x399f46ffbe841d5c29da27aec590398e47e44c5f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Trust a new quote signer with setTrustedQuoteSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: project
  source: '0x3efbd12c6be0f0603f144b86097922230af89157'
  file: src/contracts/FeeManager.sol
  line: 2
  has: Copyright 2026 Circle Internet Group, Inc.
  says: the verified source is Circle's
  for:
  - project
  - what
- id: server
  source: '0x3efbd12c6be0f0603f144b86097922230af89157'
  file: src/contracts/FeeManager.sol
  line: 39
  has: Collects fees against server-signed quotes on behalf of callers.
  says: the contract collects fees for callers against signed quotes
  for:
  - what
- id: gate
  source: '0x3efbd12c6be0f0603f144b86097922230af89157'
  file: src/contracts/FeeManager.sol
  line: 256
  has: _verifySignedQuote(claim.decodedQuote);
  says: every fee collection verifies the quote's signature
  for:
  - what
- id: recover
  source: '0x3efbd12c6be0f0603f144b86097922230af89157'
  file: src/contracts/FeeManager.sol
  line: 461
  has: address recovered = ECDSA.recover(digest, quote.signature);
  says: the quote signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: trusted
  source: '0x3efbd12c6be0f0603f144b86097922230af89157'
  file: src/contracts/FeeManager.sol
  line: 462
  has: if (!_isTrustedQuoteSigner(recovered)) revert InvalidQuoteSigner(recovered);
  says: the call reverts unless the recovered signer is in the stored trusted set
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3efbd12c6be0f0603f144b86097922230af89157'
  file: src/access/WithTrustedQuoteSigners.sol
  lines:
  - 32
  - 43
  has: function setTrustedQuoteSigner(address signer, bool trusted) external onlyRole(Roles.SIGNER_ADMIN_ROLE)
  says: a SIGNER_ADMIN_ROLE holder adds or removes trusted signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0x88e0fee76fe71f467009dfddcfa759ddc6b1a575'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x6f82f19233637990cc5fee2a338f11530b99de438ca6f1e3226d1410814c055e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers SIGNER_ADMIN_ROLE
  for:
  - justification
  - what
- id: ownerdefault
  call: '0x88e0fee76fe71f467009dfddcfa759ddc6b1a575'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x399f46ffbe841d5c29da27aec590398e47e44c5f'
  is: true
  says: the owner holds DEFAULT_ADMIN_ROLE and can grant SIGNER_ADMIN_ROLE
  for:
  - justification
- id: ownercode
  code: '0x399f46ffbe841d5c29da27aec590398e47e44c5f'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0x399f46ffbe841d5c29da27aec590398e47e44c5f'
  min: 1
  says: the owner has sent a transaction
  for:
  - notes
- id: paused
  call: '0x88e0fee76fe71f467009dfddcfa759ddc6b1a575'
  fn: paused()(bool)
  is: false
  says: fee collection is not paused
  for:
  - notes
- id: caller
  call: '0x88e0fee76fe71f467009dfddcfa759ddc6b1a575'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x8cd74fd37259fab42e804b562fa26069048ec126bb283af2bbcbc5990b620077'
  - '0x431871229103b780868f8c6bb820cd16ecf942bc'
  is: true
  says: 0x4318...42bc is an allowed caller
  for:
  - notes
- id: signer
  call: '0x88e0fee76fe71f467009dfddcfa759ddc6b1a575'
  fn: isTrustedQuoteSigner(address)(bool)
  args:
  - '0x39fe845916e623ee9d150aee54ea22a15b1fe9a1'
  is: true
  says: 0x39fe...e9a1 is a trusted quote signer
  for:
  - evidence-2
- id: signercode
  code: '0x39fe845916e623ee9d150aee54ea22a15b1fe9a1'
  is: empty
  says: the trusted signer's account has no code
  for:
  - evidence-2
- id: tx
  tx: '0x940ee80b6b6cc206e19ec6d01b8b2de18702cb77dfe051c59603f729699ed75a'
  ok: true
  says: the fee collection transaction succeeded
  for:
  - evidence-3
- id: feelogs
  logs: '0x88e0fee76fe71f467009dfddcfa759ddc6b1a575'
  topic: '0x61b44d8fc2333b6dd0f7237c452fa44474a6c0baa89332065b8b39cb5d7b9a45'
  from: 26397716
  to: 26397716
  count: 3
  says: this address emitted three FeeCollected events in that transaction's block
  for:
  - evidence-3
- id: recov
  call: '0x0000000000000000000000000000000000000001'
  data: '0xe5756b271cba92ec4a87209923ec0ceefd8b6a446660e4e16c02bffbdf54e03b000000000000000000000000000000000000000000000000000000000000001ba86250f7a2e50012cb4f053505a4bc4e9637db0175c4dd53a3109d7b53e33648585e60851cf3842791c2789b20ecf10b5734f5dd7038ca71ad97e7343ad19212'
  is: '0x00000000000000000000000039fe845916e623ee9d150aee54ea22a15b1fe9a1'
  says: the quote signature in that transaction, over its EIP-712 digest for this address, recovers 0x39fe...e9a1
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-88e0fee7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Circle FeeManager proxy: fees are collected only against quotes ECDSA-signed by the trusted quote
    signer 0x39fe...e9a1 (no code, never sent a transaction; recovered from tx 0x940ee80b); setTrustedQuoteSigner
    needs SIGNER_ADMIN_ROLE, which the owner (live account, DEFAULT_ADMIN_ROLE) can grant. Re-rated LOW to INFORMATIONAL,
    PQ-17. whose empty (holds nothing by design). Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: quotes verified against trusted ECDSA signer, no 1271; owner holds DEFAULT_ADMIN_ROLE over SIGNER_ADMIN_ROLE; state stated: not paused"
  claims: "2337d785dac3e146e2a1d170c38665710ea946cdce0b9fbbf3dd44630c5268dc"
related: []
---

## What happens

Circle's FeeManager collects fees for allowed callers only against quotes signed with ECDSA by a trusted signer key. If that key's account moves to real code, quotes stop verifying and fee collection stops until a role holder trusts a new key; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignedQuote](https://etherscan.io/address/0x3efbd12c6be0f0603f144b86097922230af89157#code) recovers the quote's signer with ECDSA and reverts unless that signer is trusted.
- The [trusted signer](https://etherscan.io/address/0x39fe845916e623ee9d150aee54ea22a15b1fe9a1) is an account without code; setTrustedQuoteSigner adds or removes signers.
- [A fee collection](https://etherscan.io/tx/0x940ee80b6b6cc206e19ec6d01b8b2de18702cb77dfe051c59603f729699ed75a) through this address used a quote that this key signed.

## Reviewer notes

### Mechanism

Both collectFeesWithQuote overloads (FeeManager.sol 191-235), gated by ALLOWED_CALLER_ROLE and whenNotPaused, reach _collectFeesWithQuoteDecoded, which calls _verifySignedQuote (line 256). That builds the EIP-712 digest bound to this proxy, recovers the signer with OpenZeppelin ECDSA.recover (line 461, the ecrecover builtin with all gas) and reverts InvalidQuoteSigner unless trustedQuoteSigner[recovered] is set (line 462). setTrustedQuoteSigner (WithTrustedQuoteSigners.sol line 32, SIGNER_ADMIN_ROLE) writes that map. The admin of SIGNER_ADMIN_ROLE is DEFAULT_ADMIN_ROLE, held by the owner 0x399f...4c5f, an account without code and nonce 1, so the owner can grant the role and replace the key. Tx 0x940ee80b (block 26,397,716) emitted three FeeCollected events here; its quote's EIP-712 digest 0xe5756b27... with its signature recovers 0x39fe...e9a1, which isTrustedQuoteSigner reports true at block 26,438,999.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignedQuote has none (lines 458-463).
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: a path without a signature: with requests empty the call collects nothing; every collection goes through _verifySignedQuote (line 256).
- Ruled out: contract paused or unused: paused() is false, the caller 0x4318...42bc holds ALLOWED_CALLER_ROLE, and a fee collection succeeded at block 26,397,716.
- Ruled out: which accounts hold SIGNER_ADMIN_ROLE needs logs and was not read; the owner holds DEFAULT_ADMIN_ROLE, the role's admin, and can grant it.
- Ruled out: the implementation 0x3efbd12c was removed as not used on its own; this proxy is the address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
