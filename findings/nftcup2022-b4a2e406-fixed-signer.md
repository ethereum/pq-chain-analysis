---
id: nftcup2022-b4a2e406-fixed-signer
format: 2
title: NFT Cup giveaway claims stop if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the free token and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4a2e4067dcdc992d6931c9eca85bb689682cab4'
  name: NFTCup2022
  code: verified
  code_url: https://etherscan.io/address/0xb4a2e4067dcdc992d6931c9eca85bb689682cab4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x50879448a3da69042824432e6721b3885817477e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the coupon signer's account free of real code while giveaway claims are wanted, or deploy a new contract.
evidence_level: source
checks:
- id: const
  source: '0xb4a2e4067dcdc992d6931c9eca85bb689682cab4'
  file: contracts/NFTCup2022.sol
  line: 21
  has: address public constant signerPubKey = 0x64C28c9f8854fde4672909C93260E333b37932b9;
  says: the coupon signer is a constant in the code
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xb4a2e4067dcdc992d6931c9eca85bb689682cab4'
  file: contracts/NFTCup2022.sol
  lines:
  - 245
  - 249
  has: return signer == signerPubKey;
  says: the coupon is recovered with ecrecover and must match the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xb4a2e4067dcdc992d6931c9eca85bb689682cab4'
  file: contracts/NFTCup2022.sol
  line: 97
  has: function claimGiveaway(uint8 team, Coupon memory coupon) public validateCoupon(coupon, CouponType.Giveaway)
  says: giveaway claims need a valid coupon
  for:
  - what
- id: cap
  source: '0xb4a2e4067dcdc992d6931c9eca85bb689682cab4'
  file: contracts/NFTCup2022.sol
  line: 19
  has: uint256 private constant NUMBER_RESERVED_GIVEAWAY = 100;
  says: the giveaway is capped at 100 tokens
  for:
  - what
- id: given
  call: '0xb4a2e4067dcdc992d6931c9eca85bb689682cab4'
  fn: giveawayTokensGiven()(uint256)
  is: '3'
  says: 3 giveaway tokens have been claimed
  for:
  - what
- id: mint
  source: '0xb4a2e4067dcdc992d6931c9eca85bb689682cab4'
  file: contracts/NFTCup2022.sol
  lines:
  - 86
  - 90
  has: require(playerPrice == msg.value, "Amount of Ether sent is not correct");
  says: paid minting takes no signature
  for:
  - justification
  - what
- id: price
  call: '0xb4a2e4067dcdc992d6931c9eca85bb689682cab4'
  fn: playerPrice()(uint256)
  is: '50000000000000000'
  says: the mint price is 0.05 ETH
  for:
  - what
- id: paused
  call: '0xb4a2e4067dcdc992d6931c9eca85bb689682cab4'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
- id: signer-code
  code: '0x64c28c9f8854fde4672909c93260e333b37932b9'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer-nonce
  nonce: '0x64c28c9f8854fde4672909c93260e333b37932b9'
  is: 0
  says: the signer has never sent a transaction, so its key is presumed live
  for:
  - action
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb4a2e4067dcdc992d6931c9eca85bb689682cab4'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: "who-sends"
  source: "0xb4a2e4067dcdc992d6931c9eca85bb689682cab4"
  file: "contracts/NFTCup2022.sol"
  line: 98
  has: "uint256[] storage giveawayTokens = addressToGiveawayTokensId[_msgSender()];"
  says: "claimGiveaway acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-b4a2e406, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFTCup2022 (verified): free giveaway claims check coupons recovered to a constant signer 0x64c2...32b9
    (no code, nonce 0); 3 of 100 claimed, path open; paid minting needs no signature. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17 (a migration notice). Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NFTCup2022 (verified): free giveaway claims check coupons recovered to a constant signer 0x64c2...32b9 (no code, nonce 0); 3 of 100 claimed, path open; paid minting needs no signature. Re-rated MED..."
  claims: "fd72efd712d83a5cbcd8282a22d03d737eb12575522dfce071c5c3a179e1be21"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant coupon signer tied in the source line, codeless, never sent; free claims only (3 of 100), paid mint needs no signature, no ETH held; INFORMATIONAL and third-party hold"
  claims: "9ce920933a08ff14748885aaf9526abbaed7aa60c5ed3112a93f9ef2ba570ff4"
related: []
---

## What happens

Users claim free giveaway tokens with a coupon signed by one key fixed in the code; 3 of 100 are claimed. If its account takes real code, the rest can't be claimed and claimants can't make it vouch. Minting by paying 0.05 ETH needs no signature. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xb4a2e4067dcdc992d6931c9eca85bb689682cab4#code) recovers the coupon with ecrecover and compares it with a constant signer address.
- The [signer](https://etherscan.io/address/0x64c28c9f8854fde4672909c93260e333b37932b9) has no code and has sent no transaction; no function can replace it.

## Reviewer notes

### Mechanism

claimGiveaway (lines 97-107) runs the validateCoupon modifier (lines 50-54), which hashes the coupon type and the caller and calls _isVerifiedCoupon (lines 245-249): ecrecover, then a comparison with the constant signerPubKey (line 21). A match mints one token to the caller if the caller has none from the giveaway and fewer than 100 giveaway tokens have been given. mintPlayer (lines 86-90) mints for 0.05 ETH with no signature. claimGiveaway has no whenNotPaused, and the contract exposes no pause or unpause function. Amended text: claimants need the key's signature and lose the free token when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: _isVerifiedCoupon has only ecrecover and an equality (lines 245-249).
- Ruled out: a setter for the signer: signerPubKey is a constant (line 21) and the contract is not a proxy, so nothing can replace it.
- Ruled out: path closed: 3 of 100 giveaway tokens are given and claimGiveaway is not pausable, so the path is open at the block.
- Ruled out: funds at stake: the contract holds 0 ETH at the block; prize withdrawals and the owner's withdraw need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
