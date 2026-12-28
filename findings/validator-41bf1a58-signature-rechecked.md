---
id: validator-41bf1a58-signature-rechecked
format: 2
title: Nahmii challengers lose their challenge if the payer's account takes real code
status: confirmed
severity: HIGH
justification: A challenger who relied on the payment loses; the settlement contracts' live deployer can point them
  at a new validator.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca'
  name: Validator
  project: nahmii
  code: verified
  code_url: https://etherscan.io/address/0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf05179bac3d1fbef58a2fcd7ad0f769840027cc6'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Deploy a validator that asks wallets with real code through ERC-1271, and have the settlement contracts'
  deployer call setValidator.
evidence_level: source
checks:
- id: ethrecover
  source: '0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca'
  file: Validator.sol
  line: 2481
  has: return ecrecover(prefixedHash, v, r, s);
  says: ethrecover recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: issignedby
  source: '0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca'
  file: Validator.sol
  lines:
  - 2505
  - 2511
  has: return signer == ethrecover(hash, v, r, s);
  says: isSignedBy compares the recovered address with the wallet argument
  for:
  - evidence-1
  - what
- id: walletfn
  source: '0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca'
  file: Validator.sol
  lines:
  - 2542
  - 2548
  has: return isSignedBy(hash, signature.v, signature.r, signature.s, wallet);
  says: isGenuineWalletSignature passes the wallet argument to isSignedBy
  for:
  - evidence-1
  - what
- id: walletseal
  source: '0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca'
  file: Validator.sol
  lines:
  - 2566
  - 2573
  has: return isGenuinePaymentWalletHash(payment) && isGenuineWalletSignature(payment.seals.wallet.hash, payment.seals.wallet.signature,
    payment.sender.wallet);
  says: isGenuinePaymentWalletSeal requires the signature to recover to payment.sender.wallet
  for:
  - action
  - evidence-1
  - justification
  - what
- id: seals
  source: '0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca'
  file: Validator.sol
  line: 2589
  has: return isGenuinePaymentWalletSeal(payment) && isGenuinePaymentOperatorSeal(payment);
  says: isGenuinePaymentSeals requires the wallet seal and the operator seal
  for:
  - evidence-1
  - what
- id: opseal
  source: '0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca'
  file: Validator.sol
  lines:
  - 2490
  - 2496
  has: return signerManager.isSigner(ethrecover(hash, v, r, s));
  says: the operator seal must recover to a registered signer in signerManager
  for:
  - notes
- id: validator-challenge
  call: '0x906fd331f5e382f05b8ae26900140c37f0db139a'
  fn: validator()(address)
  is: '0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca'
  says: DriipSettlementChallengeByPayment reads this Validator at the block
  for:
  - evidence-2
  - evidence-3
  - what
- id: validator-dispute
  call: '0x8f50e4b36fe1c34cdee57094b19c0d92ab46d153'
  fn: validator()(address)
  is: '0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca'
  says: DriipSettlementDisputeByPayment reads this Validator at the block
  for:
  - evidence-2
  - what
- id: validator-settle
  call: '0xd2600fd59786b44c4869066018870aa33417f8f2'
  fn: validator()(address)
  is: '0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca'
  says: DriipSettlementByPayment reads this Validator at the block
  for:
  - notes
- id: dispute-addr
  call: '0x906fd331f5e382f05b8ae26900140c37f0db139a'
  fn: driipSettlementDisputeByPayment()(address)
  is: '0x8f50e4b36fe1c34cdee57094b19c0d92ab46d153'
  says: the challenge contract forwards challenges to DriipSettlementDisputeByPayment
  for:
  - evidence-2
