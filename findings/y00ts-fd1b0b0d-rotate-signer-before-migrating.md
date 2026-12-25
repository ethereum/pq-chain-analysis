---
id: y00ts-fd1b0b0d-rotate-signer-before-migrating
format: 2
title: y00ts NFT minting stops if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, NFTs on their way here are stuck unless the live owner upgrades it."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xfd1b0b0dfa524e1fd42e7d51155a663c581bbd50'
  name: y00ts
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xfd1b0b0dfa524e1fd42e7d51155a663c581bbd50#code
  proxy_of: '0x0a178f86e06929ea4960b9cb2b6427bb82ce1981'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0xa45d808eafde8b8e6b6b078fd246e28ad13030e8'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Upgrade to a post-quantum verifier before guardians migrate; the current Wormhole address is immutable in this implementation.
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42, Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2928c-d8d3-756a-8dd2-ccfc38726bc7, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveAndMint has no caller check and verifies through the immutable core (y00tsV3.sol:141-142, 47); only the owner's upgrade changes it, as the card says"
  claims: "958e69bb3ff39aff8ae2c87303e59b95bc3a1234bffc143e69b5142a14fb2c26"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: holders whose NFT is on its way lose it; only the live owner's upgrade prevents it. The checks were re-read at the card's block."
  claims: "60666dcbfdeaebc2de209795dbbc8e3894c7c03c8748b90eb6d3239e37a895d5"
related: []
unfixed: third-party
checks:
- id: immutable
  source: '0x0a178f86e06929ea4960b9cb2b6427bb82ce1981'
  file: src/nft/y00tsV3.sol
  line: 47
  has: IWormhole immutable _wormhole;
  says: the Wormhole verifier is immutable
  for:
  - what
  - evidence-1
  - justification
  - evidence-2
- id: verify
  source: '0x0a178f86e06929ea4960b9cb2b6427bb82ce1981'
  file: src/nft/y00tsV3.sol
  line: 211
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = _wormhole.parseAndVerifyVM(
  says: minting requires a valid Wormhole message
  for:
  - what
  - evidence-1
- id: mint
  source: '0x0a178f86e06929ea4960b9cb2b6427bb82ce1981'
  file: src/nft/y00tsV3.sol
  line: 142
  has: IWormhole.VM memory vm = _verifyMintMessage(vaa);
  says: receiveAndMint mints only after verification
  for:
  - what
  - evidence-2
- id: upgrade
  source: '0x0a178f86e06929ea4960b9cb2b6427bb82ce1981'
  file: src/nft/y00tsV3.sol
  line: 108
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner can upgrade the implementation
  for:
  - action
  - upgradeable
  - evidence-3
- id: owner
  call: '0xfd1b0b0dfa524e1fd42e7d51155a663c581bbd50'
  fn: owner()(address)
  is: '0xa45d808eafde8b8e6b6b078fd246e28ad13030e8'
  says: the owner that can upgrade
  for:
  - action
  - admin
  - evidence-3
- id: core
  bytecode: '0x0a178f86e06929ea4960b9cb2b6427bb82ce1981'
  has: 98f3c9e6e3face36baad05fe09d375ef1464288b
  says: the implementation embeds the Wormhole core address
  for:
  - what
  - evidence-1
  - evidence-2
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the Wormhole core recovers each guardian signature with ecrecover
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
---

## What happens

y00ts mints NFTs on Ethereum only after the Wormhole core verifies a message from Polygon or Solana. Relayers submit guardian signatures, so a guardian with real code cannot vouch and minting stops. The Wormhole address is immutable in this implementation; only an upgrade can change it.

## Evidence

- [receiveAndMint](https://etherscan.io/address/0x0a178f86e06929ea4960b9cb2b6427bb82ce1981#code) mints only after the immutable Wormhole core verifies a message.
- The [implementation](https://etherscan.io/address/0x0a178f86e06929ea4960b9cb2b6427bb82ce1981#code) embeds the Wormhole core address and has no setter for it.
- Only the owner can [upgrade the implementation](https://etherscan.io/address/0x0a178f86e06929ea4960b9cb2b6427bb82ce1981#code) to a different verifier.

## Reviewer notes

### Mechanism

_verifyMintMessage calls _wormhole.parseAndVerifyVM, checks the emitter chain and address, marks the VAA claimed, and receiveAndMint mints the NFT. _wormhole is immutable and set in the constructor, so no function can replace it. The owner can upgrade the UUPS implementation, which is the only path to a new verifier. Under EIP-8151 a guardian with real code stops counting, so the mint path reverts until an upgrade.

### Checks

- _verifyMintMessage: parseAndVerifyVM at src/nft/y00tsV3.sol line 211; receiveAndMint calls it at line 142.
- _wormhole is immutable at line 47; _authorizeUpgrade is onlyOwner at line 108.
- owner() at block 26,660,000: 0xa45d808eafde8b8e6b6b078fd246e28ad13030e8.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): holders whose NFT is on its way lose it; only the live owner's upgrade prevents it.
