---
id: degodsv2-8821bee2-rotate-signer-before-migrating
format: 2
title: "DeGods sent from Solana never arrive if seven Wormhole guardians take real code"
status: confirmed
severity: CRITICAL
justification: "If seven guardians' accounts take real code, NFTs on their way here are stuck for good: its owner can no longer act."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x8821bee2ba0df28761afff119d66390d594cd280'
  name: DeGodsV2
  project: degods
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x8821bee2ba0df28761afff119d66390d594cd280#code
  proxy_of: '0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e'
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x28b23effa8c23e8e402e3f8516f544e6567c41f5'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: third-party
action: "Tell holders not to bridge DeGods here, and have Wormhole's guardians rotate before seven of their accounts take real code."
evidence_level: source
checks:
- id: core
  bytecode: '0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e'
  has: 98f3c9e6e3face36baad05fe09d375ef1464288b
  says: the implementation embeds Wormhole's core bridge as its verifier
  for:
  - what
  - evidence-1
  - evidence-2
- id: verify
  source: '0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e'
  file: src/nft/BaseWormholeBridgedNft.sol
  line: 140
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = _wormhole.parseAndVerifyVM(
  says: receiveAndMint starts by having the core bridge verify the message's guardian signatures
  for:
  - what
  - evidence-1
- id: mint
  source: '0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e'
  file: src/nft/BaseWormholeBridgedNft.sol
  line: 154
  has: _safeMint(evmRecipient, tokenId);
  says: the collection mints the token ID in the message to the recipient in the message
  for:
  - what
  - evidence-1
- id: emitter-chain
  source: '0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e'
  file: src/nft/BaseWormholeBridgedNft.sol
  line: 145
  has: if (vm.emitterChainId != SOURCE_CHAIN_ID) revert WrongEmitterChainId();
  says: the message must come from the source chain
  for:
  - what
- id: upgrade
  source: '0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e'
  file: src/nft/BaseWormholeBridgedNft.sol
  line: 94
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can replace the collection's code
  for:
  - evidence-2
  - upgradeable
  - action
- id: owner
  call: '0x8821bee2ba0df28761afff119d66390d594cd280'
  fn: owner()(address)
  is: '0x28b23effa8c23e8e402e3f8516f544e6567c41f5'
  says: the owner is the Safe 0x28b23eff
  for:
  - evidence-2
  - action
- id: project
  source: '0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e'
  file: src/nft/DeGods.sol
  line: 8
  has: contract DeGods is BaseWormholeBridgedNft {
  says: the verified source names DeGods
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
- id: actor-threshold
  call: "0x28b23effa8c23e8e402e3f8516f544e6567c41f5"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the owner is a Safe that acts on 2 of its owners' approvals"
  for: [what, justification, evidence-2, action, notes, upgradeable]
- id: actor-owners
  call: "0x28b23effa8c23e8e402e3f8516f544e6567c41f5"
  fn: "getOwners()(address[])"
  is: ["0x45e772b51d39d33cc1a8469d5e6067e3f551b056", "0x6e596823a8c9c48eb6fa4ab2208f34b97453a327"]
  says: "the Safe has 2 owners"
  for: [what, justification, evidence-2, action, notes, upgradeable]
- id: inner-threshold
  call: "0x6e596823a8c9c48eb6fa4ab2208f34b97453a327"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "one of the two is itself a Safe that needs five approvals"
  for: [what, justification, evidence-2, action, notes, upgradeable]
- id: inner-owners
  call: "0x6e596823a8c9c48eb6fa4ab2208f34b97453a327"
  fn: "getOwners()(address[])"
  is: ["0x54735df6f6394a5a57eab5009d0781ac8743455c", "0x0d8419e80f437da92d73cb52a8a2eb63369ea57d", "0xe7c6364f793ffb550ebb63936e5c3fd342010622", "0x37d7940ff064647acadde7a2256486e6490e04b5", "0x000000000000000000000000000000000000dead"]
  says: "that Safe has five owners, one of them the burn address, so it can never act"
  for: [what, justification, evidence-2, action, notes, upgradeable]
- id: owner-modules
  call: "0x28b23effa8c23e8e402e3f8516f544e6567c41f5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "the owner Safe has no module that could act for it"
  for: [what, justification, evidence-2, action, notes, upgradeable]
- id: inner-modules
  call: "0x6e596823a8c9c48eb6fa4ab2208f34b97453a327"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "the inner Safe has no module either"
  for: [what, justification, evidence-2, action, notes, upgradeable]
- id: owner-guard
  storage: "0x28b23effa8c23e8e402e3f8516f544e6567c41f5"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the owner Safe has no guard"
  for: [notes]
sources:
- who: skylenet:T-01a28e35-9d4c-7749-beea-2f6fe8802d31, Anthropic Claude
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable Wormhole core, quorum(19) = 13, current-set-only rotation, and owner Safe 2 of 2 whose inner Safe needs 5 of 5 with 0x...dead and no modules settle it."
  claims: "641a750572964c5e30e6729f4d6585ddeb0a254405a61f572845b3b231ab265e"
related:
- degodsv2-8821bee2-guardian-signatures
- implementation-98f3c9e6-rotate-signer-before-migrating
---

## What happens

This DeGods collection mints an NFT bridged from Solana only when 13 of Wormhole's 19 guardians signed the transfer with ECDSA. Once seven guardians' accounts take real code, no bridged NFT arrives. Its verifier is fixed, and its owner Safe can't upgrade it: one approval it needs is out of reach.

## Evidence

- [receiveAndMint](https://etherscan.io/address/0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e#code) mints only after the Wormhole core verifies 13 of 19 guardians' ECDSA signatures.
- The [verifier](https://etherscan.io/address/0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e#code) is an immutable. The [owner](https://etherscan.io/address/0x28b23effa8c23e8e402e3f8516f544e6567c41f5#readProxyContract) needs both its owners, and one is a Safe that needs the burn address.

## Reviewer notes

### Mechanism

receiveAndMint (BaseWormholeBridgedNft.sol 139-165) has the immutable Wormhole core verify the message (140), requires Solana and the collection's emitter (145-147) and mints the token to the recipient (154). The core needs 13 of the 19 guardians of set 8 (Messages.sol 93) with no code branch, and new guardian sets need the current set (Governance.sol 79, 197-199). Relayers or holders submit, so a guardian's code never runs to vouch. Only the owner Safe 0x28b23eff can upgrade (94). It needs both of its owners, and one, 0x6e596823, is a Safe that needs all five of its own, the burn address 0x…dead among them. Neither has a module, so no upgrade can pass. Seven guardians with code leave 12, below 13: NFTs sent from Solana are never minted. No update path is left, and people who did nothing lose NFTs: CRITICAL.

### Checks

- eth_getCode at block 26,660,000: 209 bytes
- EIP-1967 implementation slot at block 26,660,000: 0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,660,000: 0x28b23effa8c23e8e402e3f8516f544e6567c41f5
- the verified source of 0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e can upgrade: _authorizeUpgrade in BaseWormholeBridgedNft does not always revert
- Sourcify/Blockscout/Routescan for 0x8821bee2ba0df28761afff119d66390d594cd280: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e: verified, name DeGodsV2
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The code can upgrade, but nobody can send the upgrade; no function replaces the verifier.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed for the bridge-consumer discovery task, as a rotate notice the amended EIP-8151 does not cover (relayers submit).
- 2026-12-28: INFORMATIONAL to HIGH: NFTs already sent need the guardians' signatures, and only an upgrade frees them (the census's rule on #6055, #6070).
- 2026-12-29: re-rated from HIGH to CRITICAL: its owner Safe needs a Safe that needs the burn address, so nobody can upgrade it (#6034).
