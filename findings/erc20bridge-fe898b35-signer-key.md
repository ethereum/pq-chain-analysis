---
id: erc20bridge-fe898b35-signer-key
format: 2
title: "Bridge pays out its NGL on one stored key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key releases all the NGL; the admin can withdraw it or upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfe898b35593efb5924872689e52cfc59c4f29153"
  name: "Erc20Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfe898b35593efb5924872689e52cfc59c4f29153#code
  proxy_of: "0xaadee68a53c4be84012bf76cc5f69ab18c872923"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on releases."
evidence_level: source
checks:
- id: "signer"
  call: "0xfe898b35593efb5924872689e52cfc59c4f29153"
  fn: "signer()(address)"
  is: "0x5297C4bd21f01103F039cA8F66582dE165744444"
  says: "the stored signer is 0x5297C4bd21f01103F039cA8F66582dE165744444"
  for: [what, notes]
- id: "supported"
  call: "0xfe898b35593efb5924872689e52cfc59c4f29153"
  fn: "supportedToken()(address)"
  is: "0x2653891204F463fb2a2F4f412564b19e955166aE"
  says: "the supported token is 0x2653891204F463fb2a2F4f412564b19e955166aE"
  for: [evidence-3, what, notes]
- id: "symbol"
  call: "0x2653891204f463fb2a2f4f412564b19e955166ae"
  fn: "symbol()(string)"
  is: "NGL"
  says: "the supported token's symbol is NGL"
  for: [evidence-3, what, notes]
- id: "balance"
  call: "0x2653891204f463fb2a2f4f412564b19e955166ae"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfe898b35593efb5924872689e52cfc59c4f29153"]
  is: 428541895500000000000000
  says: "the bridge holds 428,541.8955 NGL at the block"
  for: [evidence-3, whose, notes]
- id: "deposit"
  source: "0xaadee68a53c4be84012bf76cc5f69ab18c872923"
  file: "contracts/bridge/BridgeErc20.sol"
  lines: [105, 129]
  has: "supportedToken.safeTransferFrom(sender, address(this), _amount);"
  says: "bridge moves the caller's supported tokens into the contract"
  for: [what, whose, notes]
- id: "release"
  source: "0xaadee68a53c4be84012bf76cc5f69ab18c872923"
  file: "contracts/bridge/BridgeErc20.sol"
  lines: [132, 152]
  has: "supportedToken.safeTransfer(_request.to, _request.amount);"
  says: "release transfers the supported token to the request recipient when verifyReleaseRequest returns true"
  for: [evidence-1, what, whose, notes]
- id: "recover"
  source: "0xaadee68a53c4be84012bf76cc5f69ab18c872923"
  file: "contracts/bridge/BridgeErc20.sol"
  lines: [154, 172]
  has: "address recoveredSigner = ECDSAUpgradeable.recover(digest, _signature);"
  says: "verifyReleaseRequest recovers the request's ECDSA signature and compares it with the stored signer"
  for: [evidence-1, what, justification, action, notes]
- id: "ecdsa"
  source: "0xaadee68a53c4be84012bf76cc5f69ab18c872923"
  file: "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol"
  line: 152
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the recovered address comes from the ecrecover precompile"
  for: [evidence-1, what, justification, action, notes]
- id: "init"
  source: "0xaadee68a53c4be84012bf76cc5f69ab18c872923"
  file: "contracts/bridge/BridgeErc20.sol"
  lines: [78, 96]
  has: "signer = _signer;"
  says: "the signer is written in the initializer"
  for: [what, notes]
- id: "init-again"
  call: "0xfe898b35593efb5924872689e52cfc59c4f29153"
  fn: "initialize(address,address,address,string,string)()"
  args: ["0xf0df8317dc3fdb1748ec865cbfeee56f04791111", "0x2653891204f463fb2a2f4f412564b19e955166ae", "0x5297c4bd21f01103f039ca8f66582de165744444", "Erc20Bridge", "1"]
  from: "0xf0df8317dc3fdb1748ec865cbfeee56f04791111"
  reverts_with: "Initializable: contract is already initialized"
  says: "initialize reverts on a second call, so it cannot set a new signer"
  for: [evidence-2, what, notes]
- id: "upgrade"
  source: "0xaadee68a53c4be84012bf76cc5f69ab18c872923"
  file: "contracts/bridge/BridgeErc20.sol"
  lines: [216, 218]
  has: ") internal override onlyRole(DEFAULT_ADMIN_ROLE) {}"
  says: "an upgrade requires the default admin role"
  for: [evidence-2, what, notes]
