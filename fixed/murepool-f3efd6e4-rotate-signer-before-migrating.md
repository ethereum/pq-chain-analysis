---
id: murepool-f3efd6e4-rotate-signer-before-migrating
format: 2
title: MurePool pool creation stops if its whitelisted signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Pool creation stops only if the whitelisted signer takes real code; the MureConfig owner can replace
  it first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3efd6e4561fb09107f1246dc32fa1ce96ae4ac1'
  name: MurePool
  code: verified
  code_url: https://etherscan.io/address/0x186b25652fee0d38e25d7fb639477ca58e3e755d#code
  proxy_of: '0x186b25652fee0d38e25d7fb639477ca58e3e755d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x80922fd8cdc39ad594c1dac15f36d0aaafe6d47f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the whitelisted MureConfig signer with toggleWhitelistedSigner before the signer's account takes
  real code.
evidence_level: source
checks:
- id: proxy-code
  code: '0xf3efd6e4561fb09107f1246dc32fa1ce96ae4ac1'
  is: contract
  bytes: 295
  says: the address is a 295-byte contract (BeaconProxy)
  for:
  - notes
- id: beacon-slot
  storage: '0xf3efd6e4561fb09107f1246dc32fa1ce96ae4ac1'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0xd75e7a231163186accb3d54fe88d39063880c039'
  says: the proxy's EIP-1967 beacon slot holds beacon 0xd75e7a231163186accb3d54fe88d39063880c039
  for:
  - notes
- id: beacon-impl
  call: '0xd75e7a231163186accb3d54fe88d39063880c039'
  fn: implementation()(address)
  is: '0x186b25652fee0d38e25d7fb639477ca58e3e755d'
  says: the beacon returns implementation 0x186b25652fee0d38e25d7fb639477ca58e3e755d
  for:
  - notes
- id: impl-code
  code: '0x186b25652fee0d38e25d7fb639477ca58e3e755d'
  is: contract
  bytes: 19898
  says: the implementation is a 19,898-byte contract
  for:
  - notes
- id: sigcheck-code
  source: '0x186b25652fee0d38e25d7fb639477ca58e3e755d'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 32
  - 39
  has: if (signer.code.length == 0) { (address recovered, ECDSA.RecoverError err, ) = ECDSA.tryRecover(hash, signature);
    return err == ECDSA.RecoverError.NoError && recovered == signer; } else { return isValidERC1271SignatureNow(signer,
    hash, signature); }
  says: SignatureChecker calls ECDSA.tryRecover only when the signer has no code; a signer with code goes to ERC-1271
  for:
  - what
- id: sigcheck-1271
  source: '0x186b25652fee0d38e25d7fb639477ca58e3e755d'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 53
  - 58
  has: (bool success, bytes memory result) = signer.staticcall( abi.encodeCall(IERC1271.isValidSignature, (hash,
    signature)) ); return (success && result.length >= 32 && abi.decode(result, (bytes32)) == bytes32(IERC1271.isValidSignature.selector));
  says: the ERC-1271 path passes the full signature to the signer and checks its magic value
  for:
  - what
- id: deposit-check
  source: '0x186b25652fee0d38e25d7fb639477ca58e3e755d'
  file: src/MurePool.sol
  lines:
  - 1204
  - 1217
  has: if (!SignatureChecker.isValidSignatureNow( signer, _hashDeposit( depositDetails.amount, poolName, depositDetails.depositor,
    _msgSender(), depositDetails.feeConfig, depositDetails.permitSig ), depositSig )) { revert MureErrors.Unauthorized();
    }
  says: the deposit signature is checked against the pool's stored signer with SignatureChecker and reverts on failure
  for:
  - notes
- id: deposit-path
  source: '0x186b25652fee0d38e25d7fb639477ca58e3e755d'
  file: src/MurePool.sol
  line: 816
  has: _verifySignature(depositDetails, poolName, pool.signer, depositDetails.depositSig);
  says: deposit verifies its signature against the pool's stored signer
  for:
  - notes
