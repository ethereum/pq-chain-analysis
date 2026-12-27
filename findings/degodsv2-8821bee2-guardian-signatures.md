---
id: degodsv2-8821bee2-guardian-signatures
format: 2
title: DeGods' Ethereum collection mints NFTs on forgeable Wormhole guardian keys
status: confirmed
severity: MEDIUM
justification: A forged bridge message mints any DeGods token not yet on Ethereum; the fix is the owner Safe's upgrade.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-14
block: 26627000
contract:
  address: "0x8821bee2ba0df28761afff119d66390d594cd280"
  name: "DeGodsV2"
  project: degods
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8821bee2ba0df28761afff119d66390d594cd280#code
  proxy_of: "0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x28b23effa8c23e8e402e3f8516f544e6567c41f5"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the collection to check bridge messages with a post-quantum verifier, or stop minting from bridge messages.
evidence_level: source
checks:
- id: core
  bytecode: '0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e'
  has: 98f3c9e6e3face36baad05fe09d375ef1464288b
  says: the implementation embeds Wormhole's core bridge as its verifier
  for:
  - what
  - evidence-1
- id: verify
  source: '0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e'
  file: src/nft/BaseWormholeBridgedNft.sol
  line: 140
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = _wormhole.parseAndVerifyVM(
  says: receiveAndMint starts by having the core bridge verify the message's guardian signatures
  for:
  - what
  - evidence-1
  - justification
- id: emitter-chain
  source: '0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e'
  file: src/nft/BaseWormholeBridgedNft.sol
  line: 145
  has: if (vm.emitterChainId != SOURCE_CHAIN_ID) revert WrongEmitterChainId();
  says: the message must come from the source chain
  for:
  - notes
- id: emitter
  source: '0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e'
  file: src/nft/BaseWormholeBridgedNft.sol
  line: 147
  has: if (vm.emitterAddress != _emitterAddress) revert WrongEmitterAddress();
  says: the message must come from the collection's fixed emitter, an address a forger can sign as
  for:
  - notes
- id: mint
  source: '0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e'
  file: src/nft/BaseWormholeBridgedNft.sol
  line: 154
  has: _safeMint(evmRecipient, tokenId);
  says: the collection mints the token ID in the message to the recipient in the message
  for:
  - what
  - evidence-2
  - justification
- id: unminted
  call: '0x8821bee2ba0df28761afff119d66390d594cd280'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  reverts_with: 'ERC721: invalid token ID'
  says: token 1 is not minted on Ethereum, so a forged message could mint it
  for:
  - what
  - evidence-2
  - justification
- id: name
  call: '0x8821bee2ba0df28761afff119d66390d594cd280'
  fn: name()(string)
  is: DeGods
  says: the collection is DeGods
  for:
  - what
- id: project
  source: '0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e'
  file: src/nft/DeGods.sol
  line: 8
  has: contract DeGods is BaseWormholeBridgedNft {
  says: the verified source names DeGods
  for:
  - project
- id: upgrade
  source: '0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e'
  file: src/nft/BaseWormholeBridgedNft.sol
  line: 94
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can replace the collection's code
  for:
  - action
  - justification
  - evidence-3
  - notes
- id: owner
  call: '0x8821bee2ba0df28761afff119d66390d594cd280'
  fn: owner()(address)
  is: '0x28b23effa8c23e8e402e3f8516f544e6567c41f5'
  says: the owner is the Safe 0x28b23eff
  for:
  - evidence-3
  - notes
- id: threshold
  call: '0x28b23effa8c23e8e402e3f8516f544e6567c41f5'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs two signatures
  for:
  - evidence-3
  - notes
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
- id: core-impl
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  says: the core bridge runs implementation 0x3c3d457f
  for:
  - evidence-1
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: a message needs 13 of the 19 guardians
  for:
  - what
  - evidence-1
- id: solana-burns
  ref: https://github.com/softstack/Smart-Contract-Security-Audits/blob/b828cf4a23b1bd57c9e65ad8fb7587c37d5e0709/DeGods/DustLabs_DeBridge_Security_Assessment_25032023.pdf
  says: "the audit of the team's Solana bridge program (pages 13-14): it burns the NFT, then sends the message that mints it here"
  for: [what, notes]
sources:
- who: "skylenet:T-01a27399-ba69-7178-b9dc-3cdc48becc09"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveAndMint verifies the VAA (140), checks Solana emitter (145, 147) and mints the payload token ID to its recipient (154); token 1 is unminted; a 2-of-n Safe can upgrade"
  claims: "52d9f126606ab430f1780b64b42603a20508dbdb36c9941855a311e951b68415"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveAndMint trusts the guardians' message alone and mints its ID to its recipient; the Solana side burns first, so a forged mint strands the holder. MEDIUM: the owner Safe can upgrade."
  claims: "688b8065edcb3b7ea6aa726ec60b5b3c218de50700b2997a9e8946d0b9eb6f32"
related:
- wormhole-98f3c9e6-guardian-signatures
---

## What happens

This collection mints an NFT when a bridge message from Solana, signed with ECDSA by 13 of Wormhole's 19 guardians, names its ID and recipient. A quantum attacker with 13 guardian keys can mint any DeGods not yet here. Its real holder, whose NFT the bridge burns on Solana, can then never get it here.

## Evidence

- [receiveAndMint](https://etherscan.io/address/0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e#code) has the [core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b), which [recovers guardian signatures](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) with ECDSA, verify the message.
- It then mints the token ID in the message to its recipient; [DeGods](https://etherscan.io/address/0x8821bee2ba0df28761afff119d66390d594cd280) token 1, for one, is not minted on Ethereum.
- The collection's code is replaced by its owner, a [two-signature Safe](https://etherscan.io/address/0x28b23effa8c23e8e402e3f8516f544e6567c41f5).

## Reviewer notes

### Mechanism

receiveAndMint (BaseWormholeBridgedNft.sol 139-165) is permissionless. It calls parseAndVerifyVM on the core bridge (140), an immutable, requires emitter chain 1, Solana (145, constant at 29), and the collection's immutable Solana emitter (147), marks the message hash claimed (149-151), and mints the payload's token ID to the payload's recipient (153-154). A forger signs a message as that emitter and mints any ID not yet minted on Ethereum, a copy of a token whose original sits on Solana. A real transfer of that ID then fails: the team's Solana program burns the NFT first (burn_and_send) and only then sends the message, and an existing ID cannot be minted again here. The holder has burned the original and gets nothing. The guardians are not needed for a fix: the owner Safe (2 signatures) authorizes UUPS upgrades (94) and can replace the code. The Wormhole address and emitter are immutables, so only an upgrade changes them.

### Checks

- eth_getCode at block 26,627,000: 209 bytes
- EIP-1967 implementation slot at block 26,627,000: 0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,627,000: 0x28b23effa8c23e8e402e3f8516f544e6567c41f5
- the verified source of 0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e can upgrade: _authorizeUpgrade in BaseWormholeBridgedNft does not always revert
- Sourcify/Blockscout/Routescan for 0x8821bee2ba0df28761afff119d66390d594cd280: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xd200856d0f9e80d27b748e0f3f80c9155adf0a1e: verified, name DeGodsV2
- value at block 26,627,000: 0.00 ETH + 0 priced tokens = $0
- NFTs are not priced; the collection holds no ETH or priced token. totalSupply() reverts, so the count of tokens minted here was not read.
- Rated MEDIUM like the other cards whose forged message mints a token (Moonwell's WELL, Securitize's BUIDL): the fix is an upgrade by the owner.

- The Solana side was read from the audit of the program (softstack, 2023-03-25), which names DeGods and Ethereum; the deployed Solana program itself was not read.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26627000.
- 2026-12-14: filed for #2554 against Sourcify source and the node at the block.
- 2026-12-14: checked for #2585: every claim holds at the block; kept a candidate while the Solana question is open.
- 2026-12-27: question answered: the Solana side burns the NFT before it sends the message, so a forged mint costs the real holder the token when they transfer it. impact set to funds-loss; confirmed at MEDIUM.
