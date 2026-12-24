---
id: nativepmmantitoxicadapter-e487b6a0-fixed-signer
format: 2
title: Smart-wallet swaps fail if the adapter's fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: If the fixed signer's account takes real code, callers lose their swaps; they cannot make it vouch or
  replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe487b6a0a853bac37575c482c49815f191c872c4'
  name: NativePmmAntiToxicAdapter
  code: verified
  code_url: https://etherscan.io/address/0xe487b6a0a853bac37575c482c49815f191c872c4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new adapter with a replaceable signer before the signer's account takes real code.
evidence_level: source
checks:
- id: auth-signer
  call: '0xe487b6a0a853bac37575c482c49815f191c872c4'
  fn: AUTH_SIGNER()(address)
  is: '0x9a2d7c63a53c9e40ababe7d285a971c11035d0e6'
  says: the adapter's AUTH_SIGNER is 0x9a2d7c63
  for:
  - justification
  - what
- id: signer-code
  code: '0x9a2d7c63a53c9e40ababe7d285a971c11035d0e6'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: router
  call: '0xe487b6a0a853bac37575c482c49815f191c872c4'
  fn: NATIVE_ROUTER()(address)
  is: '0xa540ec8c73322200d68e1b86c471a5c850854f22'
  says: the adapter trades through NATIVE_ROUTER 0xa540ec8c
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe487b6a0a853bac37575c482c49815f191c872c4'
  is: '0'
  says: the adapter holds no ETH at the block
  for:
  - what
- id: auth-immutable
  source: '0xe487b6a0a853bac37575c482c49815f191c872c4'
  file: contracts/8/libraries/CallerAuth.sol
  line: 9
  has: address public immutable AUTH_SIGNER;
  says: AUTH_SIGNER is immutable; no direct call replaces it
  for:
  - action
  - justification
  - notes
  - what
- id: auth-ctor
  source: '0xe487b6a0a853bac37575c482c49815f191c872c4'
  file: contracts/8/libraries/CallerAuth.sol
  line: 23
  has: AUTH_SIGNER = authSigner;
  says: the constructor sets AUTH_SIGNER once
  for:
  - action
  - evidence-1
  - justification
  - notes
  - what
