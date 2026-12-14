---
id: presale-5e8e58d5-rotate-signer-before-migrating
format: 2
title: Presale admin key must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Purchases buyers pay on chain stop only if the admin account takes real code; the owner can replace
  the admin first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  name: Presale
  code: verified
  code_url: https://etherscan.io/address/0xae29c46e1829352e554d6a13e1e9973c57d0f954#code
  proxy_of: '0xae29c46e1829352e554d6a13e1e9973c57d0f954'
  copies: 3
  family: 2e458891297093baa500ea9e40b3cde3
  upgradeable: 'yes'
  admin: '0x4d76cd32957fa24224f0ed9cc4404c24423f0038'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the admin key with setAdmin before the admin account moves to real code.
evidence_level: executed
checks:
- id: recover
  source: '0xae29c46e1829352e554d6a13e1e9973c57d0f954'
  file: contracts/Presale.sol
  lines:
  - 822
  - 823
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: the referral proof is recovered with ECDSA and compared with the stored admin
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xae29c46e1829352e554d6a13e1e9973c57d0f954'
  file: contracts/Presale.sol
  line: 823
  has: return recoveredSigner == admin;
  says: only a signature by the stored admin passes
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xae29c46e1829352e554d6a13e1e9973c57d0f954'
  file: contracts/Presale.sol
  line: 832
  has: require(verifyReferralSignature(referrer, signature), InvalidReferral());
  says: a purchase without the admin's signature reverts
  for:
  - evidence-1
  - justification
  - what
- id: buy-usdt
  source: '0xae29c46e1829352e554d6a13e1e9973c57d0f954'
  file: contracts/Presale.sol
  lines:
  - 334
  - 338
  has: checkReferralSignature(referrer, signature)
  says: buyWithUSDT requires the admin's signature
  for:
  - what
- id: buy-usdc
  source: '0xae29c46e1829352e554d6a13e1e9973c57d0f954'
  file: contracts/Presale.sol
  lines:
  - 376
  - 380
  has: checkReferralSignature(referrer, signature)
  says: buyWithUSDC requires the admin's signature
  for:
  - what
- id: buy-eth
  source: '0xae29c46e1829352e554d6a13e1e9973c57d0f954'
  file: contracts/Presale.sol
  lines:
  - 418
  - 423
  has: checkReferralSignature(referrer, signature)
  says: buyWithETH requires the admin's signature
  for:
  - what
- id: ecdsa-zero
  source: '0xae29c46e1829352e554d6a13e1e9973c57d0f954'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a recovery that returns zero is an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0xae29c46e1829352e554d6a13e1e9973c57d0f954'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts
  for:
  - what
