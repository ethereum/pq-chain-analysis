---
id: roycojuniortranche-e2fb9306-signed-shortcut-lost
format: 2
title: Royco DMG junior tranche holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2fb930691fe6d5c770ed853e05f323e0ec47640'
  name: RoycoJuniorTranche
  project: royco
  code: verified
  code_url: https://etherscan.io/address/0xfdf0e321ef7c092687861c7621e6cf4d2174038a#code
  proxy_of: '0xfdf0e321ef7c092687861c7621e6cf4d2174038a'
  copies: 16
  family: 31cc0d95237b0ac2661859cb17db419b
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: royco
  source: '0xfdf0e321ef7c092687861c7621e6cf4d2174038a'
  file: src/tranches/RoycoJuniorTranche.sol
  line: 10
  has: Junior tranche implementation for Royco markets
  says: the verified source names Royco as the protocol
  for:
  - project
- id: name
  call: '0xe2fb930691fe6d5c770ed853e05f323e0ec47640'
  fn: name()(string)
  is: Royco Junior Tranche DMG
  says: the proxy's token is named Royco Junior Tranche DMG
  for:
  - what
- id: asset
  call: '0xe2fb930691fe6d5c770ed853e05f323e0ec47640'
  fn: asset()(address)
  is: '0x761c3b16a5afdd7a1869c4b979cff3383d5fe98b'
  says: the tranche's underlying asset is 0x761C3B16…
  for:
  - what
- id: asset-symbol
  call: '0x761c3b16a5afdd7a1869c4b979cff3383d5fe98b'
  fn: symbol()(string)
  is: DMG
  says: the underlying asset's symbol is DMG
  for:
  - what
- id: kernel
  call: '0xe2fb930691fe6d5c770ed853e05f323e0ec47640'
  fn: KERNEL()(address)
  is: '0xcca888fa27495cdeeac1985fae5646ed6a74cd00'
  says: the tranche's market kernel is 0xCca888Fa…
  for:
  - notes
- id: supply
  call: '0xe2fb930691fe6d5c770ed853e05f323e0ec47640'
  fn: totalSupply()(uint256)
  is: 0
  says: the tranche has no supply at the block
  for:
  - what
- id: paused
  call: '0xe2fb930691fe6d5c770ed853e05f323e0ec47640'
  fn: paused()(bool)
  is: false
  says: the tranche is not paused
  for:
  - evidence-3
  - what
- id: authority
  call: '0xe2fb930691fe6d5c770ed853e05f323e0ec47640'
  fn: authority()(address)
  is: '0x7cc6fb28ec7b5e7afc3cb3986141797ffc27253c'
  says: the tranche's access manager is 0x7cC6fB28…
  for:
  - notes
- id: recover
  source: '0xfdf0e321ef7c092687861c7621e6cf4d2174038a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xfdf0e321ef7c092687861c7621e6cf4d2174038a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); } _approve(owner, spender, value);
  says: the recovered address must be the holder named in the call before the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: permit-call
  call: '0xe2fb930691fe6d5c770ed853e05f323e0ec47640'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x34babff1247d2677e924b6391252fe89fe52311e44bb55dff9f8d9c055c2856f'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: []
  says: a permit signed by the named holder is accepted at the block
  for:
  - evidence-1
- id: permit-other-owner
  call: '0xe2fb930691fe6d5c770ed853e05f323e0ec47640'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x34babff1247d2677e924b6391252fe89fe52311e44bb55dff9f8d9c055c2856f'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  reverts_with: '0x4b800e46'
  says: a signature that recovers to another address is refused with ERC2612InvalidSigner
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xfdf0e321ef7c092687861c7621e6cf4d2174038a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xfdf0e321ef7c092687861c7621e6cf4d2174038a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: approve-src
  source: '0xfdf0e321ef7c092687861c7621e6cf4d2174038a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the allowance of the address that sends the call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xe2fb930691fe6d5c770ed853e05f323e0ec47640'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a plain account approves by a direct call at the block
  for:
  - action
  - evidence-2