- id: "uups"
  source: "0xaadee68a53c4be84012bf76cc5f69ab18c872923"
  file: "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol"
  lines: [85, 88]
  has: "function upgradeToAndCall(address newImplementation, bytes memory data) external payable virtual onlyProxy {"
  says: "upgradeToAndCall replaces the implementation after _authorizeUpgrade"
  for: [evidence-2, what, notes]
- id: "admin-role"
  call: "0xfe898b35593efb5924872689e52cfc59c4f29153"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xf0df8317dc3fdb1748ec865cbfeee56f04791111"]
  is: true
  says: "0xf0df8317dc3fdb1748ec865cbfeee56f04791111 holds the default admin role at the block"
  for: [evidence-2, what, notes]
- id: "admin-nonce"
  nonce: "0xf0df8317dc3fdb1748ec865cbfeee56f04791111"
  is: 9
  says: "the admin role holder has sent 9 transactions"
  for: [evidence-2, notes]
- id: "withdraw"
  source: "0xaadee68a53c4be84012bf76cc5f69ab18c872923"
  file: "contracts/bridge/BridgeErc20.sol"
  lines: [208, 214]
  has: "function withdrawSupportedToken("
  says: "the admin role can withdraw the supported token with withdrawSupportedToken"
  for: [notes]
- id: "open-submit"
  source: "0xaadee68a53c4be84012bf76cc5f69ab18c872923"
  file: "contracts/bridge/BridgeErc20.sol"
  lines: [132, 135]
  has: ") external nonReentrant {"
  says: "release has no sender restriction, only a reentrancy guard"
  for: [what, notes]
- id: "do-upgrade"
  call: "0xfe898b35593efb5924872689e52cfc59c4f29153"
  data: "0x3659cfe6000000000000000000000000aadee68a53c4be84012bf76cc5f69ab18c872923"
  from: "0xf0df8317dc3fdb1748ec865cbfeee56f04791111"
  is: "0x"
  says: "an upgrade passes when 0xf0df…1111 calls it"
  for: [evidence-2, justification, action, notes]
- id: "do-upgrade-other"
  call: "0xfe898b35593efb5924872689e52cfc59c4f29153"
  data: "0x3659cfe6000000000000000000000000aadee68a53c4be84012bf76cc5f69ab18c872923"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-2, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: bridge pays out its NGL on one stored key's forgeable signature."
  claims: "b2372ba87c74890ec99692c62927b2995c1d33e97886c87c1cf3b4b16e61fd79"
related:
- erc20bridge-fe898b35-signer-upgrade-only
---

## What happens

This bridge holds the NGL users deposited and releases it when one stored key signs with ECDSA. Any account can submit a release. A quantum attacker who derives that key can sign releases of all of it to any address.

## Evidence

- The [verified source](https://etherscan.io/address/0xaadee68a53c4be84012bf76cc5f69ab18c872923#code) recovers each release request's ECDSA signature and requires it to equal the stored signer.
- The [admin role holder](https://etherscan.io/address/0xf0df8317dc3fdb1748ec865cbfeee56f04791111) can upgrade the implementation; initialize reverts on a second call, so it cannot set a new signer.
- At the block the bridge holds 428,541.8955 [NGL](https://etherscan.io/address/0x2653891204F463fb2a2F4f412564b19e955166aE#code), its supported token.

## Reviewer notes

### Mechanism

release (BridgeErc20.sol 132-152) calls verifyReleaseRequest (154-172): ECDSA.recover over an EIP-712 request must equal the stored signer, then supportedToken goes to the request's recipient. Only initialize writes the signer, and it can't run again. The default admin role authorises upgrades and withdrawSupportedToken. The last release was in block 23,684,836. The signed path is live: the signer is set in initialize, release is open to any account, and the admin can upgrade. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 855 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xaadee68a53c4be84012bf76cc5f69ab18c872923
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0xaadee68a53c4be84012bf76cc5f69ab18c872923 can upgrade: _authorizeUpgrade in Erc20Bridge does not always revert
- Sourcify for 0xfe898b35593efb5924872689e52cfc59c4f29153: verified, name ERC1967Proxy
- Sourcify for 0xaadee68a53c4be84012bf76cc5f69ab18c872923: verified, name Erc20Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: replaying a request: each is marked as used.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
