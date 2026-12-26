---
id: contract-f624426d-rotate-signer-before-migrating
format: 2
title: Signed redemptions stop if the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin Safe can replace that key first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf624426d0944fbe8ba23622bcb4a9bab5632bd76'
  code: bytecode
  code_url: https://etherscan.io/address/0xf624426d0944fbe8ba23622bcb4a9bab5632bd76#code
  proxy_of: '0x6a836630a548992526efe85726bee359d02f254f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9d9b1660a81547ce194fc4f90348313c702b6646'
value:
  usd: 8
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner from the admin Safe before the signer's account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: bytecode
checks:
- id: sel-591e
  bytecode: '0x6a836630a548992526efe85726bee359d02f254f'
  has: 63591e8683
  says: the implementation's dispatcher has selector 0x591e8683
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x6a836630a548992526efe85726bee359d02f254f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature check calls the ecrecover precompile (0x01) with GAS, not a fixed amount
  for:
  - evidence-1
  - justification
  - what
- id: cmp-signer
  bytecode: '0x6a836630a548992526efe85726bee359d02f254f'
  has: 6001546001600160a01b03908116911614
  says: the recovered address is compared with the address stored in slot 1
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x6a836630a548992526efe85726bee359d02f254f'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the digest is an Ethereum signed message over a 32-byte hash
  for:
  - evidence-1
- id: empty-recover
  bytecode: '0x6a836630a548992526efe85726bee359d02f254f'
  has: 6001600160a01b038116612c7657506000925060019150829050612c8056
  says: a zero address returned by ecrecover is treated as an error, not a valid signer
  for:
  - what
- id: err-ecdsa
  bytecode: '0x6a836630a548992526efe85726bee359d02f254f'
  has: 63f645eedf60e01b
  says: the code reverts with ECDSAInvalidSignature when recovery returns no address
  for:
  - what
- id: err-sig
  bytecode: '0x6a836630a548992526efe85726bee359d02f254f'
  has: 8baa579f
  says: the code carries the InvalidSignature error selector used when the recovered address is not the signer
  for:
  - what
- id: redeem-call
  bytecode: '0x6a836630a548992526efe85726bee359d02f254f'
  has: 635d043b2960e11b8152600481018990523060248201523360448201526001600160a01b0384169063ba087652906064016020604051808303816000875af1
  says: the function builds and calls redeem(arg2, address(this), caller) (selector 0xba087652) on a target
  for:
  - evidence-1
- id: set-signer-sel
  bytecode: '0x6a836630a548992526efe85726bee359d02f254f'
  has: 636c19e783
  says: the dispatcher has setSigner(address) (selector 0x6c19e783)
  for:
  - action
  - what
- id: role-err
  bytecode: '0x6a836630a548992526efe85726bee359d02f254f'
  has: e2517d3f
  says: the code carries the AccessControlUnauthorizedAccount error selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: set-writes-slot1
  bytecode: '0x6a836630a548992526efe85726bee359d02f254f'
  has: 600180546001600160a01b0319166001600160a01b038316908117909155
  says: the setter reads and writes the address in storage slot 1
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no1271
  bytecode: '0x6a836630a548992526efe85726bee359d02f254f'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the implementation
  for:
  - notes
- id: signer
  call: '0xf624426d0944fbe8ba23622bcb4a9bab5632bd76'
  fn: signer()(address)
  is: '0xc7c0e8f34b2748b510a23d08bb2760c3c0bdcfa7'
  says: the stored signer is 0xc7c0e8f34b2748b510a23d08bb2760c3c0bdcfa7
  for:
  - evidence-1
  - evidence-2
  - what
- id: signer-slot
  storage: '0xf624426d0944fbe8ba23622bcb4a9bab5632bd76'
  slot: '0x1'
  is: '0xc7c0e8f34b2748b510a23d08bb2760c3c0bdcfa7'
  says: slot 1 holds the signer address
  for:
  - evidence-2
