---
id: erc20bridge-fe898b35-signer-upgrade-only
format: 2
title: Erc20Bridge releases stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Releases stop if the signer's account takes real code; replacing the signer needs an upgrade by the
  admin role.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe898b35593efb5924872689e52cfc59c4f29153'
  name: Erc20Bridge
  code: verified
  code_url: https://etherscan.io/address/0xaadee68a53c4be84012bf76cc5f69ab18c872923#code
  proxy_of: '0xaadee68a53c4be84012bf76cc5f69ab18c872923'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the bridge to code that can replace the signer before the signer's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0xfe898b35593efb5924872689e52cfc59c4f29153'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000aadee68a53c4be84012bf76cc5f69ab18c872923'
  says: the proxy runs the Erc20Bridge implementation 0xaadee68a
  for:
  - notes
- id: initialized
  storage: '0xfe898b35593efb5924872689e52cfc59c4f29153'
  slot: '0x0'
  is: 1
  says: the proxy's initializer version is 1
  for:
  - notes
- id: signer
  call: '0xfe898b35593efb5924872689e52cfc59c4f29153'
  fn: signer()(address)
  is: '0x5297C4bd21f01103F039cA8F66582dE165744444'
  says: the stored signer is 0x5297C4bd21f01103F039cA8F66582dE165744444
  for:
  - what
- id: signer-code
  code: '0x5297c4bd21f01103f039ca8f66582de165744444'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
  - what
- id: supported
  call: '0xfe898b35593efb5924872689e52cfc59c4f29153'
  fn: supportedToken()(address)
  is: '0x2653891204F463fb2a2F4f412564b19e955166aE'
  says: the supported token is 0x2653891204F463fb2a2F4f412564b19e955166aE
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x2653891204f463fb2a2f4f412564b19e955166ae'
  fn: symbol()(string)
  is: NGL
  says: the supported token's symbol is NGL
  for:
  - evidence-3
  - what
- id: balance
  call: '0x2653891204f463fb2a2f4f412564b19e955166ae'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfe898b35593efb5924872689e52cfc59c4f29153'
  is: 428541895500000000000000
  says: the bridge holds 428,541.8955 NGL at the block
  for:
  - evidence-3
  - whose
- id: deposit
  source: '0xaadee68a53c4be84012bf76cc5f69ab18c872923'
  file: contracts/bridge/BridgeErc20.sol
  lines:
  - 105
  - 129
  has: supportedToken.safeTransferFrom(sender, address(this), _amount);
  says: bridge moves the caller's supported tokens into the contract
  for:
  - what
  - whose
- id: release
  source: '0xaadee68a53c4be84012bf76cc5f69ab18c872923'
  file: contracts/bridge/BridgeErc20.sol
  lines:
  - 132
  - 152
  has: supportedToken.safeTransfer(_request.to, _request.amount);
  says: release transfers the supported token to the request recipient when verifyReleaseRequest returns true
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  source: '0xaadee68a53c4be84012bf76cc5f69ab18c872923'
  file: contracts/bridge/BridgeErc20.sol
  lines:
  - 154
  - 172
  has: address recoveredSigner = ECDSAUpgradeable.recover(digest, _signature);
  says: verifyReleaseRequest recovers the request's ECDSA signature and compares it with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xaadee68a53c4be84012bf76cc5f69ab18c872923'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovered address comes from the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: init
  source: '0xaadee68a53c4be84012bf76cc5f69ab18c872923'
  file: contracts/bridge/BridgeErc20.sol
  lines:
  - 78
  - 96
  has: signer = _signer;
  says: the signer is written in the initializer
  for:
  - action
  - what
- id: init-again
  call: '0xfe898b35593efb5924872689e52cfc59c4f29153'
  fn: initialize(address,address,address,string,string)()
  args:
  - '0xf0df8317dc3fdb1748ec865cbfeee56f04791111'
  - '0x2653891204f463fb2a2f4f412564b19e955166ae'
  - '0x5297c4bd21f01103f039ca8f66582de165744444'
  - Erc20Bridge
  - '1'
  from: '0xf0df8317dc3fdb1748ec865cbfeee56f04791111'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize reverts on a second call, so it cannot set a new signer
  for:
  - action
  - evidence-2
  - what