- id: deposit-restricted
  source: '0xfdf0e321ef7c092687861c7621e6cf4d2174038a'
  file: src/tranches/base/RoycoVaultTranche.sol
  line: 68
  has: function deposit(TRANCHE_UNIT _assets, address _receiver) public virtual override(IRoycoVaultTranche) whenNotPaused
    restricted returns (uint256 shares) {
  says: deposit runs only for callers the access manager allows, while the tranche is not paused
  for:
  - evidence-3
- id: deposit-role
  call: '0x7cc6fb28ec7b5e7afc3cb3986141797ffc27253c'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0xe2fb930691fe6d5c770ed853e05f323e0ec47640'
  - '0x6e553f65'
  is: 16055754263579004741
  says: the access manager gives deposit on this tranche the role 16055754263579004741
  for:
  - evidence-3
- id: not-closed
  call: '0x7cc6fb28ec7b5e7afc3cb3986141797ffc27253c'
  fn: isTargetClosed(address)(bool)
  args:
  - '0xe2fb930691fe6d5c770ed853e05f323e0ec47640'
  is: false
  says: the access manager has not closed this tranche
  for:
  - evidence-3
- id: upgrade-restricted
  source: '0xfdf0e321ef7c092687861c7621e6cf4d2174038a'
  file: src/base/RoycoBase.sol
  line: 30
  has: function _authorizeUpgrade(address _newImplementation) internal override(UUPSUpgradeable) restricted {
  says: upgrading the implementation needs the access manager's approval
  for:
  - notes
- id: ecrecover-gas
  source: '0xfdf0e321ef7c092687861c7621e6cf4d2174038a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ecrecover is called with all remaining gas, no fixed gas amount
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xe2fb9306, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Royco protocol junior tranche (DMG), a proxy whose implementation lets holders set allowances
    by ECDSA permit or direct approve: permit recovers the signature with OZ ecrecover (all remaining gas, no fixed
    gas), requires it to equal the holder the call names, and has no ERC-1271 fallback (neither selector in the
    implementation''s code), so a holder whose account takes real code loses only permit; an EIP-7702 delegation
    still recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice. Dormant but
    open: totalSupply reads 0 at the block, while the tranche is not paused, isTargetClosed is false, and live calls
    of permit and approve succeed, so the path is open, not closed; upgrades and deposit are gated by an AccessManager
    whose role holders the card claims nothing about. Author and refuter agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settled: permit beside direct approve verified in source and by node calls at the block; no ERC-1271, admin twin or timed exit; path live; no duplicate filed."
  claims: "cb4959b78fa49722551a64ccc25d0522e78cf41bab16bb138fdf378500edb659"
related: []
---

## What happens

The DMG junior tranche of a Royco market lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; approve and an EIP-7702 delegation keep working. At the block the tranche has no supply and is not paused.

## Evidence

- [permit](https://etherscan.io/address/0xfdf0e321ef7c092687861c7621e6cf4d2174038a#code) recovers the signer with ECDSA and reverts unless it is the named holder; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0xfdf0e321ef7c092687861c7621e6cf4d2174038a#code) sets the allowance of the address that sends it; a call from a plain account returns true at the block.
- [deposit](https://etherscan.io/address/0xfdf0e321ef7c092687861c7621e6cf4d2174038a#code) needs an access role from the token's access manager; the tranche is not paused and the manager has not closed it.

## Reviewer notes

### Mechanism

The proxy 0xe2fb9306… runs RoycoJuniorTranche from 0xfdf0e321…. permit (ERC20PermitUpgradeable, lines 47-70) builds the EIP-2612 digest, recovers the signer with ECDSA.recover (line 64), which calls the ecrecover precompile with all remaining gas (ECDSA.sol, line 190), reverts with ERC2612InvalidSigner unless it equals the owner argument (lines 65-67), then sets that owner's allowance; a permit signed by key 1 succeeds in a call at the block. approve (ERC20Upgradeable, lines 143-147) sets the caller's own allowance with no signature; a call from a plain account returns true at the block. Under EIP-8151 ecrecover returns nothing for an account with real code, so its permits are refused; an EIP-7702 delegation still recovers. At block 26,438,999 the tranche has no supply, is not paused, and is not closed at its access manager 0x7cC6fB28…: deposit (RoycoVaultTranche, line 68) is restricted to a role the manager assigns, and the upgrade function (_authorizeUpgrade, RoycoBase, line 30) is restricted the same way. The tranche's own source adds no second signed path: the only recovery is inside permit's library.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a holder with real code: neither isValidSignature selector is in the implementation's runtime code, and permit has no branch on the owner's code.
- Ruled out: a closed signed path: permit with a valid ECDSA signature succeeds in a call at the block; the tranche is not paused and its target is not closed at the access manager.
- Ruled out: implementation code that only proxies use and was never initialized: this address is the proxy itself and answers its own name, symbol, asset, kernel and access manager at the block.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas and no fixed gas amount, so the higher recovery cost alone does not fail the call.
- Ruled out: a second signed path left out: no function in the tranche's own source recovers a signature; the only recovery is permit's.
- Ruled out: a missing direct path: approve from a plain account returns true at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