- id: bytecode-1271
  bytecode: '0x186b25652fee0d38e25d7fb639477ca58e3e755d'
  has: 0b135d3f60e11b
  says: the deployed implementation builds the ERC-1271 isValidSignature selector 0x1626ba7e (0x0b135d3f shifted
    left 225)
  for:
  - notes
- id: update-signer
  source: '0x186b25652fee0d38e25d7fb639477ca58e3e755d'
  file: src/MurePool.sol
  lines:
  - 331
  - 343
  has: function updatePoolSigner(string calldata poolName, address _signer) external onlyRole(POOL_OPERATOR_ROLE)
    poolValid(poolName) { if (_signer == address(0)) { revert IllegalPoolState(PoolParameter.SIGNER); } _getStorage().pools[poolName].signer
    = _signer; emit PoolUpdate(poolName); }
  says: a pool operator can replace the stored signer through updatePoolSigner
  for:
  - notes
- id: sigcheck-branch
  source: '0x186b25652fee0d38e25d7fb639477ca58e3e755d'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 32
  - 39
  has: if (signer.code.length == 0) { (address recovered, ECDSA.RecoverError err, ) = ECDSA.tryRecover(hash, signature);
    return err == ECDSA.RecoverError.NoError && recovered == signer; } else { return isValidERC1271SignatureNow(signer,
    hash, signature); }
  says: SignatureChecker uses ECDSA.tryRecover only when signer has no code, and asks ERC-1271 otherwise
  for:
  - notes
- id: deposit-sigcheck
  source: '0x186b25652fee0d38e25d7fb639477ca58e3e755d'
  file: src/MurePool.sol
  lines:
  - 1204
  - 1217
  has: if (!SignatureChecker.isValidSignatureNow( signer, _hashDeposit( depositDetails.amount, poolName, depositDetails.depositor,
    _msgSender(), depositDetails.feeConfig, depositDetails.permitSig ), depositSig )) { revert MureErrors.Unauthorized();
    }
  says: the deposit check verifies depositSig against the pool's stored signer through SignatureChecker
  for:
  - what
- id: createpool-call
  source: '0x186b25652fee0d38e25d7fb639477ca58e3e755d'
  file: src/MurePool.sol
  line: 233
  has: Config(MURE_CONFIG).verifyMureSignature(_hashCreatePool(poolName, params.endTime), sig);
  says: createPool delegates its signature check to MureConfig
  for:
  - evidence-1
  - justification
  - what
- id: config-const
  source: '0x186b25652fee0d38e25d7fb639477ca58e3e755d'
  file: src/MurePool.sol
  line: 108
  has: address constant MURE_CONFIG = 0xDc86A042e7a49B60EC1022ec2169B62cc2750457;
  says: MureConfig is the fixed address 0xDc86...
  for:
  - evidence-1
  - what
- id: mureconfig-impl
  storage: '0xdc86a042e7a49b60ec1022ec2169b62cc2750457'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008b69f1cd6b36e98e3df50417e5c08ab66bdbb19c'
  says: the MureConfig proxy's implementation at the block is 0x8b69...
  for:
  - notes
- id: mureconfig-verify-sel
  bytecode: '0x8b69f1cd6b36e98e3df50417e5c08ab66bdbb19c'
  has: 03f3ef05
  says: the MureConfig implementation's dispatcher has verifyMureSignature(bytes32,bytes)'s selector
  for:
  - evidence-2
  - what
- id: mureconfig-ecdsa
  bytecode: '0x8b69f1cd6b36e98e3df50417e5c08ab66bdbb19c'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the MureConfig implementation contains ECDSA.tryRecover's secp256k1 half-order constant
  for:
  - evidence-2
  - justification
  - what
- id: mureconfig-whitelist
  bytecode: '0x8b69f1cd6b36e98e3df50417e5c08ab66bdbb19c'
  has: 449166636934a062783bf0dfc33be04087c7302a55ece21ecb76ecfd3ffd2100
  says: the MureConfig implementation reads the whitelist mapping at this storage slot
  for:
  - evidence-2
