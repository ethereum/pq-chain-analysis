---
id: afterpatmosclaimer-8d69c9f6-rotate-signer-before-migrating
format: 2
title: NFT claims fail if the stored signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can set a new key with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  name: AfterPatmosClaimer
  code: verified
  code_url: https://etherscan.io/address/0x8d69c9f6f2f903fda282c9de46c4d315174dd080#code
  copies: 1
  upgradeable: 'no'
  admin: '0x764d2f2e65153a08c5509235334b08be2ae02915'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner and signer account takes real code, set a new signer key with setSigner.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  file: src/AfterPatmosClaimer.sol
  lines:
  - 98
  - 102
  has: address recoveredSigner = ethSignedHash.recover(signature);
  says: claimNFT hashes the caller, token id and observation and recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  file: src/AfterPatmosClaimer.sol
  line: 104
  has: if (recoveredSigner != signer) revert InvalidSignature();
  says: the recovered signer must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  file: src/AfterPatmosClaimer.sol
  line: 118
  has: nftContract.safeTransferFrom(address(this), msg.sender, tokenId);
  says: a valid claim sends the NFT to the caller
  for:
  - what
- id: ecdsa2
  source: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  file: src/AfterPatmosClaimer.sol
  lines:
  - 150
  - 154
  has: address recoveredSigner = ethSignedHash.recover(signature);
  says: claimRandomNFT recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match2
  source: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  file: src/AfterPatmosClaimer.sol
  line: 156
  has: if (recoveredSigner != signer) revert InvalidSignature();
  says: claimRandomNFT requires the stored signer
  for:
  - evidence-1
  - what
