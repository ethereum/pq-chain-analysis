---
id: erc721m-c90a05e3-rotate-signer-before-migrating
format: 2
title: ERC721M mints stop if the cosigner account takes real code without ERC-1271
status: confirmed
severity: INFORMATIONAL
justification: Mints fail if the cosigner takes real code without ERC-1271; the owner can replace the key, so a
  migration notice.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  name: ERC721M
  code: verified
  code_url: https://etherscan.io/address/0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbc743a6df16c40a88332a0ef68d51af517d8931c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the cosigner key with setCosigner before the cosigner's account takes real code.
evidence_level: source
checks:
- id: mint-fn
  source: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  file: contracts/ERC721M.sol
  lines:
  - 252
  - 259
  has: function mint( uint32 qty, bytes32[] calldata proof, uint64 timestamp, bytes calldata signature ) external
    payable nonReentrant { _mintInternal(qty, msg.sender, proof, timestamp, signature); }
  says: mint is external and payable and passes the caller and the signature to the mint check
  for:
  - evidence-1
  - what
- id: cosign-check
  source: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  file: contracts/ERC721M.sol
  lines:
  - 414
  - 427
  has: function assertValidCosign( address minter, uint32 qty, uint64 timestamp, bytes memory signature ) public
    view override { if ( !SignatureChecker.isValidSignatureNow( _cosigner, getCosignDigest(minter, qty, timestamp),
    signature ) ) revert InvalidCosignSignature(); }
  says: each mint checks the signature against the stored cosigner with SignatureChecker
  for:
  - evidence-1
  - justification
  - what
- id: digest
  source: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  file: contracts/ERC721M.sol
  lines:
  - 394
  - 412
  has: return keccak256( abi.encodePacked( address(this), minter, qty, _cosigner, timestamp, _chainID(), getCosignNonce(minter)
    ) ).toEthSignedMessageHash();
  says: the signed digest binds this contract, the minter, quantity, cosigner, timestamp, chain and nonce
  for:
  - what
- id: sigcheck-ecdsa
  source: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 33
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature); if (error == ECDSA.RecoverError.NoError
    && recovered == signer) { return true; }
  says: the check first accepts an ECDSA recovery that equals the cosigner
  for:
  - evidence-1
  - justification
  - what
- id: sigcheck-1271
  source: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 40
  has: (bool success, bytes memory result) = signer.staticcall( abi.encodeWithSelector(IERC1271.isValidSignature.selector,
    hash, signature) ); return (success && result.length == 32 && abi.decode(result, (bytes32)) == bytes32(IERC1271.isValidSignature.selector));
  says: when recovery does not match, the cosigner account is asked for an ERC-1271 signature
  for:
  - evidence-1
  - justification
  - what
- id: oz-zero
  source: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 160
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: an empty ecrecover result is treated as an invalid signature
  for:
  - justification
  - what
- id: has1271
  selector: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  fn: isValidSignature(bytes32,bytes)
  says: the runtime code carries the ERC-1271 selector used by the fallback call
  for:
  - evidence-1
  - what
- id: cosigner
  call: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  fn: getCosigner()(address)
  is: '0x194ea7ce80b510d6b872b1d221c6230ebf83bff9'
  says: the stored cosigner at the block is 0x194Ea7ce80b510d6B872B1D221C6230eBF83bFF9
  for:
  - action
  - evidence-2
  - what
- id: cosigner-code
  code: '0x194ea7ce80b510d6b872b1d221c6230ebf83bff9'
  is: empty
  says: the cosigner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cosigner-nonce
  nonce: '0x194ea7ce80b510d6b872b1d221c6230ebf83bff9'
  is: 0
  says: the cosigner account has sent no transaction
  for:
  - evidence-2
