---
id: magicusd0pp-73075fd1-signed-shortcut-lost
format: 2
title: MagicUSD0++ vault holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73075fd1522893d9dc922991542f98f08f2c1c99'
  name: MagicUSD0pp
  code: verified
  code_url: https://etherscan.io/address/0x034de98226851e267c401069dcc18c2680fe907a#code
  proxy_of: '0x034de98226851e267c401069dcc18c2680fe907a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdf2c270f610dc35d8ffda5b453e74db5471e126b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell MagicUSD0++ holders whose accounts will take real code to set allowances with approve; permit stops
  working for them.
evidence_level: source
checks:
- id: recover
  source: '0x034de98226851e267c401069dcc18c2680fe907a'
  file: dependencies/solady-0.0.281/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x034de98226851e267c401069dcc18c2680fe907a'
  file: dependencies/solady-0.0.281/src/tokens/ERC20.sol
  lines:
  - 454
  - 463
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the holder named in the call, then stores that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x034de98226851e267c401069dcc18c2680fe907a'
  file: dependencies/solady-0.0.281/src/tokens/ERC20.sol
  lines:
  - 186
  - 203
  has: mstore(0x00, caller())
  says: approve stores the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x034de98226851e267c401069dcc18c2680fe907a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x034de98226851e267c401069dcc18c2680fe907a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: impl-slot
  storage: '0x73075fd1522893d9dc922991542f98f08f2c1c99'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000034de98226851e267c401069dcc18c2680fe907a'
  says: the proxy runs the MagicUSD0pp implementation
  for:
  - what
- id: supply
  call: '0x73075fd1522893d9dc922991542f98f08f2c1c99'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist at the block
  for:
  - evidence-3
  - what
- id: maxdeposit
  call: '0x73075fd1522893d9dc922991542f98f08f2c1c99'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: deposits are not capped
  for:
  - what
  - whose
- id: deposit-src
  source: '0x034de98226851e267c401069dcc18c2680fe907a'
  file: dependencies/solady-0.0.281/src/tokens/ERC4626.sol
  lines:
  - 376
  - 380
  has: function deposit(uint256 assets, address to) public virtual returns (uint256 shares) {
  says: anyone can deposit the asset and receive shares
  for:
  - what
  - whose
- id: asset-held
  call: '0x35d8949372d46b7a3d5a56006ae77b215fc69bc0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x73075fd1522893d9dc922991542f98f08f2c1c99'
  is: '1'
  says: the vault holds 1 wei of its asset
  for:
  - notes
- id: owner-safe
  call: '0xdf2c270f610dc35d8ffda5b453e74db5471e126b'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe with threshold 2
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-73075fd1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: the proxy in use runs an ECDSA-only permit or delegateBySig with
    no ERC-1271 path; direct approve or delegate open. The refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d4197cb3cb3778784e02c05a18d031111f1fb3a6922b29db394f70856499ee8a"
related: []
---

## What happens

MagicUSD0++ sets a share allowance on approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working. No shares exist at the block and deposits are open, so permit is dormant.

## Evidence

- [permit](https://etherscan.io/address/0x034de98226851e267c401069dcc18c2680fe907a#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x034de98226851e267c401069dcc18c2680fe907a#code) sets the caller's own allowance directly, with no signature.
- [The vault](https://etherscan.io/address/0x73075fd1522893d9dc922991542f98f08f2c1c99#readProxyContract) has a share supply of zero at the block.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy (61 bytes) whose implementation slot holds 0x034de982, MagicUSD0pp, a Solady ERC4626 vault over bUSD0 (formerly USD0++). Neither MagicUSD0pp nor its ERC4626 base overrides permit or approve. Solady ERC20.permit (lines 389-468) checks the deadline, hashes the EIP-712 permit with the holder's nonce, calls the ecrecover precompile with all remaining gas (line 448), reverts unless the returned address equals the owner argument (line 454), then stores the allowance (line 463). There is no ERC-1271 branch. approve (lines 186-209) stores the caller's own allowance with no signature. At block 26,438,999 totalSupply is 0, totalAssets is 1 wei, the vault holds 1 wei of bUSD0 and no USUAL, maxDeposit is unlimited and Solady deposit (ERC4626.sol lines 376-380) is open to anyone, so the permit path is dormant but anyone can reopen it by depositing. owner() is a Safe with threshold 2, which can upgrade through _authorizeUpgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20.sol lines 389-468) and the implementation's runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas (line 448), no fixed gas amount.
- Ruled out: unused implementation: this address is the initialized proxy (owner set, nonzero totalAssets); the implementation 0x034de982 has its own row and disabled initializers.
- Ruled out: wrong code: the implementation read at the block has code hash 0x3b95c8eb...76aa, the dossier's hash; the proxy's implementation slot points at it.
- Ruled out: a second signed path: the source has no other recovery; harvest and distributeRewards are operator-only and take no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
