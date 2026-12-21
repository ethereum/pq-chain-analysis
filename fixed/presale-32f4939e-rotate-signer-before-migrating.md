---
id: presale-32f4939e-rotate-signer-before-migrating
format: 2
title: Presale purchases stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; an OWNER role holder can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0xa52a0ed668637a6c9d62112297121064ed3bbe9a#code
  proxy_of: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  copies: 2
  family: 3264e665b338b653a0e033cd4dc1227b
  upgradeable: 'no'
  admin: '0x5752d795d9ef80539853d8111f6f4f3a3edde781'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new signer with changeSigner before the signer's account 0x12ef…3269 takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/PreSaleMultipleThreshold.sol
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: the quote's signer is recovered with ECDSA and must equal the stored signerWallet
  line: 725
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/PreSaleMultipleThreshold.sol
  has: revert InvalidSignature();
  says: a quote not signed by signerWallet reverts
  lines:
  - 725
  - 727
  for:
  - evidence-1
  - what
- id: digest
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/PreSaleMultipleThreshold.sol
  has: abi.encodePacked( msg.sender, code, referenceTokenPrice, deadline, token, normalizationFactor, normalizationFactorNFT
    )
  says: the signed quote names the buyer, a code, the reference price, a deadline, the token and two normalization
    factors
  lines:
  - 713
  - 723
  for:
  - what
