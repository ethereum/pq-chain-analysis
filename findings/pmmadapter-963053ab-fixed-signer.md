---
id: pmmadapter-963053ab-fixed-signer
format: 2
title: Adapter's version 4 order fills stop if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, takers lose the fill and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x963053abf215ef480c53ce70120ccd9259f4e5a8'
  name: PMMAdapter
  code: verified
  code_url: https://etherscan.io/address/0x963053abf215ef480c53ce70120ccd9259f4e5a8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new adapter with a new signer before the current signer's account moves to real code.
evidence_level: source
checks:
- id: compare
  source: '0x963053abf215ef480c53ce70120ccd9259f4e5a8'
  file: src/libraries/CallerAuth.sol
  lines:
  - 61
  - 62
  has: if (signer != AUTH_SIGNER) revert AUTH_BadAuthSig();
  says: the recovered signer must equal AUTH_SIGNER or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x963053abf215ef480c53ce70120ccd9259f4e5a8'
  file: src/libraries/CallerAuth.sol
  line: 10
  has: address public immutable AUTH_SIGNER;
  says: the signer is an immutable fixed in the code at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x963053abf215ef480c53ce70120ccd9259f4e5a8'
  file: src/libraries/CallerAuth.sol
  lines:
  - 23
  - 26
  has: AUTH_SIGNER = authSigner;
  says: the constructor is the only place the signer is written
  for:
  - action
  - evidence-1
- id: v4auth
  source: '0x963053abf215ef480c53ce70120ccd9259f4e5a8'
  file: src/PmmAdaptor.sol
  lines:
  - 257
  - 273
  has: _verifyCallerAuth(
  says: _executeV4Order verifies the auth signature before the fill
  for:
  - evidence-2
  - justification
  - what
- id: dispatch
  source: '0x963053abf215ef480c53ce70120ccd9259f4e5a8'
  file: src/PmmAdaptor.sol
  lines:
  - 125
  - 132
  has: _executeV4Order(to, pool, orderInfo, signature, signatureType, payerOrigin);
  says: order types 1 to 4 go to separate functions; only type 4 calls the auth check
  for:
  - what
- id: signer
  call: '0x963053abf215ef480c53ce70120ccd9259f4e5a8'
  fn: AUTH_SIGNER()(address)
  is: '0x9a2d7c63a53c9e40ababe7d285a971c11035d0e6'
  says: the fixed signer at the block
  for:
  - what
- id: signercode
  code: '0x9a2d7c63a53c9e40ababe7d285a971c11035d0e6'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: refund
  source: '0x963053abf215ef480c53ce70120ccd9259f4e5a8'
  file: src/PmmAdaptor.sol
  lines:
  - 313
  - 316
  has: SafeERC20.safeTransfer(IERC20(takerAsset), _payerOrigin, amountLeft);
  says: tokens left after a fill go back to the paying user
  for:
  - whose
- id: who-sends
  source: '0x963053abf215ef480c53ce70120ccd9259f4e5a8'
  file: 'src/PmmAdaptor.sol'
  line: 319
  has: 'function sellBase(address to, address pool, bytes memory moreInfo) external nonReentrant {'
  says: 'sellBase does not test its sender: any account can send it with the signature'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-963053ab, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PMMAdapter (verified): order type 4 fills need an ECDSA authorisation recovered (all gas) to
    the immutable AUTH_SIGNER 0x9a2d...d0e6 (no code, nonce 0), no ERC-1271; types 1-3 skip the check. Re-rated
    MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PMMAdapter (verified): order type 4 fills need an ECDSA authorisation recovered (all gas) to the immutable AUTH_SIGNER 0x9a2d...d0e6 (no code, nonce 0), no ERC-1271; types 1-3 skip the check. Re-ra..."
  claims: "26a13f1fcab3508473e5051f4e37d16a3ac691c718efbf93213ab117b613212e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: takers need the key's signature and lose the fill; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "edcac06d316e5ac6edb117775b4ac810c3dd3c2f2aa88add93b2efee073e29fd"
related: []
---

## What happens

This adapter fills version 4 market-maker orders only with an ECDSA authorisation signed by one key, set at deployment and never replaceable. If that key's account moves to real code, those fills fail. Version 1 to 3 orders need no such signature. Takers can't make the key vouch.

## Evidence

- [_verifyAuthCommon](https://etherscan.io/address/0x963053abf215ef480c53ce70120ccd9259f4e5a8#code) recovers the signature and reverts unless it equals AUTH_SIGNER, an immutable set in the constructor.
- [_executeV4Order](https://etherscan.io/address/0x963053abf215ef480c53ce70120ccd9259f4e5a8#code) calls this check before every version 4 fill.

## Reviewer notes

### Mechanism

sellBase and sellQuote decode the order type in _PMMSwap; type 4 goes to _executeV4Order, which first calls _verifyCallerAuth on the order hash, the allowed callers and a nonce. _verifyAuthCommon accepts only a 64-byte compact signature, recovers it with ecrecover (staticcall with all gas) and reverts with AUTH_BadAuthSig unless the recovered address equals AUTH_SIGNER. AUTH_SIGNER is an immutable written once in the constructor; the contract is not a proxy and has no setter. At the block AUTH_SIGNER is 0x9a2d7c63a53c9e40ababe7d285a971c11035d0e6, an account with no code that has sent no transaction. Types 1 to 3 pass the order to the pool without this check. The adapter holds no ETH or priced tokens at the block; tokens it receives during a fill are approved to the pool and any rest is refunded to the payer named in calldata. Under the amended EIP-8151 only the key's own code could vouch for its signature. Takers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the auth signer: _verifyAuthCommon only compares the recovered address (CallerAuth lines 60-62).
- Ruled out: a fixed gas amount for the precompile: the recovery passes all remaining gas (ECDSA line 51), so nothing breaks with nobody migrating.
- Ruled out: a setter or upgrade: AUTH_SIGNER is immutable, and the tool reads no proxy slot, no delegatecall and no upgrade selector.
- Ruled out: a key that is already a contract or unset: AUTH_SIGNER has no code and is not zero at the block.
- Ruled out: the market makers' own order signatures and the protocol's own auth are checked by the pool contract, not here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
