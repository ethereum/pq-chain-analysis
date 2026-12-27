---
id: nftbridgeimplementation-6ffd7ede-guardian-signatures
format: 2
title: Wormhole's NFT bridge releases NFTs on keys a quantum computer could forge
status: confirmed
severity: HIGH
justification: "Forged guardian keys release every locked NFT; only 13 of the 19 guardians together can sign the fix."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x6ffd7ede62328b3af38fcd61461bbfc52f5651fe"
  name: "NFTBridgeImplementation"
  project: wormhole
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6ffd7ede62328b3af38fcd61461bbfc52f5651fe#code
  proxy_of: "0x3e41904b3766f4cceb145cc53d75feb61722a96c"
  copies: 1
  family:
  upgradeable: 'yes'
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the guardians move to post-quantum signatures and upgrade the core bridge and this NFT bridge to check them.
evidence_level: source
checks:
- id: core
  call: '0x6ffd7ede62328b3af38fcd61461bbfc52f5651fe'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the NFT bridge verifies messages with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: verify
  source: '0x3e41904b3766f4cceb145cc53d75feb61722a96c'
  file: NFTBridge.sol
  line: 106
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = wormhole().parseAndVerifyVM(encodedVm);
  says: completing a transfer starts by verifying the guardian-signed message
  for:
  - what
  - evidence-1
- id: pay
  source: '0x3e41904b3766f4cceb145cc53d75feb61722a96c'
  file: NFTBridge.sol
  line: 147
  has: transferToken.safeTransferFrom(address(this), transferRecipient, transfer.tokenID);
  says: the bridge then releases the NFT named in the message to its recipient
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: upgrade
  source: '0x3e41904b3766f4cceb145cc53d75feb61722a96c'
  file: NFTBridgeGovernance.sol
  line: 41
  has: function upgrade(bytes memory encodedVM) public {
  says: the NFT bridge is upgraded only by a guardian-signed governance message
  for:
  - upgradeable
  - action
  - justification
  - evidence-3
  - notes
- id: sdk
  ref: https://github.com/wormhole-foundation/wormhole-sdk-ts/blob/9008e5cd24262c34a5884fbc9c47621901d29691/core/base/src/constants/contracts/nftBridge.ts
  says: Wormhole's own SDK lists this address as the Ethereum NFT bridge
  for:
  - project
- id: "fix-quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: "13"
  says: "any message that changes the check needs 13 of the 19 guardians"
  for:
  - justification
  - notes
- id: "fix-current-set"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "getCurrentGuardianSetIndex()"
  says: "a governance message counts only when the current guardians signed it"
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: core, verify, ecdsa and quorum show transfers verified on ECDSA guardian signatures; pay shows the payout; upgrade shows upgrades also run on guardian messages"
  claims: "db1c07c7798d16b82bde2f10cbe51881676853bead188f9e4b272a891992e42a"
- who: "skylenet:T-01a260d3-894a-76fa-a9ed-77ecb5df83c6, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: completeTransfer verifies the VAA at the core bridge, which recovers guardian ECDSA signatures and needs a quorum, releases the NFT, and upgrades only on a guardian governance VAA; no other card covers this address."
  claims: "b3ac375906b4fc6237f185a8b39e3fd6fbd8305fd37933920bc85720d0c5caa9"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 7 checks re-ran ok at block 26,598,000 (1 written-record check skipped): completeTransfer releases NFTs on the core bridge guardian ECDSA quorum; upgrade only on a guardian governance VAA, 13 of 19"
  claims: "27428e69aefb3fecf269c295dbc864227cdfbaf23f6fff538d35be5b37dd1f72"
related:
- wormhole-98f3c9e6-guardian-signatures
- bridgeimplementation-3ee18b22-guardian-signatures
---

## What happens

Wormhole's NFT bridge holds the NFTs users send from Ethereum and releases them when a transfer message is signed with ECDSA by a quorum of Wormhole's guardians. A quantum attacker who derives a quorum of guardian keys can sign transfers that release them.

## Evidence

- Transfers are verified by the [core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b), which [recovers each guardian signature](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) with ECDSA.
- [completeTransfer](https://etherscan.io/address/0x3e41904b3766f4cceb145cc53d75feb61722a96c#code) then sends the NFT named in the message to its recipient.
- The bridge is [upgraded](https://etherscan.io/address/0x3e41904b3766f4cceb145cc53d75feb61722a96c#code) only by a governance message the same guardians sign.

## Reviewer notes

### Mechanism

completeTransfer calls _completeTransfer (line 105): wormhole().parseAndVerifyVM on the VAA, an emitter check against the registered NFT bridge of the source chain, replay protection, then for an NFT native to Ethereum safeTransferFrom from the bridge to the recipient (line 147); wrapped NFTs are minted. The core bridge recovers each guardian signature with ecrecover against the current guardian set and needs a quorum. NFTBridgeGovernance.upgrade runs on governance VAAs signed by the same set, so a forged quorum can also replace this contract's code. The fix has no path outside that quorum: the guardians must rotate to post-quantum keys and sign the upgrade.

### Checks

- eth_getCode at block 26,598,000: 680 bytes
- EIP-1967 implementation slot at block 26,598,000: 0x3e41904b3766f4cceb145cc53d75feb61722a96c
- EIP-1967 admin slot empty; upgrade(bytes) in NFTBridgeGovernance runs only on a guardian governance VAA (check upgrade); upgradeable yes
- Sourcify/Blockscout for 0x6ffd7ede62328b3af38fcd61461bbfc52f5651fe: verified, name NFTBridgeEntrypoint
- Sourcify/Blockscout for 0x3e41904b3766f4cceb145cc53d75feb61722a96c: verified, name NFTBridgeImplementation
- value at block 26,598,000: 0.00 ETH + 0 priced tokens = $0
- Value: the header's $0 counts ETH and priced tokens; NFTs held are not priced or counted.
- Header facts: the EIP-1967 admin slot is empty; the upgrade is the governance function, backed by the upgrade check.
- Rated HIGH (step 3; the owner's census session, 2026-12-26): only a message signed by 13 of the 19 independent guardians can fix it, and more than ten is many.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: checked at block 26,598,000 and moved to findings.
- 2026-12-26: MEDIUM to HIGH (the owner's census session, 2026-12-26): only 13 of the 19 guardians together can sign the fix.