- id: signer-code
  code: '0xc7c0e8f34b2748b510a23d08bb2760c3c0bdcfa7'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: role-count
  call: '0xf624426d0944fbe8ba23622bcb4a9bab5632bd76'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one address holds the default admin role
  for:
  - evidence-3
  - what
- id: role-member
  call: '0xf624426d0944fbe8ba23622bcb4a9bab5632bd76'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x83F6C2920b56Ae46CCDFfaCB4761032D099286DF'
  says: the default admin role holder is the Safe 0x83F6C2920b56Ae46CCDFfaCB4761032D099286DF
  for:
  - action
  - evidence-3
  - what
- id: has-role
  call: '0xf624426d0944fbe8ba23622bcb4a9bab5632bd76'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x83F6C2920b56Ae46CCDFfaCB4761032D099286DF'
  is: true
  says: the Safe holds the default admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safe-threshold
  call: '0x83f6c2920b56ae46ccdffacb4761032d099286df'
  fn: getThreshold()(uint256)
  is: 4
  says: the Safe requires 4 owner confirmations
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safe-owners
  call: '0x83f6c2920b56ae46ccdffacb4761032d099286df'
  fn: getOwners()(address[])
  is:
  - '0x5a67459b4B3ed466E3804D157E85103fc72ebC02'
  - '0xf809FbCCE2ea0A757A7f6563E4bC5AE9B728759A'
  - '0x423fde3b8Daa899E1bc8dCD0A0BC698B5E72A6B5'
  - '0xf548C0F50667ECf558E0e9c1Cfc8E81CF88a7005'
  - '0x45F28625b017aF3DE7e4b2C6EBDB69282184b8b8'
  - '0xeeFc80D08a99032EC8a95DCf95544A44104A6285'
  - '0x5B6FA867F888FCA545561A22fa750d63E5262706'
  says: the Safe has 7 owners
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safe-nonce
  call: '0x83f6c2920b56ae46ccdffacb4761032d099286df'
  fn: nonce()(uint256)
  is: 106
  says: the Safe has executed 106 transactions
  for:
  - evidence-3
  - what
- id: safe-code
  code: '0x83f6c2920b56ae46ccdffacb4761032d099286df'
  is: contract
  bytes: 171
  says: the admin role holder is a contract
  for:
  - evidence-3
  - what
- id: set-signer-ok
  call: '0xf624426d0944fbe8ba23622bcb4a9bab5632bd76'
  fn: setSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x83F6C2920b56Ae46CCDFfaCB4761032D099286DF'
  is: 0x
  says: the admin Safe's call to setSigner is accepted
  for:
  - action
  - evidence-3
  - justification
  - what
- id: set-signer-denied
  call: '0xf624426d0944fbe8ba23622bcb4a9bab5632bd76'
  fn: setSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xe2517d3f'
  says: a sender without the admin role cannot call setSigner
  for:
  - action
  - what
- id: sig-ok
  call: '0xf624426d0944fbe8ba23622bcb4a9bab5632bd76'
  data: '0x591e86830000000000000000000000000000000000000000000000000000000000000007000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee000000000000000000000000000000000000000000000000000000000000007b00000000000000000000000000000000000000000000000000000000000001c8000000000000000000000000000000000000000000000000000000006afd136f00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041a548c115f437172c3ee655075d0132ebb8359f1129c3e0a4217e56f73397a3266ea8057576778810fbc775e7c896a5648d9b4ec6d294a6cbc02c64026686ad6d1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000cafe'
  override:
    '0xf624426d0944fbe8ba23622bcb4a9bab5632bd76':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x5ca7d1af94a0290773df1174821dacacd25a41e04ccf0aedb88950a7caa9e701': '0x000000000000000000000000000000000000000000000000000000000000dead'
    '0x000000000000000000000000000000000000dead':
      code: '0x602a60005260206000f3'
  is: 0x
  says: with slot 1 set to a test key and the mapping and target stubbed, the signature recovering to that key is
    accepted
  for:
  - what