- id: entry-token
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/PreSaleMultipleThreshold.sol
  has: _validatePurchaseWithToken(
  says: purchaseTokenWithToken checks the signed quote
  line: 441
  for:
  - evidence-1
  - what
- id: entry-nft
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/PreSaleMultipleThreshold.sol
  has: _validatePurchaseWithToken(
  says: purchaseNFTWithToken checks the signed quote
  line: 550
  for:
  - evidence-1
  - what
- id: validate
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/PreSaleMultipleThreshold.sol
  has: _validatePurchase(round, deadline, token); _verifyCodeWithPrice(
  says: the quote check runs after the deadline, blacklist, token and round checks
  lines:
  - 788
  - 789
  for:
  - evidence-1
  - what
- id: in-round
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/PreSaleMultipleThreshold.sol
  has: _verifyInRound(round);
  says: a purchase must fall inside the round's window
  line: 698
  for:
  - evidence-3
  - what
- id: round-ended
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/Rounds.sol
  has: if (block.timestamp >= dataRound.endTime) { revert RoundEnded();
  says: a purchase at or after a round's end time reverts
  lines:
  - 234
  - 236
  for:
  - evidence-3
  - what
- id: can-buy
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/PreSaleMultipleThreshold.sol
  has: external canBuy nonReentrant {
  says: purchaseTokenWithToken also needs buyEnabled
  lines:
  - 439
  - 439
  for:
  - notes
- id: claim-path
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/PreSaleMultipleThreshold.sol
  has: if (msg.sender != address(claimsContract)) { revert OnlyClaims();
  says: purchaseWithClaim, the one purchase without a quote, is open only to the claims contract
  lines:
  - 641
  - 643
  for:
  - what
- id: zero
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0));
  says: a zero recovery is reported as an invalid signature
  lines:
  - 148
  - 150
  for:
  - justification
  - what
- id: throw
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: '} else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();'
  says: recover reverts with ECDSAInvalidSignature on a zero recovery
  lines:
  - 172
  - 173
  for:
  - justification
  - what
- id: rotate
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/PreSaleMultipleThreshold.sol
  has: function changeSigner(address newSigner) external checkAddressZero(newSigner) onlyRole(OWNER) {
  says: changeSigner is open to holders of the OWNER role
  line: 341
  for:
  - action
  - evidence-2
  - justification
- id: rotate-store
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/PreSaleMultipleThreshold.sol
  has: signerWallet = newSigner;
  says: changeSigner stores the new signer
  line: 349
  for:
  - action
  - evidence-2
  - justification
- id: new-round
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/Rounds.sol
  has: function createNewRound(uint256 startTime, uint256 endTime, uint256 price) public onlyRole(OWNER) {
  says: an OWNER role holder can create a new round
  line: 93
  for:
  - what
- id: new-round-start
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/Rounds.sol
  has: if (startTime < block.timestamp) { revert InvalidStartTime();
  says: a new round may start at the current time or later
  lines:
  - 241
  - 243
  for:
  - what
- id: allow-tokens
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/Rounds.sol
  has: ) external onlyRole(OWNER) {
  says: an OWNER role holder sets the tokens allowed in a round
  line: 130
  for:
  - notes
- id: pay-project
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/PreSaleMultipleThreshold.sol
  has: token.safeTransferFrom(msg.sender, projectWallet, transferInfo.projectAmount);
  says: a buyer's payment goes from the buyer to the project wallet
  lines:
  - 889
  - 891
  for:
  - whose
- id: pay-platform
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/PreSaleMultipleThreshold.sol
  has: token.safeTransferFrom(msg.sender, platformWallet, transferInfo.platformAmount);
  says: a buyer's payment goes from the buyer to the platform wallet
  lines:
  - 893
  - 895
  for:
  - whose
- id: owner-hash
  call: '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  fn: OWNER()(bytes32)
  is: '0x6270edb7c868f86fda4adedba75108201087268ea345934db8bad688e1feb91b'
  says: the OWNER role id is keccak256("OWNER")
  for:
  - evidence-2
- id: owner-role
  call: '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x6270edb7c868f86fda4adedba75108201087268ea345934db8bad688e1feb91b'
  - '0x5752d795d9ef80539853d8111f6f4f3a3edde781'
  is: true
  says: 0x5752…e781 holds the OWNER role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-admin
  call: '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x6270edb7c868f86fda4adedba75108201087268ea345934db8bad688e1feb91b'
  is: '0x6270edb7c868f86fda4adedba75108201087268ea345934db8bad688e1feb91b'
  says: the OWNER role is its own admin
  for:
  - notes
- id: owner
  call: '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  fn: owner()(address)
  is: '0x5752d795d9ef80539853d8111f6f4f3a3edde781'
  says: the stored owner is 0x5752…e781
  for:
  - notes
- id: owner-code
  code: '0x5752d795d9ef80539853d8111f6f4f3a3edde781'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, which can still send calls
  for:
  - justification
  - what
- id: signer
  call: '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  fn: signerWallet()(address)
  is: '0x12ef0f1c99d8fd50ffd37ccd12b09ef7f1213269'
  says: the stored signer is 0x12ef…3269
  for:
  - action
  - what
- id: signer-code
  code: '0x12ef0f1c99d8fd50ffd37ccd12b09ef7f1213269'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
- id: platform
  call: '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  fn: platformWallet()(address)
  is: '0x12ef0f1c99d8fd50ffd37ccd12b09ef7f1213269'
  says: the platform wallet is the signer's own account
  for:
  - whose
- id: project
  call: '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  fn: projectWallet()(address)
  is: '0x68a6649c2afd27477945a22af9e61b570fbe8ad0'
  says: the project wallet is 0x68a6…8ad0
  for:
  - whose
- id: buy
  call: '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  fn: buyEnabled()(bool)
  is: true
  says: buying is enabled
  for:
  - notes
- id: round-count
  call: '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  fn: getRoundCount()(uint32)
  is: 3
  says: three rounds exist
  for:
  - evidence-3
  - what
- id: round3
  call: '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 3
  is:
  - 1773061500
  - 1773234000
  - 1000000000000000
  says: round 3 ends at time 1,773,234,000
  for:
  - evidence-3
  - what
- id: round2
  call: '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 2
  is:
  - 1772655300
  - 1772827800
  - 1000000000000000
  says: round 2 ends at time 1,772,827,800
  for:
  - what
- id: round1
  call: '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 1
  is:
  - 1772647980
  - 1772654940
  - 1000000000000000
  says: round 1 ends at time 1,772,654,940
  for:
  - what
- id: round3-before
  call: '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 3
  is:
  - 1773061500
  - 1773234000
  - 1000000000000000
  at: 24634385
  says: round 3 had the same end time at block 24,634,385
  for:
  - evidence-3
- id: ts-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1773233999
  at: 24634385
  says: block 24,634,385 is before round 3's end
  for:
  - evidence-3
- id: ts-at
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1773234011
  at: 24634386
  says: block 24,634,386 is at or after round 3's end
  for:
  - evidence-3
- id: ts-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the as-of block is past every round's end
  for:
  - what
- id: record
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/PreSaleMultipleThreshold.sol
  has: claims[msg.sender][round] += toReturn;
  says: a purchase credits the tokens bought to the buyer
  line: 493
  for:
  - notes
- id: pay-claims
  source: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  file: contracts/PreSaleMultipleThreshold.sol
  has: token.safeTransferFrom(msg.sender, address(claimsContract), transferInfo.equivalence);
  says: part of the payment goes from the buyer to the claims contract
  lines:
  - 897
  - 899
  for:
  - whose
- id: creator
  call: '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  fn: CREATOR()(address)
  is: '0x698f7f46d182bba5619169fa60abdc22574c3c40'
  says: the presale was set up by the deployer 0x698f…3c40
  for:
  - notes
- id: impl-unset
  call: '0xa52a0ed668637a6c9d62112297121064ed3bbe9a'
  fn: signerWallet()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation itself has no signer
  for:
  - notes
- id: fac-index
  call: '0x698f7f46d182bba5619169fa60abdc22574c3c40'
  fn: index()(uint256)
  is: 10
  says: the deployer has created ten launchpads
  for:
  - notes
- id: fac-lp3
  call: '0x698f7f46d182bba5619169fa60abdc22574c3c40'
  fn: launchpads(uint256)(address,address)
  args:
  - 3
  is:
  - '0x32f4939e207027a66b485e0ae4e9a6b722abf0d1'
  - '0xc7ce752755419ce149dbcd9a2069be9426d652b2'
  says: this presale is the deployer's launchpad 3
  for:
  - notes
- id: lp4-owner
  call: '0x304cdb7d0ed92b522abf20e43f8b3cb80afbea2a'
  fn: owner()(address)
  is: '0x68a6649c2afd27477945a22af9e61b570fbe8ad0'
  says: launchpad 4's presale has another owner
  for:
  - notes
- id: fac-lp4
  call: '0x698f7f46d182bba5619169fa60abdc22574c3c40'
  fn: launchpads(uint256)(address,address)
  args:
  - 4
  is:
  - '0x304cdb7d0ed92b522abf20e43f8b3cb80afbea2a'
  - '0x461b4a2dd3d66a438dbc95afe94b43d4aa800c3a'
  says: launchpad 4's presale
  for:
  - notes
- id: lp5-owner
  call: '0x709661c767d1b7278544892c48c79f69aa50b519'
  fn: owner()(address)
  is: '0x68a6649c2afd27477945a22af9e61b570fbe8ad0'
  says: launchpad 5's presale has another owner
  for:
  - notes
- id: fac-lp5
  call: '0x698f7f46d182bba5619169fa60abdc22574c3c40'
  fn: launchpads(uint256)(address,address)
  args:
  - 5
  is:
  - '0x709661c767d1b7278544892c48c79f69aa50b519'
  - '0xf48a7ce7a50cfc984ae46ef349f90e48a2f441e7'
  says: launchpad 5's presale
  for:
  - notes
- id: lp6-owner
  call: '0xc76038c8e93d24edf091345f26b67d86c6470a75'
  fn: owner()(address)
  is: '0x0e7267b14f6e06fc004b96454372063418026c77'
  says: launchpad 6's presale has another owner
  for:
  - notes
- id: fac-lp6
  call: '0x698f7f46d182bba5619169fa60abdc22574c3c40'
  fn: launchpads(uint256)(address,address)
  args:
  - 6
  is:
  - '0xc76038c8e93d24edf091345f26b67d86c6470a75'
  - '0xf11bc55c3453f3b6e94616d4128d2473e7577455'
  says: launchpad 6's presale
  for:
  - notes
- id: lp7-owner
  call: '0x82e217b5cc6b2af34d86c070e48a8b72b3056e01'
  fn: owner()(address)
  is: '0x0e7267b14f6e06fc004b96454372063418026c77'
  says: launchpad 7's presale has another owner
  for:
  - notes
- id: fac-lp7
  call: '0x698f7f46d182bba5619169fa60abdc22574c3c40'
  fn: launchpads(uint256)(address,address)
  args:
  - 7
  is:
  - '0x82e217b5cc6b2af34d86c070e48a8b72b3056e01'
  - '0xd6a23a9f27ee8f1c9ec4f3770b89bf219878174f'
  says: launchpad 7's presale
  for:
  - notes
- id: lp8-owner
  call: '0xe369aa3da6db1f8d5a946987e4130bdb863f9ed2'
  fn: owner()(address)
  is: '0x0e7267b14f6e06fc004b96454372063418026c77'
  says: launchpad 8's presale has another owner
  for:
  - notes
- id: fac-lp8
  call: '0x698f7f46d182bba5619169fa60abdc22574c3c40'
  fn: launchpads(uint256)(address,address)
  args:
  - 8
  is:
  - '0xe369aa3da6db1f8d5a946987e4130bdb863f9ed2'
  - '0x2003ce7913ad708f178c6320384113bb6bca7780'
  says: launchpad 8's presale
  for:
  - notes
- id: lp9-owner
  call: '0x644cc7c8de97ff27e7cd0c7619e2534a1e0b6c70'
  fn: owner()(address)
  is: '0x0e7267b14f6e06fc004b96454372063418026c77'
  says: launchpad 9's presale has another owner
  for:
  - notes
- id: fac-lp9
  call: '0x698f7f46d182bba5619169fa60abdc22574c3c40'
  fn: launchpads(uint256)(address,address)
  args:
  - 9
  is:
  - '0x644cc7c8de97ff27e7cd0c7619e2534a1e0b6c70'
  - '0x5e6706a13c5799c46974119488daeb513c2916e4'
  says: launchpad 9's presale
  for:
  - notes
- id: lp10-owner
  call: '0x105811491d4a6e08bfe2e790ba22c8aa779ad143'
  fn: owner()(address)
  is: '0x0e7267b14f6e06fc004b96454372063418026c77'
  says: launchpad 10's presale has another owner
  for:
  - notes
- id: fac-lp10
  call: '0x698f7f46d182bba5619169fa60abdc22574c3c40'
  fn: launchpads(uint256)(address,address)
  args:
  - 10
  is:
  - '0x105811491d4a6e08bfe2e790ba22c8aa779ad143'
  - '0x0a4b82a6a0f00e4fcd564579e94296d59c483bf5'
  says: launchpad 10's presale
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
- who: r-32f4939e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PreSale clone 0x32f4 (LaunchpadDeployer 0x698f launchpad 3): direct purchases need a quote that
    ECDSA-recovers to the one stored signerWallet 0x12ef (no code); OZ 5.1 reverts ECDSAInvalidSignature on a zero
    recovery; no ERC-1271 and no unsigned path (purchaseWithClaim only from the Claims contract, whose own path
    is off). Dormant: all 3 rounds ended (last at block 24,634,386); the OWNER holder (EIP-7702-delegated account)
    can createNewRound or changeSigner. Buyers'' recorded allocations are not rechecked against a signature. whose
    = operator (payments forwarded, holds 0 ETH). LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only purchases, owner-controlled signer rotation, and ended rounds that can reopen; no duplicate finding exists."
  claims: "e1652c9fb8f4b7bb3ef6d0dd064361fddcd8a7335bc15e2e599eff3e3935bfe2"
related: []
---

## What happens

This presale's two direct purchase functions need a quote signed by its one stored signer, checked with ECDSA. If that signer's account takes real code, the check reverts and these purchases stop; an EIP-7702 delegation keeps working. All three rounds have ended; the owner can open new ones.

## Evidence

- [_verifyCodeWithPrice](https://etherscan.io/address/0xa52a0ed668637a6c9d62112297121064ed3bbe9a#code) recovers the quote's signer with ECDSA and reverts unless it equals signerWallet; both purchase functions call it.
- [changeSigner](https://etherscan.io/address/0xa52a0ed668637a6c9d62112297121064ed3bbe9a#code) lets an OWNER role holder replace the signer; [0x5752…e781](https://etherscan.io/address/0x5752d795d9ef80539853d8111f6f4f3a3edde781) holds that role.
- The third and last [round](https://etherscan.io/address/0xa52a0ed668637a6c9d62112297121064ed3bbe9a#code) ended at block 24,634,386; a purchase at or after a round's end reverts.

## Reviewer notes

### Mechanism

purchaseTokenWithToken and purchaseNFTWithToken call _validatePurchaseWithToken, which checks the deadline, the blacklist, that the token is allowed in the round and that the time is inside the round, then hashes the caller, a code, the reference price, the deadline, the token and two normalization factors, and recovers the signer with OpenZeppelin 5.1 ECDSA.recover. It reverts with InvalidSignature unless the result equals signerWallet, 0x12ef…3269, an account without code that is also the platform wallet. A valid quote moves the buyer's payment from the buyer's wallet to the project wallet, the platform wallet and the claims contract, and credits the tokens bought to the buyer. Under EIP-8151, once the signer's account takes real code, ecrecover returns zero and recover reverts with ECDSAInvalidSignature, so both purchase functions fail until the signer is replaced. changeSigner, open to OWNER role holders, stores a new signer; 0x5752…e781, an account with an EIP-7702 delegation, holds the role, which is its own admin. At the block buying is enabled but all three rounds have ended, the last at block 24,634,386, so the signed path is dormant; an OWNER role holder can reopen it with createNewRound and updateAllowedTokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifyCodeWithPrice compares only the ECDSA recovery with signerWallet (line 725).
- Ruled out: a direct path for the same act: the one purchase without a quote, purchaseWithClaim, is open only to the claims contract (lines 641-643); the signer has no call that approves a purchase.
- Ruled out: a rated re-checked-voucher issue: a buyer pays only when the quote is used, and an OWNER role holder can void every unused quote with changeSigner without migrating.
- Ruled out: an unused implementation: this address is the deployer 0x698f…3c40's launchpad 3, set up with a signer; the implementation 0xa52a…be9a has none.
- Ruled out: a later deployment replacing this one: the deployer's launchpads 4 to 10, created after it, have other owners than 0x5752…e781.
- Ruled out: a gas fault: recover calls the precompile through Solidity's ecrecover, with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