- id: signer-whitelisted
  call: '0xdc86a042e7a49b60ec1022ec2169b62cc2750457'
  fn: isWhitelistedSigner(address)(bool)
  args:
  - '0xad780214e83c0ac5f71067112b104ab304792f14'
  is: true
  says: the signer recovered from both createPool transactions is whitelisted at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xad780214e83c0ac5f71067112b104ab304792f14'
  is: empty
  says: the whitelisted MureConfig signer has no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0xad780214e83c0ac5f71067112b104ab304792f14'
  is: 0
  says: the whitelisted signer has never sent a transaction (presumed live)
  for:
  - notes
- id: mureconfig-owner
  call: '0xdc86a042e7a49b60ec1022ec2169b62cc2750457'
  fn: owner()(address)
  is: '0x80922Fd8cDc39aD594C1DAc15f36D0aaAFE6D47f'
  says: MureConfig's owner can change the whitelist
  for:
  - action
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x80922fd8cdc39ad594c1dac15f36d0aaafe6d47f'
  min: 1
  says: MureConfig's owner is a live account (69 transactions)
  for:
  - evidence-3
  - what
- id: delegate-zero
  call: '0xdc86a042e7a49b60ec1022ec2169b62cc2750457'
  fn: getAppDelegate(address)(address)
  args:
  - '0xf3efd6e4561fb09107f1246dc32fa1ce96ae4ac1'
  is: '0x0000000000000000000000000000000000000000'
  says: no delegate hooks are set for this MurePool proxy
  for:
  - notes
- id: pool-nonce
  call: '0xf3efd6e4561fb09107f1246dc32fa1ce96ae4ac1'
  fn: nonce()(uint24)
  is: 2
  says: two pools were created through createPool on this proxy
  for:
  - notes
- id: createpool-tx-1
  tx: '0x7640225c5655f870936be2e64140b66598fb4302f2e3642e706b414d62ec23e8'
  to: '0xf3efd6e4561fb09107f1246dc32fa1ce96ae4ac1'
  ok: true
  says: a real createPool call on this proxy succeeded, so MureConfig accepted the signature
  for:
  - what
- id: createpool-tx-2
  tx: '0x8aca2a5d1656e008ee7b3cac3a81ca58ef07b8164ea233aacce9444929b9a8f0'
  to: '0xf3efd6e4561fb09107f1246dc32fa1ce96ae4ac1'
  ok: true
  says: a second real createPool call on this proxy succeeded
  for:
  - what
- id: toggle-owner
  call: '0xdc86a042e7a49b60ec1022ec2169b62cc2750457'
  fn: toggleWhitelistedSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x80922Fd8cDc39aD594C1DAc15f36D0aaAFE6D47f'
  is: 0x
  says: the MureConfig owner can call toggleWhitelistedSigner to replace the whitelisted signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: toggle-other
  call: '0xdc86a042e7a49b60ec1022ec2169b62cc2750457'
  fn: toggleWhitelistedSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: toggleWhitelistedSigner reverts for a caller other than the owner
  for:
  - action
  - evidence-3
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f3efd6e4, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: it only shows the deposit check (SignatureChecker) is unchanged; MurePool.createPool
    (MurePool.sol:233) calls MureConfig.verifyMureSignature, whose ECDSA.tryRecover/ecrecover check on a whitelisted
    signer fails under EIP-8151 once that signer''s account has real code, so createPool stops working.; other-contract:
    MureConfig 0xDc86... (implementation 0x8b69...) checks createPool''s signature on MurePool''s behalf; the whitelisted
    signer 0xAD78... has no code at the block and signed both re (the card was edited after this answer)'
