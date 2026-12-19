---
id: cornoft-7076c8a9-signed-shortcut-lost
format: 2
title: Corn token holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses the signed way; it can still delegate
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7076c8a9b401974f807849bf158a793f158d4ef6'
  name: CornOFT
  code: verified
  code_url: https://etherscan.io/address/0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f#code
  proxy_of: '0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f'
  copies: 5
  family: 0fadc9ad78863b9e1fcfb2291e4d78d8
  upgradeable: 'yes'
  admin: '0xaa1ba04c22abf1d05d20c9d04b5cad1a6ee7a5ad'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Delegate by a direct call to delegate, or sign any delegation before the holder's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x7076c8a9b401974f807849bf158a793f158d4ef6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f'
  says: the proxy runs the CornOFT implementation
  for:
  - evidence-1
- id: name
  call: '0x7076c8a9b401974f807849bf158a793f158d4ef6'
  fn: name()(string)
  is: Corn
  says: the token is named Corn
  for:
  - what
- id: recover
  source: '0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol
  lines:
  - 165
  - 181
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-delegate
  source: '0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol
  lines:
  - 182
  - 183
  has: _delegate(signer, delegatee);
  says: the recovered signer's own votes are delegated
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecdsa-lib
  source: '0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin 5.1 ECDSA recovers with the precompile only
  for:
  - evidence-1
  - what
- id: direct-fn
  source: '0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol
  line: 157
  has: function delegate(address delegatee) public virtual
  says: a direct delegate function exists
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-call
  source: '0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol
  lines:
  - 158
  - 159
  has: _delegate(account, delegatee);
  says: delegate sets the caller's delegate with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f'
  has: 1626ba7e
  absent: true
  says: the implementation never uses the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f'
  has: 20c13b0b
  absent: true
  says: the implementation never uses the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-permit
  selector: '0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: there is no permit function
  for:
  - notes
- id: supply
  call: '0x7076c8a9b401974f807849bf158a793f158d4ef6'
  fn: totalSupply()(uint256)
  is: '0'
  says: no Corn exists at this address at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x7076c8a9b401974f807849bf158a793f158d4ef6'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused, so the signed path is live
  for:
  - evidence-3
- id: pause-guard
  source: '0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f'
  file: contracts/corn-oft/CornOFT.sol
  line: 113
  has: whenNotPaused
  says: moving delegated votes stops while paused
  for:
  - notes
- id: pause-setter
  source: '0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f'
  file: contracts/corn-oft/CornOFT.sol
  lines:
  - 81
  - 88
  has: function unpause() public requiresAuth
  says: pause and unpause need the authority's approval
  for:
  - notes
- id: upgrade
  source: '0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f'
  file: contracts/corn-oft/CornOFT.sol
  line: 117
  has: function _authorizeUpgrade(address newImplementation) internal override requiresAuth {}
  says: upgrades need the authority's approval
  for:
  - admin
- id: auth-src
  source: '0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f'
  file: contracts/governance/AuthNoOwner.sol
  line: 45
  has: auth.canCall(user, address(this), functionSig)
  says: requiresAuth asks the authority contract
  for:
  - admin
- id: authority
  call: '0x7076c8a9b401974f807849bf158a793f158d4ef6'
  fn: authority()(address)
  is: '0xaa1ba04c22abf1d05d20c9d04b5cad1a6ee7a5ad'
  says: the authority at the block
  for:
  - admin
- id: owner-cannot-pause
  call: '0xaa1ba04c22abf1d05d20c9d04b5cad1a6ee7a5ad'
  fn: canCall(address,address,bytes4)(bool)
  args:
  - '0xec013c81ee27b086966ba0b7cba87624e679b740'
  - '0x7076c8a9b401974f807849bf158a793f158d4ef6'
  - '0x8456cb59'
  is: 'false'
  says: the owner() address may not pause
  for:
  - notes
- id: owner-cannot-upgrade
  call: '0xaa1ba04c22abf1d05d20c9d04b5cad1a6ee7a5ad'
  fn: canCall(address,address,bytes4)(bool)
  args:
  - '0xec013c81ee27b086966ba0b7cba87624e679b740'
  - '0x7076c8a9b401974f807849bf158a793f158d4ef6'
  - '0x4f1ef286'
  is: 'false'
  says: the owner() address may not upgrade
  for:
  - admin
- id: implname
  source: '0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f'
  file: contracts/corn-oft/CornOFT.sol
  line: 15
  has: contract CornOFT is
  says: the implementation the proxy runs is CornOFT
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7076c8a9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Corn token proxy: delegateBySig OZ 5.1 ECDSA only, delegate stays; PQ-19 INFORMATIONAL. Refuter
    agreed. After the refuter, the contract name was set to CornOFT with a source check; no claim changed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The Corn proxy runs CornOFT (name backed by implname); delegateBySig recovers the holder with OZ ECDSA only, no ERC-1271, and delegate stays direct. Not paused; the authority, not owner(), controls upgrades (admin backed). PQ-19 INFORMATIONAL."
  claims: "affe04f1996c052490e3db256f133939a33e9c377802a19e7dcf299e6b7a5144"
related: []
---

## What happens

The Corn token lets a holder delegate its votes by a signed message, checked with ECDSA only, or by calling delegate directly. A holder whose account takes real code loses the signed way and keeps the direct call; an EIP-7702 delegation still signs. At the block it has no supply.

## Evidence

- [delegateBySig](https://eth.blockscout.com/address/0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f?tab=contract) recovers the signer with ECDSA and delegates that signer's votes; the code never asks ERC-1271.
- [delegate](https://eth.blockscout.com/address/0xb1503bcd1fdc48b3173796d1aac5c28e30ba669f?tab=contract) sets the same delegate for the caller, with no signature.
- [totalSupply](https://etherscan.io/address/0x7076c8a9b401974f807849bf158a793f158d4ef6#readProxyContract) returns zero at the block, and the token is not paused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to CornOFT (verified on Blockscout), a LayerZero OFT with OpenZeppelin 5.1 ERC20VotesUpgradeable. delegateBySig (VotesUpgradeable lines 165-184) checks expiry, recovers the signer with ECDSA.recover (OpenZeppelin 5.1 ECDSA, a bare ecrecover at line 148, no ERC-1271 at all), consumes the signer's nonce and calls _delegate(signer, delegatee). delegate (lines 157-160) calls _delegate for msg.sender with no signature. _delegate ends in _moveDelegateVotes, which CornOFT overrides with whenNotPaused (line 113). Guards on the signed path: the expiry and nonce are the signer's own; the pause is off at the block, and pause/unpause (lines 81-88) and upgrades (line 117) need requiresAuth, which asks the authority contract (a Governor at 0xaa1ba04c22abf1d05d20c9d04b5cad1a6ee7a5ad) through canCall; the owner() address 0xec013c81ee27b086966ba0b7cba87624e679b740 is not allowed to pause or upgrade. The signed path is live. Under EIP-8151 a holder whose account has real code no longer recovers, so its signed delegation fails; the direct call keeps working, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b appears in the implementation's code.
- Ruled out: a permit: the implementation has no permit selector.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover through Solidity, which forwards the available gas.
- Ruled out: a pause closing the path: paused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
