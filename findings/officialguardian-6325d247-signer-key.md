---
id: officialguardian-6325d247-signer-key
format: 2
title: "Loopring's official guardian approves on either manager's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged manager key signs as guardian for every wallet that chose it; Loopring can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6325d247696d39ee59ffd931a87e022a68bbbe4f"
  name: "OfficialGuardian"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6325d247696d39ee59ffd931a87e022a68bbbe4f#code
  proxy_of: "0xabf1bcf046612f0abc1b705ba78355330b2fb72f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xbbe10ea584db52b8b5ec8a228e66fd6e1d2d76a4"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the guardian to check post-quantum manager signatures."
evidence_level: source
checks:
- id: "nonested"
  source: "0xabf1bcf046612f0abc1b705ba78355330b2fb72f"
  file: "OfficialGuardian.sol"
  line: 660
  has: "return ecrecover(signHash, v, r, s);"
  says: "the recovery is a plain ecrecover"
  for:
  - evidence-1
  - what
- id: "rotate"
  source: "0xabf1bcf046612f0abc1b705ba78355330b2fb72f"
  file: "OfficialGuardian.sol"
  lines: [839, 854]
  has: "function removeManager(address manager)"
  says: "the owner adds and removes managers"
  for:
  - evidence-2
- id: "owner"
  call: "0x6325d247696d39ee59ffd931a87e022a68bbbe4f"
  fn: "owner()(address)"
  is: "0xbbe10ea584db52b8b5ec8a228e66fd6e1d2d76a4"
  says: "the owner who can rotate managers is a set account"
  for:
  - evidence-2
  - admin
- id: "managers"
  call: "0x6325d247696d39ee59ffd931a87e022a68bbbe4f"
  fn: "numManagers()(uint256)"
  is: 2
  says: "two managers are set at the block"
  for:
  - what
- id: "upgrade"
  source: "0x6325d247696d39ee59ffd931a87e022a68bbbe4f"
  file: "OwnedUpgradeabilityProxy.sol"
  line: 171
  has: "function upgradeTo(address implementation) public onlyProxyOwner"
  says: "the proxy owner can replace the implementation"
  for:
  - justification
  - action
  - upgradeable
- id: "proxyowner"
  call: "0x6325d247696d39ee59ffd931a87e022a68bbbe4f"
  fn: "proxyOwner()(address)"
  is: "0xfbbdec9bd33324b960195d9ff951377d41a35980"
  says: "the proxy has a set owner"
  for:
  - justification
  - action
- id: "team"
  source: "0xabf1bcf046612f0abc1b705ba78355330b2fb72f"
  file: "OfficialGuardian.sol"
  line: 868
  has: "kongliang@loopring.org"
  says: "the verified source names a Loopring author"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers with ecrecover (660) against two managers the owner rotates (839-854); the proxy owner can upgrade (proxy line 171)"
  claims: "387d1e200468598ccaed1689b734e6efeb235a13447343de041a852816084c39"
related:
- officialguardian-6325d247-rotate-signer-before-migrating
---

## What happens

Loopring wallets can name this contract as a guardian. It approves whatever either of its two managers has signed with ECDSA. A quantum attacker who derives a manager's key can approve guardian actions, such as a recovery, on those wallets.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xabf1bcf046612f0abc1b705ba78355330b2fb72f#code) recovers the signer with ECDSA and checks it against the manager set.
- [addManager and removeManager](https://etherscan.io/address/0xabf1bcf046612f0abc1b705ba78355330b2fb72f#code) let the owner replace a manager.

## Reviewer notes

### Mechanism

The manager set is changed by addManager and removeManager (lines 839-854, onlyOwner). The owner acts by direct call, so it can rotate managers even after moving to code. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the proxy owner.

### Checks

- eth_getCode at block 26,700,000: 1,235 bytes
- ZeppelinOS implementation slot at block 26,700,000: 0xabf1bcf046612f0abc1b705ba78355330b2fb72f
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify for 0x6325d247696d39ee59ffd931a87e022a68bbbe4f: verified, name OwnedUpgradeabilityProxy
- Sourcify for 0xabf1bcf046612f0abc1b705ba78355330b2fb72f: verified, name OfficialGuardian
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
