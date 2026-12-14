---
id: multichainfragmentshub-f86a11e2-signed-shortcut-lost
format: 2
title: Fragments hub's ECDSA signatures stop counting if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; its passkey and direct calls still work.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf86a11e2fa4e71f6351091250cf1d02487783c19"
  name: "MultiChainFragmentsHub"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf86a11e2fa4e71f6351091250cf1d02487783c19#code
  proxy_of: "0xe5db1a5b74222631892fbde85f185c01f199d058"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Sign for the hub with its registered passkey, or act by direct calls, before the owner's account takes real code.
evidence_level: source
checks:
- id: ecdsa-branch
  source: '0xe5db1a5b74222631892fbde85f185c01f199d058'
  file: contracts/MultiChainFragmentsHub_flat.sol
  line: 796
  has: 'return _recover(hash, signature) == _s().owner ? ERC1271_MAGIC : bytes4(0xffffffff);'
  says: the hub's isValidSignature accepts a 65-byte signature only if it recovers the owner
  for:
  - what
  - evidence-1
- id: ecrecover
  source: '0xe5db1a5b74222631892fbde85f185c01f199d058'
  file: contracts/MultiChainFragmentsHub_flat.sol
  line: 808
  has: return ecrecover(digest, v, r, s);
  says: recovered with ecrecover
  for:
  - what
  - evidence-1
- id: owner-direct
  source: '0xe5db1a5b74222631892fbde85f185c01f199d058'
  file: contracts/MultiChainFragmentsHub_flat.sol
  line: 446
  has: require(msg.sender == _s().owner, "Not owner");
  says: the owner's other functions take a direct call
  for:
  - justification
  - action
  - evidence-2
- id: owner
  call: '0xf86a11e2fa4e71f6351091250cf1d02487783c19'
  fn: owner()(address)
  is: '0x82f8e33a12bacc50e89a0da1ec8e39d71417f364'
  says: the owner is 0x82f8...f364
  for:
  - evidence-2
- id: owner-code
  code: '0x82f8e33a12bacc50e89a0da1ec8e39d71417f364'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner holds an EIP-7702 delegation, which still recovers under EIP-8151
  for:
  - justification
  - evidence-2
- id: passkey
  call: '0xf86a11e2fa4e71f6351091250cf1d02487783c19'
  fn: passkeyInitialized()(bool)
  is: true
  says: a passkey is registered, the other branch of isValidSignature
  for:
  - justification
  - action
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Second reading: isValidSignature's 65-byte branch recovers with ecrecover against the owner and its other branch is the registered passkey; owner and passkey state re-read at the block."
  claims: "fc136de52f237a950dd87ad0555ba4206ebf96af980381f28d6515573aed2f3f"
related: []
---

## What happens

This per-user hub answers ERC-1271 checks for its owner's ECDSA signature, recovered with ecrecover, or for a
registered passkey. If the owner's account takes real code, the ECDSA branch stops; the passkey branch and the
owner's direct calls still work. An EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xe5db1a5b74222631892fbde85f185c01f199d058#code) accepts a 65-byte signature only if ecrecover returns the owner, and otherwise a passkey assertion.
- [The hub](https://etherscan.io/address/0xf86a11e2fa4e71f6351091250cf1d02487783c19#readContract) has a registered passkey; its owner, an EIP-7702 delegated account, also acts by direct calls.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of MultiChainFragmentsHub 0xe5db1a5b. isValidSignature (lines 794-800) sends a
65-byte signature to _recover (lines 802-809), which calls ecrecover and compares with the owner; any other
signature is decoded as a WebAuthn assertion for the passkey. The owner's functions (upgrades, modules, transfers)
use onlyOwner (line 446) and need no signature. Under EIP-8151 an owner whose account has real code is not
recovered, so only the ECDSA branch is lost.

### Checks

- eth_getCode at block 26,590,000: 129 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xe5db1a5b74222631892fbde85f185c01f199d058
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify/Blockscout for 0xf86a11e2fa4e71f6351091250cf1d02487783c19: verified, name MultiChainFragmentsHubProxy
- Sourcify/Blockscout for 0xe5db1a5b74222631892fbde85f185c01f199d058: verified, name MultiChainFragmentsHub
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: owner 0x82f8...f364 is an EIP-7702 delegation to 0x63c0c19a, nonce 132; passkey registered; nothing priced held.
- Not judged here: the passkey's own exposure (P-256), a different issue.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified implementation (task #558, row 147).
