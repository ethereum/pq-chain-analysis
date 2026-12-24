---
id: artistrabbitboxnft-63055bf4-entry-by-own-signature-only
format: 2
title: Artist quote signatures stop working once the artist's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for artists with real code; the buyer sends and loses the bet, so it calls the artist''s wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  name: ArtistRabbitBoxNft
  code: verified
  code_url: https://etherscan.io/address/0x63055bf4f90f671c007fdbfd0d39b3c62039f97f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe941e3ada31bf3e6300ebcfeb8d12ba7afe8ea2b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell artists to keep signing accounts free of real code, or deploy a new contract that checks quotes through
  ERC-1271.
evidence_level: source
checks:
- id: entry
  source: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  file: ArtistRabbitBoxNft.sol
  line: 186
  has: ) external payable {
  says: submitBet is external and payable, with no access modifier
  for:
  - notes
- id: ecdsa
  source: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  file: ArtistRabbitBoxNft.sol
  lines:
  - 201
  - 212
  has: address signer = ecrecover(
  says: submitBet recovers the quote's signer with the ECDSA precompile
  for:
  - evidence-1
  - what
- id: artist-match
  source: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  file: ArtistRabbitBoxNft.sol
  line: 212
  has: require(signer == artist, "Invalid Signature");
  says: the recovered signer must equal the artist passed in the call
  for:
  - evidence-1
  - justification
  - what
- id: artist-arg
  source: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  file: ArtistRabbitBoxNft.sol
  line: 179
  has: address payable artist,
  says: the artist is a call argument, not a stored key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: buyer-sender
  source: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  file: ArtistRabbitBoxNft.sol
  line: 227
  has: claimedBet[totalBets] = _msgSender();
  says: the sender of the call is recorded as the buyer of the bet
  for:
  - evidence-2
  - justification
  - what
- id: pay-after
  source: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  file: ArtistRabbitBoxNft.sol
  line: 217
  has: artist.transfer(cost);
  says: submitBet pays the artist with a transfer after the signature check
  for:
  - evidence-2
  - justification
  - what
- id: call-by-buyer
  call: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  fn: submitBet(uint256,uint256,address,uint256,uint256,address,uint8,bytes32,bytes32)()
  args:
  - 1
  - 0
  - '0x746686205e024aaafc6f7f2030b4437150dae65a'
  - 1
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 28
  - '0x89da5f819178cfbd9433c378ee54bbc485f42af692a80d0ce3660532d71a8f9a'
  - '0x77b7bd295dcc3124b9fff65949cd1526b08552d79c2769200f986cd8a2c2ad0f'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: a buyer other than the signer sends submitBet with the artist's quote and it succeeds
  for:
  - what
- id: no-1271
  selector: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - action
- id: no-1271-magic
  bytecode: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value is not in the code
  for:
  - notes
- id: no-proxy
  storage: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
- id: no-upgrade
  selector: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: no-pause
  selector: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - notes
- id: auth-compare
  source: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  file: ArtistRabbitBoxNft.sol
  line: 268
  has: require(signer == authAddress, "Invalid signature");
  says: redeemBulk compares the recovered signer with the stored authAddress
  for:
  - notes
- id: auth-setter
  source: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  file: ArtistRabbitBoxNft.sol
  lines:
  - 274
  - 278
  has: function setAuthAddress(address _address) external onlyOwner
  says: the owner can replace authAddress with setAuthAddress
  for:
  - notes
- id: owner
  call: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  fn: owner()(address)
  is: '0xe941e3ada31bf3e6300ebcfeb8d12ba7afe8ea2b'
  says: the owner that can call setAuthAddress
  for:
  - notes
- id: owner-code
  code: '0xe941e3ada31bf3e6300ebcfeb8d12ba7afe8ea2b'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xe941e3ada31bf3e6300ebcfeb8d12ba7afe8ea2b'
  is: 136
  says: 'the owner has sent 136 transactions: a live account'
  for:
  - notes
- id: total-bets
  call: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  fn: totalBets()(uint256)
  is: 3280
  says: totalBets is 3280 at the block
  for:
  - notes
- id: total-init
  source: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  file: ArtistRabbitBoxNft.sol
  line: 169
  has: uint256 public totalBets = 3276;
  says: totalBets starts at 3276 at deployment
  for:
  - notes
- id: bets-inc
  source: '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  file: ArtistRabbitBoxNft.sol
  line: 226
  has: totalBets = totalBets + (1);
  says: each successful submitBet adds one to totalBets
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x63055bf4f90f671c007fdbfd0d39b3c62039f97f'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: "amended"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-63055bf4, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-17 is wrong: the recovered signer is compared with the artist passed in the call
    (lines 179 and 212), not with a stored key, an immutable or a constant; per patterns.md ''Choosing between patterns''
    step 3 and the RFQManager/Forward/ZAuction cards it should be PQ-21 (entry-by-own-signature-only), with the
    same INFORMATIONAL severity, liveness impact and unfixed: no-vouch (the card was edited after this answer)'
- who: reader-194, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: ArtistRabbitBoxNft: submitBet (ArtistRabbitBoxNft.sol 176-241) hashes the quote under the
    Ethereum signed-message prefix (197-211), recovers the signer with ecrecover and requires signer == artist (212),
    where the artist is a call argument (179) paid after the check (217). The buyer sends submitBet, so the artist''s
    account cannot run first to vouch: unfixed no-vouch under the lead''s interim on #209. Corrected after refuter
    r-63055bf4 objected to the pattern: the recovered address is compared with the user named in the call, not a
    stored key, immutable or constant, so PQ-21 entry-by-own-signature-only (patterns.md ''Choosing between patterns''
    step 3, as the Forward card), keeping INFORMATIONAL and liveness; the issue moved from fixed-signer to entry-by-own-signature-only.
    totalBets 3280 vs 3276 at deployment shows the path was used; no ERC-1271, no proxy or upgrade; redeemBulk''s
    authAddress is owner-replaceable (setAuthAddress, owner nonce 136), so that is a rotation and not this signer.'
- who: "reader-194"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitBet recovers the quote signer and requires it to equal the artist argument; the buyer sends it, so the artist cannot vouch (no-vouch); no ERC-1271, proxy or upgrade; no other card covers it."
  claims: "6cc6cde44a182f66ee6a21ce81c8fec0ce1fcf1bfbff9c924ecfee566aa4ba72"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Buyers submit the artist's signed quote and lose the bet; the artist does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "13b160c76e0f221f6ad5719a93fdb9681805f2ac1a09a1636377147f6dcc52e6"
- who: "skylenet:T-01a2a44f-7f75-7040-a862-5c44fb9e7998, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no-vouch holds: the signer must be the artist (212), an ETH price is paid to it in the same call (217) and the buyer sends submitBet (227), so the artist's code cannot run first"
  claims: "76cd203c076674b5b22768ad926d96b4b22d0e691da3ad84ae902aa91f40cf4a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends submitBet and loses the bet when the artist's signature fails, so it calls the artist's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. Any buyer sends submitBet and loses the bet it wants if the artist's signature fails, so it can call the artist's wallet first: covered."
  claims: "d5b47aa6e01e6ce5a67d04af411f510a19567e968463010b08a734c582637e32"
related: []
---

## What happens

Buyers place bets with an artist-signed quote; submitBet requires the recovered signer to be the artist and pays it an ETH price. The buyer sends the call and loses the bet if that check fails, so it can call the artist's wallet first, which vouches.

## Evidence

- [submitBet](https://etherscan.io/address/0x63055bf4f90f671c007fdbfd0d39b3c62039f97f#code) recovers the quote signer with ECDSA and requires it to equal the artist passed in the call.
- [submitBet](https://etherscan.io/address/0x63055bf4f90f671c007fdbfd0d39b3c62039f97f#code) takes the artist as a call argument, records the sender as the buyer, and calls the artist only for the payment after the check.

## Reviewer notes

### Mechanism

submitBet (ArtistRabbitBoxNft.sol lines 176-241) takes the quote fields, the artist address and the bet count as arguments, hashes the quote under the Ethereum signed-message prefix (lines 197-211), recovers the signer with the ecrecover precompile and requires it to equal the artist (line 212). The caller is the buyer: it checks the buyer's per-artist limit (lines 189-195), records the bet to _msgSender() (line 227), and pays the artist after the check (line 217) or pulls the buyer's ERC-20 (lines 219-223). The artist is a call argument, not a stored key; the contract has no ERC-1271 path and no artist-key setter. Under EIP-8151 a recovered account with real code returns nothing, so require(signer == artist) reverts for that artist's quotes; an EIP-7702 delegation still recovers. The artist is the seller, paid an ETH price in the same call (217), so it loses the sale. The buyer sends submitBet (227) and loses the bet when the check fails, so it can call the artist's wallet first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature function and neither ERC-1271 selector is in the code; the recovered signer is compared only with the artist (line 212).
- Ruled out: a replaceable artist key in the contract: the artist is a parameter (line 179), not stored; the code has no upgrade function and is not a proxy. The artist can quote from another account (a new key off chain).
- Ruled out: a direct path for a buyer: submitBet is the only function that records a bet and it requires the artist's signature; setNftLimit sets only the caller's own limit, and setRabbitLimit writes rabbitLimit, which submitBet never reads.
- Ruled out: redeemBulk's signer: it compares with the stored authAddress (line 268), which setAuthAddress replaces (lines 274-278, onlyOwner); the owner is a live account (nonce 136, no code), so that path is a rotation, not this fixed signer.
- Ruled out: a closed path: submitBet is external payable with no modifier and no pause or cap check; totalBets() is 3280 at the block against 3276 at deployment (line 169), so four bets were recorded.
- Ruled out: funds: the address holds no ETH at the block, and submitBet reverts at the check before any payment or transfer, so a failed call moves nothing.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: `unfixed` corrected from third-party to no-vouch (still INFORMATIONAL, migration notice): the signing artist is the seller paid in the same call, so the signer loses and the buyer sends (second reading #4883).
- 2026-12-24: #5000: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/: the buyer sends submitBet and loses the bet when the artist's signature fails, so it calls the artist's wallet first.
