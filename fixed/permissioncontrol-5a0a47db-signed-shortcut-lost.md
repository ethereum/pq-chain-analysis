---
id: permissioncontrol-5a0a47db-signed-shortcut-lost
format: 2
title: DAO owners whose accounts take real code lose signed permission updates
status: confirmed
severity: INFORMATIONAL
justification: Only a DAO owner that moves its account to real code loses the signed path; it can still set permissions
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a0a47db207dd27c3a95676084b1b7dea8dc9b61'
  name: PermissionControl
  code: verified
  code_url: https://etherscan.io/address/0xc6066bdbda6a7d7f1ccf3486152dc547863b8fdb#code
  proxy_of: '0xc6066bdbda6a7d7f1ccf3486152dc547863b8fdb'
  copies: 2
  family: 57b215b80cedaa6152af4baad40b9503
  upgradeable: 'yes'
  admin: '0x418aa1f5b790e1686f8280be55070dd5c229e032'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Tell DAO owners to call addPermission or modifyPermission themselves once their accounts take real code.
evidence_level: source
checks:
- id: sig-entry
  source: '0xc6066bdbda6a7d7f1ccf3486152dc547863b8fdb'
  file: PermissionControl.sol
  lines:
  - 1706
  - 1714
  has: _verifySignature(daoId, whitelist, blacklist, signature);
  says: addPermissionWithSignature checks a signature and then writes the DAO's lists, with no check on the caller
  for:
  - what
- id: recover
  source: '0xc6066bdbda6a7d7f1ccf3486152dc547863b8fdb'
  file: PermissionControl.sol
  lines:
  - 1846
  - 1847
  has: signer == ownerProxy.ownerOf(daoId)
  says: the ECDSA signer must be the DAO's owner from the owner proxy
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecdsa
  source: '0xc6066bdbda6a7d7f1ccf3486152dc547863b8fdb'
  file: PermissionControl.sol
  line: 1474
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: no1271
  selector: '0xc6066bdbda6a7d7f1ccf3486152dc547863b8fdb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - what
- id: direct-add
  source: '0xc6066bdbda6a7d7f1ccf3486152dc547863b8fdb'
  file: PermissionControl.sol
  lines:
  - 1716
  - 1721
  has: msg.sender == ownerProxy.ownerOf(daoId) || msg.sender == protocol || msg.sender == createProjectProxy
  says: addPermission does the same write for the DAO owner calling directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-modify
  source: '0xc6066bdbda6a7d7f1ccf3486152dc547863b8fdb'
  file: PermissionControl.sol
  lines:
  - 1755
  - 1761
  has: require(msg.sender == ownerProxy.ownerOf(daoId) || msg.sender == protocol
  says: modifyPermission lets the DAO owner rewrite the lists directly
  for:
  - action
  - justification
  - what
- id: owner-proxy
  call: '0x5a0a47db207dd27c3a95676084b1b7dea8dc9b61'
  fn: ownerProxy()(address)
  is: '0x106B1E01633296fA6a4e5d362a1C96904eA3DFCA'
  says: the owner proxy is set at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5a0a47db, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19: the signer is each DAO''s owner, who can set the same permissions directly with
    addPermission or modifyPermission. Refuter agrees.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: addPermissionWithSignature writes the lists after a signature check with no caller check, the plain ecrecover signer must be ownerProxy.ownerOf(daoId) (1846-1847, 1474), the implementation has no ERC-1271 selector, and addPermission/modifyPermission let the DAO owner do the same directly (1716-1721, 1755-1761)."
  claims: "af1ff2f0de636f9c7a0ba6622f3045ed882aca53d4c24ad3df782948d0268fe4"
related: []
---

## What happens

This contract keeps each DAO's minter and creator whitelists and blacklists, which the DAO owner sets by an ECDSA signature anyone can relay or by calling it directly. A DAO owner whose account takes real code can no longer use the signature; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xc6066bdbda6a7d7f1ccf3486152dc547863b8fdb#code) requires the ECDSA signer to be the DAO's owner; addPermission lets that owner act directly.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to PermissionControl. addPermissionWithSignature (lines 1706-1714) calls _verifySignature, which builds an EIP-712 digest of the DAO id, whitelist and blacklist, recovers the signer with ECDSAUpgradeable.recover (line 1846; ecrecover with all gas, line 1474) and requires it to equal ownerProxy.ownerOf(daoId) (line 1847), then writes the lists with _addPermission. Anyone can submit the signed call. addPermission (lines 1716-1722) does the same write for msg.sender equal to the DAO owner, the protocol or createProjectProxy, and modifyPermission (lines 1755-1761) lets the DAO owner or the protocol rewrite the lists directly. At the block ownerProxy is set to 0x106b1e01633296fa6a4e5d362a1c96904ea3dfca, a proxy whose implementation has ownerOf(bytes32).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: _verifySignature has none (lines 1812-1848) and the implementation has no isValidSignature selector.
- Ruled out: a stored signer key to rotate: the recovered address is compared with the DAO's owner read per DAO from the owner proxy, and that owner keeps the act by a direct call, so this is a lost signed shortcut, not a trusted key.
- Ruled out: a fixed gas amount: the recovery is ecrecover through Solidity with all gas (line 1474).
- Ruled out: a rated issue: nothing is locked when the signed path stops for one owner; the contract holds no value.
- Ruled out: a project slug: the EIP-712 name is D4APermissionControl (line 1703), but no check names the team, so no project is set.
- Ruled out: one other address runs this code; its state is its own and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
