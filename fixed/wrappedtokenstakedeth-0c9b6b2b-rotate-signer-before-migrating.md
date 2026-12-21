---
id: wrappedtokenstakedeth-0c9b6b2b-rotate-signer-before-migrating
format: 2
title: Wrapped wstETH withdrawals stop if the owner account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves its account to real code, and it can name a new owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c9b6b2b9345841f6210f6045ee2508d68ee1ac6'
  name: WrappedTokenStakedETH
  project: hashnote
  code: verified
  code_url: https://etherscan.io/address/0xac78ebe8b1770f1a5a0d9eaad88a33150b05846b#code
  proxy_of: '0xac78ebe8b1770f1a5a0d9eaad88a33150b05846b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0e4e519691021d930072ff13c503a50626e31a8e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a fresh key with transferOwnership before moving the owner account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xac78ebe8b1770f1a5a0d9eaad88a33150b05846b'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 154
  has: address recoveredAddress = ecrecover(
  says: the withdrawal signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xac78ebe8b1770f1a5a0d9eaad88a33150b05846b'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 171
  has: if (recoveredAddress == address(0) || recoveredAddress != owner()) revert InvalidSignature();
  says: the recovered address must be the owner, with no other way to approve
  for:
  - evidence-1
  - justification
  - what
- id: path
  source: '0xac78ebe8b1770f1a5a0d9eaad88a33150b05846b'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 137
  has: _assertWithdrawSignature(_recipient, _amount, _v, _r, _s);
  says: every withdrawal checks the owner's signature before burning and paying out
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xac78ebe8b1770f1a5a0d9eaad88a33150b05846b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/OwnableUpgradeable.sol
  line: 74
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner names a new owner by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x0c9b6b2b9345841f6210f6045ee2508d68ee1ac6'
  fn: owner()(address)
  is: '0x0E4E519691021d930072Ff13c503a50626e31a8e'
  says: the owner whose signature withdrawals need
  for:
  - action
  - evidence-2
- id: ownerkey
  code: '0x0e4e519691021d930072ff13c503a50626e31a8e'
  is: empty
  says: the owner is an account without code, so it signs with ECDSA today
  for:
  - action
  - evidence-2
- id: team
  call: '0x0c9b6b2b9345841f6210f6045ee2508d68ee1ac6'
  fn: name()(string)
  is: Hashnote Wrapped wstETH
  says: the token names Hashnote on chain
  for:
  - project
  - what
- id: supply
  call: '0x0c9b6b2b9345841f6210f6045ee2508d68ee1ac6'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens are issued
  for:
  - what
- id: perm
  source: '0xac78ebe8b1770f1a5a0d9eaad88a33150b05846b'
  file: src/core/coins/PermissionedToken.sol
  line: 90
  has: if (!allowlist.isAllowed(_address)) revert NotPermissioned();
  says: deposits, withdrawals and transfers ask the allowlist
  for:
  - what
- id: wlpaused
  call: '0xcedafe1eaa250da15c434a54ece8ba1702876e3a'
  fn: paused()(bool)
  is: 'true'
  says: the allowlist is paused
  for:
  - evidence-3
  - what
- id: wlrevert
  source: '0xf27d387ac3885cd27db409ec274cd5fff2b685c9'
  file: src/core/WhitelistManager.sol
  line: 392
  has: if (paused()) revert WL_Paused();
  says: while paused, every role check of the allowlist reverts
  for:
  - evidence-3
  - what
- id: unpause
  source: '0xf27d387ac3885cd27db409ec274cd5fff2b685c9'
  file: src/core/WhitelistManager.sol
  lines:
  - 369
  - 372
  has: _unpause();
  says: the allowlist's owner can unpause it
  for:
  - evidence-3
- id: wlowner
  call: '0xcedafe1eaa250da15c434a54ece8ba1702876e3a'
  fn: owner()(address)
  is: '0xeE89a9eE62a5cC8a1FF4e9566ECe542856fE1C6D'
  says: the allowlist's owner, who can unpause
  for:
  - evidence-3
- id: mint
  source: '0xac78ebe8b1770f1a5a0d9eaad88a33150b05846b'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 113
  has: _mint(_recipient, _amount);
  says: depositors receive tokens for what they deposit
  for:
  - whose
- id: pull
  source: '0xac78ebe8b1770f1a5a0d9eaad88a33150b05846b'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 117
  has: underlying.safeTransferFrom(_from, address(this), _amount);
  says: the deposited wstETH is held by this contract for its holders
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0c9b6b2b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To rotate-signer-before-migrating, INFORMATIONAL PQ-17: Hashnote wrapped wstETH pays withdrawals
    only on owner()''s ECDSA signature, and the owner can name a new owner with transferOwnership. Author and refuter
    agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawals need owner()'s ecrecover signature (DepositWithdrawToken.sol:154,171, no ERC-1271); owner is codeless and can rotate via onlyOwner transferOwnership"
  claims: "342e49f2c45edd78b872aa98c8a0d92e572e367ce5ebb43bb0f3d33486dc4ea9"
related: []
---

## What happens

Hashnote's wrapped wstETH pays out each withdrawal against an ECDSA signature from its owner. If the owner's account takes real code, withdrawals stop until it names a new owner; an EIP-7702 delegation still works. No tokens are issued, and its paused allowlist blocks deposits and withdrawals.

## Evidence

- [withdraw](https://etherscan.io/address/0xac78ebe8b1770f1a5a0d9eaad88a33150b05846b#code) recovers the signer with ECDSA and reverts unless it is the owner.
- The [owner](https://etherscan.io/address/0x0e4e519691021d930072ff13c503a50626e31a8e) is an account without code; transferOwnership lets it name a new owner.
- The [allowlist](https://etherscan.io/address/0xcedafe1eaa250da15c434a54ece8ba1702876e3a#code) is paused; its owner can unpause it.

## Reviewer notes

### Mechanism

withdraw and withdrawTo (DepositWithdrawToken.sol, lines 78-94) call _withdrawTo, which checks the caller on the allowlist (line 135), then _assertWithdrawSignature (line 137): ecrecover over an EIP-712 Withdraw(to, amount, nonce) hash (line 154), reverting unless the recovered address is owner() (line 171). It then burns the caller's tokens and sends wstETH to the recipient. owner() is an OpenZeppelin Ownable slot; transferOwnership (line 74 of OwnableUpgradeable) is onlyOwner and checks msg.sender, so an owner whose account has real code can still name a new owner, and can also upgrade (PermissionedToken _authorizeUpgrade, line 64). _checkPermissions (PermissionedToken line 90) calls the immutable allowlist's isAllowed, which reverts with WL_Paused while that WhitelistManager is paused (line 392); its owner, an account without code, can unpause (lines 369-372).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: _assertWithdrawSignature has none (lines 148-173).
- Ruled out: a withdrawal without the owner's signature: withdraw and withdrawTo both go through _withdrawTo (lines 78-94); the only other way is an owner upgrade.
- Ruled out: a signature another party relies on later: the owner's Withdraw signature is checked in the same call that uses it, and nothing shows a holder acting on one before redeeming it; with no tokens issued, nobody holds one now.
- Ruled out: path closed for good: the allowlist is paused, but its owner is an account without code with 392 transactions and can unpause; the token's owner can also upgrade.
- Ruled out: a second notice: the token's own ERC-20 permit (solmate) is a holder's signed shortcut beside approve; with no tokens issued it is not filed here.
- Ruled out: unused proxy: this proxy is initialized (owner set, name Hashnote Wrapped wstETH); no copies or dependents are known.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
