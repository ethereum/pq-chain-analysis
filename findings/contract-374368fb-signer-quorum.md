---
id: contract-374368fb-signer-quorum
format: 2
title: "FBTC bridge tunnel releases WFBTC on three executors' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Three forged executor keys release the locked WFBTC; the proxy can be upgraded."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  name: "TunnelContract"
  project:
  label:
  code: verified
  code_url: "https://etherscan.io/address/0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a#code"
  proxy_of: "0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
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
- id: "upgrade-tunnel"
  source: "0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a"
  file: "contracts/Tunnel/TunnelContract.sol"
  lines: [29, 31]
  has: "function upgradeTunnel(uint64 version) public onlyProxy onlyAdmin {"
  says: "the admin upgrades the tunnel to a version the hub registered"
  for:
  - justification
  - notes
  - name
- id: "tunnel-admin"
  call: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  fn: "getAdmin()(address)"
  is: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  says: "the tunnel's admin at the block"
  for:
  - justification
  - notes
- id: "admin-key"
  code: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  is: "empty"
  says: "the admin is a key account without code"
  for:
  - notes
- id: "no-next-set"
  call: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  fn: "exeActiveSinceForIndex(uint256)(uint256)"
  args: ["1"]
  reverts: true
  says: "no second executor set is waiting to take effect"
  for:
  - notes
- id: "proposer0"
  call: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  fn: "proposerOfIndex(uint256)(address)"
  args: ["0"]
  is: "0x666d6b8a44d226150ca9058beebafe0e3ac065a2"
  says: "one proposer is listed"
  for:
  - notes
- id: "upgrade-only-tunnel"
  source: "0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a"
  file: "contracts/Tunnel/TunnelContract.sol"
  lines: [36, 38]
  has: "revert(\"Method upgradeToAndCall disabled. Use upgradeTunnel.\");"
  says: "the direct UUPS upgrade is disabled, so upgradeTunnel, the admin's, is the only way to upgrade"
  for:
  - upgradeable
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeUnlock needs three of four executors through ecrecover; no later set, one proposer; admin upgrades through the hub"
  claims: "9975b8b14548b21b32ce5aeb6e82e8ef86fa4be4038916b52ad3752e96de50ce"
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeUnlock needs three of four executors through ecrecover; no later set, one proposer; upgrades only through the admin's upgradeTunnel"
  claims: "1418897d2225d93b879333a7fc2198baebb5f9dbfa52ed7e3dc66f19c32a0784"
related:
- tunnelcontract-374368fb-rotate-signer-before-migrating
---

## What happens

This tunnel holds locked WFBTC and releases it when three of its four executors have signed with ECDSA. The same signatures choose the next executors. A quantum attacker who derives three keys can release the WFBTC to itself.

## Evidence

- [__checkSignature](https://etherscan.io/address/0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a#code) accepts a signature only if ecrecover returns the named executor.
- [Active executors](https://etherscan.io/address/0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8#readProxyContract): threshold three.

## Reviewer notes

### Mechanism

updateExecutors (182-216) installs a new set only when the current threshold signs it, active 1.5 to 5 days later. Proposers act by calling, not by signature. The admin cannot change executors directly. Rated MEDIUM (exposure rubric, step 3): a contract upgrade. The path is live at the block: the tunnel has no pause, the first executor set is in force with no later set waiting, and the one listed proposer can propose. The admin, a key account without code, can upgrade the tunnel to a version the hub registered. The direct upgradeToAndCall is disabled (TunnelContract.sol 36-38), so the implementation upgrades only through upgradeTunnel.

### Checks

- eth_getCode at block 26,700,000: 897 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Routescan: the proxy and the implementation verified, the implementation as TunnelContract
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader: its source is now verified, so the name and code fields follow it; the executor sets, the proposer and the admin read at the block; MEDIUM kept (exposure rubric, step 3: a contract upgrade).

- 2026-12-24: second reader: the open question on upgradeability answered from the source; the tunnel upgrades only through its admin's upgradeTunnel.