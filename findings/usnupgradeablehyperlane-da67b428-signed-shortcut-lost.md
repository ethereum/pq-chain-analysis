---
id: usnupgradeablehyperlane-da67b428-signed-shortcut-lost
format: 2
title: USN permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda67b4284609d2d48e5d10cfac411572727dc1ed'
  name: USNUpgradeableHyperlane
  code: verified
  code_url: https://etherscan.io/address/0x79fd7fe2a8ebcae47798321b2ac97107df3de229#code
  proxy_of: '0x79fd7fe2a8ebcae47798321b2ac97107df3de229'
  copies: 1
  upgradeable: 'yes'
  admin: '0x55f39512cb43111a13e8440ee3e3602e72628239'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-body
  source: '0x79fd7fe2a8ebcae47798321b2ac97107df3de229'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 57
  - 72
  has: ) public virtual { if (block.timestamp > deadline) { revert ERC2612ExpiredSignature(deadline); } bytes32
    structHash = keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline)); bytes32
    hash = _hashTypedDataV4(structHash); address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert
    ERC2612InvalidSigner(signer, owner); } _approve(owner, spender, value); }
  says: permit checks the deadline, requires the ECDSA-recovered signer to equal the owner, then sets the allowance,
    and nothing else
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  source: '0x79fd7fe2a8ebcae47798321b2ac97107df3de229'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: the recovery is the ecrecover precompile with all gas, and a zero result is an error that makes permit revert
  for:
  - justification
  - what
- id: approve-direct
  source: '0x79fd7fe2a8ebcae47798321b2ac97107df3de229'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 154
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value); return true; }
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-core
  source: '0x79fd7fe2a8ebcae47798321b2ac97107df3de229'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 304
  - 316
  has: internal virtual { ERC20Storage storage $ = _getERC20Storage(); if (owner == address(0)) { revert ERC20InvalidApprover(address(0));
    } if (spender == address(0)) { revert ERC20InvalidSpender(address(0)); } $._allowances[owner][spender] = value;
    if (emitEvent) { emit Approval(owner, spender, value); } }
  says: _approve, shared by permit and approve, rejects zero addresses and writes the allowance, with no pause or
    list check
  for:
  - what
- id: update-gates
  source: '0x79fd7fe2a8ebcae47798321b2ac97107df3de229'
  file: contracts/USNUpgradeableHyperlane.sol
  lines:
  - 274
  - 282
  has: ) internal virtual override(ERC20Upgradeable) whenNotPaused { if (blacklist[from] || blacklist[to]) revert
    BlacklistedAddress(); if (!permissionless && (!isWhitelisted(from) || !isWhitelisted(to))) revert NotWhitelisted(from,
    to); super._update(from, to, amount); }
  says: the pause, the blacklist and the whitelist are checked in _update, which transfers, mints and burns pass
  for:
  - what
- id: pause-owner
  source: '0x79fd7fe2a8ebcae47798321b2ac97107df3de229'
  file: contracts/USNUpgradeableHyperlane.sol
  lines:
  - 77
  - 83
  has: function pause() external onlyOwner { _pause(); } function unpause() external onlyOwner { _unpause(); }
  says: only the token's owner pauses and unpauses
  for:
  - notes
- id: permissionless-set
  source: '0x79fd7fe2a8ebcae47798321b2ac97107df3de229'
  file: contracts/USNUpgradeableHyperlane.sol
  lines:
  - 261
  - 264
  has: function enablePermissionless() external onlyOwner { permissionless = true; emit PermissionlessEnabled();
    }
  says: the owner can switch the whitelist off, and no function switches it back on
  for:
  - notes
- id: mailbox-only
  source: '0x79fd7fe2a8ebcae47798321b2ac97107df3de229'
  file: contracts/USNUpgradeableHyperlane.sol
  lines:
  - 224
  - 227
  has: if (msg.sender != address(mailbox)) revert OnlyMailboxAllowed();
  says: a Hyperlane message is accepted by its caller, the mailbox, not by a signature checked here
  for:
  - notes
