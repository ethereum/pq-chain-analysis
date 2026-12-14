---
id: erc721ararecirclesupgradeablededicatedv3-3b3c2dac-rotate-signer-before-migrating
format: 2
title: Mint vouchers fail if the owner or a minter moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the voucher signer moves its account to real code, and a new key can be installed
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b3c2dacfdd7b620c8916a5f7aa6476bdfb1aa07'
  name: ERC721ARareCirclesUpgradeableDedicatedV3
  code: verified
  code_url: https://etherscan.io/address/0x33a38ffaabea69212c6c2a5488bd437598218fb4#code
  proxy_of: '0x33a38ffaabea69212c6c2a5488bd437598218fb4'
  copies: 1
  upgradeable: 'yes'
  admin: '0x85e488e4013eddc86c4b974e008c519573b89d86'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Give a new key the minter role with setMinter, or transfer ownership, before the signing account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x33a38ffaabea69212c6c2a5488bd437598218fb4'
  file: contracts/courc/Mint721AValidator.sol
  line: 20
  has: signer = ECDSAUpgradeable.recover(encodedHash, signature);
  says: getValidator recovers the voucher signer with ECDSA, and no other scheme is tried
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x33a38ffaabea69212c6c2a5488bd437598218fb4'
  file: contracts/courc/ERC721ARareCirclesUpgradeableDedicated.sol
  lines:
  - 132
  - 133
  has: require(signer == owner() || hasRole(MINTER_ROLE, signer)
  says: the voucher counts only if it recovers to the owner or to an address holding the minter role
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x33a38ffaabea69212c6c2a5488bd437598218fb4'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 171
  - 173
  has: if (signer == address(0)) {
  says: a recovery that returns no address is an invalid-signature error, not a match
  for:
  - what
- id: throws
  source: '0x33a38ffaabea69212c6c2a5488bd437598218fb4'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 104
  - 107
  has: _throwError(error);
  says: recover reverts whenever tryRecover reports an error, so the mint reverts too
  for:
  - what
- id: no-1271
  selector: '0x33a38ffaabea69212c6c2a5488bd437598218fb4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the code, so the signer's account is never asked
  for:
  - evidence-1
- id: no-1271-legacy
  selector: '0x33a38ffaabea69212c6c2a5488bd437598218fb4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent too, so no contract-signature path stands beside it
  for:
  - evidence-1
- id: pause-guard
  source: '0x33a38ffaabea69212c6c2a5488bd437598218fb4'
  file: contracts/courc/ERC721ARareCirclesUpgradeableDedicated.sol
  line: 160
  has: function _mintTo(uint256 _amount, address _to) internal whenNotPaused {
  says: 'guard: every mint, by voucher or directly, reverts while the token is paused'
  for:
  - what
- id: paused
  call: '0x3b3c2dacfdd7b620c8916a5f7aa6476bdfb1aa07'
  fn: paused()(bool)
  is: true
  says: 'guard: the token is paused at the block, so the voucher path does not run'
  for:
  - evidence-3
  - what
- id: paused-revert
  call: '0x3b3c2dacfdd7b620c8916a5f7aa6476bdfb1aa07'
  fn: mintTo(uint256,address)
  args:
  - 1
  - '0x85e488e4013eddc86c4b974e008c519573b89d86'
  from: '0x85e488e4013eddc86c4b974e008c519573b89d86'
  reverts_with: 'OwnablePausable: paused'
  says: 'guard: a mint sent by the owner itself reverts on the pause at the block'
  for:
  - what
- id: unpause
  source: '0x33a38ffaabea69212c6c2a5488bd437598218fb4'
  file: contracts/courc/OwnablePausableUpgradeable.sol
  line: 58
  has: function unpause() onlyOwner whenPaused public {
  says: the owner alone can lift the pause and let mints run again
  for:
  - evidence-3
  - what
- id: cap-guard
  source: '0x33a38ffaabea69212c6c2a5488bd437598218fb4'
  file: contracts/courc/ERC721ARareCirclesUpgradeableDedicated.sol
  line: 163
  has: 'require(totalSupply() + _amount <= _maxSupply, "ERC721: can''t exceed max supply");'
  says: 'guard: no mint can take the supply above the cap'
  for:
  - evidence-3
  - what
- id: supply
  call: '0x3b3c2dacfdd7b620c8916a5f7aa6476bdfb1aa07'
  fn: totalSupply()(uint256)
  is: 10000
  says: 'guard: 10,000 tokens are minted at the block'
  for:
  - evidence-3
  - what
- id: cap
  call: '0x3b3c2dacfdd7b620c8916a5f7aa6476bdfb1aa07'
  fn: maxSupply()(uint256)
  is: 10000
  says: 'guard: the cap is 10,000, so the supply leaves no room for a mint'
  for:
  - evidence-3
  - what
- id: setmax
  source: '0x33a38ffaabea69212c6c2a5488bd437598218fb4'
  file: contracts/courc/ERC721ARareCirclesUpgradeableDedicated.sol
  line: 262
  has: function setMaxSupply(uint256 maxSupply_) public onlyOperatorOrOwner {
  says: the owner or an operator can raise the cap and reopen the mint
  for:
  - evidence-3
  - what
- id: setminter
  source: '0x33a38ffaabea69212c6c2a5488bd437598218fb4'
  file: contracts/courc/ERC721ARareCirclesUpgradeableDedicated.sol
  lines:
  - 170
  - 172
  has: _setupRole(MINTER_ROLE, _minter);
  says: setMinter, onlyOwner, gives the minter role to a new address
  for:
  - action
  - evidence-2
  - justification
- id: transferowner
  source: '0x33a38ffaabea69212c6c2a5488bd437598218fb4'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 74
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand the owner role, and with it the voucher key, to a new address
  for:
  - action
  - evidence-2
- id: owner
  call: '0x3b3c2dacfdd7b620c8916a5f7aa6476bdfb1aa07'
  fn: owner()(address)
  is: '0x85e488e4013eddc86c4b974e008c519573b89d86'
  says: the owner that can unpause, raise the cap and replace the key
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x85e488e4013eddc86c4b974e008c519573b89d86'
  is: empty
  says: the owner is an ordinary account, so its ECDSA signature recovers today
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x85e488e4013eddc86c4b974e008c519573b89d86'
  min: 1
  says: the owner has sent transactions, so it is a live key
  for:
  - evidence-2
- id: mint-direct
  source: '0x33a38ffaabea69212c6c2a5488bd437598218fb4'
  file: contracts/courc/ERC721ARareCirclesUpgradeableDedicated.sol
  line: 156
  has: function mintTo(uint256 _amount, address _to) public onlyMinterOrOwner {
  says: the owner or a minter can mint directly, without a voucher, for itself
  for:
  - notes
- id: impl-slot
  storage: '0x3b3c2dacfdd7b620c8916a5f7aa6476bdfb1aa07'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x33a38ffaabea69212c6c2a5488bd437598218fb4'
  says: the proxy runs the implementation's code at 0x33a38ffa
  for:
  - notes
- id: proxy-code
  code: '0x3b3c2dacfdd7b620c8916a5f7aa6476bdfb1aa07'
  is: contract
  bytes: 698
  says: this address holds a small proxy, not the token code itself
  for:
  - notes
- id: name
  call: '0x3b3c2dacfdd7b620c8916a5f7aa6476bdfb1aa07'
  fn: name()(string)
  is: Children of Ukiyo
  says: the collection answers with its name through the proxy, so it is set up here
  for:
  - what
- id: symbol
  call: '0x3b3c2dacfdd7b620c8916a5f7aa6476bdfb1aa07'
  fn: symbol()(string)
  is: CoU
  says: the collection answers with its symbol through the proxy too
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
- who: r-3b3c2dac, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Children of Ukiyo proxy 0x3b3c2dac runs implementation 0x33a38ffa (EIP-1967 slot read at the
    block), the copy in use of the implementation row removed earlier. The voucher mint (ERC721ARareCirclesUpgradeableDedicated
    lines 132-133) recovers the signer with ECDSA through Mint721AValidator line 20 and accepts only the owner or
    a MINTER_ROLE holder; neither ERC-1271 selector is in the code, so a signing account that takes real code stops
    being accepted until the key is replaced. The mint is dormant at the block: paused() is true, totalSupply equals
    maxSupply at 10,000, and an owner mint reverts with ''OwnablePausable: paused''; the owner alone can unpause
    and the owner or an operator can raise the cap (setMaxSupply). PQ-17 migration notice, INFORMATIONAL rather
    than the study''s LOW: nothing breaks unless the signing key moves its own account to real code, and setMinter
    or transferOwnership installs a new key first. The refuter re-read the proxy slot, the pause and cap guards,
    the recovery and the selectors, and agreed with no objection. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the voucher mint recovers with ecrecover and accepts only the owner or a minter with no ERC-1271 path, and the mint is dormant (paused, cap reached) with unpause and setMaxSupply named."
  claims: "2729139e3e6020ffd0a20d80948ea843804f9a36c1edb693f1fc7e384c3e346d"
related: []
---

## What happens

Children of Ukiyo sells mints against ECDSA vouchers its owner or a minter signs. If that account takes real code, its vouchers are refused; an EIP-7702 delegation keeps working. Minting is paused and the 10,000 cap is reached, so no voucher works; the owner can unpause and raise the cap.

## Evidence

- [mintAndTransfer](https://etherscan.io/address/0x33a38ffaabea69212c6c2a5488bd437598218fb4#code) recovers the voucher with ECDSA and accepts only the owner or a minter; it never asks that account.
- [setMinter](https://etherscan.io/address/0x33a38ffaabea69212c6c2a5488bd437598218fb4#code) gives a new key the minter role and [transferOwnership](https://etherscan.io/address/0x33a38ffaabea69212c6c2a5488bd437598218fb4#code) hands over the owner role; the owner is an ordinary account.
- [unpause](https://etherscan.io/address/0x33a38ffaabea69212c6c2a5488bd437598218fb4#code) and [setMaxSupply](https://etherscan.io/address/0x33a38ffaabea69212c6c2a5488bd437598218fb4#code) reopen the mint; at the block it is paused and the 10,000 cap is reached.

## Reviewer notes

### Mechanism

mintAndTransfer (ERC721ARareCirclesUpgradeableDedicated.sol, lines 117-154) hashes the voucher, recovers its signer in getValidator (Mint721AValidator.sol, lines 18-21) with ECDSAUpgradeable.recover, and requires the result to equal owner() or to hold MINTER_ROLE (lines 132-133). The library calls the ecrecover precompile (ECDSAUpgradeable.sol, line 171) and reverts when no address comes back (lines 172-173, and _throwError at 104-107). Under EIP-8151 the precompile returns nothing for an account with real code, so a voucher signed by an owner or a minter whose account has real code fails; an EIP-7702 delegation still recovers. setMinter (lines 170-172, onlyOwner) grants MINTER_ROLE to a new address, and transferOwnership (OwnableUpgradeable.sol, line 74, onlyOwner) replaces the owner key. Every mint ends in _mintTo, gated on whenNotPaused (line 160) and on the cap (line 163); at the block paused() is true and totalSupply() equals maxSupply() at 10,000, so no voucher can mint. unpause (OwnablePausableUpgradeable.sol, line 58, onlyOwner) and setMaxSupply (line 262, onlyOperatorOrOwner) are the setters that reopen it, both callable by the owner 0x85e488e4...89d86, an account with no code and 1,455 sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is among the code's PUSH4 constants, and getValidator has no branch that asks the signer's account.
- Ruled out: a key that is unset or already a contract: owner() is an account with no code that has sent 1,455 transactions, so it can sign today; the card does not depend on which addresses hold the minter role.
- Ruled out: a direct call that does the same for a buyer: mintTo (line 156) lets the owner or a minter mint without a voucher, but that is the operator's own mint, not the voucher a buyer redeems at a signed price.
- Ruled out: a path closed for good: the pause and the reached cap both stop every mint at the block, and unpause and setMaxSupply can be called by the live owner, so the path is dormant, not closed.
- Ruled out: a break with nobody migrating: the recovery is the library's ecrecover call (ECDSAUpgradeable.sol, line 171) with no gas cap in the source, and the dossier lists no replay of this code.
- Ruled out: an unused address: name, symbol and supply answer through this proxy, so it is the copy in use; the implementation's own address is not this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
