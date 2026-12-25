---
id: wormholebridge-4800c8d6-guardian-signatures
format: 2
title: "USX bridge mints stablecoins on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged signatures mint any amount of USX; the owner can upgrade the bridge or remove the relayers."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4800c8d6ba7176f084004c0294320b634e3476f8"
  name: "WormholeBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4800c8d6ba7176f084004c0294320b634e3476f8#code
  proxy_of: "0x0a59c1d585053ebbc74ba43bc0e6891522a92e22"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x30848e3801317d91ed6aad4c67afc5fb81b02d68"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Prepare an upgrade to a post-quantum check, and remove its relayers until Wormhole's guardians hold post-quantum keys."
evidence_level: source
checks:
- id: "core"
  call: "0x4800c8d6ba7176f084004c0294320b634e3476f8"
  fn: "wormholeCoreBridge()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "verify"
  source: "0x0a59c1d585053ebbc74ba43bc0e6891522a92e22"
  file: "src/bridging/wormhole/WormholeBridge.sol"
  line: 77
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = wormholeCoreBridge.parseAndVerifyVM(_vaa);"
  says: "the bridge has the core bridge verify the message"
  for: [what, evidence-1, justification]
- id: "relayer"
  source: "0x0a59c1d585053ebbc74ba43bc0e6891522a92e22"
  file: "src/bridging/wormhole/WormholeBridge.sol"
  line: 89
  has: "require(trustedRelayers[msg.sender], \"Unauthorized relayer.\");"
  says: "only a trusted relayer may hand it in"
  for: [what, evidence-1]
- id: "mint"
  source: "0x0a59c1d585053ebbc74ba43bc0e6891522a92e22"
  file: "src/bridging/wormhole/WormholeBridge.sol"
  line: 104
  has: "IUSX(usx).mint(toAddress, amount);"
  says: "the tokens go to the address named in the message"
  for: [what, evidence-1, justification]
- id: "relayer-on"
  call: "0x4800c8d6ba7176f084004c0294320b634e3476f8"
  fn: "trustedRelayers(address)(bool)"
  args: ["0x181a9ffe1506339e0954ee74447480cc0a9aff4d"]
  is: true
  says: "0x181a9ffe is a trusted relayer"
  for: [what, notes, evidence-1]
- id: "relayer-key"
  nonce: "0x181a9ffe1506339e0954ee74447480cc0a9aff4d"
  min: 1
  says: "that relayer has sent transactions, so its public key is on chain"
  for: [what, notes]
- id: "mint-open"
  call: "0x89718f712da063bac92cac3468f109db852b05ff"
  fn: "mint(address,uint256)()"
  args: ["0x000000000000000000000000000000000000beef", "1000000"]
  from: "0x4800c8d6ba7176f084004c0294320b634e3476f8"
  is: []
  says: "USX mints when this bridge asks"
  for: [what, evidence-1]
- id: "core-impl"
  storage: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  says: "the core bridge runs implementation 0x3c3d457f"
  for: [evidence-2, notes]
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core bridge recovers each guardian signature with ecrecover"
  for: [what, evidence-2, justification]
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: 13
  says: "a message needs 13 of 19 guardian signatures"
  for: [what, evidence-2]
- id: "set-now"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: 8
  says: "guardian set 8 is current at the block"
  for: [evidence-3, notes]
- id: "set-before"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  at: 26600000
  is: 7
  says: "set 7 was current 100,000 blocks earlier, so the guardians still sign and replace their set"
  for: [evidence-3, justification]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [evidence-3, justification, action]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [evidence-3, notes]
- id: "relayer-set-ok"
  call: "0x4800c8d6ba7176f084004c0294320b634e3476f8"
  data: "0x5bea9a27000000000000000000000000181a9ffe1506339e0954ee74447480cc0a9aff4d0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x30848e3801317d91ed6aad4c67afc5fb81b02d68"
  is: "0x"
  says: "the owner's manageTrustedRelayers call passes, so the owner can remove the relayers"
  for: [justification, action]
- id: "relayer-set-no"
  call: "0x4800c8d6ba7176f084004c0294320b634e3476f8"
  data: "0x5bea9a27000000000000000000000000181a9ffe1506339e0954ee74447480cc0a9aff4d0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "Ownable: caller is not the owner"
  says: "another account's manageTrustedRelayers reverts"
  for: [justification]
