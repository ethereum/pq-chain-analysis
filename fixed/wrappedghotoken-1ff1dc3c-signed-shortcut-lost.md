---
id: wrappedghotoken-1ff1dc3c-signed-shortcut-lost
format: 2
title: Lens Wrapped GHO permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for holders that move to real code; they can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ff1dc3cb9eedbc6eb2d99c03b30a05ca625fb5a'
  name: WrappedGhoToken
  code: verified
  code_url: https://etherscan.io/address/0x54aac421143c57f6f7661fc1349dbf7e8acf1223#code
  proxy_of: '0x54aac421143c57f6f7661fc1349dbf7e8acf1223'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6bb91d550baf9c7508a08b35ce12d6e364394da5'
value:
  usd: 233956
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell integrators to have holders whose accounts take real code call approve instead of signing a permit.
evidence_level: source
checks:
- id: impl
  storage: '0x1ff1dc3cb9eedbc6eb2d99c03b30a05ca625fb5a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000054aac421143c57f6f7661fc1349dbf7e8acf1223'
  says: the proxy runs implementation 0x54aac421143c57f6f7661fc1349dbf7e8acf1223
  for:
  - notes
- id: name
  call: '0x1ff1dc3cb9eedbc6eb2d99c03b30a05ca625fb5a'
  fn: name()(string)
  is: Lens Wrapped GHO
  says: its name is Lens Wrapped GHO
  for:
  - what
- id: sym
  call: '0x1ff1dc3cb9eedbc6eb2d99c03b30a05ca625fb5a'
  fn: symbol()(string)
  is: LGHO
  says: its symbol is LGHO
  for:
  - what
- id: und
  call: '0x1ff1dc3cb9eedbc6eb2d99c03b30a05ca625fb5a'
  fn: underlying()(address)
  is: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  says: it wraps 0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f (GHO)
  for:
  - what
- id: gho
  call: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1ff1dc3cb9eedbc6eb2d99c03b30a05ca625fb5a'
  is: '234251380167245726963198'
  says: it holds 234,251.38 GHO backing the wrapped supply
  for:
  - what
  - whose
- id: supply
  call: '0x1ff1dc3cb9eedbc6eb2d99c03b30a05ca625fb5a'
  fn: totalSupply()(uint256)
  is: '234251370167245726963198'
  says: 234,251.37 LGHO are held by others
  for:
  - whose
- id: bridge
  call: '0x1ff1dc3cb9eedbc6eb2d99c03b30a05ca625fb5a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '227817283064342644838716'
  says: 0xbed1eb542f9a5aa6419ff3deb921a372681111f6 holds 227,817.28 LGHO
  for:
  - whose
- id: bridge-code
  code: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: contract
  says: the largest holder is a contract
  for:
  - notes
- id: transfers
  logs: '0x1ff1dc3cb9eedbc6eb2d99c03b30a05ca625fb5a'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26431000
  to: 26432999
  count: 6
  says: six Transfer events (deposits and burns) in blocks 26,431,000 to 26,432,999
  for:
  - notes
- id: inherits
  source: '0x54aac421143c57f6f7661fc1349dbf7e8acf1223'
  file: src/WrappedGhoToken.sol
  line: 15
  has: contract WrappedGhoToken is ERC20WrapperUpgradeable, ERC20PermitUpgradeable {
  says: WrappedGhoToken inherits the OpenZeppelin wrapper and ERC-2612 permit
  for:
  - what
- id: permit
  source: '0x54aac421143c57f6f7661fc1349dbf7e8acf1223'
  file: lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 71
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA, reverts unless it equals owner, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x54aac421143c57f6f7661fc1349dbf7e8acf1223'
  file: lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with all gas
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x54aac421143c57f6f7661fc1349dbf7e8acf1223'
  file: lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 153
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x54aac421143c57f6f7661fc1349dbf7e8acf1223'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - justification
  - what
- id: permit-sel
  selector: '0x54aac421143c57f6f7661fc1349dbf7e8acf1223'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code holds permit
  for:
  - notes
- id: admin-owner
  call: '0x6bb91d550baf9c7508a08b35ce12d6e364394da5'
  fn: owner()(address)
  is: '0xa840082c6c12d588bcf8866e3428e26d8294750d'
  says: the proxy admin is owned by 0xa840082c6c12d588bcf8866e3428e26d8294750d
  for:
  - notes
- id: admin-thr
  call: '0xa840082c6c12d588bcf8866e3428e26d8294750d'
  fn: getThreshold()(uint256)
  is: '5'
  says: that Safe needs 5 signatures
  for:
  - notes
- id: admin-ver
  call: '0xa840082c6c12d588bcf8866e3428e26d8294750d'
  fn: VERSION()(string)
  is: 1.4.1
  says: that owner is a Safe 1.4.1
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ff1dc3c, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: Lens Wrapped GHO (LGHO), WrappedGhoToken proxy (impl 0x54aa...1223; admin
    0x6bb9...4da5 owned by 5-signature Safe 0xa840...750d). OpenZeppelin permit requires ECDSA == owner, no ERC-1271;
    approve does the same act. INFORMATIONAL PQ-19, liveness. Holds 234,251.38 GHO for 234,251.37 LGHO, ~97% held
    by a bridge vault (users''). Consistent with the filed sGHO card. Refuter agreed with no objection.'
related: []
---

## What happens

Lens Wrapped GHO (LGHO) wraps GHO 1:1 and holds 234,251.38 GHO. Its permit accepts only an ECDSA signature of the owner named in the call, so it reverts for an owner whose account has real code; approve still works. An EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x54aac421143c57f6f7661fc1349dbf7e8acf1223#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x54aac421143c57f6f7661fc1349dbf7e8acf1223#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

The EIP-1967 proxy runs WrappedGhoToken, which inherits OpenZeppelin ERC20WrapperUpgradeable and ERC20PermitUpgradeable and adds nothing else. permit hashes the EIP-712 Permit struct, calls ECDSA.recover (plain ecrecover, all gas forwarded) and reverts unless the recovered address equals owner; on success it calls _approve. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner; approve sets the same allowance for msg.sender directly. depositFor pulls GHO from the caller and withdrawTo burns the caller's LGHO and sends GHO; neither takes a signature. The implementation has no isValidSignature selector. The proxy's admin 0x6bb91d550baf9c7508a08b35ce12d6e364394da5 is owned by a Safe 1.4.1 with threshold 5 of 8 owners, which can upgrade the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: the implementation's source has no isValidSignature, and its code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: A break with nobody migrating: ECDSA.recover calls ecrecover with all gas forwarded; no fixed gas amount.
- Ruled out: Dormant or unused: the supply is 234,251.37 LGHO held by others; 0xbed1eb542f9a5aa6419ff3deb921a372681111f6, a contract, holds 227,817.28 LGHO; six Transfer events appear in blocks 26,431,000 to 26,432,999.
- Ruled out: GHO's own permit (used before depositFor) is GHO's own row, not rated here; LGHO has no depositWithPermit.
- Ruled out: The removed WGHO wrapper 0xbada742e7ff54595f9049eef1cc5aaf4364988b9 runs the same implementation and holds nothing; this address is the copy in use, consistent with the filed sGHO permit card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