- id: endpoint-only
  source: '0x79fd7fe2a8ebcae47798321b2ac97107df3de229'
  file: contracts/lzv2-upgradeable/oapp-upgradeable/OAppReceiverUpgradeable.sol
  line: 101
  has: if (address(endpoint) != msg.sender) revert OnlyEndpoint(msg.sender);
  says: a LayerZero message is accepted by its caller, the endpoint, not by a signature checked here
  for:
  - notes
- id: impl-locked
  source: '0x79fd7fe2a8ebcae47798321b2ac97107df3de229'
  file: contracts/USNUpgradeableHyperlane.sol
  lines:
  - 64
  - 66
  has: constructor(address _lzEndpoint) OFTUpgradeable(_lzEndpoint) { _disableInitializers(); }
  says: the implementation disables its own initializers, so it is set up only behind a proxy
  for:
  - notes
- id: proxy-fallback
  source: '0xda67b4284609d2d48e5d10cfac411572727dc1ed'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  lines:
  - 93
  - 103
  has: if (msg.sender == _proxyAdmin()) { if (msg.sig != ITransparentUpgradeableProxy.upgradeToAndCall.selector)
    { revert ProxyDeniedAdminAccess(); } else { _dispatchUpgradeToAndCall(); } } else { super._fallback(); }
  says: the proxy passes every call to its implementation, except its admin's, which can only upgrade
  for:
  - evidence-2
- id: proxy-admin
  source: '0xda67b4284609d2d48e5d10cfac411572727dc1ed'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  lines:
  - 77
  - 81
  has: _admin = address(new ProxyAdmin(initialOwner));
  says: the proxy's admin is a ProxyAdmin contract it creates at deployment and keeps as an immutable
  for:
  - notes
- id: proxyadmin-upgrade
  source: '0xda67b4284609d2d48e5d10cfac411572727dc1ed'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  lines:
  - 38
  - 44
  has: ') public payable virtual onlyOwner { proxy.upgradeToAndCall{value: msg.value}(implementation, data); }'
  says: only the ProxyAdmin's owner can upgrade the proxy
  for:
  - notes
- id: impl
  storage: '0xda67b4284609d2d48e5d10cfac411572727dc1ed'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000079fd7fe2a8ebcae47798321b2ac97107df3de229'
  says: the proxy runs USNUpgradeableHyperlane at 0x79fd7fe2…e229 at the block
  for:
  - evidence-2
  - what
- id: admin-slot
  storage: '0xda67b4284609d2d48e5d10cfac411572727dc1ed'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000055f39512cb43111a13e8440ee3e3602e72628239'
  says: the proxy's ERC-1967 admin slot names the ProxyAdmin 0x55f39512…8239
  for:
  - notes
- id: proxyadmin-owner
  call: '0x55f39512cb43111a13e8440ee3e3602e72628239'
  fn: owner()(address)
  is: '0xe5e412c212b4fbbf550a94e7bd5e83db0b315a7f'
  says: the owner of the ProxyAdmin, who can upgrade the token
  for:
  - notes
- id: token-owner
  call: '0xda67b4284609d2d48e5d10cfac411572727dc1ed'
  fn: owner()(address)
  is: '0x064eed122668fe5031068b7f42b82396a576997a'
  says: the token's owner, who can pause, blacklist and set the minter
  for:
  - notes
- id: not-paused
  call: '0xda67b4284609d2d48e5d10cfac411572727dc1ed'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: permissionless
  call: '0xda67b4284609d2d48e5d10cfac411572727dc1ed'
  fn: permissionless()(bool)
  is: 'true'
  says: the whitelist is off at the block, so transfers need no listing
  for:
  - notes
- id: supply
  call: '0xda67b4284609d2d48e5d10cfac411572727dc1ed'
  fn: totalSupply()(uint256)
  is: '38987186981508246379423153'
  says: the USN outstanding at this address at the block
  for:
  - evidence-2
  - whose
