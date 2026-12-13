---
id: bridgeethethereum-2add4242-rotate-signer-before-migrating
format: 2
title: USDC bridge stops paying out if its signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the bridge signer's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2add4242b7eb8aa167ee374f706b8db28258c708'
  name: BridgeEthEthereum
  code: verified
  code_url: https://etherscan.io/address/0x2add4242b7eb8aa167ee374f706b8db28258c708#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6278a66aefa73180416572aae73d119fd5ca9778'
value:
  usd: 11
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the bridge signer with setSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: fwd
  source: '0x2add4242b7eb8aa167ee374f706b8db28258c708'
  file: BridgeEthEthereum.sol
  lines:
  - 2352
  - 2353
  has: _bridgeSigner,
  says: forward checks the signature against the stored bridge signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2add4242b7eb8aa167ee374f706b8db28258c708'
  file: BridgeEthEthereum.sol
  line: 2314
  has: address _signer = ECDSA.recover(hash, v, r, s);
  says: the forward signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x2add4242b7eb8aa167ee374f706b8db28258c708'
  file: BridgeEthEthereum.sol
  lines:
  - 2315
  - 2316
  has: revert BridgeInvalidSigner(_signer, from);
  says: forward reverts unless the recovered address is the bridge signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x2add4242b7eb8aa167ee374f706b8db28258c708'
  file: BridgeEthEthereum.sol
  line: 2374
  has: token.transfer(to, amount);
  says: forward sends the token from the bridge to the recipient
  for:
  - evidence-1
  - what
- id: token
  storage: '0x2add4242b7eb8aa167ee374f706b8db28258c708'
  slot: '0x7'
  is: '0x0000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800'
  says: the bridge's token is USDC (packed after the paused flag, which is false)
  for:
  - evidence-3
  - what
- id: signer
  call: '0x2add4242b7eb8aa167ee374f706b8db28258c708'
  fn: signer()(address)
  is: '0x6278b9d3b4a4dbc6938f798a4ef3af8b8824ed38'
  says: the stored bridge signer
  for:
  - what
- id: signercode
  code: '0x6278b9d3b4a4dbc6938f798a4ef3af8b8824ed38'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: signernonce
  nonce: '0x6278b9d3b4a4dbc6938f798a4ef3af8b8824ed38'
  is: 0
  says: the signer has never sent a transaction; it only signs
  for:
  - notes