- id: upgrade
  source: '0xaadee68a53c4be84012bf76cc5f69ab18c872923'
  file: contracts/bridge/BridgeErc20.sol
  lines:
  - 216
  - 218
  has: ) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: an upgrade requires the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: uups
  source: '0xaadee68a53c4be84012bf76cc5f69ab18c872923'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol'
  lines:
  - 85
  - 88
  has: function upgradeToAndCall(address newImplementation, bytes memory data) external payable virtual onlyProxy
    {
  says: upgradeToAndCall replaces the implementation after _authorizeUpgrade
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-role
  call: '0xfe898b35593efb5924872689e52cfc59c4f29153'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf0df8317dc3fdb1748ec865cbfeee56f04791111'
  is: true
  says: 0xf0df8317dc3fdb1748ec865cbfeee56f04791111 holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0xf0df8317dc3fdb1748ec865cbfeee56f04791111'
  is: empty
  says: the admin role holder is an account with no code at the block
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0xf0df8317dc3fdb1748ec865cbfeee56f04791111'
  is: 9
  says: the admin role holder has sent 9 transactions
  for:
  - evidence-2
- id: erc1271
  selector: '0xaadee68a53c4be84012bf76cc5f69ab18c872923'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation has no ERC-1271 signature check selector
  for:
  - notes
- id: withdraw
  source: '0xaadee68a53c4be84012bf76cc5f69ab18c872923'
  file: contracts/bridge/BridgeErc20.sol
  lines:
  - 208
  - 214
  has: function withdrawSupportedToken(
  says: the admin role can withdraw the supported token with withdrawSupportedToken
  for:
  - notes
- id: open-submit
  source: '0xaadee68a53c4be84012bf76cc5f69ab18c872923'
  file: contracts/bridge/BridgeErc20.sol
  lines:
  - 132
  - 135
  has: ') external nonReentrant {'
  says: 'release has no caller check, only a reentrancy guard'
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fe898b35, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signer-upgrade-only (PQ-17, INFORMATIONAL): the stored signer has no setter, so only an
    admin-role upgrade can replace it. At block 26,438,999 the signer 0x5297...4444 has no code and the admin-role
    holder 0xf0df...1111 can upgrade; release is live and the bridge holds 428,541.8955 unpriced NGL (value.usd
    0, whose users). Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: release recovers ECDSA signer and compares; signer set only in initialize (spent), change needs UUPS upgrade by DEFAULT_ADMIN_ROLE; signer code-less; holds 428,541.8955 NGL"
  claims: "3245df5a238a30734012c44b32efdd3ed4a5801f5712c7c6e4b5b600ddc8ccad"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: open-submit (release, any caller) pays NGL to the request recipient on the stored signer's ECDSA signature; signer set only in initializer (init-again reverts), else an upgrade"
  claims: "ceb6b3f60b331585047a99be3098236959267e3f9c521050c29431ae2c7e8029"
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: release takes any caller (open-submit, BridgeErc20.sol:132-152); the signer is set only in the initializer, which reverts on a second call, so only a DEFAULT_ADMIN_ROLE UUPS upgrade replaces it; all 21 node checks re-ran ok at the block."
  claims: "ceb6b3f60b331585047a99be3098236959267e3f9c521050c29431ae2c7e8029"
related: []
---

## What happens

Users deposit NGL; anyone may call release, which pays NGL when an ECDSA signature recovers the stored signer. A signer whose account takes real code cannot vouch, as its code does not run in that transaction; EIP-7702 still works. Only an admin upgrade replaces the signer, so releases stop.

## Evidence

- The [verified source](https://etherscan.io/address/0xaadee68a53c4be84012bf76cc5f69ab18c872923#code) recovers each release request's ECDSA signature and requires it to equal the stored signer.
- The [admin role holder](https://etherscan.io/address/0xf0df8317dc3fdb1748ec865cbfeee56f04791111) can upgrade the implementation; initialize reverts on a second call, so it cannot set a new signer.
- At the block the bridge holds 428,541.8955 [NGL](https://etherscan.io/address/0x2653891204F463fb2a2F4f412564b19e955166aE#code), its supported token.

## Reviewer notes

### Mechanism

verifyReleaseRequest (BridgeErc20.sol lines 154-172) hashes the EIP-712 ReleaseRequest and calls ECDSAUpgradeable.recover; release (lines 132-152) requires the recovered address to equal the stored signer (line 171) and transfers supportedToken to the request recipient. The signer is assigned at line 93 inside __Erc20Bridge_init, called by initialize (lines 62-76, initializer); the proxy's initializer slot is 1, so initialize reverts on a second call. Reading every function in BridgeErc20.sol (lines 62-218) and the inherited OpenZeppelin contracts, no other function assigns signer. _authorizeUpgrade (lines 216-218) is gated by onlyRole(DEFAULT_ADMIN_ROLE) and upgradeToAndCall (UUPSUpgradeable lines 85-88) replaces the implementation, so an upgrade by an admin-role holder is the way to change the signer. ECDSAUpgradeable.tryRecover calls ecrecover at line 152; under EIP-8151 that returns nothing once the recovered account has real code, so recover throws and release fails. Amended text: release takes any caller (open-submit); the signer's code never runs there to vouch, and only an upgrade by the admin role (init, init-again, upgrade) replaces the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: verifyReleaseRequest calls ECDSAUpgradeable.recover directly, and the implementation has no isValidSignature selector.
- Ruled out: A signer setter: every function in BridgeErc20.sol (lines 62-218) and the inherited OpenZeppelin contracts was read; signer is assigned only at line 93 in the initializer, and initialize reverts on a second call.
- Ruled out: A direct user path without a signature: release requires verifyReleaseRequest; withdrawSupportedToken and withdrawNativeFee (lines 196-214) are onlyRole(DEFAULT_ADMIN_ROLE) admin sweeps, not a release path.
- Ruled out: A closed or dormant path: the proxy is initialized (slot 0 = 1) and holds 428,541.8955 NGL; the stored signer is 0x5297C4bd21f01103F039cA8F66582dE165744444, a non-zero account with no code at the block; release has no pause guard, so the signed path is live at the block.
- Ruled out: Different code or another copy: the EIP-1967 implementation slot holds 0xaadee68a53c4be84012bf76cc5f69ab18c872923; the header facts are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
