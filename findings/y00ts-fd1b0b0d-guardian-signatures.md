---
id: y00ts-fd1b0b0d-guardian-signatures
format: 2
title: "y00ts NFTs can be minted on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures mint y00ts still held elsewhere; the owner can upgrade, the guardians can change keys."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfd1b0b0dfa524e1fd42e7d51155a663c581bbd50"
  name: "y00ts"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfd1b0b0dfa524e1fd42e7d51155a663c581bbd50#code
  proxy_of: "0x0a178f86e06929ea4960b9cb2b6427bb82ce1981"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa45d808eafde8b8e6b6b078fd246e28ad13030e8"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Prepare an upgrade to a post-quantum check, and switch minting off until Wormhole's guardians hold post-quantum keys."
evidence_level: source
checks:
- id: "core-code"
  bytecode: "0x0a178f86e06929ea4960b9cb2b6427bb82ce1981"
  has: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the code embeds Wormhole's core bridge as its verifier"
  for: [what, evidence-1]
- id: "verify"
  source: "0x0a178f86e06929ea4960b9cb2b6427bb82ce1981"
  file: "src/nft/y00tsV3.sol"
  line: 211
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = _wormhole.parseAndVerifyVM("
  says: "minting has the core bridge verify the message"
  for: [what, evidence-1, justification]
- id: "mint"
  source: "0x0a178f86e06929ea4960b9cb2b6427bb82ce1981"
  file: "src/nft/y00tsV3.sol"
  line: 145
  has: "_safeMint(evmRecipient, tokenId);"
  says: "the NFT goes to the recipient named in the message"
  for: [what, evidence-1, justification]
- id: "real-pay"
  logs: "0xfd1b0b0dfa524e1fd42e7d51155a663c581bbd50"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000"]
  from: 26421352
  to: 26421352
  min: 1
  says: "a real message minted an NFT here"
  for: [evidence-1, notes]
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
- id: "do-upgrade"
  call: "0xfd1b0b0dfa524e1fd42e7d51155a663c581bbd50"
  data: "0x3659cfe60000000000000000000000000a178f86e06929ea4960b9cb2b6427bb82ce1981"
  from: "0xa45d808eafde8b8e6b6b078fd246e28ad13030e8"
  is: "0x"
  says: "an upgrade passes when 0xa45d…30e8 calls it"
  for: [justification, action, notes, upgradeable]
- id: "do-upgrade-other"
  call: "0xfd1b0b0dfa524e1fd42e7d51155a663c581bbd50"
  data: "0x3659cfe60000000000000000000000000a178f86e06929ea4960b9cb2b6427bb82ce1981"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes, upgradeable]
- id: "upgrade"
  source: "0x0a178f86e06929ea4960b9cb2b6427bb82ce1981"
  file: "src/nft/y00tsV3.sol"
  line: 108
  has: "function _authorizeUpgrade(address) internal override onlyOwner {}"
  says: "only the owner can upgrade the implementation"
  for: [upgradeable]
- id: "owner"
  call: "0xfd1b0b0dfa524e1fd42e7d51155a663c581bbd50"
  fn: "owner()(address)"
  is: "0xa45d808eafde8b8e6b6b078fd246e28ad13030e8"
  says: "the owner that can upgrade"
  for: [admin]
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
  note: "tools/verify_card.py, another model, from --prepare: the mint path is source checked with a real mint behind it, the core bridge is an immutable in the code, and a forged mint reaches only the y00ts not on Ethereum, each once"
  claims: "e79e66872d8d0fae8ed910d67c3a4b74c48c351d9148243cd5bae9d6ab83f757"
related:
- wormhole-98f3c9e6-guardian-signatures
- y00ts-fd1b0b0d-rotate-signer-before-migrating
---

## What happens

The y00ts collection mints an NFT here when a Wormhole message says it left Polygon or Solana. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can mint any y00t that is not on Ethereum, to itself.

## Evidence

- [receiveAndMint](https://etherscan.io/address/0x0a178f86e06929ea4960b9cb2b6427bb82ce1981#code) has Wormhole's core bridge verify a message, then mints the NFT to the recipient the message names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

receiveAndMint and receiveAndMintBatch call _verifyMintMessage, which has the immutable core bridge verify the message and accepts two emitters, on Polygon and Solana. An NFT already minted here can't be minted again. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). The core bridge is an immutable in the code, so no call switches the consumer to another verifier, and the collection has no pause in its code. Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation, several parties acting; by the ruling on live signers, the signers are Wormhole's guardians, whose governance can change both the keys and, through the core, the verification. A forged mint reaches only the y00ts not on Ethereum, each once.

### Checks

- eth_getCode at block 26,700,000: 209 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x0a178f86e06929ea4960b9cb2b6427bb82ce1981
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xa45d808eafde8b8e6b6b078fd246e28ad13030e8
- the verified source of 0x0a178f86e06929ea4960b9cb2b6427bb82ce1981 can upgrade: _authorizeUpgrade in y00ts does not always revert
- Sourcify for 0xfd1b0b0dfa524e1fd42e7d51155a663c581bbd50: verified, name ERC1967Proxy
- Sourcify for 0x0a178f86e06929ea4960b9cb2b6427bb82ce1981: verified, name y00ts
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: NFTs already on Ethereum being taken: a token ID mints once.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; MEDIUM kept (exposure rubric, step 3).
