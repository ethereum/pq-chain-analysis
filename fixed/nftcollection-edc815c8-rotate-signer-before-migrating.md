---
id: nftcollection-edc815c8-rotate-signer-before-migrating
format: 2
title: NFT whitelist passes stop counting if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the whitelist signer's account takes real code; the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  name: NFTCollection
  code: verified
  code_url: https://etherscan.io/address/0xa7b1b59b9a6c9301158c2507dc13c963a727ff62#code
  proxy_of: '0xa7b1b59b9a6c9301158c2507dc13c963a727ff62'
  copies: 1
  upgradeable: 'no'
  admin: '0x7eb390de93d21e3b59cb35e3796e3df1e754c0cf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the whitelist signer with setWhitelistSigner before its account takes real code or a whitelist phase
  reopens.
evidence_level: source
checks:
- id: verify
  source: '0xa7b1b59b9a6c9301158c2507dc13c963a727ff62'
  file: contracts/NFTCollection.sol
  lines:
  - 657
  - 662
  has: address signer = ethSignedMessageHash.recover(signature); if (signer != whitelistSigner) { revert NFTCollection_InvalidSignature();
  says: the pass counts only if ECDSA recovers the stored whitelistSigner
  for:
  - evidence-1
  - justification
  - what
- id: wlgate
  source: '0xa7b1b59b9a6c9301158c2507dc13c963a727ff62'
  file: contracts/NFTCollection.sol
  lines:
  - 888
  - 895
  has: if (currentPhase.isWhitelist) { _verifyWhitelistSignature(
  says: a whitelist purchase phase requires the signer's pass
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xa7b1b59b9a6c9301158c2507dc13c963a727ff62'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xa7b1b59b9a6c9301158c2507dc13c963a727ff62'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 150
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is an InvalidSignature error
  for:
  - what
- id: throw
  source: '0xa7b1b59b9a6c9301158c2507dc13c963a727ff62'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: '} else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();'
  says: recover reverts with ECDSAInvalidSignature on a zero recovery
  for:
  - what
- id: setter
  source: '0xa7b1b59b9a6c9301158c2507dc13c963a727ff62'
  file: contracts/NFTCollection.sol
  lines:
  - 554
  - 557
  has: whitelistSigner = newSigner;
  says: setWhitelistSigner replaces the whitelist signer
  for:
  - action
  - evidence-1
  - justification
- id: setterowner
  source: '0xa7b1b59b9a6c9301158c2507dc13c963a727ff62'
  file: contracts/NFTCollection.sol
  lines:
  - 550
  - 553
  has: ) external onlyOwner {
  says: only the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: setsim
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  data: '0xcf494e130000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x7eb390de93d21e3b59cb35e3796e3df1e754c0cf'
  is: 0x
  says: the owner's call to setWhitelistSigner succeeds at the block
  for:
  - action
  - justification
- id: owner
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  fn: owner()(address)
  is: '0x7eb390de93d21e3b59cb35e3796e3df1e754c0cf'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x7eb390de93d21e3b59cb35e3796e3df1e754c0cf'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0x7eb390de93d21e3b59cb35e3796e3df1e754c0cf'
  is: 59
  says: the owner has sent 59 transactions
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  fn: whitelistSigner()(address)
  is: '0x341f2b7c343f6f73d428d2f5bd64614b1c97fbe0'
  says: the stored whitelist signer is set
  for:
  - what
- id: signercode
  code: '0x341f2b7c343f6f73d428d2f5bd64614b1c97fbe0'
  is: empty
  says: the whitelist signer has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0x341f2b7c343f6f73d428d2f5bd64614b1c97fbe0'
  is: 0
  says: the whitelist signer has sent no transaction
  for:
  - notes
- id: nexttoken
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  fn: nextTokenId()(uint256)
  is: 1
  says: the next token id is still the first one
  for:
  - what
- id: mintonly
  source: '0xa7b1b59b9a6c9301158c2507dc13c963a727ff62'
  file: contracts/NFTCollection.sol
  lines:
  - 975
  - 978
  has: uint256 tokenId = nextTokenId++; // Mint to contract first (not to user yet) _mint(address(this), tokenId);
  says: a purchase is the only mint and advances nextTokenId
  for:
  - what
- id: supply
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists
  for:
  - what
- id: wlphase
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  fn: phases(uint256)(string,uint256,uint256,bool,bool,bool,bool,uint256,uint256,uint256)
  args:
  - '1'
  is:
  - Whitelist
  - '1759456800'
  - '1759460400'
  - 'false'
  - 'true'
  - 'true'
  - 'false'
  - '10'
  - '10'
  - '0'
  says: phase 1 is the whitelist purchase phase, ending at timestamp 1759460400, with nothing reserved
  for:
  - what
- id: before
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  fn: getCurrentPhaseStatus()(int256,uint256,uint256)
  at: 23494423
  is:
  - '1'
  - '10'
  - '10'
  says: the whitelist phase is current at block 23,494,423
  for:
  - what
- id: after
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  fn: getCurrentPhaseStatus()(int256,uint256,uint256)
  at: 23494424
  is:
  - '2'
  - '10'
  - '10'
  says: the whitelist phase is over at block 23,494,424
  for:
  - what
- id: current
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  fn: getCurrentPhaseStatus()(int256,uint256,uint256)
  is:
  - '3'
  - '0'
  - '0'
  says: phase 3 is current at the block
  for:
  - notes
- id: claimphase
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  fn: phases(uint256)(string,uint256,uint256,bool,bool,bool,bool,uint256,uint256,uint256)
  args:
  - '3'
  is:
  - Claim NFT
  - '1759462200'
  - '64873357845'
  - 'true'
  - 'false'
  - 'false'
  - 'true'
  - '0'
  - '0'
  - '0'
  says: phase 3 is a claim phase without end, not a purchase phase
  for:
  - notes
- id: closed
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  data: '0xe39c428f00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000005'
  reverts_with: '0x12a8816d'
  says: a signed purchase reverts NFTCollection_NotPurchasePhase at the block
  for:
  - what
- id: reopen
  source: '0xa7b1b59b9a6c9301158c2507dc13c963a727ff62'
  file: contracts/NFTCollection.sol
  lines:
  - 609
  - 618
  has: ) external onlyOwner { if (phaseId >= phases.length) { revert NFTCollection_PhaseNotFound(); } phases[phaseId]
    = newPhase;
  says: the owner can rewrite any phase, including as a whitelist purchase phase
  for:
  - what
- id: updsim
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  data: '0x82930cac0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000068df433800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002574c000000000000000000000000000000000000000000000000000000000000'
  from: '0x7eb390de93d21e3b59cb35e3796e3df1e754c0cf'
  is: 0x
  says: the owner's call rewriting phase 3 as a whitelist purchase phase succeeds at the block
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  is: 0
  says: the contract holds no USDT
  for:
  - notes
- id: paytoken
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  fn: usdtToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the sale is paid in USDT
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: implowner
  call: '0xa7b1b59b9a6c9301158c2507dc13c963a727ff62'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000001'
  says: the implementation itself is locked to owner 0x...01
  for:
  - notes
- id: factorynonce
  nonce: '0xe2b0f4082d28b34a5ec0f4ab222c65a08a8f3579'
  is: 3
  says: the collection's factory has created two contracts
  for:
  - notes
- id: factory
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  fn: factory()(address)
  is: '0xe2b0f4082d28b34a5ec0f4ab222c65a08a8f3579'
  says: the collection's factory
  for:
  - notes
- id: othercode
  code: '0x42f815f29577bff5d1b2dd13f77893f2a1d544d0'
  is: contract
  bytes: 45
  says: the factory's other contract is a 45-byte clone
  for:
  - notes
- id: othername
  call: '0x42f815f29577bff5d1b2dd13f77893f2a1d544d0'
  fn: name()(string)
  is: 'Qianlong “Heart-Turning” Bottle '
  says: the factory's other clone is a different collection
  for:
  - notes
- id: otherfactory
  call: '0x42f815f29577bff5d1b2dd13f77893f2a1d544d0'
  fn: factory()(address)
  is: '0xe2b0f4082d28b34a5ec0f4ab222c65a08a8f3579'
  says: the other clone comes from the same factory
  for:
  - notes
- id: name
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  fn: name()(string)
  is: Ru Official Kiln, agate-glazed celadon 1
  says: this collection's name
  for:
  - notes
- id: ownnfts
  call: '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  fn: balanceOf(address)(uint256)
  args:
  - '0xedc815c800b93fcfe19ab9d229b35219f7908c88'
  is: 0
  says: the collection holds none of its own NFTs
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
- who: r-edc815c8, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFTCollection clone 0xedc8 ''Ru Official Kiln, agate-glazed celadon 1'' (added in review; same
    factory, owner and signer as the 0x42f8 card, separate collection): allowlist purchases need an ECDSA recovery
    of the stored signer 0x341f (no code); no ERC-1271. Dormant: nothing sold (nextTokenId 1); the whitelist phase
    ended at block 23,494,424 (timestamps at N-1 and N); the current claim phase has no unsigned mint. The owner
    (no code, nonce 59) can setWhitelistSigner and updatePhase (simulated). INFORMATIONAL PQ-17, liveness. The refuter
    agreed.'
- who: "reader-60"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned reads establish the whitelist signer gate, dormant phase, owner reopening and signer rotation; the other finding covers a different clone."
  claims: "1c946b46adf3534428cbb5a3d658a2e92952911f7cc1373e3adfd1c8bcb370c8"
related: []
---

## What happens

This NFT sale accepts whitelist buyers only with a pass signed by one stored signer key. Nothing was ever sold; the whitelist phase closed at block 23,494,424, and the owner can reopen it. If the signer's account takes real code, passes fail; an EIP-7702 delegation keeps working.

## Evidence

- [purchaseWithSignature](https://etherscan.io/address/0xa7b1b59b9a6c9301158c2507dc13c963a727ff62#code) accepts a whitelist purchase only if ECDSA recovers the stored whitelistSigner; the owner can replace it with setWhitelistSigner.

## Reviewer notes

### Mechanism

This address is a clone of NFTCollection with its own state, the collection 'Ru Official Kiln, agate-glazed celadon 1'. purchaseWithSignature calls _getUserStatusInCurrentPhaseWithSignature, which in a whitelist purchase phase runs _verifyWhitelistSignature (lines 633-666): it recovers the signer of the eth-signed hash of (this, externalId, buyer, userMaxNFTs, nonce) with OpenZeppelin ECDSA and reverts unless it equals whitelistSigner (0x341f2b7c343f6f73d428d2f5bd64614b1c97fbe0, no code, nonce 0). If that account takes real code, ecrecover returns zero and OpenZeppelin's recover reverts with ECDSAInvalidSignature. setWhitelistSigner (550-560, onlyOwner) replaces the key; the owner 0x7eb390de93d21e3b59cb35e3796e3df1e754c0cf is an account with no code that has sent 59 transactions, and an eth_call from it succeeds. At the block the current phase is 3, Claim NFT, which is not a purchase phase, so purchaseWithSignature reverts NotPurchasePhase. The whitelist phase 1 was current at block 23,494,423 and phase 2 at 23,494,424. nextTokenId is 1 and totalSupply 0, so no purchase ever minted. updatePhase (609-621, onlyOwner) can rewrite phase 3 as a whitelist purchase phase; an eth_call from the owner succeeds. The contract holds no ETH and no USDT, its payment token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifyWhitelistSignature has none (lines 656-662), only ECDSA recovery.
- Ruled out: path closed for good: the sale phases are over, but the owner (an account that has sent transactions) can rewrite a phase with updatePhase, so the path is dormant, not closed.
- Ruled out: a direct path for the signer: the pass is the only gate of a whitelist purchase; purchase() without a pass works only in a non-whitelist purchase phase, and the signer has no call that buys for a buyer.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: unused implementation or retired copy: this address is an initialized clone with its own owner, name and signer; the implementation's own owner is 0x...01. Its factory has created two contracts (nonce 3); the other, 0x42f815f29577bff5d1b2dd13f77893f2a1d544d0, is a clone of the same code for a different collection with its own card, not a copy of this one.
- Ruled out: held value: ETH, USDT and the collection's own NFTs read zero at the block; other tokens were not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
