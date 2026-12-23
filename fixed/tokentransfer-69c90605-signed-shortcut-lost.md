---
id: tokentransfer-69c90605-signed-shortcut-lost
format: 2
title: Argent transfer module loses relayed calls once a wallet owner has real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relayed path is lost; the wallet owner can still call the module directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69c90605f5a3224ac54f23bb7923462e0630603a'
  name: TokenTransfer
  project: argent
  code: verified
  code_url: https://etherscan.io/address/0x69c90605f5a3224ac54f23bb7923462e0630603a#code
  copies: 3
  family: b0ca17e6dff0e09161b820a717e77cda
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell wallet owners to switch to direct calls to this module before moving their owner account to real code.
evidence_level: source
checks:
- id: team
  source: '0x69c90605f5a3224ac54f23bb7923462e0630603a'
  file: TokenTransfer.sol
  line: 1215
  has: argent.xyz
  says: the verified source names Argent as the author of TokenTransfer
  for:
  - project
  - what
- id: recover
  source: '0x69c90605f5a3224ac54f23bb7923462e0630603a'
  file: TokenTransfer.sol
  line: 290
  has: return ecrecover(_signedHash, v, r, s);
  says: recoverSigner recovers the relayed call's signer with ECDSA
  for:
  - what
- id: owner-match
  source: '0x69c90605f5a3224ac54f23bb7923462e0630603a'
  file: TokenTransfer.sol
  lines:
  - 1579
  - 1580
  has: return isOwner(_wallet, signer);
  says: validateSignatures accepts the relayed call only when the recovered signer is the wallet owner
  for:
  - evidence-1
  - justification
  - what
- id: is-owner
  source: '0x69c90605f5a3224ac54f23bb7923462e0630603a'
  file: TokenTransfer.sol
  line: 110
  has: return _wallet.owner() == _addr;
  says: the owner is the address stored in the wallet
  for:
  - evidence-1
  - what
- id: relay-call
  source: '0x69c90605f5a3224ac54f23bb7923462e0630603a'
  file: TokenTransfer.sol
  lines:
  - 190
  - 192
  has: success = address(this).call(_data);
  says: after the signature check, execute calls the module's own function with the relayed data
  for:
  - what
- id: direct-transfer
  source: '0x69c90605f5a3224ac54f23bb7923462e0630603a'
  file: TokenTransfer.sol
  line: 1266
  has: require(isOwner(_wallet, msg.sender) || _wallet.authorised(msg.sender)
  says: transferToken also accepts the wallet owner calling directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-owner
  source: '0x69c90605f5a3224ac54f23bb7923462e0630603a'
  file: TokenTransfer.sol
  line: 63
  has: require(msg.sender == address(this) || isOwner(_wallet, msg.sender)
  says: the owner-only settings (whitelist, limit, pending transfers) accept the owner calling directly
  for:
  - action
  - justification
  - what
- id: all-gas
  bytecode: '0x69c90605f5a3224ac54f23bb7923462e0630603a'
  has: 60019360a0808501949193601f19840193928390039091019190865af1
  says: the call to the recovery precompile (address 1) forwards all remaining gas
  for:
  - notes
- id: registered
  call: '0x8ff41919435d50f113afd5bc25b88acf4cc3d8cc'
  fn: isRegisteredModule(address)(bool)
  args:
  - '0x69c90605f5a3224ac54f23bb7923462e0630603a'
  is: true
  says: the module's registry still lists it as a registered module
  for:
  - notes
- id: registry
  storage: '0x69c90605f5a3224ac54f23bb7923462e0630603a'
  slot: '0x0'
  is: '0x0000000000000000000000008ff41919435d50f113afd5bc25b88acf4cc3d8cc'
  says: the module's registry (its first storage slot) is 0x8ff41919435d50f113afd5bc25b88acf4cc3d8cc
  for:
  - notes
- id: no-proxy
  storage: '0x69c90605f5a3224ac54f23bb7923462e0630603a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x69c90605f5a3224ac54f23bb7923462e0630603a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-69c90605, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Study LOW to INFORMATIONAL, moved to signed-shortcut-lost (PQ-19): Argent TokenTransfer module''s
    relayed execute accepts one ECDSA signature matching the wallet''s owner (lines 1579-1580, 290), no ERC-1271;
    the owner can make the same transfers and settings by direct call (lines 1266, 63). Still a registered module;
    recovery forwards all gas. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, role or owner, no ERC-1271 path exists, and the stated party can replace the key, act directly or reopen the path as the calls show; no other card covers this address."
  claims: "fbfaa60f5a857c727546948ce19dcbc8e1bd92fb8ff976a3b7f645de81e0ee6e"
related: []
---

## What happens

This Argent module moves a wallet's ETH and tokens when the wallet owner calls it, or through a relayed call the owner signs with ECDSA. Once the owner's account has real code, its signed relayed calls fail; direct calls still work, and an EIP-7702 delegation keeps signing.

## Evidence

- [validateSignatures](https://etherscan.io/address/0x69c90605f5a3224ac54f23bb7923462e0630603a#code) accepts a relayed call only if the ECDSA signer is the wallet owner; transferToken also takes the owner as caller.

## Reviewer notes

### Mechanism

execute (lines 172-198) hashes the relayed call, asks getRequiredSignatures (1 for every call except executePendingTransfer, which needs none), and validateSignatures (lines 1578-1581) recovers one signature with ecrecover (recoverSigner, line 290) and requires it to equal the wallet's owner (isOwner, line 110). It then calls itself with the data, so the inner function sees msg.sender == the module. The same functions accept the owner as direct caller: transferToken through onlyOwnerOrModule (line 1266), addToWhitelist, removeFromWhitelist, cancelPendingTransfer, changeLimit and disableLimit through onlyOwner (line 63). An owner whose account has real code can still make these calls from its code; only the relayed path, which needs its ECDSA signature, stops. The module is registered in Argent's ModuleRegistry at the block, so wallets can still add it.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS then CALL, bytecode at 0x348c-0x34a8), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for an owner with code: validateSignatures (lines 1579-1580) compares only the ecrecover result with owner().
- Ruled out: a stored signer to rotate (the row's old root issue): the trusted key is each wallet's owner, and the same acts stay open by a direct owner call, so this is a lost signed shortcut, not a key that must be rotated.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and upgradeTo(address) is absent.
- Ruled out: not in use: the module is still registered in the ModuleRegistry at the block; which wallets authorise it and when it was last called were not read (no log scans), so the card claims neither use nor dormancy. Other addresses running this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
