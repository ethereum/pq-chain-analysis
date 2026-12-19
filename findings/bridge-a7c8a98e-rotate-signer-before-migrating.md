---
id: bridge-a7c8a98e-rotate-signer-before-migrating
format: 2
title: Gala bridge stops if its one authority key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the authority moves its account to real code; it can sign a new authority set
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7c8a98e276b89fb757faa6759240b6a51dd491f'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x781808d2978dd2646ee4735eb07b425130dd3203#code
  proxy_of: '0x781808d2978dd2646ee4735eb07b425130dd3203'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Install a new authority with a signed changeAuthorities message before moving the authority's account to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x781808d2978dd2646ee4735eb07b425130dd3203'
  file: contracts/Authority.sol
  lines:
  - 39
  - 40
  has: ECDSA.tryRecover(digest, signature.v, signature.r, signature.s);
  says: each signature is recovered with ECDSA and must equal the stored authority at its index
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x781808d2978dd2646ee4735eb07b425130dd3203'
  file: contracts/Authority.sol
  line: 52
  has: return sigLength >= (allKeys * 2) / 3 + 1;
  says: a message needs signatures from two thirds of the authorities plus one
  for:
  - evidence-1
  - what
- id: bridgein
  source: '0x781808d2978dd2646ee4735eb07b425130dd3203'
  file: contracts/BridgeIn.sol
  lines:
  - 24
  - 27
  has: (bool isValid, string memory reason) = verifyMessage(message, messageHash);
  says: bridgeIn releases or mints tokens only for a message the authorities signed
  for:
  - what
- id: rotate
  source: '0x781808d2978dd2646ee4735eb07b425130dd3203'
  file: contracts/Governance.sol
  lines:
  - 23
  - 29
  has: setAuthorities(keys);
  says: changeAuthorities installs a new authority set from a governance message the current authorities signed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x781808d2978dd2646ee4735eb07b425130dd3203'
  file: contracts/Governance.sol
  lines:
  - 37
  - 46
  has: _upgradeToAndCall(bu.newImplementation, bu.init, false);
  says: upgrade changes the implementation on a governance message the authorities signed
  for:
  - upgradeable
  - what
- id: owner-fns
  source: '0x781808d2978dd2646ee4735eb07b425130dd3203'
  file: contracts/Admin.sol
  lines:
  - 65
  - 80
  has: function pause() external whenNotPaused onlyOwner
  says: the owner's functions configure token bridges and pause; none sets authorities
  for:
  - what
- id: no-upgradeto
  selector: '0x781808d2978dd2646ee4735eb07b425130dd3203'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no direct upgradeTo
  for:
  - what
- id: no-upgradetoandcall
  selector: '0x781808d2978dd2646ee4735eb07b425130dd3203'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no direct upgradeToAndCall
  for:
  - what
- id: impl-slot
  storage: '0xa7c8a98e276b89fb757faa6759240b6a51dd491f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000781808d2978dd2646ee4735eb07b425130dd3203'
  says: the proxy runs this implementation
  for:
  - upgradeable
- id: auth-len
  call: '0xa7c8a98e276b89fb757faa6759240b6a51dd491f'
  fn: authoritiesLength()(uint256)
  is: 1
  says: the authority set holds one key
  for:
  - evidence-2
  - justification
  - what
- id: auth-0
  call: '0xa7c8a98e276b89fb757faa6759240b6a51dd491f'
  fn: getAuthority(uint256)(address)
  args:
  - 0
  is: '0x8ad12ece771fa4e1ccf310ccf1c8948d57fd116e'
  says: the one authority key
  for:
  - action
  - evidence-2
  - what
- id: auth-code
  code: '0x8ad12ece771fa4e1ccf310ccf1c8948d57fd116e'
  is: empty
  says: the authority account has no code yet
  for:
  - notes
- id: owner
  call: '0xa7c8a98e276b89fb757faa6759240b6a51dd491f'
  fn: owner()(address)
  is: '0x7c63e722a7d3ca4fafc29270d82b07e6b07fc564'
  says: the owner, who can only configure token bridges and pause
  for:
  - what
- id: seq
  call: '0xa7c8a98e276b89fb757faa6759240b6a51dd491f'
  fn: sequence()(uint64)
  is: 0
  says: no bridge-out message was ever published, so no token was bridged out here
  for:
  - notes
- id: seq-src
  source: '0x781808d2978dd2646ee4735eb07b425130dd3203'
  file: contracts/BridgeOut.sol
  line: 154
  has: uint64 msgSequence = useSequence();
  says: every bridge-out message takes and increments the sequence
  for:
  - notes
