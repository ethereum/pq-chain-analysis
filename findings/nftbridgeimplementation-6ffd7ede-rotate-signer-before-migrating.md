---
id: nftbridgeimplementation-6ffd7ede-rotate-signer-before-migrating
format: 2
title: Wormhole NFT bridge stops releasing NFTs if seven guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, users' NFTs lock for good; only the guardians can change the keys first."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x6ffd7ede62328b3af38fcd61461bbfc52f5651fe'
  name: NFTBridgeImplementation
  project: wormhole
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x6ffd7ede62328b3af38fcd61461bbfc52f5651fe#code
  proxy_of: '0x3e41904b3766f4cceb145cc53d75feb61722a96c'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: third-party
action: Install a new Wormhole guardian set, signed by 13 guardians, before any guardian's account takes real code.
evidence_level: source
checks:
- id: core
  call: '0x6ffd7ede62328b3af38fcd61461bbfc52f5651fe'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the NFT bridge's verifier is the Wormhole core
  for:
  - what
  - evidence-1
- id: verify
  source: '0x3e41904b3766f4cceb145cc53d75feb61722a96c'
  file: NFTBridge.sol
  line: 106
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = wormhole().parseAndVerifyVM(encodedVm);
  says: a transfer message is acted on only after the Wormhole core verifies it
  for:
  - what
  - evidence-1
- id: pay
  source: '0x3e41904b3766f4cceb145cc53d75feb61722a96c'
  file: NFTBridge.sol
  line: 147
  has: transferToken.safeTransferFrom(address(this), transferRecipient, transfer.tokenID);
  says: a verified transfer of an Ethereum NFT releases it from the bridge
  for:
  - what
  - evidence-1
- id: upgrade
  source: '0x3e41904b3766f4cceb145cc53d75feb61722a96c'
  file: /contracts/nft/NFTBridgeGovernance.sol
  lines:
  - 41
  - 44
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = verifyGovernanceVM(encodedVM);
  says: an upgrade runs only on a verified governance message
  for:
  - what
  - evidence-2
  - upgradeable
- id: gov-verify
  source: '0x3e41904b3766f4cceb145cc53d75feb61722a96c'
  file: /contracts/nft/NFTBridgeGovernance.sol
  line: 78
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = wormhole().parseAndVerifyVM(encodedVM);
  says: governance messages are verified by the same guardian signatures
  for:
  - what
  - evidence-2
- id: sdk
  ref: https://github.com/wormhole-foundation/wormhole-sdk-ts/blob/9008e5cd24262c34a5884fbc9c47621901d29691/core/base/src/constants/contracts/nftBridge.ts
  says: Wormhole's own SDK lists this address as the Ethereum NFT bridge
  for:
  - project
- id: project-source
  source: '0x3e41904b3766f4cceb145cc53d75feb61722a96c'
  file: /contracts/nft/NFTBridge.sol
  line: 158
  has: '"Wormhole Bridged Solana-NFT"'
  says: the implementation's verified source names the NFTs it mints Wormhole bridged NFTs
  for:
  - project
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the Wormhole core recovers each guardian signature with ecrecover and compares it with the guardian at its index
  for:
  - what
  - justification
  - evidence-1
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: 19 guardians need 13 signatures
  for:
  - what
  - justification
  - evidence-1
  - action
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: the current guardian set is set 8
  for:
  - what
  - action
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: a new guardian set is installed only from a governance message
  for:
  - justification
  - action
  - evidence-2
- id: current-only
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 197
  - 199
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: a governance message must be signed by the current guardian set
  for:
  - justification
  - action
  - evidence-2
- id: set8tx
  tx: '0x52e03cb81a19a89e816e383eaf228d664c80080cd172815fbac234af2ba50ebc'
  to: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  ok: true
  says: set 8 was installed by a submitNewGuardianSet in block 26,653,327 sent by an account that is not a guardian
  for:
  - justification
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account vouches in the same transaction
  for:
  - what
  - justification