- id: sig-bad
  call: '0xf624426d0944fbe8ba23622bcb4a9bab5632bd76'
  data: '0x591e86830000000000000000000000000000000000000000000000000000000000000007000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee000000000000000000000000000000000000000000000000000000000000007b00000000000000000000000000000000000000000000000000000000000001c8000000000000000000000000000000000000000000000000000000006afd136f00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041a548c115f437172c3ee655075d0132ebb8359f1129c3e0a4217e56f73397a3266ea8057576778810fbc775e7c896a5648d9b4ec6d294a6cbc02c64026686ad6d1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000cafe'
  override:
    '0xf624426d0944fbe8ba23622bcb4a9bab5632bd76':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000001111111111111111111111111111111111111111'
        '0x5ca7d1af94a0290773df1174821dacacd25a41e04ccf0aedb88950a7caa9e701': '0x000000000000000000000000000000000000000000000000000000000000dead'
    '0x000000000000000000000000000000000000dead':
      code: '0x602a60005260206000f3'
  reverts_with: '0x8baa579f'
  says: with a different address in slot 1 the same signature reverts InvalidSignature (0x8baa579f)
  for:
  - what
- id: sig-real
  call: '0xf624426d0944fbe8ba23622bcb4a9bab5632bd76'
  data: '0x591e86830000000000000000000000000000000000000000000000000000000000000007000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee000000000000000000000000000000000000000000000000000000000000007b00000000000000000000000000000000000000000000000000000000000001c8000000000000000000000000000000000000000000000000000000006afd136f00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041a548c115f437172c3ee655075d0132ebb8359f1129c3e0a4217e56f73397a3266ea8057576778810fbc775e7c896a5648d9b4ec6d294a6cbc02c64026686ad6d1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000cafe'
  override:
    '0xf624426d0944fbe8ba23622bcb4a9bab5632bd76':
      stateDiff:
        '0x5ca7d1af94a0290773df1174821dacacd25a41e04ccf0aedb88950a7caa9e701': '0x000000000000000000000000000000000000000000000000000000000000dead'
    '0x000000000000000000000000000000000000dead':
      code: '0x602a60005260206000f3'
  reverts_with: '0x8baa579f'
  says: with the actual stored signer in slot 1 the test signature reverts InvalidSignature (0x8baa579f)
  for:
  - notes
- id: impl-slot
  storage: '0xf624426d0944fbe8ba23622bcb4a9bab5632bd76'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x6a836630a548992526efe85726bee359d02f254f'
  says: the proxy's EIP-1967 implementation slot holds 0x6a836630a548992526efe85726bee359d02f254f
  for:
  - notes
- id: impl-code
  code: '0x6a836630a548992526efe85726bee359d02f254f'
  is: contract
  bytes: 13128
  says: the implementation has 13,128 bytes of code
  for:
  - notes
- id: safe-version
  call: '0x83f6c2920b56ae46ccdffacb4761032d099286df'
  fn: VERSION()(string)
  is: 1.3.0
  says: the Safe reports version 1.3.0
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f624426d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EIP-1967 proxy (implementation 0x6a836630 unverified, 13,128 bytes; admin 0x9d9b1660): selector
    0x591e8683 builds an Ethereum-signed digest, recovers the signature with ecrecover (all gas) and requires it
    to equal slot 1, the stored signer 0xc7c0e8f3 (no code at the block); a zero recovery reverts ECDSAInvalidSignature
    and a mismatch InvalidSignature. The function then marks the order used and calls redeem on the target stored
    in mapping slot 10. setSigner(address) (0x6c19e783) is gated by DEFAULT_ADMIN_ROLE, held by the 4-of-7 Safe
    0x83F6C292 (nonce 106), and writes slot 1, so the key is replaceable on a direct call and the amended text covers
    it (no unfixed). An EIP-7702 delegation still recovers. No ERC-1271 selector; holds  in ETH. Moved from signer-upgrade-only
    to rotate-signer-before-migrating, PQ-17 INFORMATIONAL, impact liveness, candidate (bytecode evidence); belongs
    in fixed/ by the lead sweep. Refuter agreed with no objection; no correction.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: selector 0x591e8683 recovers an ECDSA signature and compares it with slot 1 (signer 0xc7c0e8f3, no code), and the admin Safe can call setSigner to replace it."
  claims: "04749f07739de84d787f64b6565b5c9ebab90785bed4b4a17ab117012cc7e75d"
