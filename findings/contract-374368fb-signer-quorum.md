---
id: contract-374368fb-signer-quorum
format: 2
title: "FBTC bridge tunnel releases WFBTC on three executors' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Three forged executor keys release the locked WFBTC; the tunnel's admin can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  name:
  project:
  label:
  code: "bytecode"
  code_url: "https://etherscan.io/address/0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a#code"
  proxy_of: "0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the tunnel to check post-quantum executor signatures."
evidence_level: source
checks:
- id: "loop"
  source: "0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a"
  file: "contracts/utils/Permissions.sol"
  lines: [246, 249]
  has: "__checkSignature(digest, r[i], yParityAndS[i], executor);"
  says: "every executor named in a call must have signed"
  for:
  - evidence-1
  - what
- id: "set"
  call: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  fn: "getActiveExecutors()(address[],uint256,uint256,uint256)"
  is: [["0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C", "0x9E498DD03c5E984C105E83221AA911DEC4844dB5", "0x57d6a3DE4ee808A3162C541C7D089E006f3969aA", "0x3b47b6a52e2C5bd4ca23eF7295Af7c435E63FC92"], 3, 1, 0]
  says: "four active executors with a threshold of three"
  for:
  - evidence-2
  - what
- id: "ecrecover"
  source: "0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a"
  file: "contracts/utils/SigVerifier.sol"
  line: 19
  has: "require(signer == ecrecover(digest, v, r, s), \"Invalid signature\");"
  says: "a signature counts only if ecrecover returns the named signer"
  for:
  - what
- id: "unlock"
  source: "0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a"
  file: "contracts/Tunnel/LockContract.sol"
  lines: [158, 164]
  has: "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"
  says: "executeUnlock, which releases locked tokens, needs the executors' signatures"
  for:
  - what
- id: "rotate"
  source: "0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a"
  file: "contracts/utils/Permissions.sol"
  lines: [182, 200]
  has: "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"
  says: "updateExecutors installs a new set when the current executors sign it"
  for:
  - justification
  - action
- id: "impl"
  storage: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000008af2f1cc706f597e35ce64cf90c8d01b3da3b19a"
  says: "the proxy runs the verified implementation read above"
  for:
  - justification
  - action
- id: "locked-now"
  call: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  fn: "lockedBalanceOf(address)(uint256)"
  args: ["0x7aAd7A95fCf14B826AC96176590C8e7aad19bbd4"]
  is: "5000"
  says: "WFBTC locked in the tunnel at the pinned block: 5000 base units (0.00005 WFBTC)"
  for:
  - notes
- id: "admin"
  call: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  fn: "getAdmin()(address)"
  is: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  says: "the tunnel's admin"
  for:
  - justification
  - action
  - admin
- id: "admin-slot"
  storage: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  slot: "0xdff9804befb93196cdc556fcab159c5e49557d1a7f502451a7ef8453cb499900"
  is: "0x0000000000000000000000000014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  says: "the Permissions admin slot holds the same admin"
  for:
  - admin
  - notes
- id: "upgrade"
  source: "0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a"
  file: "contracts/Tunnel/TunnelContract.sol"
  line: 29
  has: "function upgradeTunnel(uint64 version) public onlyProxy onlyAdmin {"
  says: "the admin upgrades the tunnel"
  for:
  - evidence-3
  - justification
  - action
- id: "onlyadmin"
  source: "0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a"
  file: "contracts/utils/Permissions.sol"
  line: 52
  has: "require(msg.sender == getAdmin(), \"Require admin\");"
  says: "onlyAdmin requires the caller to be the stored admin, a direct call and not a signature"
  for:
  - justification
  - notes
- id: "upgrade-admin"
  call: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  fn: "upgradeTunnel(uint64)()"
  args: [20250620]
  from: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  is: "0x"
  says: "upgradeTunnel(20250620), the hub's current version, succeeds when the admin calls it"
  for:
  - justification
  - action
  - notes
- id: "upgrade-executor"
  call: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  fn: "upgradeTunnel(uint64)()"
  args: [20250620]
  from: "0x9e498dd03c5e984c105e83221aa911dec4844db5"
  reverts_with: "Require admin"
  says: "upgradeTunnel from another executor reverts"
  for:
  - notes
- id: "upgrade-disabled"
  call: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  fn: "upgradeToAndCall(address,bytes)"
  args: ["0x000000000000000000000000000000000000dEaD", "0x"]
  from: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  reverts_with: "Method upgradeToAndCall disabled. Use upgradeTunnel."
  says: "the direct UUPS upgrade is disabled, so upgradeTunnel is the upgrade path"
  for:
  - notes
- id: "hub-version"
  call: "0x690357e684f7661911ced0f857a5920e983853ab"
  fn: "currentTBMVersion()(uint64)"
  is: "20250620"
  says: "the hub's current tunnel version at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
related:
- tunnelcontract-374368fb-rotate-signer-before-migrating
reviews:
- who: "siriusthemaster:reader-5272, Grok"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeUnlock needs three of four executors' ECDSA signatures (LockContract.sol 158-164); upgradeTunnel is the admin's direct call and succeeds from admin 0x0014eb4a at the block."
  claims: "c405af31c57479fd7229e7d7ed3ce7d4377fb4f396e4c7dcf4bc36cc2a79df8a"
---

## What happens

This tunnel holds locked WFBTC and releases it when three of its four executors have signed with ECDSA. The same signatures choose the next executors. A quantum attacker who derives three keys can release the WFBTC to itself.

## Evidence

- [__checkSignature](https://etherscan.io/address/0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a#code) accepts a signature only if ecrecover returns the named executor.
- [Active executors](https://etherscan.io/address/0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8#readProxyContract): threshold three.
- [upgradeTunnel](https://etherscan.io/address/0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a#code) is admin-only, and the [admin](https://etherscan.io/address/0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8#readProxyContract) is 0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C.

## Reviewer notes

### Mechanism

updateExecutors (182-216) installs a new set only when the current threshold signs it, active 1.5 to 5 days later. Proposers act by calling, not by signature. The admin cannot change executors directly. The EIP-1967 admin slot is empty because the proxy is a DelayedERC1967Proxy with no proxy admin; the upgrade authority is the tunnel's own admin in the Permissions storage (slot 0xdff9804b...9900), which getAdmin() returns as 0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C, an account without code that is also one of the four executors. upgradeTunnel (TunnelContract.sol 29-32) is onlyProxy onlyAdmin, asks the hub 0x690357e6 for the implementation of its current TunnelBoringMachine version, and writes it to the implementation slot; upgradeToAndCall reverts "Method upgradeToAndCall disabled. Use upgradeTunnel." At the block, upgradeTunnel(20250620) from the admin succeeds and emits Upgraded to a new implementation deployed by the hub's current machine; from another executor it reverts "Require admin". The upgrade is the admin's direct call, not the executors' signed vote. Rated MEDIUM (R1/R2, the owner, 2026-12-25): a contract upgrade by the tunnel's admin, the proxy's own administration.

### Checks

- eth_getCode at block 26,700,000: 897 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8: not verified; Etherscan shows only a Similar Match of 0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e, a lead
- Sourcify and Etherscan (a Similar Match only) for 0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a: not verified; Etherscan shows only a Similar Match of 0x7bea5af5539090597c1c921be2bb85287c5e909a, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed for #5272 by siriusthemaster:reader-5272 (Grok). The open question is answered: the proxy is upgradeable by its admin 0x0014eb4a through upgradeTunnel, a direct call, not by the executors' signed vote. MEDIUM kept.