- id: setter
  source: '0x781808d2978dd2646ee4735eb07b425130dd3203'
  file: contracts/Governance.sol
  lines:
  - 23
  - 29
  has: verifyAndUseGovernanceMessage(message);
  says: changeAuthorities installs new authorities only from a governance message the authorities signed
  for:
  - notes
- id: open-submit
  source: '0x781808d2978dd2646ee4735eb07b425130dd3203'
  file: contracts/BridgeIn.sol
  lines:
  - 24
  - 24
  has: function bridgeIn(Structs.VSM calldata message) external {
  says: bridgeIn has no caller check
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
- who: r-a7c8a98e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running 0x781808d2). PQ-17 INFORMATIONAL: GalaBridge checks ECDSA signatures against
    an authority set holding one live EOA (133,412 txs); changeAuthorities, signed by that key, replaces it, and
    the same key signs upgrades. The owner can only configure bridges and pause. The refuter tested the pattern
    and confirms PQ-17 (a stored key that can be replaced), not fixed-signer. Holds /bin/bash. No correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source or the disassembled code and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored key or role, no ERC-1271 path exists, and the stated party can replace the key or upgrade as the calls show; candidates keep their open questions; no other card covers this address."
  claims: "3d23c9ff988fe33e0faa3d3f1c66a7c25776654de2f05176f74243460d8e9c15"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridgeIn takes any caller (BridgeIn.sol 24) and the one authority (auth-len, auth-0) is replaced only by its own signed changeAuthorities or signed upgrade (Governance.sol 23-47)"
  claims: "c31c3426611539790de561f214eb20e1fcd969d139a4028b2cef2ef268034d47"
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridgeIn takes any caller (open-submit, BridgeIn.sol:24-29) and the single authority key changes only by an authority-signed changeAuthorities message or a signed upgrade; the owner has no authority or upgrade function and the implementation lacks upgradeTo selectors; all 17 node checks re-ran ok at the block."
  claims: "c31c3426611539790de561f214eb20e1fcd969d139a4028b2cef2ef268034d47"
related: []
---

## What happens

This bridge releases or mints tokens when its one authority key signs; anyone sends bridgeIn. An authority account with real code cannot vouch there, as its code does not run in that call. Only an authority-signed message replaces the key or upgrades, so bridge-ins stop. EIP-7702 still works.

## Evidence

- [verifyMessage](https://etherscan.io/address/0x781808d2978dd2646ee4735eb07b425130dd3203#code) recovers each signature with ECDSA and compares it with the stored authority at its index.
- The [authority set](https://etherscan.io/address/0xa7c8a98e276b89fb757faa6759240b6a51dd491f#readProxyContract) holds one key, which changeAuthorities replaces on a message that key signs.

## Reviewer notes

### Mechanism

The proxy (ERC1967Proxy, no functions of its own) delegates to Bridge. bridgeIn (BridgeIn.sol 24-29) hashes the message and calls verifyMessage (Authority.sol 20-45): the message must come from the hub chain, carry at least two thirds plus one of the authorities' signatures (with one authority, one), and each signature is recovered with ECDSA.tryRecover and compared with getAuthority(index). changeAuthorities and upgrade (Governance.sol 23-47) go through the same check plus a governance emitter. The authority set at the block is one EOA, 0x8ad1...116e (no code). The owner (0x7c63...c564) has only setupTokenBridge, setupConversionFunnel, setTokenBridgeEnabled, pause and unpause (Admin.sol): none sets authorities or upgrades. The implementation has no upgradeTo or upgradeToAndCall selector, so the signed upgrade is the only way to change the code. If the authority moves its account to real code, ecrecover returns nothing for it and bridgeIn, changeAuthorities and upgrade all fail unless the authority's own code vouches in the same transaction. sequence() is 0: every bridgeOut publishes a message that increments it before taking tokens (BridgeOut.sol 67, 90, 127, 154), so no token was ever bridged out through this address. Amended text: bridgeIn takes any caller (open-submit); the authority's code never runs there to vouch, and only authority-signed changeAuthorities (setter) or a signed upgrade replaces the set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authority with code: verifyMessage uses only ECDSA.tryRecover (Authority.sol 39-40).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ecrecover call, which forwards the available gas.
- Ruled out: an owner path to replace the authority or upgrade: Admin.sol has only token-bridge setup, enable and pause functions; the implementation has no upgradeTo or upgradeToAndCall selector.
- Ruled out: unused implementation: this is the proxy, initialized with an owner and one authority at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