related: []
---

## What happens

The signed redemption (0x591e8683) requires a caller-supplied ECDSA signature to recover to the stored signer, an EOA. If that account takes real code, ecrecover returns no address and the call reverts; an EIP-7702 delegation still recovers. The admin Safe can replace the signer with setSigner.

## Evidence

- The implementation [code](https://etherscan.io/address/0x6a836630a548992526efe85726bee359d02f254f#code) recovers a signature with ecrecover and compares the result with the signer in slot 1.
- [The stored signer](https://etherscan.io/address/0xc7c0e8f34b2748b510a23d08bb2760c3c0bdcfa7) has no code at the block.
- [The admin Safe](https://etherscan.io/address/0x83F6C2920b56Ae46CCDFfaCB4761032D099286DF) holds the admin role and can call setSigner; it is a 4-of-7 Safe with nonce 106.

## Reviewer notes

### Mechanism

Implementation 0x6a836630a548992526efe85726bee359d02f254f (unverified, 13,128 bytes) behind the EIP-1967 proxy. Selector 0x591e8683 builds the order hash keccak256(abi.encode(arg0, arg1, msg.sender, arg2, arg3)) and the digest ethSignedMessageHash(keccak256(abi.encode(address(this), msg.sender, orderHash, block.chainid, arg4))). The ECDSA recovery calls the ecrecover precompile with GAS (no fixed gas) and the code requires the recovered address to equal sload(1), the signer slot, which holds the EOA 0xc7c0e8f34b2748b510a23d08bb2760c3c0bdcfa7 (no code at the block). On a match it marks the order hash used and calls redeem(arg2, address(this), msg.sender) (selector 0xba087652) on the address stored in mapping slot 10 for [arg0][arg1]. setSigner(address) (selector 0x6c19e783) checks DEFAULT_ADMIN_ROLE for msg.sender and writes slot 1; getRoleMemberCount(0) is 1 and getRoleMember(0,0) is the Safe 0x83F6C2920b56Ae46CCDFfaCB4761032D099286DF, a 1.3.0 Safe with threshold 4 of 7 owners and nonce 106. A zero address from ecrecover is returned as an error and the call reverts with ECDSAInvalidSignature; a recovered address that differs from slot 1 reverts with InvalidSignature. Under EIP-8151 ecrecover returns no address once the signer's account has real code, so the check fails and the call reverts; an EIP-7702 delegation still recovers. Because a function can replace the key, the card is a migration notice covered by that key replacement.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation has no 0x1626ba7e selector; the check is a plain ecrecover compared with slot 1.
- Ruled out: a signer fixed in the code or replaceable only by an upgrade: setSigner(address) is present (0x6c19e783), and an eth_call from the admin Safe to setSigner succeeds while the same call from another address reverts AccessControlUnauthorizedAccount (0xe2517d3f).
- Ruled out: an absent signer: slot 1 holds the EOA 0xc7c0e8f34b2748b510a23d08bb2760c3c0bdcfa7, and the signer() getter returns it.
- Ruled out: a fixed gas amount on the ecrecover call: the precompile call forwards GAS, so no gas cap applies.
- Ruled out: a real transaction or replay for this address: the dossier's use and scan tables are empty; the card rests on the code and state at the block and stays a candidate (unverified implementation).
- Ruled out: the contract's own ETH balance: 0.0042 ETH at the block, not moved by the signer check; the impact is the loss of the signed call, not those funds.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
