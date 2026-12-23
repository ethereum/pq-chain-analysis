---
id: cyanpaymentplanv2-e803684b-rotate-signer-before-migrating
format: 2
title: Cyan payment plans stop if the platform signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A notice for the stored signer key, which the admin can replace before it takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0'
  name: CyanPaymentPlanV2
  project: cyan
  label: 'deployed by Cyan: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x4302e933916c5acb7c6b61acb961a9721295511b#code
  proxy_of: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x891222addfaf54ab043152e651d7908433941374'
value:
  usd: 3714
  whose: operator
  basis: held
activity:
  txs_90d: 164
impact: liveness
action: Set a new signer with updateCyanSignerAddress before the signer key's account takes real code.
evidence_level: source
checks:
- id: ecdsa-plan
  source: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  file: contracts/main/payment-plan/PaymentPlanV2Logic.sol
  line: 230
  has: if (signedHash.recover(sign.signature) != signer) revert InvalidSignature();
  says: a plan signature is recovered with ECDSA and must equal the signer passed in
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-revive
  source: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  file: contracts/main/payment-plan/PaymentPlanV2Logic.sol
  line: 251
  has: if (signedHash.recover(revival.signature) != signer) revert InvalidSignature();
  says: a revival signature is recovered with ECDSA and must equal the signer passed in
  for:
  - what
- id: ecdsa-unwind
  source: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  file: contracts/main/payment-plan/PaymentPlanV2Logic.sol
  line: 266
  has: if (signedHash.recover(sign.signature) != signer) revert InvalidSignature();
  says: an OpenSea early unwind signature is recovered with ECDSA and must equal the signer passed in
  for:
  - what
- id: use-create
  source: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  file: contracts/main/payment-plan/CyanPaymentPlanV2.sol
  line: 323
  has: PaymentPlanV2Logic.verifySignature(item, plan, planId, cyanSigner, sign);
  says: pawn plans are checked against the stored cyanSigner (createBNPL does the same at line 89)
  for:
  - evidence-1
  - what
- id: use-revive
  source: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  file: contracts/main/payment-plan/CyanPaymentPlanV2.sol
  line: 610
  has: PaymentPlanV2Logic.verifyRevivalSignature(planId, _paymentPlan.plan.counterPaidPayments, cyanSigner, revival);
  says: revive checks the revival signature against the stored cyanSigner
  for:
  - what
- id: use-unwind
  source: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  file: contracts/main/payment-plan/CyanPaymentPlanV2.sol
  lines:
  - 490
  - 497
  has: cyanSigner,
  says: earlyUnwindOpensea checks its signature against the stored cyanSigner
  for:
  - what
- id: signer-slot
  storage: '0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0'
  slot: 204
  is: '0x0000000000000000000000004477332adc9545c48a4e5a10e1a202cf224fae93'
  says: the stored cyanSigner is 0x4477332adc9545c48a4e5a10e1a202cf224fae93
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x4477332adc9545c48a4e5a10e1a202cf224fae93'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: setter
  source: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  file: contracts/main/payment-plan/CyanPaymentPlanV2.sol
  lines:
  - 709
  - 712
  has: function updateCyanSignerAddress(address _cyanSigner) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin role can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-role
  call: '0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdf57686394c637e38c05e595df31c58d25d8e50c'
  is: true
  says: 0xdf57…e50c holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-nonce
  nonce: '0xdf57686394c637e38c05e595df31c58d25d8e50c'
  is: 981
  says: the admin account has sent 981 transactions, so it is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0'
  is: 1211775860703816347
  says: the contract holds about 1.21 ETH
  for:
  - whose