- id: guard1
  source: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  file: src/AfterPatmosClaimer.sol
  line: 93
  has: if (tokenClaimed[tokenId] || nftContract.ownerOf(tokenId) != address(this)) {
  says: claimNFT needs a token this contract owns
  for:
  - what
- id: guard2
  source: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  file: src/AfterPatmosClaimer.sol
  line: 138
  has: if (availableTokens.length == 0) revert NoTokensAvailable();
  says: claimRandomNFT needs an available token
  for:
  - what
- id: setter
  source: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  file: src/AfterPatmosClaimer.sol
  lines:
  - 220
  - 223
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces the signer key
  for:
  - action
  - evidence-2
  - justification
- id: deposit
  source: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  file: src/AfterPatmosClaimer.sol
  lines:
  - 229
  - 237
  has: function depositNFTs(uint256[] calldata tokenIds) external onlyOwner {
  says: the owner deposits NFTs and lists them as available
  for:
  - what
- id: withdraw
  source: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  file: src/AfterPatmosClaimer.sol
  lines:
  - 249
  - 255
  has: nftContract.safeTransferFrom(address(this), to, tokenId);
  says: the owner can send NFTs out without recording a claim
  for:
  - notes
- id: ozzero
  source: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - justification
  - what
- id: ecrecover
  source: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a Solidity ecrecover call with all remaining gas
  for:
  - notes
- id: signer
  call: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  fn: signer()(address)
  is: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  says: the stored signer key
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  fn: owner()(address)
  is: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner and signer account holds an EIP-7702 delegation
  for:
  - action
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x764d2f2e65153a08c5509235334b08be2ae02915'
  is: 1718
  says: the owner and signer account has sent 1,718 transactions
  for:
  - notes
- id: nftaddr
  call: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  fn: nftContract()(address)
  is: '0x83e2654994264333e6fdfe2e43eb862866746041'
  says: the NFT collection this contract hands out
  for:
  - notes
- id: nftname
  call: '0x83e2654994264333e6fdfe2e43eb862866746041'
  fn: name()(string)
  is: Ikonberg - After Patmos
  says: the collection is named Ikonberg - After Patmos
  for:
  - what
- id: nftbal
  call: '0x83e2654994264333e6fdfe2e43eb862866746041'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  is: '0'
  says: the contract holds no After Patmos NFTs
  for:
  - what
- id: available
  call: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  fn: availableCount()(uint256)
  is: '0'
  says: no token is listed as available
  for:
  - what
- id: ownerbal
  call: '0x83e2654994264333e6fdfe2e43eb862866746041'
  fn: balanceOf(address)(uint256)
  args:
  - '0x764d2f2e65153a08c5509235334b08be2ae02915'
  is: '2'
  says: the owner holds 2 After Patmos NFTs it could deposit
  for:
  - what
- id: no1271
  bytecode: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  has: 631626ba7e
  absent: true
  says: the runtime never pushes the ERC-1271 selector
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: selfcode
  code: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  is: contract
  bytes: 11560
  says: the address holds the contract's own 11,560-byte runtime
  for:
  - notes
- id: receiver
  source: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  file: src/AfterPatmosClaimer.sol
  lines:
  - 291
  - 305
  has: if (!tokenClaimed[tokenId] && msg.sender == address(nftContract) && !isInArray[tokenId]) {
  says: onERC721Received lists any unclaimed token the collection sends in, from any sender, and accepts it
  for:
  - what
- id: holder1
  call: '0x83e2654994264333e6fdfe2e43eb862866746041'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0x300362aCDC7711a2135CF53aB30DD02e4d13f647'
  says: token 1 is held by an account other than the owner
  for:
  - what
- id: unclaimed1
  call: '0x8d69c9f6f2f903fda282c9de46c4d315174dd080'
  fn: tokenClaimed(uint256)(bool)
  args:
  - '1'
  is: 'false'
  says: token 1 has not been claimed through this contract
  for:
  - what
- id: holdersend
  call: '0x83e2654994264333e6fdfe2e43eb862866746041'
  data: '0x42842e0e000000000000000000000000300362acdc7711a2135cf53ab30dd02e4d13f6470000000000000000000000008d69c9f6f2f903fda282c9de46c4d315174dd0800000000000000000000000000000000000000000000000000000000000000001'
  from: '0x300362aCDC7711a2135CF53aB30DD02e4d13f647'
  is: 0x
  says: a safeTransferFrom of token 1 from its holder to this contract succeeds, so any holder can supply a claimable
    token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8d69c9f6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AfterPatmosClaimer 0x8d69c9f6: claimNFT and claimRandomNFT recover a claim signature over caller,
    token id and observation with OpenZeppelin ECDSA.recover and require it to equal the stored signer. If the signer
    has real code, ecrecover returns zero, tryRecover rejects it, and every claim reverts. The owner can change
    the signer with setSigner. At block 26438999 the owner and signer are the same account, 0x764d...2915, which
    holds an EIP-7702 delegation. The contract is dormant: it holds no After Patmos NFTs and no ETH, and availableCount
    is 0. Claims wait until someone sends it tokens: the owner via depositNFTs, or any holder by transfer. onERC721Received
    lists any unclaimed token the collection sends in, and a simulated safeTransferFrom of token 1 from its holder
    0x3003...f647 succeeds. INFORMATIONAL, PQ-17 rotate-signer-before-migrating, confirmed. A refuter objected;
    the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only claims, a replaceable delegated signer, and dormant claims refillable by NFT deposits; no duplicate exists."
  claims: "00423cf39db0dbe01b9aa7a56a0580c3bce8d0b81e45086d3c414fed7947a0f0"
related: []
---

## What happens

This contract gives After Patmos NFTs for an ECDSA claim signed by the owner's stored key. It holds none at the block; claims wait until someone sends it tokens (the owner via depositNFTs, or any holder by transfer). If that key's account takes real code, claims fail; an EIP-7702 delegation works.

## Evidence

- [claimNFT and claimRandomNFT](https://etherscan.io/address/0x8d69c9f6f2f903fda282c9de46c4d315174dd080#code) recover the claim's signer with ECDSA and require it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x8d69c9f6f2f903fda282c9de46c4d315174dd080#code) replaces the key; the [owner](https://etherscan.io/address/0x764d2f2e65153a08c5509235334b08be2ae02915), an account with an EIP-7702 delegation, is the signer.

## Reviewer notes

### Mechanism

claimNFT(tokenId, observation, signature) requires that the caller has not claimed, an observation of 1 to 250 bytes, and that the token is unclaimed and owned by this contract. It hashes the caller, token id and observation with the Ethereum signed-message prefix, recovers the signer with OpenZeppelin ECDSA.recover and requires it to equal the stored signer; it then records the claim and observation and sends the NFT to the caller. claimRandomNFT does the same over the caller, observation and a nonce that picks the token from the available list, and reverts when the list is empty. OpenZeppelin tryRecover reports a zero recovery as InvalidSignature and recover reverts with ECDSAInvalidSignature, so a signer whose account has real code makes every claim revert. setSigner (onlyOwner) replaces the key. At the block the signer and the owner are the same account 0x764d...2915, which holds an EIP-7702 delegation and has sent 1,718 transactions. The contract holds no After Patmos NFTs and lists none as available; the owner holds 2 and can deposit them with depositNFTs, and onERC721Received lists any token the NFT contract sends in.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: both claim functions recover with ECDSA only, and the runtime never pushes the isValidSignature selector.
- Ruled out: the same act by the signer key directly: the owner can send NFTs out with withdrawNFTs, but that records no claim or observation and is the owner's act, not the claimer's.
- Ruled out: a path closed for good: the contract holds no After Patmos NFTs, but the owner holds 2 and can deposit them, and any holder can send one in (a simulated safeTransferFrom of token 1 from its holder succeeds), which reopens claims.
- Ruled out: a gas budget fixed in code: ecrecover is called from Solidity with all remaining gas.
- Ruled out: an unused implementation: this is a standalone contract, not a proxy target, with its own owner and signer set at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
