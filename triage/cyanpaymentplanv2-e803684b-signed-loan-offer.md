---
id: cyanpaymentplanv2-e803684b-signed-loan-offer
format: 2
title: Cyan's payment plan lends vault funds on one forgeable ECDSA signer key
status: candidate
severity: MEDIUM
justification: A forged Cyan signer key lends the vaults' funds against any item; only an upgrade changes the scheme.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0"
  name: "CyanPaymentPlanV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0#code
  proxy_of: "0x4302e933916c5acb7c6b61acb961a9721295511b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x891222addfaf54ab043152e651d7908433941374"
value:
  usd: 3276
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the payment plan to verify plan approvals with a post-quantum scheme, then rotate the signer.
evidence_level: source
checks:
- id: verify
  source: "0x4302e933916c5acb7c6b61acb961a9721295511b"
  file: contracts/main/payment-plan/PaymentPlanV2Logic.sol
  line: 230
  has: "if (signedHash.recover(sign.signature) != signer) revert InvalidSignature();"
  says: the plan's signature is recovered with ECDSA and must equal the Cyan signer
  for: [what, evidence-1, justification]
- id: pawn-verify
  source: "0x4302e933916c5acb7c6b61acb961a9721295511b"
  file: contracts/main/payment-plan/CyanPaymentPlanV2.sol
  line: 323
  has: "PaymentPlanV2Logic.verifySignature(item, plan, planId, cyanSigner, sign);"
  says: createPawn checks the Cyan signer over the item, plan and amount
  for: [what, evidence-1]
- id: pawn-lend
  source: "0x4302e933916c5acb7c6b61acb961a9721295511b"
  file: contracts/main/payment-plan/CyanPaymentPlanV2.sol
  line: 343
  has: "ICyanVaultV2(payable(item.cyanVaultAddress)).lend("
  says: createPawn then has the named vault lend the signed amount
  for: [what, evidence-2]
- id: set-signer
  source: "0x4302e933916c5acb7c6b61acb961a9721295511b"
  file: contracts/main/payment-plan/CyanPaymentPlanV2.sol
  line: 709
  has: "function updateCyanSignerAddress(address _cyanSigner) external onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: the admin can only store another signer address, still checked with ECDSA
  for: [justification, action]
- id: vault-lend
  source: "0xd8dfc66f21149dda5b6904b9c9bcf3c62db303cd"
  file: contracts/main/CyanVaultV2.sol
  line: 201
  has: "function lend(address to, uint256 amount) external nonReentrant whenNotPaused onlyRole(CYAN_PAYMENT_PLAN_ROLE) {"
  says: a vault lends to whoever the payment plan names
  for: [what, evidence-2]
- id: signer
  storage: "0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0"
  slot: "0xcc"
  is: "0x0000000000000000000000004477332adc9545c48a4e5a10e1a202cf224fae93"
  says: the Cyan signer stored in the plan
  for: [what, notes]
- id: signer-code
  code: "0x4477332adc9545c48a4e5a10e1a202cf224fae93"
  is: empty
  says: the Cyan signer is a key with no code
  for: [what, justification]
- id: eth-role
  call: "0x460e0cd087033a73e1bc5c071711f1f27884968a"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x507793b6688804c17fc033a24c049858152fd713503d8768de9c67313c5a3afd", "0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0"]
  is: true
  says: the ETH vault lets the plan lend
  for: [evidence-2, notes]
- id: usdc-role
  call: "0x99fa02b3a88758e0a748406847a4a1cae2841f3b"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x507793b6688804c17fc033a24c049858152fd713503d8768de9c67313c5a3afd", "0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0"]
  is: true
  says: the USDC vault lets the plan lend
  for: [evidence-2, notes]
- id: eth-max
  call: "0x460e0cd087033a73e1bc5c071711f1f27884968a"
  fn: getMaxWithdrawableAmount()(uint256)
  is: 161830791318245232
  says: the ETH vault can lend 0.16 ETH at the block
  for: [evidence-2]
- id: usdc-max
  call: "0x99fa02b3a88758e0a748406847a4a1cae2841f3b"
  fn: getMaxWithdrawableAmount()(uint256)
  is: 70578169502
  says: the USDC vault can lend 70,578.17 USDC at the block
  for: [evidence-2]
- id: eth-live
  call: "0x460e0cd087033a73e1bc5c071711f1f27884968a"
  fn: paused()(bool)
  is: false
  says: the ETH vault is not paused
  for: [notes]
- id: usdc-live
  call: "0x99fa02b3a88758e0a748406847a4a1cae2841f3b"
  fn: paused()(bool)
  is: false
  says: the USDC vault is not paused
  for: [notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Cyan's payment plan opens a pawn loan when Cyan's one signer key has signed the item, the amount and the vault, checked with ECDSA. The named vault then lends that amount to the caller. A quantum attacker with the signer key signs loans on any item it owns and draws what the vaults can lend.

## Evidence

- [verifySignature](https://etherscan.io/address/0x4302e933916c5acb7c6b61acb961a9721295511b#code) recovers the plan signature with ECDSA and requires the stored Cyan signer before createPawn calls the vault.
- The [ETH vault](https://etherscan.io/address/0x460e0cd087033a73e1bc5c071711f1f27884968a) and [USDC vault](https://etherscan.io/address/0x99fa02b3a88758e0a748406847a4a1cae2841f3b) let this plan lend; they can lend 0.16 ETH and 70,578 USDC at block 26,641,000.

## Reviewer notes

### Mechanism

createPawn (line 323) checks PaymentPlanV2Logic.verifySignature (line 230): the eth_sign hash of (item, plan, planId, expiry, chain id) must recover to cyanSigner (slot 204, an account with no code). It then moves the caller's item into a locked Cyan wallet and calls lend on the vault the signed item names (line 343), which pays the caller (CyanVaultV2 line 201, restricted to the plan's role). The signed plan sets the amount, bounded only by what the vault can lend. updateCyanSignerAddress (line 709) stores another address, still checked with ECDSA; only an upgrade of the proxy changes the scheme. The vaults' lendable balances are the vaults', read at their own addresses; value.usd is what the plan itself holds, and whose stays empty.

### Checks

- eth_getCode at block 26,641,000: 2,112 bytes
- EIP-1967 implementation slot at block 26,641,000: 0x4302e933916c5acb7c6b61acb961a9721295511b
- EIP-1967 admin slot at block 26,641,000: 0x891222addfaf54ab043152e651d7908433941374
- Sourcify/Blockscout/Routescan for 0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x4302e933916c5acb7c6b61acb961a9721295511b: verified, name CyanPaymentPlanV2
- value at block 26,641,000: 1.24 ETH + 2 priced tokens = $3,276
- Value at risk read at the vaults: getMaxWithdrawableAmount on 0x460e0cd0 (ETH) and 0x99fa02b3 (USDC); not added to value.usd, which is this address's own holdings.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