- id: rotate
  source: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  file: contracts/ERC721M.sol
  lines:
  - 76
  - 79
  has: function setCosigner(address cosigner) external onlyOwner { _cosigner = cosigner; emit SetCosigner(cosigner);
    }
  says: setCosigner replaces the stored cosigner and is restricted to the owner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: onlyowner
  source: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 35
  - 38
  has: modifier onlyOwner() { _checkOwner(); _; }
  says: onlyOwner runs the owner check before the call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: checkowner
  source: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 50
  - 52
  has: 'function _checkOwner() internal view virtual { require(owner() == _msgSender(), "Ownable: caller is not
    the owner"); }'
  says: only the owner's own call passes the onlyOwner check
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  fn: owner()(address)
  is: '0xbc743a6df16c40a88332a0ef68d51af517d8931c'
  says: owner() at the block is 0xBC743A6DF16C40a88332a0ef68d51aF517D8931c
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0xbc743a6df16c40a88332a0ef68d51af517d8931c'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0xbc743a6df16c40a88332a0ef68d51af517d8931c'
  is: 5
  says: the owner account has sent 5 transactions
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mintable
  call: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  fn: getMintable()(bool)
  is: true
  says: the contract is mintable at the block
  for:
  - what
- id: supply
  call: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  fn: totalSupply()(uint256)
  is: 1298
  says: totalSupply is 1298 at the block
  for:
  - what
- id: max-supply
  call: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  fn: getMaxMintableSupply()(uint256)
  is: 2000
  says: the maximum mintable supply is 2000, above totalSupply
  for:
  - what
- id: stages
  call: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  fn: getNumberStages()(uint256)
  is: 2
  says: the contract has two mint stages at the block
  for:
  - what
- id: stage0
  call: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  fn: getStageInfo(uint256)((uint80,uint32,bytes32,uint24,uint64,uint64),uint32,uint256)
  args:
  - 0
  is:
  - - 40000000000000000
    - 0
    - '0x4291652c0bb49c630aff29d23a278cd4f18961a55efcac53ab6b6f4b6a0c947b'
    - 0
    - 1666789200
    - 1666839600
  - 0
  - 273
  says: stage 0's end time is 1666839600 (October 2022) and it minted 273 tokens
  for:
  - what
- id: stage1
  call: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  fn: getStageInfo(uint256)((uint80,uint32,bytes32,uint24,uint64,uint64),uint32,uint256)
  args:
  - 1
  is:
  - - 40000000000000000
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - 1666839660
    - 1669640400
  - 0
  - 197
  says: stage 1's end time is 1669640400 (November 2022) and it minted 197 tokens
  for:
  - what
- id: closed
  call: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  fn: getActiveStageFromTimestamp(uint64)(uint256)
  args:
  - 1794969479
  reverts: true
  says: no stage covers the block's timestamp 1794969479, so the mint check reverts
  for:
  - what
