---
id: wrappedeth-88e6998c-rotate-signer-before-migrating
format: 2
title: Signed withdraw calls depend on one owner key
status: candidate
severity: INFORMATIONAL
justification: The signed withdraw and withdrawTo depend on the owner key; transferOwnership replaces the owner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88e6998cec706e80ca3f38d635e9ee503f50d83d'
  name: WrappedETH
  code: verified
  code_url: https://etherscan.io/address/0x55e3d6076ece40697ba5fdf226a1e10afbf22b06#code
  proxy_of: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  copies: 1
  upgradeable: 'yes'
  admin: '0x865af2ce4d799acd1f031f22b418fa843b73f594'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call transferOwnership to a new owner before the owner account moves to real code.
evidence_level: source
checks:
- id: name-line
  source: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  file: src/core/coins/WrappedETH.sol
  line: 14
  has: contract WrappedETH is DepositWithdrawToken {
  says: the implementation's contract declaration
  for:
  - name
- id: impl-slot
  storage: '0x88e6998cec706e80ca3f38d635e9ee503f50d83d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000055e3d6076ece40697ba5fdf226a1e10afbf22b06'
  says: the proxy's EIP-1967 implementation slot holds the implementation address
  for:
  - notes
- id: tname
  call: '0x88e6998cec706e80ca3f38d635e9ee503f50d83d'
  fn: name()(string)
  is: Hashnote Wrapped ETH
  says: the token name reads Hashnote Wrapped ETH
  for:
  - notes
- id: supply
  call: '0x88e6998cec706e80ca3f38d635e9ee503f50d83d'
  fn: totalSupply()(uint256)
  is: 713292496806
  says: total supply reads 713292496806
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x88e6998cec706e80ca3f38d635e9ee503f50d83d'
  is: 713292496806
  says: the address's ETH balance reads 713292496806
  for:
  - what
- id: w-head
  source: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 154
  has: function withdraw(uint256 _amount, uint8 _v, bytes32 _r, bytes32 _s)
  says: withdraw takes a signature as arguments
  for:
  - what
- id: w-call
  source: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 157
  has: _assertWithdrawSignature(msg.sender, _amount, _v, _r, _s);
  says: withdraw passes the signature to the signature check
  for:
  - evidence-1
  - what
- id: wt-head
  source: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 170
  has: function withdrawTo(address _recipient, uint256 _amount, uint8 _v, bytes32 _r, bytes32 _s)
  says: withdrawTo takes a signature as arguments
  for:
  - what
- id: wt-call
  source: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 179
  has: _assertWithdrawSignature(_recipient, _amount, _v, _r, _s);
  says: withdrawTo passes the signature to the signature check
  for:
  - what
- id: perm
  source: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 155
  has: _checkPermissions(msg.sender);
  says: withdraw first asks the permission check about its caller
  for:
  - notes
- id: chk-head
  source: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 222
  has: function _assertWithdrawSignature(
  says: the signature check's header
  for:
  - notes
- id: chk-body
  source: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  file: src/core/coins/DepositWithdrawToken.sol
  lines:
  - 222
  - 245
  has: ecrecover(
  says: the whole signature check body, lines 222 to 245, recovers with ecrecover
  for:
  - notes
- id: recover
  source: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 226
  has: address recoveredAddress = ecrecover(
  says: the signature is recovered with ecrecover
  for:
  - what
- id: cmp
  source: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 243
  has: recoveredAddress != owner()
  says: the recovered address is compared with owner()
  for:
  - evidence-1
  - justification
  - what
- id: owner-head
  source: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/OwnableUpgradeable.sol
  line: 48
  has: function owner() public view virtual returns (address) {
  says: owner() is declared
  for:
  - what
- id: setter
  source: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/OwnableUpgradeable.sol
  line: 74
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership is declared with the onlyOwner modifier
  for:
  - action
  - justification
  - what
- id: fa-head
  source: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 191
  has: function withdrawToFundAdminOnly(
  says: a further withdrawal function is declared
  for:
  - notes
- id: fa-line
  source: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 198
  has: if (!authority.doesUserHaveRole(msg.sender, Role.System_FundAdmin)) revert NotPermissioned();
  says: that function checks a role of its caller
  for:
  - notes
- id: owner
  call: '0x88e6998cec706e80ca3f38d635e9ee503f50d83d'
  fn: owner()(address)
  is: '0x865af2ce4d799acd1f031f22b418fa843b73f594'
  says: owner() reads this address
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x865af2ce4d799acd1f031f22b418fa843b73f594'
  is: empty
  says: the owner's account holds no code
  for:
  - what
- id: owner-nonce
  nonce: '0x865af2ce4d799acd1f031f22b418fa843b73f594'
  is: 0
  says: the owner's account has sent no transaction
  for:
  - what
- id: permit-head
  source: '0x55e3d6076ece40697ba5fdf226a1e10afbf22b06'
  file: src/core/coins/ERC20.sol
  line: 124
  has: function permit(address owner, address spender
  says: a permit function is declared
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x88e6998c, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed withdraw and withdrawTo depend on the owner key; transferOwnership
    replaces the owner. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw/withdrawTo recover with ecrecover and compare to owner() (DepositWithdrawToken.sol:243); owner is a codeless EOA, nonce 0; transferOwnership is onlyOwner; no ERC-1271 fallback."
  claims: "64dfc4a8164346f6c512ccc99a8bcd6c71307693d24c15c96f42baf5a7f6dcb9"
related: []
---

## What happens

withdraw and withdrawTo need a signature recovered with ecrecover that equals owner(). The owner reads an account with no code that has sent no transaction. Total supply reads 713292496806. transferOwnership replaces the owner.

## Evidence

- [withdraw](https://etherscan.io/address/0x55e3d6076ece40697ba5fdf226a1e10afbf22b06#code) passes its signature to the check that compares the recovered address with owner().

## Reviewer notes

### Mechanism

w-call and wt-call pass the signature to the check in chk-head; chk-body recovers it (recover) and cmp compares the recovered address with owner(). setter shows transferOwnership with the onlyOwner modifier. impl-slot shows the proxy runs the implementation. fa-head and fa-line show a further withdrawal function with a role check of its caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: chk-body, lines 222 to 245, holds the recovery and the comparison; cmp is the check on the recovered address.
- Ruled out: A second withdrawal function exists (fa-head, fa-line); it was not judged here.

### Questions

- withdraw first asks _checkPermissions about its caller (perm); the authority's answer depends on the caller and was not read, so whether any caller can use the signed path is unread.
- permit (permit-head) is also a signed function; it was not judged here and would be its own finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
