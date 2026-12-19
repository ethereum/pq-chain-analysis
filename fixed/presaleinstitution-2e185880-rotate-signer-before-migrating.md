---
id: presaleinstitution-2e185880-rotate-signer-before-migrating
format: 2
title: 'PreSaleInstitution: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No token is allowed for purchases. If the owner allows one, a signer with real code breaks signed purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e1858809393fadb72d406bb4e4699ad759e88fa'
  name: PreSaleInstitution
  code: verified
  code_url: https://etherscan.io/address/0x2e1858809393fadb72d406bb4e4699ad759e88fa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1a21480ba1a3bb5b6a070b3bd47a21f917607dff'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2e1858809393fadb72d406bb4e4699ad759e88fa'
  file: contracts/Institution/PreSaleInstitution.sol
  line: 458
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2e1858809393fadb72d406bb4e4699ad759e88fa'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2e1858809393fadb72d406bb4e4699ad759e88fa'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2e1858809393fadb72d406bb4e4699ad759e88fa'
  file: contracts/Institution/PreSaleInstitution.sol
  line: 232
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2e1858809393fadb72d406bb4e4699ad759e88fa'
  fn: signerWallet()(address)
  is: '0x3088149945e0dfdf78f10650a36cd0c1fb8816eb'
  says: The signer it keeps in storage is 0x3088149945e0dfdf78f10650a36cd0c1fb8816eb at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3088149945e0dfdf78f10650a36cd0c1fb8816eb'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-call
  source: '0x2e1858809393fadb72d406bb4e4699ad759e88fa'
  file: 'contracts/Institution/PreSaleInstitution.sol'
  line: 332
  has: '_validatePurchase(deadline, token, purchaseAmount);'
  says: 'purchaseWithToken checks the token in _validatePurchase before the signature; purchaseWithETH does the same at line 283'
  for:
  - what
  - justification
  - notes
- id: guard-condition
  source: '0x2e1858809393fadb72d406bb4e4699ad759e88fa'
  file: 'contracts/Institution/PreSaleInstitution.sol'
  lines:
  - 496
  - 497
  has: 'if (!allowedTokens[token]) { revert TokenDisallowed();'
  says: 'A purchase reverts unless the token it pays with is allowed'
  for:
  - what
  - justification
  - notes
- id: guard-only-writer
  source: '0x2e1858809393fadb72d406bb4e4699ad759e88fa'
  file: 'contracts/Institution/PreSaleInstitution.sol'
  lines:
  - 415
  - 416
  has: 'allowedTokens[token] = accesses[i]; emit TokensAccessUpdated({ token: token, access: accesses[i] });'
  says: 'Each write to allowedTokens emits TokensAccessUpdated'
  for:
  - what
  - evidence-2
  - notes
- id: guard-state
  logs: '0x2e1858809393fadb72d406bb4e4699ad759e88fa'
  topic: '0x1ced45b0ee0758da73555ab722db924ae9a51fb90c102e56149772515ef9db4a'
  from: 19713214
  count: 0
  says: 'No TokensAccessUpdated event since deployment: no token was ever allowed, so every purchase reverts'
  for:
  - what
  - justification
  - evidence-2
  - notes
- id: guard-state-usdt
  call: '0x2e1858809393fadb72d406bb4e4699ad759e88fa'
  fn: 'allowedTokens(address)(bool)'
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: false
  says: 'USDT is not allowed at the block'
  for:
  - notes
- id: buy-enable
  call: '0x2e1858809393fadb72d406bb4e4699ad759e88fa'
  fn: 'buyEnable()(bool)'
  is: true
  says: 'Buying is enabled at the block, so the token check is what shuts purchases'
  for:
  - notes
- id: guard-setter
  source: '0x2e1858809393fadb72d406bb4e4699ad759e88fa'
  file: 'contracts/Institution/PreSaleInstitution.sol'
  line: 402
  has: 'function updateAllowedTokens(IERC20[] calldata tokens, bool[] memory accesses) external onlyOwner {'
  says: 'The owner can allow a token with updateAllowedTokens'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x2e1858809393fadb72d406bb4e4699ad759e88fa'
  fn: 'owner()(address)'
  is: '0x1a21480ba1a3bb5b6a070b3bd47a21f917607dff'
  says: 'The owner can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x1a21480ba1a3bb5b6a070b3bd47a21f917607dff'
  is: empty
  says: 'The owner is an account without code'
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0x1a21480ba1a3bb5b6a070b3bd47a21f917607dff'
  min: 1
  says: 'The owner has sent transactions'
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: At line 458, _verifyMessage compares signerWallet with ECDSA.recover, and the code has no 1271 selector. The owner sets it with changeSigner (line 232). The signer 0x3088\u202616eb has no code."
  claims: "76b0fa668b49e84a3f1cea13ae1af151e7da3406ffe3a657b1d9ef026703f1be"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Line 458 compares signerWallet with ECDSA.recover, no 1271 selector; only updateAllowedTokens (l.415, emits) writes allowedTokens, constructor doesn't, 0 events since deploy block 19713214"
  claims: "3ab57bb64a4c2237499fe0aaa7bdb32637a4a359a1125b29517a9f0fc204b83b"
related: []
---

## What happens

PreSaleInstitution checks the signer's ECDSA signature for purchases, but no token has ever been allowed, so every purchase reverts. The owner can allow one; then a signer that takes real code breaks signed purchases. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x2e1858809393fadb72d406bb4e4699ad759e88fa#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and updateAllowedTokens](https://etherscan.io/address/0x2e1858809393fadb72d406bb4e4699ad759e88fa#code) change the signer and allow a payment token; no token was ever allowed; only the owner can call them.
- The signer at the block is [0x3088…16eb](https://etherscan.io/address/0x3088149945e0dfdf78f10650a36cd0c1fb8816eb), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/Institution/PreSaleInstitution.sol, line 457) recovers a signer on line 458 and tests it on line 458 against the signer it keeps in storage (signerWallet() returns 0x3088149945e0dfdf78f10650a36cd0c1fb8816eb). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/Institution/PreSaleInstitution.sol, line 232) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: no TokensAccessUpdated event since deployment (block 19,713,214), and allowedTokens is written only in updateAllowedTokens (line 415), which emits it, so both signed purchase functions revert in _validatePurchase (line 496, called at lines 283 and 332) before the signature check. buyEnable() is true. The owner, an account without code that has sent transactions, can allow a token with updateAllowedTokens (line 402); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