- id: fee-eth
  call: '0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0'
  fn: claimableServiceFee(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1211775860703816346
  says: all but 1 wei of the ETH held is claimable service fee
  for:
  - whose
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0'
  is: 1528094963
  says: the contract holds about 1,528 USDC
  for:
  - whose
- id: fee-usdc
  call: '0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0'
  fn: claimableServiceFee(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 1528094863
  says: all but 0.0001 of the USDC held is claimable service fee
  for:
  - whose
- id: claim
  source: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  file: contracts/main/payment-plan/CyanPaymentPlanV2.sol
  line: 719
  has: function claimServiceFee(address currencyAddress) external nonReentrant onlyRole(DEFAULT_ADMIN_ROLE) {
  says: only the default admin role claims the service fees
  for:
  - whose
- id: tx-pawn
  tx: '0x04d2fed394b4f7c88cc27d1db51011b759eddd2c86f8290c230f18f82015256b'
  to: '0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0'
  ok: true
  says: a createPawn call to this address succeeded at block 26,342,846
  for:
  - evidence-3
- id: team
  source: '0x4302e933916c5acb7c6b61acb961a9721295511b'
  file: contracts/main/payment-plan/CyanPaymentPlanV2.sol
  line: 17
  has: /// @author Bulgantamir Gankhuyag - <bulgaa@usecyan.com>
  says: the author line names the Cyan team's own domain, usecyan.com
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e803684b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Works until the signer key''s account takes real code'' is false: the card''s
    own createPawn transaction reverts under EIP-8151 alone with the signer still an EOA; say the signed path keeps
    working only with enough gas, and file the tight-gas failure as its own PQ-18 card (needs an eip8151_more_gas
    replay to tell a sender''s limit from a fixed budget).; breaks-by-itself: a rated PQ-18 finding for this address
    is missing; the PQ-17 notice itself (signer, setter, admin, value, project) (the card was edited after this
    answer)'
- who: reader-17, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: CyanPaymentPlanV2 proxy (verified implementation 0x4302e933): plan signatures are recovered with
    ECDSA and must equal the stored signer (slot 204, no code); the live admin (DEFAULT_ADMIN_ROLE, 981 txs) can
    replace it with updateCyanSignerAddress: moved to rotate-signer-before-migrating. Project cyan from the @author
    line''s team domain (refuter confirmed note 3). Refuter objected that ''works until the signer migrates'' is
    wrong, since the study''s replay of the createPawn tx reverts under EIP-8151 alone: justification corrected
    by the reader, and that gas issue added as its own sender-gas-limits row. 1.21 ETH of service fees (operator).
    PQ-17, INFORMATIONAL.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CyanPaymentPlanV2 proxy (verified implementation 0x4302e933): plan signatures are recovered with ECDSA and must equal the stored signer (slot 204, no code); the live admin (DEFAULT_ADMIN_ROLE, 981 ..."
  claims: "91c06d9444ee23bff855c0f23a97fc83d34e0d84d33a6801aa26d1cc81dba083"
related: []
---

## What happens

This contract opens BNPL and pawn plans, revives plans and runs OpenSea early unwinds only with an ECDSA signature from one stored platform signer key. If that key's account takes real code, these steps stop until the admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x4302e933916c5acb7c6b61acb961a9721295511b#code) recovers each plan signature with ECDSA and requires the stored platform signer.
- The [admin](https://etherscan.io/address/0xdf57686394c637e38c05e595df31c58d25d8e50c), an account that has sent 981 transactions, can replace the signer with updateCyanSignerAddress.
- A [createPawn transaction](https://etherscan.io/tx/0x04d2fed394b4f7c88cc27d1db51011b759eddd2c86f8290c230f18f82015256b) shows the signed path in use.

## Reviewer notes

### Mechanism

The proxy runs CyanPaymentPlanV2, which calls the PaymentPlanV2Logic library. createBNPL and createPawn (lines 89 and 323), reviveByRefinance (line 225), earlyUnwindOpensea (line 496) and revive (line 610) pass the stored cyanSigner to the library, whose verify functions recover an eth_sign hash with ECDSA and revert unless it equals that signer (lines 230, 251, 266). Storage slot 204 holds the signer 0x4477332adc9545c48a4e5a10e1a202cf224fae93, an account with no code and nonce 0 that signs off chain. updateCyanSignerAddress (line 709, DEFAULT_ADMIN_ROLE) replaces it; hasRole shows the role held by 0xdf57686394c637e38c05e595df31c58d25d8e50c, an account with no code and 981 transactions, which also owns the proxy's ProxyAdmin. earlyUnwindCyan (line 279) recovers a buyer named in the call, which must hold CYAN_ROLE; that role's admin is DEFAULT_ADMIN_ROLE, so the admin can grant it to another buyer. pay, liquidate and the other plan functions take no signature. The ETH and USDC held equal the claimable service fees, which only the admin can claim (line 719).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only: the claim that only an upgrade can replace the signer is wrong; updateCyanSignerAddress (line 709) sets it, and the admin role is held by a live account with 981 transactions.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the library's verify functions compare the ECDSA result only (lines 230, 251, 266, 279).
- Ruled out: a pause or a closed path: the contract has no pause; recoveries of the stored signer are seen in the study's two-week window up to block 26,415,137, and the createPawn transaction at block 26,342,846 succeeded.
- Ruled out: a separate rated issue, not folded in here: the study's replay of transaction 0x04d2fed394b4f7c88cc27d1db51011b759eddd2c86f8290c230f18f82015256b (createPawn, gas limit 449,127, used 424,610 today) reverts under EIP-8151 alone at 442,660 gas, a sender gas limit issue for whoever sets that gas limit; the reader may want to file it on its own card.
- Ruled out: copies: the dossier lists no other address running this proxy's code with value; this address is the richest of its code family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