- id: setstages
  source: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  file: contracts/ERC721M.sol
  lines:
  - 90
  - 95
  has: function setStages(MintStageInfo[] calldata newStages) external onlyOwner { uint256 originalSize = _mintStages.length;
    for (uint256 i = 0; i < originalSize; i++) { _mintStages.pop(); }
  says: setStages, onlyOwner, replaces the stage list with new stages
  for:
  - what
- id: setactive
  source: '0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341'
  file: contracts/ERC721M.sol
  lines:
  - 178
  - 182
  has: function setActiveStage(uint256 activeStage) external onlyOwner { if (activeStage >= _mintStages.length)
    revert InvalidStage(); _activeStage = activeStage; emit SetActiveStage(activeStage); }
  says: setActiveStage, onlyOwner, selects which stage the mint check uses
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the pinned change returns nothing from ecrecover for an account with real code; a 7702 delegation still
    recovers
  for:
  - justification
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text lets an account with real code vouch for a signature in the same transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c90a05e3, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice, covered by the amended text (no unfixed): ERC721M checks
    the mint signature with ECDSA then ERC-1271 against the cosigner; the cosigner has no code and the owner without
    code can call setCosigner directly; minting is dormant at the block but the owner can reopen stages. Author
    and refuter agree; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: verified source checks the mint signature with ECDSA then ERC-1271 against the cosigner, the cosigner has no code, and the owner without code can call setCosigner directly; minting is closed at the block but the owner can reopen stages; the amended text covers it, so no unfixed field; no other card covers this contract."
  claims: "b0cc847e70855b45715d1813493fb5c65126aa68b8fdead313bc7109944f07ad"
related: []
---

## What happens

ERC721M mints NFTs on the stored cosigner's signature, checked by ECDSA then ERC-1271. Minting is closed at the block; the owner can set new stages and reopen it. If the cosigner takes real code without ERC-1271, mints revert until the owner replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- [The verified source](https://etherscan.io/address/0xc90a05e38f497f2f8afe5c2a832524dc0ec8e341#code) checks each mint's signature against the stored cosigner with ECDSA, then ERC-1271.
- The cosigner is [0x194E…bFF9](https://etherscan.io/address/0x194Ea7ce80b510d6B872B1D221C6230eBF83bFF9), an account with no code.
- The [owner](https://etherscan.io/address/0xBC743A6DF16C40a88332a0ef68d51aF517D8931c) is an account with no code that can replace the cosigner with setCosigner.

## Reviewer notes

### Mechanism

ERC721M is a standalone ERC-721 drop. mint (ERC721M.sol 252-259) is external payable and calls _mintInternal (276-332) with msg.sender as minter. _mintInternal requires _mintable (true at the block) and, since _cosigner is not zero (getCosigner() = 0x194E…bFF9), calls assertValidCosign (414-427), which calls SignatureChecker.isValidSignatureNow(_cosigner, getCosignDigest(minter, qty, timestamp), signature). SignatureChecker (SignatureChecker.sol 25-41) tries ECDSA.tryRecover (ecrecover with all gas, ECDSA.sol 157, address(0) invalid, 158-160); when recovery fails or differs, it staticcalls signer.isValidSignature(hash, signature) and accepts the ERC-1271 magic value (35-40). Under EIP-8151 ecrecover returns nothing for real code, so a cosigner with real code passes only if its code answers ERC-1271; a 7702 delegation still recovers. _cosigner is written only by the constructor (50) and setCosigner (76-79, onlyOwner); owner() is 0xBC743A6D…931c (no code, nonce 5), so the owner can replace the key by a direct call. At the block _mintable is true, both stages ended in 2022, totalSupply is 1298 of 2000, and getActiveStageFromTimestamp(1794969479) reverts InvalidStage, so mint is dormant; setStages (90-130) and setActiveStage (178-182), onlyOwner, reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 fallback: SignatureChecker asks the cosigner through ERC-1271 when ECDSA recovery does not match (SignatureChecker.sol 35-40), so only real code that does not answer ERC-1271 breaks; the card says so.
- Ruled out: Other recoveries: assertValidCosign is the only use of SignatureChecker (ERC721M.sol 421); mint and crossmint reach it through _mintInternal (289); crossmint is closed (_crossmintAddress zero, 268); ownerMint is onlyOwner.
- Ruled out: Setter: setCosigner (76-79) is the only writer of _cosigner after the constructor (50), external onlyOwner; owner() is 0xBC743A6D…931c (no code, nonce 5), so the key can be replaced by a direct call behind the owner check; not fixed or upgrade-only; covered, no unfixed.
- Ruled out: Caller: the buyer sends mint (252-259), so the buyer cannot make the cosigner vouch; the owner can still replace the key directly.
- Ruled out: Path: minting is dormant at the block: getActiveStageFromTimestamp(1794969479) reverts InvalidStage because both stages ended in 2022; setStages and setActiveStage (onlyOwner) can reopen it; totalSupply 1298 is below maxMintableSupply 2000.
- Ruled out: Not a proxy (EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no DELEGATECALL; no upgrade selector), upgradeable no, one copy of the code.
- Ruled out: Not PQ-15 (the voucher is checked in the same call that mints), no fixed gas to ecrecover (ECDSA.sol 157), value 0 ETH and no priced tokens, one operator key not a wallet.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