- id: symbol
  call: '0xda67b4284609d2d48e5d10cfac411572727dc1ed'
  fn: symbol()(string)
  is: USN
  says: the token's symbol at the block
  for:
  - what
- id: no-1271
  bytecode: '0x79fd7fe2a8ebcae47798321b2ac97107df3de229'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-shifted
  bytecode: '0x79fd7fe2a8ebcae47798321b2ac97107df3de229'
  has: 0b135d3f
  absent: true
  says: the implementation's runtime code has no shifted ERC-1271 selector either
  for:
  - notes
- id: permit-sel
  selector: '0x79fd7fe2a8ebcae47798321b2ac97107df3de229'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed implementation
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
- who: r-da67b428, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USN token proxy (transparent, OpenZeppelin 5.0) running USNUpgradeableHyperlane: permit is ECDSA
    only and must recover to the holder; approve by a direct call stays; neither carries the pause or list checks,
    and the token is not paused at the block, so the path is live. PQ-19 INFORMATIONAL: a holder loses permit only
    by moving its own account to real code. Fix: tell holders to call approve directly. No correction by the reader.
    Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ECDSA signer to equal the owner (lines 57-72), approve stays; no ERC-1271 in source or code; pause and list checks sit in _update only; stated not paused at the block"
  claims: "582c9b9724fb52c886ff7aae04e4f4c5bd25881b75f2bcf20790b749333cdcec"
related: []
---

## What happens

The USN token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. Permit has no pause or list check; the token is not paused at the block.

## Evidence

- [permit](https://etherscan.io/address/0x79fd7fe2a8ebcae47798321b2ac97107df3de229#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.
- The [proxy](https://etherscan.io/address/0xda67b4284609d2d48e5d10cfac411572727dc1ed#code) passes holders' calls to that code at the block, and USN is in circulation.

## Reviewer notes

### Mechanism

The address is an OpenZeppelin 5.0 TransparentUpgradeableProxy; at the block its implementation slot holds 0x79fd7fe2a8ebcae47798321b2ac97107df3de229 (USNUpgradeableHyperlane). permit (ERC20PermitUpgradeable lines 49-72, not overridden) reverts after the deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with ECDSA.recover (ecrecover at ECDSA line 148; a zero result reverts), requires it to equal the owner and calls _approve. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable lines 150-154, not overridden) sets the caller's allowance with no signature. Neither passes _update: _approve (lines 304-316) only rejects zero addresses, so the pause, the blacklist and the whitelist (USNUpgradeableHyperlane lines 274-282) gate transfers, mints and burns, not permit or approve. At the block paused() is false and permissionless() is true; the owner 0x064eed122668fe5031068b7f42b82396a576997a pauses and unpauses, and enablePermissionless only sets the flag to true. Upgrades go through the ProxyAdmin 0x55f39512cb43111a13e8440ee3e3602e72628239, created by the proxy and immutable in it; its owner is 0xe5e412c212b4fbbf550a94e7bd5e83db0b315a7f.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: permit's whole body (lines 57-72) calls only ECDSA.recover, the source has no isValidSignature, and neither 0x1626ba7e nor the shifted 0x0b135d3f is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: ECDSA line 148 is Solidity's ecrecover, which forwards all gas; the source has no assembly call to precompile 1.
- Ruled out: a pause or list check that closes permit but not approve, or the reverse: both end in the same _approve, which has none; those checks sit in _update.
- Ruled out: a second signed path: permit is the code's one recovery; lzReceive accepts only the LayerZero endpoint and handle only the Hyperlane mailbox as caller.
- Ruled out: a signature checked later that another party relies on: a permit is checked in the call that uses it.
- Ruled out: the implementation 0x79fd7fe2a8ebcae47798321b2ac97107df3de229 as its own row: its constructor disables its initializers and its row was removed; this proxy is the address in use.
- Ruled out: an operator key that changes the outcome: the owner pauses and blacklists, and the ProxyAdmin's owner upgrades, by direct calls; none is checked by signature.
- Ruled out: a replay that fails with nobody migrating: the study's record lists none for this code family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
