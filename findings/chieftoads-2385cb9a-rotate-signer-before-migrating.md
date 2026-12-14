---
id: chieftoads-2385cb9a-rotate-signer-before-migrating
format: 2
title: ChiefToads community mint stops if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2385cb9a3ee427e9dcb0d759436d06c43cfc41ee'
  name: ChiefToads
  code: verified
  code_url: https://etherscan.io/address/0x2385cb9a3ee427e9dcb0d759436d06c43cfc41ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0x69fe99ffa980aea81bff677451a3e2c95f8d56c4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Replace the community signer with setCommunitySignerAddress before its account moves to real code, if the
  community mint reopens.
evidence_level: source
checks:
- id: community-ecdsa
  source: '0x2385cb9a3ee427e9dcb0d759436d06c43cfc41ee'
  file: contracts/ChiefToads.sol
  line: 410
  has: return communitySignerAddress == hash.recover(signature);
  says: communitySigned compares the recovered address with the stored community signer, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: community-gate
  source: '0x2385cb9a3ee427e9dcb0d759436d06c43cfc41ee'
  file: contracts/ChiefToads.sol
  lines:
  - 194
  - 198
  has: communitySigned(msg.sender, nonce, signature),
  says: communityMint reverts unless the signature matches the community signer
  for:
  - what
- id: community-cap
  source: '0x2385cb9a3ee427e9dcb0d759436d06c43cfc41ee'
  file: contracts/ChiefToads.sol
  lines:
  - 208
  - 211
  has: communityMintMaxSupply + devMintCount,
  says: communityMint is capped by communityMintMaxSupply plus devMintCount, not by totalMaxSupply
  for:
  - what