- id: challenge
  source: '0x906fd331f5e382f05b8ae26900140c37f0db139a'
  file: DriipSettlementChallengeByPayment.sol
  lines:
  - 10144
  - 10149
  has: function challengeByPayment(address wallet, PaymentTypesLib.Payment memory payment) public onlyOperationalModeNormal
    { driipSettlementDisputeByPayment.challengeByPayment(wallet, payment, msg.sender);
  says: challengeByPayment is public and forwards to the dispute contract
  for:
  - evidence-2
  - justification
  - what
- id: dispute
  source: '0x8f50e4b36fe1c34cdee57094b19c0d92ab46d153'
  file: DriipSettlementDisputeByPayment.sol
  lines:
  - 7292
  - 7296
  has: function challengeByPayment(address wallet, PaymentTypesLib.Payment memory payment, address challenger) public
    onlyEnabledServiceAction(CHALLENGE_BY_PAYMENT_ACTION) onlySealedPayment(payment) onlyPaymentSender(payment,
    wallet)
  says: the dispute contract's challengeByPayment requires onlySealedPayment
  for:
  - evidence-2
  - what
- id: sealed
  source: '0x8f50e4b36fe1c34cdee57094b19c0d92ab46d153'
  file: DriipSettlementDisputeByPayment.sol
  lines:
  - 2904
  - 2906
  has: modifier onlySealedPayment(PaymentTypesLib.Payment memory payment) { require(validator.isGenuinePaymentSeals(payment),
    "Payment seals not genuine [Validatable.sol:65]");
  says: the challenge reverts unless this Validator says both payment seals are genuine
  for:
  - evidence-2
  - justification
  - what
- id: reward
  source: '0x8f50e4b36fe1c34cdee57094b19c0d92ab46d153'
  file: DriipSettlementDisputeByPayment.sol
  lines:
  - 7330
  - 7337
  has: _settleRewards(wallet, payment.sender.balances.current, payment.currency, challenger); driipSettlementChallengeState.disqualifyProposal(
  says: a valid challenge locks a reward for the challenger and disqualifies the proposal
  for:
  - what
- id: enabled
  call: '0x8f50e4b36fe1c34cdee57094b19c0d92ab46d153'
  fn: isEnabledServiceAction(address,string)(bool)
  args:
  - '0x906fd331f5e382f05b8ae26900140c37f0db139a'
  - challenge_by_payment
  is: true
  says: challenge_by_payment is enabled for the challenge contract at the block
  for:
  - evidence-3
  - what
- id: normal
  call: '0x78966acb215bfe03dc5d41a1c0689bff4a0d5352'
  fn: isOperationalModeNormal()(bool)
  is: true
  says: Nahmii's configuration is in normal operational mode at the block
  for:
  - evidence-3
  - what
- id: deployer
  call: '0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca'
  fn: deployer()(address)
  is: '0xf05179bac3d1fbef58a2fcd7ad0f769840027cc6'
  says: this Validator's deployer and reconfigure key is 0xf05179ba
  for:
  - admin
- id: deployer-challenge
  call: '0x906fd331f5e382f05b8ae26900140c37f0db139a'
  fn: deployer()(address)
  is: '0xf05179bac3d1fbef58a2fcd7ad0f769840027cc6'
  says: the challenge contract's deployer is 0xf05179ba
  for:
  - action
  - justification
- id: deployer-dispute
  call: '0x8f50e4b36fe1c34cdee57094b19c0d92ab46d153'
  fn: deployer()(address)
  is: '0xf05179bac3d1fbef58a2fcd7ad0f769840027cc6'
  says: the dispute contract's deployer is 0xf05179ba
  for:
  - action
  - justification
- id: eoa
  code: '0xf05179bac3d1fbef58a2fcd7ad0f769840027cc6'
  is: empty
  says: the deployer account has no code
  for:
  - action
  - justification
- id: nonce
  nonce: '0xf05179bac3d1fbef58a2fcd7ad0f769840027cc6'
  is: 2014
  says: the deployer account has sent 2,014 transactions
  for:
  - action
  - justification
- id: setvalidator-src
  source: '0x906fd331f5e382f05b8ae26900140c37f0db139a'
  file: DriipSettlementChallengeByPayment.sol
  lines:
  - 2887
  - 2899
  has: function setValidator(Validator newValidator) public onlyDeployer
  says: setValidator on the challenge contract is onlyDeployer
  for:
  - action
  - justification
- id: setvalidator
  selector: '0x906fd331f5e382f05b8ae26900140c37f0db139a'
  fn: setValidator(address)
  absent: false
  says: setValidator(address) is in the challenge contract's bytecode
  for:
  - action
  - justification
- id: no1271
  selector: '0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the Validator has no ERC-1271 isValidSignature selector
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address when the recovered account has real code
  for:
  - what
- id: team
  ref: https://github.com/hubiinetwork/nahmii-contracts/blob/7987f29ff969d8adcdb2c914f186272526ddee19/contracts/Validator.sol
  says: Nahmii's own repository holds this Validator code
  for:
  - project
- id: src-nahmii
  source: '0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca'
  file: Validator.sol
  line: 295
  has: library NahmiiTypesLib {
  says: the verified source names Nahmii
  for:
  - project
- id: implslot
  storage: '0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero
  for:
  - upgradeable
- id: noupgrade
  selector: '0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca'
  fn: upgradeTo(address)
  absent: true
  says: the Validator has no upgradeTo selector
  for:
  - upgradeable
- id: op-signer
  call: '0x78ac6bb4e09b4d8be7eaddcc7dce567298980fe2'
  fn: isSigner(address)(bool)
  args:
  - '0xf05179bac3d1fbef58a2fcd7ad0f769840027cc6'
  is: true
  says: the operator key 0xf05179ba is a registered signer
  for:
  - notes
- id: op-register
  source: '0x78ac6bb4e09b4d8be7eaddcc7dce567298980fe2'
  file: SignerManager.sol
  lines:
  - 343
  - 345
  has: function registerSigner(address newSigner) public onlyOperator
  says: the operator can register another signer
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-41bf1a58, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: challengeByPayment disqualifies the wallet''s settlement-challenge proposal; the challenger
    does not dispute a settlement, and the check runs when the challenger moves to disqualify the proposal.; what-3:
    when the wallet has real code the challenger''s challenge reverts and the wallet''s settlement-challenge proposal
    stands; the settlement does not stand, because a valid challenge disqualifies the proposal.; title: ''Nahmii
    settlement challenges fail'' misreads the direction; the wallet''s set (the card was edited after this answer)'
- who: reader-170, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Nahmii Validator 0x41bf1a58: the wallet seal fails for real code; a challenger''s challengeByPayment
    reverts and the wallet''s settlement proposal stands. The settlement contracts'' live deployer can call setValidator,
    so LOW funds-loss. Refuter objected to the direction of the challenge and title; corrected what-2, what-3, evidence-2
    and title; settled with note.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the Validator's wallet seal fails for real code, the challenger's challenge reverts and the proposal stands; the live deployer can replace it, LOW fits."
  claims: "d6f62ba0fc970592997c89e3345277976979d20462444ff1caea92c3d10d3357"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "532c4607548ca3cd78f72432fc42d88194ee9c11b3ef1122c609027ae21159f3"
related: []
---

## What happens

Nahmii's Validator recovers the wallet's payment signature and compares it with the payment sender. A challenger calls it to disqualify the wallet's settlement proposal with a sealed payment. With real code at the wallet, recovery returns nothing, the challenge reverts and the proposal stands.

## Evidence

- [Validator](https://etherscan.io/address/0x41bf1a5879ce7daef38bd2abbe3e016ec6f16dca#code) recovers a payment wallet's signature with ecrecover and compares it with the payment's sender; isGenuinePaymentSeals requires that seal.
- [DriipSettlementDisputeByPayment](https://etherscan.io/address/0x8f50e4b36fe1c34cdee57094b19c0d92ab46d153#code) requires validator.isGenuinePaymentSeals in challengeByPayment, reached through DriipSettlementChallengeByPayment.
- [DriipSettlementChallengeByPayment](https://etherscan.io/address/0x906fd331f5e382f05b8ae26900140c37f0db139a#code) reads this address as its validator; the challenge action is enabled and Nahmii is in normal mode at block 26,438,999.

## Reviewer notes

### Mechanism

ethrecover (Validator.sol 2474-2482) prefixes the hash and calls ecrecover. isSignedBy (2505-2511) compares the result with its signer argument; isGenuineWalletSignature (2542-2548) passes the wallet; isGenuinePaymentWalletSeal (2566-2573) hashes the payment with paymentHasher and requires recovery to payment.sender.wallet. isGenuinePaymentSeals (2584-2590) requires that wallet seal and the operator seal, checked with signerManager.isSigner (2490-2496). DriipSettlementChallengeByPayment.challengeByPayment (0x906fd331, 10144-10149) forwards to DriipSettlementDisputeByPayment.challengeByPayment (0x8f50e4b3, 7292-7296), whose onlySealedPayment modifier (2904-2906) requires validator.isGenuinePaymentSeals(payment). Both read validator() = this address at the block; challenge_by_payment is enabled and Configuration 0x78966acb is in normal mode. After the wallet's account takes real code, ecrecover returns nothing, the wallet seal is false and the call reverts before _settleRewards and disqualifyProposal (7330-7337), so the proposal stands. No ERC-1271 path exists. Deployer of this Validator and of the settlement contracts is 0xf05179ba (EOA, nonce 2014); setValidator (0x906fd331, 2887-2899) is onlyDeployer, so a new validator can be installed.

Rated HIGH (R4, the owner, 2026-12-25): the challenger loses without the update.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: ethrecover calls ecrecover directly (2481) and isValidSignature is absent (check no1271).
- Ruled out: a challenge without the wallet's seal: DriipSettlementDisputeByPayment.challengeByPayment is the only challenge function and carries onlySealedPayment (7292-7296, 2904-2906).
- Ruled out: taking the payment back without migrating: the seal is read from the payment in the call (2566-2573), not a stored voucher; stopChallenge (0x906fd331, 9857-9864) only ends a wallet-initiated proposal and gives up the settlement.
- Ruled out: the amended EIP-8151 vouch: only the wallet's own code can write it, and the wallet gains when the challenge fails, so it will not vouch (check eip).
- Ruled out: a closed path: Configuration 0x78966acb is in normal mode (check normal) and challenge_by_payment is enabled (check enabled).
- Ruled out: a proxy or upgrade: EIP-1967 implementation slot zero and upgradeTo absent (checks implslot, noupgrade); its deployer can change signerManager, paymentHasher and configuration, none of which changes the wallet seal.
- Ruled out: other copies: none listed; the settlement contracts read this address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the challenger loses without the update.