- id: setadmin
  source: '0xae29c46e1829352e554d6a13e1e9973c57d0f954'
  file: contracts/Presale.sol
  lines:
  - 707
  - 709
  has: function setAdmin(address _admin) external onlyOwner {
  says: the owner replaces the admin key with setAdmin
  for:
  - action
  - evidence-1
  - justification
- id: setadmin-store
  source: '0xae29c46e1829352e554d6a13e1e9973c57d0f954'
  file: contracts/Presale.sol
  line: 708
  has: admin = _admin;
  says: setAdmin writes the key the purchases check
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  fn: owner()(address)
  is: '0x478fb509ca6fd50e9e3a2e60eee12d5e0d5d70aa'
  says: the presale's owner at the block
  for:
  - action
  - evidence-1
  - justification
- id: owner-eoa
  code: '0x478fb509ca6fd50e9e3a2e60eee12d5e0d5d70aa'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: admin
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  fn: admin()(address)
  is: '0x940e659baafdaf19d031f0b435416c58218711d3'
  says: the stored admin key at the block
  for:
  - action
  - what
- id: admin-eoa
  code: '0x940e659baafdaf19d031f0b435416c58218711d3'
  is: empty
  says: the admin is an account without code
  for:
  - what
- id: paused
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  fn: paused()(bool)
  is: false
  says: the presale is not paused
  for:
  - what
- id: start
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  fn: startTime()(uint256)
  is: 1761667302
  says: the sale start time
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time is past the sale start
  for:
  - what
- id: step
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  fn: currentStep()(uint256)
  is: 7
  says: the sale is in round index 7
  for:
  - what
- id: rounds
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  fn: roundDetails(uint256)(uint256[])
  args:
  - 0
  is:
  - 1000000000000000000000000
  - 1500000000000000000000000
  - 2000000000000000000000000
  - 2500000000000000000000000
  - 3000000000000000000000000
  - 4000000000000000000000000
  - 500000000000000000000000000
  - 500000000000000000000000000
  - 5000000000000000000000000
  says: the sale has 9 rounds, so round 7 is still open
  for:
  - what
- id: sim-ok
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  data: '0x21e44dfd00000000000000000000000000000000000000000000d3c21bcecceda100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004152591fff298b255da14171f9f7e2831470a0bce99bdc235a52d3059b53d82ed02517365c7b04ff5b0f798c1a4e61fe6251fea07b68b7a8087ffb9b8feb1081751c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111112'
  override:
    '0x5e8e58d5e6805add82371de68aded7ceebda3ed6':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x98de7e3d07011e41ed2c7ba3f392df64e75c42c59ba1d447b9d4654bf7a1a72e': '0x00000000000000000000000000000000000000000000000000000000000f4240'
        '0x6ea99080f9ba8b4ea8b0b722381386cae104d2a47c2dbf48bdc6d18effe78c89': '0x00000000000000000000000000000000000000000000000000000000000f4240'
  is: 0x
  says: with a test key as admin and USDT given to the buyer, a purchase signed by that key succeeds at the block
  for:
  - evidence-2
  - justification
  - what
- id: sim-other
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  data: '0x21e44dfd00000000000000000000000000000000000000000000d3c21bcecceda100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004152591fff298b255da14171f9f7e2831470a0bce99bdc235a52d3059b53d82ed02517365c7b04ff5b0f798c1a4e61fe6251fea07b68b7a8087ffb9b8feb1081751c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111112'
  override:
    '0x5e8e58d5e6805add82371de68aded7ceebda3ed6':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x000000000000000000000000940e659baafdaf19d031f0b435416c58218711d3'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x98de7e3d07011e41ed2c7ba3f392df64e75c42c59ba1d447b9d4654bf7a1a72e': '0x00000000000000000000000000000000000000000000000000000000000f4240'
        '0x6ea99080f9ba8b4ea8b0b722381386cae104d2a47c2dbf48bdc6d18effe78c89': '0x00000000000000000000000000000000000000000000000000000000000f4240'
  reverts_with: '0x233067ae'
  says: 'the same purchase with the real admin stored reverts InvalidReferral: another key''s signature does not
    count'
  for:
  - evidence-2
  - what
- id: sim-zero
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  data: '0x21e44dfd00000000000000000000000000000000000000000000d3c21bcecceda1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111112'
  reverts_with: '0xf645eedf'
  says: a signature that recovers to zero reverts ECDSAInvalidSignature
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0xae29c46e1829352e554d6a13e1e9973c57d0f954'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: sale-token
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  fn: saleToken()(address)
  is: '0x045c17a8fa87a398bf6f0ce04d41bfc0ff85926a'
  says: the token the presale sells
  for:
  - what
- id: token-name
  call: '0x045c17a8fa87a398bf6f0ce04d41bfc0ff85926a'
  fn: name()(string)
  is: TEST GEE
  says: the sale token is named TEST GEE
  for:
  - what
- id: token-bal
  call: '0x045c17a8fa87a398bf6f0ce04d41bfc0ff85926a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  is: 72000095463159000000000000
  says: the presale holds 72,000,095.46 TEST GEE
  for:
  - whose
- id: sold
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  fn: totalTokensSold()(uint256)
  is: 29041661990200000000000000
  says: tokens sold so far
  for:
  - whose
- id: claimed
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  fn: totalClaimed()(uint256)
  is: 27999904536841000000000000
  says: tokens claimed so far; tokens sold minus claimed is about 1.04 million, which leaves out referral bonuses
  for:
  - whose
- id: withdraw-code
  source: '0xae29c46e1829352e554d6a13e1e9973c57d0f954'
  file: contracts/Presale.sol
  lines:
  - 787
  - 793
  has: saleToken.safeTransfer(owner(), amount);
  says: the owner withdraws sale tokens beyond tokens sold minus claimed
  for:
  - whose
- id: withdraw-sim
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  data: '0xded441c20000000000000000000000000000000000000000003ab20336185db071948000'
  from: '0x478fb509ca6fd50e9e3a2e60eee12d5e0d5d70aa'
  is: 0x
  says: the owner can withdraw 70,958,338.01 TEST GEE at the block
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  is: 0
  says: the presale holds no ETH
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  is: 0
  says: the presale holds no USDT
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  is: 0
  says: the presale holds no USDC
  for:
  - whose
- id: nowpay
  source: '0xae29c46e1829352e554d6a13e1e9973c57d0f954'
  file: contracts/Presale.sol
  lines:
  - 472
  - 478
  has: onlyOwnerOrAdmin
  says: buyWithNowPayments lets the owner or admin record a purchase without a signature or an on-chain payment
  for:
  - notes
- id: nowpay-emit
  source: '0xae29c46e1829352e554d6a13e1e9973c57d0f954'
  file: contracts/Presale.sol
  lines:
  - 492
  - 495
  has: userDeposits[user] += amount;
  says: buyWithNowPayments credits the buyer's deposit and emits TokensBought
  for:
  - notes
- id: nowpay-owner
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  data: '0x083ba40c000000000000000000000000111111111111111111111111111111111111111200000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x478fb509ca6fd50e9e3a2e60eee12d5e0d5d70aa'
  is: 0x
  says: the owner records a purchase without any signature at the block
  for:
  - notes
- id: nowpay-admin
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  data: '0x083ba40c000000000000000000000000111111111111111111111111111111111111111200000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x940e659baafdaf19d031f0b435416c58218711d3'
  is: 0x
  says: the admin records a purchase by calling directly, without any signature, at the block
  for:
  - notes
- id: ref-bonus
  call: '0x5e8e58d5e6805add82371de68aded7ceebda3ed6'
  fn: referralBonusTotal()(uint256)
  is: 51588023861000000000000
  says: referral bonuses of 51,588.02 TEST GEE were credited to deposits
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-5e8e58d5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Presale 0x5e8e58d5 (impl 0xae29c46e, verified). buyWithUSDT/USDC/ETH run checkReferralSignature:
    an EIP-712 (buyer, referrer) digest goes through OZ ECDSA.recover, and the result must equal the stored admin
    0x940e...11d3 (slot 13, no code). A zero recovery reverts ECDSAInvalidSignature, so if the admin''s account
    takes real code, every purchase a buyer pays on chain reverts. There is no ERC-1271 path. buyWithNowPayments
    (onlyOwnerOrAdmin) records a purchase with no signature and no on-chain payment. Calls from the owner and from
    the admin both succeed at block 26438999; this is a different act. The owner 0x478f...70aa (no code) replaces
    the admin with setAdmin. Live at block 26438999: not paused, step 7 of 9. It holds 72.0M TEST GEE and no ETH/USDT/USDC.
    Sold minus claimed is about 1.04M, plus 51,588 in referral bonuses; the operator can withdraw the rest. INFORMATIONAL,
    PQ-17, liveness. A refuter objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified purchase guards, admin recovery, setAdmin and pinned-block simulations establish a live PQ-17 path; no duplicate is filed."
  claims: "f8df3e733dca5f4c21a62b6aa6388cc312a1413aa246f591b3df7133d9e2d9b6"
related: []
---

## What happens

This presale sells TEST GEE tokens and is open at the block. Every purchase a buyer pays on chain (USDT, USDC, ETH) needs an ECDSA signature from one stored admin key, an account without code. If the admin's account takes real code, those purchases revert; an EIP-7702 delegation keeps working.

## Evidence

- The [verified code](https://etherscan.io/address/0x5e8e58d5e6805add82371de68aded7ceebda3ed6#code) compares the ECDSA signer of each purchase a buyer pays on chain with the stored admin, which the owner replaces with setAdmin.
- A simulated USDT purchase against the [presale](https://etherscan.io/address/0x5e8e58d5e6805add82371de68aded7ceebda3ed6#code) passes when the stored admin signs and reverts with any other signer.

## Reviewer notes

### Mechanism

buyWithUSDT, buyWithUSDC and buyWithETH each run checkReferralSignature, even with no referrer. verifyReferralSignature builds an EIP-712 digest of (buyer, referrer) under the domain 'Geefi Presale' version 1, recovers it with OpenZeppelin ECDSA.recover and requires the result to equal the stored admin (slot 13). ECDSA.recover reverts ECDSAInvalidSignature when the precompile returns zero, so under EIP-8151 an admin with real code makes every purchase a buyer pays on chain revert. buyWithNowPayments (onlyOwnerOrAdmin) records a purchase with no signature and no payment on chain; the owner and the admin each call it successfully at the block (simulated), and a call from the admin's own account does not depend on ecrecover. setAdmin (onlyOwner) replaces the admin. At block 26,438,999: owner 0x478f...70aa and admin 0x940e...11d3 are accounts without code; not paused; startTime 1,761,667,302 is before the block time 1,794,969,479; currentStep 7 of 9 rounds. A simulation with the admin slot pointed at a test key and USDT balance and allowance given to a buyer passes the purchase; the same signature with the real admin reverts InvalidReferral. The presale holds 72,000,095.46 TEST GEE; tokens sold minus claimed is about 1.04 million, and referral bonuses of 51,588.02 TEST GEE are credited to deposits on top of that; the owner can withdraw 70,958,338.01 by withdrawSaleToken (simulated). It holds no ETH, USDT or USDC.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: verifyReferralSignature uses ECDSA.recover only and the code has no isValidSignature selector.
- Ruled out: a direct path for the same act: buyWithNowPayments lets the owner or admin credit a buyer without a signature, but takes no payment on chain, so it is not the buyer's own purchase.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover calls the precompile through Solidity's ecrecover with all gas.
- Ruled out: a signature another party holds and relies on: the referral proof only lets the named buyer pay for tokens; nothing is owed on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