- id: set-community
  source: '0x2385cb9a3ee427e9dcb0d759436d06c43cfc41ee'
  file: contracts/ChiefToads.sol
  lines:
  - 471
  - 473
  has: function setCommunitySignerAddress(address signer) public onlyOwner { communitySignerAddress = signer;
  says: the owner can replace the community signer
  for:
  - action
  - evidence-1
  - justification
- id: set-stage
  source: '0x2385cb9a3ee427e9dcb0d759436d06c43cfc41ee'
  file: contracts/ChiefToads.sol
  lines:
  - 464
  - 466
  has: function setStage(uint256 _newStage) public onlyOwner { stage = _newStage;
  says: the owner can set any stage, including 1, the community mint
  for:
  - what
- id: set-cap
  source: '0x2385cb9a3ee427e9dcb0d759436d06c43cfc41ee'
  file: contracts/ChiefToads.sol
  lines:
  - 492
  - 494
  has: function setCommunityMaxSupply(uint256 amount) public onlyOwner { communityMintMaxSupply = amount;
  says: the owner can raise the community mint cap
  for:
  - what
- id: stage
  call: '0x2385cb9a3ee427e9dcb0d759436d06c43cfc41ee'
  fn: stage()(uint256)
  is: 7
  says: the sale is at stage 7, end of minting
  for:
  - evidence-2
  - what
- id: supply
  call: '0x2385cb9a3ee427e9dcb0d759436d06c43cfc41ee'
  fn: totalSupply()(uint256)
  is: 10000
  says: 10,000 tokens are minted, the maximum supply
  for:
  - evidence-2
  - what
- id: community-signer
  storage: '0x2385cb9a3ee427e9dcb0d759436d06c43cfc41ee'
  slot: 23
  is: '0x000000000000000000000000f24100c7c19301b7a3abbb0e7a5754b8b35d6ef6'
  says: the community signer is set at the block
  for:
  - notes
- id: signer-code
  code: '0xf24100c7c19301b7a3abbb0e7a5754b8b35d6ef6'
  is: empty
  says: the community signer has no code at the block
  for:
  - notes
- id: owner
  call: '0x2385cb9a3ee427e9dcb0d759436d06c43cfc41ee'
  fn: owner()(address)
  is: '0x69fe99ffa980aea81bff677451a3e2c95f8d56c4'
  says: the owner that can reopen the mint and replace the signer
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x69fe99ffa980aea81bff677451a3e2c95f8d56c4'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x69fe99ffa980aea81bff677451a3e2c95f8d56c4'
  is: 13
  says: the owner's key has sent 13 transactions
  for:
  - action
  - justification
  - what
- id: no-burn
  selector: '0x2385cb9a3ee427e9dcb0d759436d06c43cfc41ee'
  fn: burn(uint256)
  absent: true
  says: the runtime code has no burn function, so the supply cannot drop
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-2385cb9a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; ChiefToads community mint accepts only the stored community signer,
    owner setCommunitySignerAddress. Dormant: stage 7 at 10,000, the owner can reopen the community mint (its cap
    ignores the maximum); other signed mints closed for good. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: community mint ECDSA vs stored signer, owner setter; state stated: stage 7, 10,000 minted, owner can reopen community mint"
  claims: "7116ba8f1e01b2e22126a271a350d90a60b14fec9d398aa59ca0a183214141f6"
related: []
---

## What happens

The sale of this NFT has ended and all 10,000 are minted; the owner can reopen the community mint, which needs a signature from a stored signer key. If that signer's account takes real code, community mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [communitySigned](https://etherscan.io/address/0x2385cb9a3ee427e9dcb0d759436d06c43cfc41ee#code) compares the recovered address with the stored signer; the owner replaces it with setCommunitySignerAddress.
- [stage and totalSupply](https://etherscan.io/address/0x2385cb9a3ee427e9dcb0d759436d06c43cfc41ee#readContract) read 7 (end of minting) and 10,000.

## Reviewer notes

### Mechanism

communityMint (ChiefToads.sol, lines 188-225) requires stage 1 and communitySigned(msg.sender, nonce, signature). communitySigned (lines 404-411) hashes sender and nonce and returns communitySignerAddress == hash.recover(signature), OpenZeppelin ECDSA with no ERC-1271 or code-size branch. whitelistMint and rizardMint do the same with whitelistSignerAddress and rizardSignerAddress (lines 395, 425). The three signers are stored (slots 23, 27, 31) and onlyOwner setters replace them (lines 471-487). At the block stage is 7 (end of minting) and totalSupply is 10,000, equal to totalMaxSupply. whitelistMint, rizardMint, publicMint, devMint and airdrop all require totalSupply + amount <= totalMaxSupply, and no external function burns, so they cannot mint again. communityMint instead checks communityMintMaxSupply + devMintCount (lines 208-211, 5,000 + 888), which the owner can raise with setCommunityMaxSupply, and setStage(1) reopens it. The owner is an EOA with no code and nonce 13, so the community path is dormant, not closed. Under EIP-8151 a community signer with real code makes recover fail and communityMint reverts. The signer keys are separate EOAs that have never sent a transaction (presumed live). The contract holds no ETH; withdrawFund sends ETH to the treasury.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: communitySigned has none (lines 404-411).
- Ruled out: path closed for good: the live owner EOA can call setStage(1) and setCommunityMaxSupply, and communityMint does not check totalMaxSupply (lines 207-212), so the path is dormant.
- Ruled out: whitelist and rizard signers: their mints require totalSupply + amount <= totalMaxSupply (lines 260, 307) with totalSupply at 10,000 and no burn function, and a zero amount reverts in _mint (MintZeroQuantity), so those paths cannot mint and are not the subject of this card.
- Ruled out: breaks by itself: OpenZeppelin's recover calls the Solidity ecrecover builtin, which forwards all gas; the dossier lists no replays.
- Ruled out: unused or proxy code: the address is not a proxy, the dossier lists no copies or dependents, and it records 20 calls in 90 days, with no recovery in the three latest traced; the public table's last recovery here is at block 15,133,821 (July 2022).
- Ruled out: a direct path without a signature: publicMint, devMint and airdrop are capped at totalMaxSupply, already reached.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
