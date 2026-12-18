---
id: auto-62e57804-signed-shortcut-lost
format: 2
title: Permit stops for token holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Holders who move to real code lose permit but keep approve, which sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62e57804469947506720e33d0c9f6e4029326099'
  name: AUTO
  code: verified
  code_url: https://etherscan.io/address/0x6dab2e26ef48ea5feef3bcc8f6abfbec7333a860#code
  proxy_of: '0x6dab2e26ef48ea5feef3bcc8f6abfbec7333a860'
  copies: 2
  family: af3a2ab7a7644a214d21de0c4bfebed0
  upgradeable: 'yes'
  admin: '0xe346de00eab7b4ad4757cc9b96e8f028a1eb9868'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to use approve, or add an ERC-1271 permit check in an upgrade.
evidence_level: source
checks:
- id: recover
  source: '0x6dab2e26ef48ea5feef3bcc8f6abfbec7333a860'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6dab2e26ef48ea5feef3bcc8f6abfbec7333a860'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 67
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
  says: the recovered signer must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x6dab2e26ef48ea5feef3bcc8f6abfbec7333a860'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x6dab2e26ef48ea5feef3bcc8f6abfbec7333a860'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 56
  has: if (block.timestamp > deadline) {
  says: permit rejects a signature past its own deadline
  for:
  - what
- id: nonce
  source: '0x6dab2e26ef48ea5feef3bcc8f6abfbec7333a860'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 60
  has: bytes32 structHash = keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline));
  says: each permit uses the holder's next nonce
  for:
  - what
- id: approve
  source: '0x6dab2e26ef48ea5feef3bcc8f6abfbec7333a860'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the same allowance for the caller by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pause-scope
  source: '0x6dab2e26ef48ea5feef3bcc8f6abfbec7333a860'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PausableUpgradeable.sol
  line: 36
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: the pause gates balance updates only, not approvals
  for:
  - what
- id: ecrecover
  source: '0x6dab2e26ef48ea5feef3bcc8f6abfbec7333a860'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with all gas
  for:
  - what
- id: admin-ctor
  source: '0x62e57804469947506720e33d0c9f6e4029326099'
  file: lib/openzeppelin-contracts/contracts/proxy/transparent/TransparentUpgradeableProxy.sol
  line: 80
  has: _admin = address(new ProxyAdmin(initialOwner));
  says: the proxy creates its own ProxyAdmin at deployment
  for:
  - action
  - evidence-2
- id: upgrade
  source: '0x62e57804469947506720e33d0c9f6e4029326099'
  file: lib/openzeppelin-contracts/contracts/proxy/transparent/ProxyAdmin.sol
  lines:
  - 38
  - 43
  has: function upgradeAndCall( ITransparentUpgradeableProxy proxy, address implementation, bytes memory data )
    public payable virtual onlyOwner {
  says: the ProxyAdmin's owner can upgrade the proxy
  for:
  - action
  - evidence-2
- id: impl
  storage: '0x62e57804469947506720e33d0c9f6e4029326099'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006dab2e26ef48ea5feef3bcc8f6abfbec7333a860'
  says: the proxy runs the AUTO implementation at the block
  for:
  - action
  - evidence-2
  - what
- id: pa-owner
  call: '0xe346de00eab7b4ad4757cc9b96e8f028a1eb9868'
  fn: owner()(address)
  is: '0x9d7eb6539b9cdeb135f5d8276bc13f9eefbfeb78'
  says: the ProxyAdmin of this proxy is owned by this account, which can upgrade it
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-62e57804, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the AUTO token proxy''s permit accepts
    only an ECDSA signature from the holder; approve stays open. Live: the pause covers transfers only. The refuter
    agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:56-69) recovers via ecrecover and needs signer==owner; approve (ERC20Upgradeable.sol:143-145) sets the same allowance; checks ok"
  claims: "19a177695d02cc8327c1fb7552e02ff68a35a0934bea412350acbc749c36218f"
related: []
---

## What happens

This upgradeable token lets a holder set an allowance with an ECDSA-signed permit or with a direct approve call. Permit checks only a deadline and a nonce, not the pause, so it is live. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6dab2e26ef48ea5feef3bcc8f6abfbec7333a860#code) recovers the signer with ECDSA and requires the holder; approve sets the same allowance directly.
- The [proxy](https://etherscan.io/address/0x62e57804469947506720e33d0c9f6e4029326099#code) runs this code, and its ProxyAdmin's owner can upgrade it.

## Reviewer notes

### Mechanism

The proxy delegates to the AUTO implementation (EIP-1967 slot). permit (ERC20PermitUpgradeable.sol lines 47-70) rejects an expired deadline, builds the EIP-712 hash with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover, requires it to equal the owner argument and calls _approve. approve (ERC20Upgradeable.sol lines 143-146) calls the same _approve for the sender. The pause covers only _update (transfers, mints, burns), not approvals. The proxy's ProxyAdmin (0xe346...9868), owned by 0x9d7e...eb78, can replace the code through upgradeAndCall.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: no isValidSignature or SignatureChecker in the verified files; permit is ECDSA only.
- Ruled out: a fixed gas amount: ECDSA.tryRecover calls ecrecover with all gas (ECDSA.sol line 190).
- Ruled out: a signature others relied on: permit is checked in the same call that sets the allowance.
- Ruled out: a stored key: the recovered address is compared with the owner argument, nothing a setter replaces.
- Ruled out: the pause as a guard: whenNotPaused sits on _update only, so a paused token still accepts permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
