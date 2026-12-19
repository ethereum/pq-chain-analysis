---
id: zerobtc-c0eb1a3d-signed-shortcut-lost
format: 2
title: ZeroBTC permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder whose account takes real code still calls approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0eb1a3d12a9e24fc2a8be79415732ae15da6d04'
  name: ZeroBTC
  code: verified
  code_url: https://etherscan.io/address/0xcfe968c728247b5861ef3a977899433c43d2905e#code
  proxy_of: '0xcfe968c728247b5861ef3a977899433c43d2905e'
  copies: 3
  family: 66ca501b8c96bd1f30f834f20aeb4931
  upgradeable: 'yes'
  admin: '0xff727bdfa7608d7fd12cd2cda1e7736acbfcdb7b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly once their accounts take real code; permit no longer accepts their
  signature.
evidence_level: source
checks:
- id: permit
  source: '0xcfe968c728247b5861ef3a977899433c43d2905e'
  file: contracts/erc4626/token/ERC2612.sol
  lines:
  - 53
  - 58
  has: _allowance[owner][spender] = value;
  says: permit verifies the owner's signature, then sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: recover
  source: '0xcfe968c728247b5861ef3a977899433c43d2905e'
  file: contracts/erc4626/utils/SignatureVerification.sol
  line: 82
  has: eq(owner, mload(0))
  says: the signature counts only if the address the ecrecover precompile returns equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xcfe968c728247b5861ef3a977899433c43d2905e'
  file: contracts/erc4626/token/ERC20.sol
  line: 72
  has: _allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0xcfe968c728247b5861ef3a977899433c43d2905e'
  has: 1626ba7e
  absent: true
  says: the implementation code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: supply
  call: '0xc0eb1a3d12a9e24fc2a8be79415732ae15da6d04'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ZeroBTC shares exist at the block
  for:
  - what
- id: renbtc
  call: '0xeb4c2781e4eba804ce9a9803c67d0893436bb27d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc0eb1a3d12a9e24fc2a8be79415732ae15da6d04'
  is: '0'
  says: the vault holds no renBTC, its asset
  for:
  - what
- id: asset
  call: '0xc0eb1a3d12a9e24fc2a8be79415732ae15da6d04'
  fn: asset()(address)
  is: '0xeb4c2781e4eba804ce9a9803c67d0893436bb27d'
  says: the vault's asset is the token at 0xeb4c…b27d
  for:
  - what
- id: rensym
  call: '0xeb4c2781e4eba804ce9a9803c67d0893436bb27d'
  fn: symbol()(string)
  is: renBTC
  says: that token's symbol is renBTC
  for:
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
- who: r-c0eb1a3d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "1dd01d4ef32ef72ee128eaf10bb15b6f8abeaf95009233505416950c70b9efa0"
related: []
---

## What happens

The ZeroBTC vault token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working. Its supply is zero and it holds no renBTC.

## Evidence

- [permit](https://etherscan.io/address/0xcfe968c728247b5861ef3a977899433c43d2905e#code) sets the allowance only if the ECDSA-recovered address equals the owner.
- [approve](https://etherscan.io/address/0xcfe968c728247b5861ef3a977899433c43d2905e#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy to ZeroBTC. permit (ERC2612.sol, lines 41-62) checks the deadline, then _verifyPermitSignature (SignatureVerification.sol, lines 58-89) calls the ecrecover precompile with all remaining gas and requires owner != 0 and owner == the recovered address; on success the allowance of owner for spender is set. There is no ERC-1271 branch. approve (ERC20.sol, lines 66-77) sets the allowance of msg.sender without a signature, so the same act stays open by a direct call. Under EIP-8151 the precompile returns nothing for an owner with real code, memory slot 0 still holds the digest, the comparison fails and permit reverts with InvalidSigner. At the block totalSupply is 0 and the contract holds no renBTC (its asset) and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: fixed gas: the staticcall to the precompile forwards gas() (SignatureVerification.sol line 71), so the higher price breaks nothing by itself.
- Ruled out: an ERC-1271 path: the implementation bytecode does not contain the selector 0x1626ba7e.
- Ruled out: other recoveries: _verifyPermitSignature is called only from permit (ERC2612.sol line 53); the imported ECDSA library is not used.
- Ruled out: a not-in-use address: the proxy is initialized (governance() returns 0x5E9B37149b7d7611bD0Eb070194dDA78EB11EfdC, name ZeroBTC, asset renBTC), though its supply is zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