- id: setsig
  source: '0x2add4242b7eb8aa167ee374f706b8db28258c708'
  file: BridgeEthEthereum.sol
  line: 2087
  has: function setSigner(address _signer) external onlyOwner {
  says: only the owner can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsig2
  source: '0x2add4242b7eb8aa167ee374f706b8db28258c708'
  file: BridgeEthEthereum.sol
  line: 2088
  has: _bridgeSigner = _signer;
  says: setSigner replaces the bridge signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2add4242b7eb8aa167ee374f706b8db28258c708'
  fn: owner()(address)
  is: '0x6278a66aefa73180416572aae73d119fd5ca9778'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x6278a66aefa73180416572aae73d119fd5ca9778'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x6278a66aefa73180416572aae73d119fd5ca9778'
  is: 5
  says: the owner has sent transactions, so its key is live
  for:
  - notes
- id: paused
  call: '0x2add4242b7eb8aa167ee374f706b8db28258c708'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - evidence-3
- id: vault
  call: '0x2add4242b7eb8aa167ee374f706b8db28258c708'
  fn: feesVault()(address)
  is: '0x6278f3feff7d4cde58871bf606f61e59aa825eef'
  says: the fees vault is set, so forward does not revert on it
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2add4242b7eb8aa167ee374f706b8db28258c708'
  is: 10998811
  says: the bridge holds 10.998811 USDC
  for:
  - evidence-3
- id: no1271
  bytecode: '0x2add4242b7eb8aa167ee374f706b8db28258c708'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: ecr
  source: '0x2add4242b7eb8aa167ee374f706b8db28258c708'
  file: BridgeEthEthereum.sol
  line: 1326
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2add4242, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BridgeEthEthereum (verified) pays out the USDC it holds through forward only with an ECDSA signature
    (OZ ECDSA.recover, no ERC-1271) from one stored bridge signer, which the owner, an account without code with
    nonce 5, replaces with setSigner. Re-rated from LOW to an INFORMATIONAL migration notice (PQ-17): nothing breaks
    unless the signer''s account moves to real code, and the owner can rotate the key first. Not paused at the block;
    holds 10.998811 USDC. whose stays empty as a question (deposits pull users'' USDC in, but the one deposit read
    may be the operator''s own), so the card stays a candidate. The depositor''s own deposit signature checked in
    forward is a separate lead, not folded in. Author and refuter agree; no corrections by the reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: forward passes _bridgeSigner as the expected signer and _verifyForwardSignature reverts unless ECDSA.recover returns it (BridgeEthEthereum.sol:2314-2316,2352); owner-only setSigner (2087-2088)"
  claims: "e520bbe83e6024124c5f517ca923421472a4b61c0590dac5bcab084749807622"
related: []
---

## What happens

This bridge pays out the USDC it holds when a transfer carries an ECDSA signature from one stored bridge signer key. If that key's account moves to real code, payouts stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [forward](https://etherscan.io/address/0x2add4242b7eb8aa167ee374f706b8db28258c708#code) recovers an ECDSA signature, requires the stored bridge signer, then sends USDC.
- [setSigner](https://etherscan.io/address/0x2add4242b7eb8aa167ee374f706b8db28258c708#code) lets the [owner](https://etherscan.io/address/0x6278a66aefa73180416572aae73d119fd5ca9778), an account without code, replace the signer.
- At the block the [bridge](https://etherscan.io/address/0x2add4242b7eb8aa167ee374f706b8db28258c708) is not paused and holds 10.998811 USDC.

## Reviewer notes

### Mechanism

forward (lines 2330-2367) is guarded by whenNotPaused and notBlacklisted, checks the validity window and nonce, recovers the depositor's deposit signature, then calls _verifyForwardSignature with _bridgeSigner (lines 2352-2353). That function builds an EIP-712 hash, recovers with OpenZeppelin ECDSA.recover (line 2314, which calls ecrecover at line 1326) and reverts unless the result equals _bridgeSigner (lines 2315-2316). It then pays the recipient and the fees vault from the contract's USDC (lines 2369-2375); feesVault is set, so _prepareForward does not revert on it. Under EIP-8151 a signer account with real code recovers nothing, so every forward reverts. setSigner (lines 2087-2089, onlyOwner) overwrites _bridgeSigner. At block 26,438,999: not paused, owner 0x6278a66a...9778 is an account without code (nonce 5), pendingOwner unset, signer 0x6278b9d3...ed38 is an account without code that has never sent a transaction (nonce 0), token is USDC (slot 7), balance 10,998,811 base units.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the source uses ECDSA.recover only and the runtime code holds no 0x1626ba7e selector bytes.
- Ruled out: a rated rechecked signature for the bridge signer: the owner can void outstanding forward signatures without migrating, by setSigner or pause (lines 2072-2074), so migrating adds nothing.
- Ruled out: a separate lead for the reader: forward also recovers the depositor's own deposit signature and requires it to equal from (lines 2343-2351, 2272-2275), and deposit needs the depositor's signature too; a depositor whose account takes real code is a different issue on this contract and is not folded in here.
- Ruled out: the deposit transaction 0xca45eb3bdda37ee9cb374b5dd3894c545f6892c98921e7347d84ed37bce57149 is a deposit (selector 0x40094141), not a forward, so it is not cited for the signer path.

### Questions

- Whose is the USDC the bridge holds: users' deposits, or the operator's own float? Deposits pull users' USDC in (lines 2135-2145), but the deposit in 0xca45eb3b... came from 0x6278a5a4..., which shares the 0x6278 prefix of the owner, signer and fees vault.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