- id: recover
  source: '0xe487b6a0a853bac37575c482c49815f191c872c4'
  file: contracts/8/libraries/CallerAuth.sol
  line: 57
  has: address signer = ECDSA.recover(digest, r, vs);
  says: authorizations are recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe487b6a0a853bac37575c482c49815f191c872c4'
  file: contracts/8/libraries/CallerAuth.sol
  line: 58
  has: if (signer != AUTH_SIGNER) revert AUTH_BadAuthSig();
  says: the recovered signer must equal AUTH_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xe487b6a0a853bac37575c482c49815f191c872c4'
  file: contracts/8/libraries/ECDSA.sol
  lines:
  - 20
  - 36
  has: staticcall(gas(), 0x1, ptr, 0x80, 0, 0x20)
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: sell-base
  source: '0xe487b6a0a853bac37575c482c49815f191c872c4'
  file: contracts/8/adapter/NativePmmAntiToxicAdapter.sol
  line: 34
  has: function sellBase(
  says: sellBase is an external swap entry point the caller sends with the authorization
  for:
  - evidence-2
  - justification
  - notes
  - what
- id: sell-quote
  source: '0xe487b6a0a853bac37575c482c49815f191c872c4'
  file: contracts/8/adapter/NativePmmAntiToxicAdapter.sol
  line: 43
  has: function sellQuote(
  says: sellQuote is an external swap entry point the caller sends with the authorization
  for:
  - evidence-2
  - justification
  - notes
  - what
- id: verify
  source: '0xe487b6a0a853bac37575c482c49815f191c872c4'
  file: contracts/8/adapter/NativePmmAntiToxicAdapter.sol
  line: 58
  has: _verifyNativeAuth(
  says: the swap checks the signed authorization before trading
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0xe487b6a0a853bac37575c482c49815f191c872c4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the adapter has no ERC-1271 function
  for:
  - evidence-2
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e487b6a0, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified NativePmmAntiToxicAdapter 0xe487b6a0 (Routescan source), not a proxy, no upgrade. CallerAuth''s
    immutable AUTH_SIGNER 0x9a2d7c63 is set once in the constructor (CallerAuth.sol 9, 23); sellBase (34) and sellQuote
    (43) both call _nativePmmSwap -> _verifyNativeAuth (58) -> _verifyAuthCommon, which requires a 64-byte signature,
    recovers with ECDSA.recover (57, ecrecover staticcall at ECDSA.sol 33) and reverts unless the signer equals
    AUTH_SIGNER (58). No ERC-1271 selector. The signer has no code and nonce 0; smart wallets submit the swap with
    the operator''s authorization, so unfixed: third-party. PQ-17 INFORMATIONAL migration notice, liveness: every
    swap reverts if the signer takes real code; the adapter holds 0 ETH and no funds move on a failed call. Refuter
    r-e487b6a0 agreed; no correction. Draft written by the reader session (subagent quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks show the immutable AUTH_SIGNER, ECDSA-only recovery in both swap entry points, and no ERC-1271 path; PQ-17 fits and no duplicate."
  claims: "7bcccb642b7b7dd1f262d9d17e3ba6558d4ab6819dea409a8bc1e4c68a9ca377"
- who: "skylenet:T-01a2a52c-8788-7331-be3f-c8a36973e07e, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CallerAuth.sol:9,23 sets AUTH_SIGNER immutable in the constructor and sellBase/sellQuote require its ECDSA signature; the caller loses the swap, the signer does not, and no direct call replaces it."
  claims: "7970ed9ead7029be9faeaf8372e08ead6754ef1f7297a67bd462925cbec6618a"
related: []
---

## What happens

This adapter runs RFQ swaps after checking fixed signer 0x9a2D7C63. sellBase and sellQuote recover its ECDSA signature, never asking that account. If the signer takes real code, the caller loses the swap; the signer does not, the caller cannot make it vouch, and no direct call replaces it.

## Evidence

- [CallerAuth.sol](https://etherscan.io/address/0xe487b6a0a853bac37575c482c49815f191c872c4#code) sets AUTH_SIGNER in the constructor and recovers each authorization with ECDSA.recover, reverting on any other signer.
- [NativePmmAntiToxicAdapter.sol](https://etherscan.io/address/0xe487b6a0a853bac37575c482c49815f191c872c4#code) verifies that signature in sellBase and sellQuote before trading; it has no ERC-1271 selector.

## Reviewer notes

### Mechanism

NativePmmAntiToxicAdapter is not a proxy and has no upgrade selector. CallerAuth's constructor sets the immutable AUTH_SIGNER (CallerAuth.sol 9, 23). sellBase (34) and sellQuote (43) both call _nativePmmSwap (53), which decodes MoreInfo, requires quote.recipient == address(this) and calls _verifyNativeAuth (58) -> _verifyAuthCommon: it requires a 64-byte authSig, recovers the signer with ECDSA.recover (57, the library's staticcall to precompile 0x1 at ECDSA.sol 33) and reverts AUTH_BadAuthSig unless the signer equals AUTH_SIGNER (58), the caller is in allowedCallers, and the nonce is unused. It then checks the beneficiary equals the calldata tail marker and executes the trade through NATIVE_ROUTER 0xa540ec8c (86), transferring output to the caller's `to` and refund to the tail address. The signer 0x9a2d7c63 has no code and nonce 0 at the block; the adapter holds 0 ETH. Amended text: the caller sends the swap with the fixed signer's authorization and loses it when the signer's account takes real code; the signer does not lose and the caller cannot make it vouch. AUTH_SIGNER is immutable and set once in the constructor, so no direct call replaces it: unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the adapter has no isValidSignature selector; ECDSA.recover is the only check.
- Ruled out: A signer setter or direct call replacing the signer: AUTH_SIGNER is immutable and set only in the constructor.
- Ruled out: A direct unsigned path: sellBase and sellQuote both call _verifyNativeAuth before trading.
- Ruled out: Locked funds: the adapter holds 0 ETH and reverts before moving any funds.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4942: unfixed third-party: the caller sends the swap and loses it; the immutable AUTH_SIGNER is set once and no direct call replaces it.