sources:
- who: skylenet:T-01a28e35-9d4c-7749-beea-2f6fe8802d31, Anthropic Claude
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NFTBridge.sol 106), pay (147) and upgrade only by governance VAA (NFTBridgeGovernance.sol 41-44, 78) settle it"
  claims: "c8a4cf756b6a4aca7a7d755fd3e0ea05ef0c3e47d27c1a3379e5fb65696b6acb"
- who: "CPerezz:lead-01a252b1.TeamNames4199, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the bridge checks re-run ok, and the project claim (wormhole) is now backed by a re-run source check naming Wormhole bridged NFTs in the verified implementation, not only the prior ref. No other finding here covers this issue (PQ-5 differs)."
  claims: "78f89e6bf702412a6a058b1385f8cbd2149b927417232df439f145aeb1ef463e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; only Wormhole's guardians, who govern this contract by signature, can change their set or upgrade it in time. The checks were re-read at the card's block."
  claims: "ab29365902b3c4e72d61dfcd8bbd81b74faac8e3b9deb06128cd2b29f7566f7b"
related:
- nftbridgeimplementation-6ffd7ede-guardian-signatures
- implementation-98f3c9e6-rotate-signer-before-migrating
---

## What happens

Wormhole's NFT bridge releases or mints an NFT only after the Wormhole core verifies 13 of 19 guardians' ECDSA signatures; relayers or users submit them. A guardian with real code recovers nothing there, and the bridge's upgrades need the same signatures, so seven such guardians lock its NFTs.

## Evidence

- [completeTransfer](https://etherscan.io/address/0x3e41904b3766f4cceb145cc53d75feb61722a96c#code) releases an NFT only after the [Wormhole core](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b) verifies 13 of the 19 guardians' ECDSA signatures.
- [upgrade](https://etherscan.io/address/0x3e41904b3766f4cceb145cc53d75feb61722a96c#code) takes only a governance message the current guardians sign; [set 8](https://etherscan.io/tx/0x52e03cb81a19a89e816e383eaf228d664c80080cd172815fbac234af2ba50ebc) was sent by a relayer.

## Reviewer notes

### Mechanism

completeTransfer runs _completeTransfer (NFTBridge.sol 105-106): the Wormhole core verifies the message and the bridge reverts on an invalid one; an Ethereum-native NFT is released from the bridge (147), a wrapped one minted. The core needs 13 of the 19 guardians of set 8, each signature recovered with ecrecover to the guardian at its index (Messages.sol 93), with no code branch. upgrade (NFTBridgeGovernance.sol 41-44) and registerChain take only a governance message verified the same way (78). New guardian sets need the current set's signatures (Governance.sol 79, 197-199). None of these restrict the sender: relayers deliver what guardians signed off chain, so a guardian's code never runs in that transaction to vouch. With seven of 19 holding real code, 12 remain, below 13, and no transfer, set change or upgrade passes again.

### Checks

- eth_getCode at block 26,660,000: 680 bytes
- EIP-1967 implementation slot at block 26,660,000: 0x3e41904b3766f4cceb145cc53d75feb61722a96c
- EIP-1967 admin slot empty and upgradeable is yes, by the upgrade path the checks cite
- Sourcify/Blockscout/Routescan for 0x6ffd7ede62328b3af38fcd61461bbfc52f5651fe: verified, name NFTBridgeEntrypoint
- Sourcify/Blockscout/Routescan for 0x3e41904b3766f4cceb145cc53d75feb61722a96c: verified, name NFTBridgeImplementation
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The proxy's EIP-1967 admin slot is empty; upgrades run only through a signed governance message.
- Not read: which NFTs the bridge holds at the block; value is $0 by the token price list.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed for the bridge-consumer discovery task, as a rotate notice the amended EIP-8151 does not cover (relayers submit).
- 2026-12-22: team name backed by a re-run check (#4199).
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; only Wormhole's guardians, who govern this contract by signature, can change their set or upgrade it in time.