- who: reader-179, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MurePool beacon proxy (295 bytes, beacon 0xd75e7a23, implementation 0x186b2565 verified, 19,898
    bytes; admin beacon owner 0x80922...): the deposit path uses SignatureChecker, which asks a signer with code
    through ERC-1271, so deposits are unaffected. createPool (MurePool.sol line 233) calls Config(MURE_CONFIG).verifyMureSignature
    on the hash of poolName and endTime; MURE_CONFIG is 0xDc86... (EIP-1967 proxy, implementation 0x8b69... at the
    block), whose implementation has verifyMureSignature (0x03f3ef05) and ECDSA.tryRecover''s half-order constant
    and reads a whitelist mapping. A whitelisted signer 0xAD78... has no code and nonce 0; two createPool transactions
    succeeded. If that signer takes real code, ecrecover returns nothing and createPool reverts. The MureConfig
    owner 0x80922... (EOA, nonce 69) can call toggleWhitelistedSigner (onlyOwner; other callers revert OwnableUnauthorizedAccount),
    so the key is replaceable on a direct call and the amended text covers it. Moved from signer-upgrade-only to
    rotate-signer-before-migrating, PQ-17 INFORMATIONAL, impact liveness, no unfixed (belongs in fixed/). Refuter
    rejected the author''s not-affected removal over the createPool path; reader rebuilt the draft as a finding
    from the refuter''s checks plus owner-toggle calls; resubmitted ACCEPTED.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createPool calls MureConfig.verifyMureSignature (MurePool.sol 233), which recovers with ECDSA against a whitelisted signer; deposits use SignatureChecker ERC-1271; the MureConfig owner calls toggleWhitelistedSigner (others revert) so the key is replaceable."
  claims: "3c6bb58c2ac45104728dca3dcbb4343e6e114ba61097a83b5c794685004db0b5"
related: []
---

## What happens

createPool checks a signature through MureConfig, which recovers a whitelisted signer with ECDSA. If that signer takes real code, recovery returns nothing and pool creation reverts. The MureConfig owner can replace the signer with toggleWhitelistedSigner; deposits use ERC-1271 for signers with code.

## Evidence

- [MurePool.createPool](https://etherscan.io/address/0x186b25652fee0d38e25d7fb639477ca58e3e755d#code) delegates its signature check to MureConfig.verifyMureSignature (MurePool.sol line 233).
- MureConfig's [implementation](https://etherscan.io/address/0xdc86a042e7a49b60ec1022ec2169b62cc2750457#code) recovers with ECDSA and checks its whitelist; the whitelisted signer 0xAD78… has no code at the block.
- The MureConfig [owner](https://etherscan.io/address/0xdc86a042e7a49b60ec1022ec2169b62cc2750457#code) 0x80922… can replace the signer: toggleWhitelistedSigner reverts for other callers and succeeds for the owner.

## Reviewer notes

### Mechanism

MurePool is a 295-byte BeaconProxy (beacon 0xd75e7a23, implementation 0x186b2565, verified, 19,898 bytes). Its deposit path uses SignatureChecker.isValidSignatureNow, which asks a signer with code through ERC-1271, so deposits are unaffected. createPool (MurePool.sol line 233) calls Config(MURE_CONFIG).verifyMureSignature on the hash of poolName and endTime with the caller's signature; MURE_CONFIG is 0xDc86... (EIP-1967 proxy, implementation 0x8b69... at the block), whose implementation dispatcher has verifyMureSignature(bytes32,bytes) (0x03f3ef05), ECDSA.tryRecover's secp256k1 half-order constant, and reads its whitelist mapping. The whitelisted signer 0xAD78... has no code and nonce 0, and two createPool transactions succeeded on this proxy. Under EIP-8151, once that signer's account takes real code, ecrecover returns nothing and createPool reverts. The MureConfig owner 0x80922... (EOA, nonce 69) can call toggleWhitelistedSigner (onlyOwner: other callers revert OwnableUnauthorizedAccount) to replace the whitelisted signer, so the key is replaceable on a direct call and the amended text covers it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The deposit path: SignatureChecker checks signer.code.length and asks a signer with code through ERC-1271 (SignatureChecker.sol 32-39, 53-58), so deposits are not affected.
- Ruled out: A pool's stored signer: updatePoolSigner lets a pool operator replace it (MurePool.sol 331-343), and deposits use it only through SignatureChecker.
- Ruled out: An ERC-1271 path in createPool: verifyMureSignature uses ECDSA.tryRecover/ecrecover and a whitelist, not isValidSignature.
- Ruled out: A fixed gas amount: no replay or fixed gas in the dossier.
- Ruled out: The key lost for good: the MureConfig owner 0x80922... can call toggleWhitelistedSigner (succeeds for the owner, reverts OwnableUnauthorizedAccount for others) to replace the whitelisted signer.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