- id: "do-upgrade"
  call: "0x4800c8d6ba7176f084004c0294320b634e3476f8"
  data: "0x3659cfe60000000000000000000000000a59c1d585053ebbc74ba43bc0e6891522a92e22"
  from: "0x30848e3801317d91ed6aad4c67afc5fb81b02d68"
  is: "0x"
  says: "an upgrade passes when 0x3084…2d68 calls it"
  for: [justification, action, notes, upgradeable]
- id: "do-upgrade-other"
  call: "0x4800c8d6ba7176f084004c0294320b634e3476f8"
  data: "0x3659cfe60000000000000000000000000a59c1d585053ebbc74ba43bc0e6891522a92e22"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes, upgradeable]
- id: "upgrade"
  source: "0x0a59c1d585053ebbc74ba43bc0e6891522a92e22"
  file: "src/bridging/wormhole/WormholeBridge.sol"
  line: 52
  has: "function _authorizeUpgrade(address) internal override onlyOwner { }"
  says: "the implementation authorizes upgrades by its owner"
  for: [upgradeable, admin]
- id: "admin-owner"
  call: "0x4800c8d6ba7176f084004c0294320b634e3476f8"
  fn: "owner()(address)"
  is: "0x30848e3801317d91ed6aad4c67afc5fb81b02d68"
  says: "the proxy owner can authorize an upgrade"
  for: [upgradeable, admin]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verified source shows processMessage minting the message's amount to the address it names behind a trusted relayer, the bridge's mint call mints, and only the owner's relayer-management and upgrade calls pass"
  claims: "54052cc392cfae540def0a14001e507a3479afc728ccced97f1867edbd0dfddf"
related:
- wormhole-98f3c9e6-guardian-signatures
- wormholebridge-4800c8d6-rotate-signer-before-migrating
---

## What happens

This bridge mints USX, a dollar token, when one of its relayers hands in a Wormhole message. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys and a relayer's key can mint any amount.

## Evidence

- [processMessage](https://etherscan.io/address/0x0a59c1d585053ebbc74ba43bc0e6891522a92e22#code) has Wormhole's core bridge verify a message from a trusted [relayer](https://etherscan.io/address/0x181a9ffe1506339e0954ee74447480cc0a9aff4d), then mints [USX](https://etherscan.io/token/0x89718f712da063bac92cac3468f109db852b05ff) to the address it names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

processMessage calls wormholeCoreBridge.parseAndVerifyVM, requires a trusted emitter and a trusted relayer as sender, and calls mint on USX with the message's amount. A relayer is a plain account whose public key is on chain, so its key falls to the same attacker. USX still accepts mints from this bridge at the block. The core bridge's address is set by the initializer, so no call switches the consumer to another verifier. The owner can remove a relayer by one manageTrustedRelayers call (which stops the flow but changes no check) and upgrade the bridge; only the owner's calls pass. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation plus the owner's upgrade, several parties acting; no consumer-side change removes the check. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card).

### Checks

- eth_getCode at block 26,700,000: 177 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x0a59c1d585053ebbc74ba43bc0e6891522a92e22
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x30848e3801317d91ed6aad4c67afc5fb81b02d68
- the verified source of 0x0a59c1d585053ebbc74ba43bc0e6891522a92e22 can upgrade: _authorizeUpgrade in WormholeBridge does not always revert
- Sourcify for 0x4800c8d6ba7176f084004c0294320b634e3476f8: verified, name ERC1967Proxy
- Sourcify for 0x0a59c1d585053ebbc74ba43bc0e6891522a92e22: verified, name WormholeBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the relayer check stopping a forger: the relayer's key is ECDSA too.
- Ruled out: a balance-move simulation of the forged mint: processMessage needs a trusted relayer as sender, a trusted emitter and a fresh message hash, and the trustedRelayers mapping's storage slot does not surface in the implementation's layout, so the mint proof is the verified source (mint to the address the message names, its amount and no cap) beside the check that the bridge's mint call mints.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the relayer-management and upgrade gates read at the block (only the owner's calls pass); MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation plus the owner's upgrade).
