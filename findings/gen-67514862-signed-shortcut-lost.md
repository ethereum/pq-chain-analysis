---
id: gen-67514862-signed-shortcut-lost
format: 2
title: Gen token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67514862195ba8906eb9cd0d4ae90287fd4b0b44'
  name: Gen
  code: verified
  code_url: https://etherscan.io/address/0xda34e7caac220f95b4aef0a46fcaaf86663c554d#code
  proxy_of: '0xda34e7caac220f95b4aef0a46fcaaf86663c554d'
  copies: 2
  family: a13279d831b4afdb7acba770cb245f87
  upgradeable: 'yes'
  admin: '0x97dc3ac866aa8e926c74eb49f5bda9183444bc59'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell Gen holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0xda34e7caac220f95b4aef0a46fcaaf86663c554d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-check
  source: '0xda34e7caac220f95b4aef0a46fcaaf86663c554d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 67
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xda34e7caac220f95b4aef0a46fcaaf86663c554d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 69
  has: _approve(owner, spender, value);
  says: permit then sets the allowance of the holder named in the call
  for:
  - evidence-1
  - what
- id: approve
  source: '0xda34e7caac220f95b4aef0a46fcaaf86663c554d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xda34e7caac220f95b4aef0a46fcaaf86663c554d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function for holders with real code
  for:
  - what
- id: no-1271-legacy
  selector: '0xda34e7caac220f95b4aef0a46fcaaf86663c554d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 function either
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: permit-foreign
  call: '0x67514862195ba8906eb9cd0d4ae90287fd4b0b44'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b6768bc42bd9884a551c87d72f957fb4ad6ee9b562eb0851aeb7083bc8634b65708dfd8ec669d705c543402729cf07f5dc08fb29a8c6b26b755c83068bfca9edc'
  reverts_with: '0x4b800e46'
  says: permit rejects a valid signature that recovers an address other than the holder
  for:
  - evidence-1
  - what
- id: permit-valid
  call: '0x67514862195ba8906eb9cd0d4ae90287fd4b0b44'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c4973dab8716fe416b05f94a0013341934847ed621a3efdb085abc397f259429c797bdd83b72084fbc61e4144c149f009831177eae7c7bc77b8dc845feee01dbc'
  is: ''
  says: permit accepts the holder's own ECDSA signature at the block
  for:
  - evidence-1
  - what
- id: approve-call
  call: '0x67514862195ba8906eb9cd0d4ae90287fd4b0b44'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve call from any account succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x67514862195ba8906eb9cd0d4ae90287fd4b0b44'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: 100,000,000 tokens exist at the block
  for:
  - evidence-3
  - whose
- id: holder
  call: '0x67514862195ba8906eb9cd0d4ae90287fd4b0b44'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000FfE009d87824820F692f8bF145A1472e9000'
  is: '82371266054755029834162'
  says: one account holds about 82.37 million tokens
  for:
  - evidence-3
  - whose
- id: self-balance
  call: '0x67514862195ba8906eb9cd0d4ae90287fd4b0b44'
  fn: balanceOf(address)(uint256)
  args:
  - '0x67514862195ba8906eb9cd0d4ae90287fd4b0b44'
  is: 0
  says: the token contract holds none of its own supply
  for:
  - evidence-3
  - whose
- id: token-name
  call: '0x67514862195ba8906eb9cd0d4ae90287fd4b0b44'
  fn: name()(string)
  is: '85'
  says: the token answers name 85 at the block
  for:
  - notes
- id: impl-slot
  storage: '0x67514862195ba8906eb9cd0d4ae90287fd4b0b44'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xda34e7caac220f95b4aef0a46fcaaf86663c554d'
  says: the proxy's implementation slot reads the Gen implementation
  for:
  - notes
- id: admin-slot
  storage: '0x67514862195ba8906eb9cd0d4ae90287fd4b0b44'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x97dc3ac866aa8e926c74eb49f5bda9183444bc59'
  says: the proxy's admin slot reads the ProxyAdmin 0x97dc...bc59
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-67514862, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Gen at 0x67514862 is a TransparentUpgradeableProxy (admin 0x97dc3ac8) running implementation 0xda34e7ca
    (ERC20PermitUpgradeable): permit recovers the holder with ECDSA and reverts unless it equals the owner argument,
    with no ERC-1271 path, beside a direct approve that sets the caller''s own allowance. A holder whose account
    takes real code loses permit only; approve stays and an EIP-7702 delegation keeps permit. Supply is 100,000,000
    tokens; one account holds about 82.37 million and the contract holds none. Migration notice PQ-19 INFORMATIONAL,
    liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: proxy 0x67514862 runs Gen implementation: permit recovers with ECDSA and reverts unless it equals owner, no ERC-1271, beside direct approve; supply 100,000,000 at the block."
  claims: "abef44083f5a26d8ffb7fc835caeea7e6cb648f16a42c6089559f4d572275064"
related: []
---

## What happens

This token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xda34e7caac220f95b4aef0a46fcaaf86663c554d#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xda34e7caac220f95b4aef0a46fcaaf86663c554d#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/token/0x67514862195ba8906eb9cd0d4ae90287fd4b0b44) has 100,000,000 tokens in supply; one account holds about 82.37 million and the contract holds none of the supply.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy whose EIP-1967 implementation slot points to Gen 0xda34e7caac220f95b4aef0a46fcaaf86663c554d; the token's state lives in the proxy. The token's on-chain name is 85 and it inherits OpenZeppelin ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 47-70) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover (line 64, which calls the ecrecover precompile at ECDSA.sol line 148), reverts unless the signer equals the holder argument (line 65), and sets that holder's allowance (line 69). There is no ERC-1271 branch and the implementation's runtime code has no isValidSignature selector. approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's own allowance with no signature. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so permit reverts; an EIP-7702 delegation still recovers. At block 26,438,999 the token has 100,000,000 tokens in supply; one account holds 82,371,266.054755029834162 tokens and the contract holds none of the supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit recovers with ECDSA and compares the result with the holder (ERC20PermitUpgradeable.sol lines 64-67) with no call to the holder's code, and the implementation's runtime code has neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: permit uses Solidity's ecrecover call, which forwards all remaining gas (ECDSA.sol line 148), so no fixed gas amount fails under EIP-8151; the dossier holds no replay or failing transaction for this row.
- Ruled out: a second signed path: permit is the only ECDSA.recover call in the implementation's source; mint and setBlackList are onlyOwner and take no signature, and transferFrom spends an allowance rather than creating one.
- Ruled out: the implementation used on its own: 0xda34e7caac220f95b4aef0a46fcaaf86663c554d is not a proxy; the token's state and supply live in the proxy 0x67514862195ba8906eb9cd0d4ae90287fd4b0b44, the address users call.
- Ruled out: an upgrade path: the proxy is upgradeable, its EIP-1967 admin slot holding the ProxyAdmin at 0x97dc3ac866aa8e926c74eb49f5bda9183444bc59; the card stays a migration notice because the holder keeps the direct approve path.
- Ruled out: a duplicate: the row records 2 addresses running this code; this card covers 0x67514862195ba8906eb9cd0d4ae90287fd4b0b44 alone, and the other copy is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
