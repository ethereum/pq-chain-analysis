---
id: cyanpaymentplanv2-e803684b-signed-loan-offer
format: 2
title: Cyan's payment plan lends vault funds on one forgeable ECDSA signer key
status: confirmed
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
  whose: operator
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
- id: eth-vault-code
  storage: "0x460e0cd087033a73e1bc5c071711f1f27884968a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d8dfc66f21149dda5b6904b9c9bcf3c62db303cd"
  says: the ETH vault is a proxy to the vault code whose lend function is cited
  for: [evidence-2, notes]
- id: usdc-vault-code
  storage: "0x99fa02b3a88758e0a748406847a4a1cae2841f3b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000d8dfc66f21149dda5b6904b9c9bcf3c62db303cd"
  says: the USDC vault is a proxy to the same vault code
  for: [evidence-2, notes]
- id: usdc-currency
  call: "0x99fa02b3a88758e0a748406847a4a1cae2841f3b"
  fn: getCurrencyAddress()(address)
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: the second vault lends USDC
  for: [evidence-2]
- id: eth-currency
  call: "0x460e0cd087033a73e1bc5c071711f1f27884968a"
  fn: getCurrencyAddress()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the first vault lends native ETH
  for: [evidence-2]
- id: vault-deposits
  source: "0xd8dfc66f21149dda5b6904b9c9bcf3c62db303cd"
  file: contracts/main/CyanVaultV2.sol
  lines: [189, 194]
  has: "_cyanVaultTokenContract.mint(cyanWalletAddress, mintAmount);"
  says: deposit takes the depositor's currency and mints vault shares to the depositor's Cyan wallet
  for: [what]
- id: no-collection-list
  source: "0x4302e933916c5acb7c6b61acb961a9721295511b"
  file: contracts/main/payment-plan/PaymentPlanV2Logic.sol
  lines: [178, 183]
  has: "if (item.contractAddress == address(0)) revert InvalidAddress();"
  says: the plan checks of the item are only non-zero addresses and the item type and amount; the collection is whatever was signed
  for: [what, notes]
- id: pawn-recent-1
  tx: "0xcfb659ccfcc655cbb9d1c5b4a9c8ea1ece883bf00d841c5ce07c04dce9964d56"
  to: "0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0"
  ok: true
  says: a transaction to the plan succeeded at block 26,636,624
  for: [notes]
- id: pawn-recent-2
  tx: "0xddd0a83555fbe486f5ccfe402ad955bc68dff4fb12d00eac21b240701177afdb"
  to: "0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0"
  ok: true
  says: another transaction to the plan succeeded at block 26,636,629
  for: [notes]
- id: pawn-logs
  logs: "0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0"
  topic: "0xe3c5a8fbdc814f563f15d04282af0e83465c96f99634799decb45e715d5908d1"
  from: 26635001
  to: 26637000
  count: 2
  says: two CreatedPawn events in blocks 26,635,001 to 26,637,000
  for: [notes]
- id: proxy-admin-owner
  call: "0x891222addfaf54ab043152e651d7908433941374"
  fn: owner()(address)
  is: "0xdf57686394c637e38c05e595df31c58d25d8e50c"
  says: the proxy admin, which can upgrade the plan, is owned by one account
  for: [justification, action, notes]
- id: owner-key
  code: "0xdf57686394c637e38c05e595df31c58d25d8e50c"
  is: empty
  says: that owner is a key with no code
  for: [justification, notes]
- id: owner-live
  nonce: "0xdf57686394c637e38c05e595df31c58d25d8e50c"
  min: 981
  says: the owner key has sent at least 981 transactions
  for: [justification, action, notes]
- id: owner-admin-role
  call: "0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xdf57686394c637e38c05e595df31c58d25d8e50c"]
  is: true
  says: the same key holds the plan's admin role, which sets the signer
  for: [action, notes]
- id: fee-eth
  call: "0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0"
  fn: claimableServiceFee(address)(uint256)
  args: ["0x0000000000000000000000000000000000000000"]
  is: 1242427766233923011
  says: the ETH the plan holds, but one wei, is service fee booked for the admin to claim
  for: [whose, notes]
- id: fee-usdc
  call: "0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0"
  fn: claimableServiceFee(address)(uint256)
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: 1533930202
  says: the USDC service fee booked for the admin to claim
  for: [whose, notes]
- id: usdc-held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0"]
  is: 1533930302
  says: the USDC the plan holds, 100 units above the booked fee
  for: [whose, notes]
- id: weth-held
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0"]
  is: 100000000000
  says: the plan holds 100 gwei of WETH, dust
  for: [whose, notes]
- id: fee-claim
  source: "0x4302e933916c5acb7c6b61acb961a9721295511b"
  file: contracts/main/payment-plan/CyanPaymentPlanV2.sol
  line: 719
  has: "function claimServiceFee(address currencyAddress) external nonReentrant onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: the booked service fee is paid out to the admin
  for: [whose, notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The lender's or signer's ECDSA check, what it moves, the pause or in-use state and who can change it all rest on passing checks of the source and the node at the block."
  claims: "a4a2a7d7a8a6125a4d0968c8d95bd30cc20dd6b69974f372630559fd7db8d4bd"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The lender's or signer's ECDSA check, what it moves, the pause or in-use state and who can change it all rest on passing checks of the source and the node at the block."
  claims: "5e614a14b1fe6e740442e729700439f30ea0a268b7c74d0209f7aa172e0f4dbe"
related: []
---

## What happens

Cyan's payment plan opens a pawn loan when Cyan's one signer key has signed the item, amount and vault, checked with ECDSA. The vault then lends that amount from its depositors' funds. A quantum attacker with the key signs loans against worthless items and draws what the vaults can lend.

## Evidence

- [verifySignature](https://etherscan.io/address/0x4302e933916c5acb7c6b61acb961a9721295511b#code) recovers the plan signature with ECDSA and requires the stored Cyan signer before createPawn calls the vault.
- The [ETH vault](https://etherscan.io/address/0x460e0cd087033a73e1bc5c071711f1f27884968a) and [USDC vault](https://etherscan.io/address/0x99fa02b3a88758e0a748406847a4a1cae2841f3b) let this plan lend; they can lend 0.16 ETH and 70,578 USDC at block 26,641,000.

## Reviewer notes

### Mechanism

createPawn (line 323) checks PaymentPlanV2Logic.verifySignature (line 230): the eth_sign hash of (item, plan, planId, expiry, chain id) must recover to cyanSigner (slot 204, an account with no code). The item checks (lines 178-183) list no allowed collections. It then moves the caller's item into a locked Cyan wallet and calls lend on the vault the signed item names (line 343), which pays the caller (CyanVaultV2 line 201, restricted to the plan's role; both vaults are proxies to that code). Vault deposits mint shares to depositors (lines 189-194). The signed plan sets the amount, bounded only by what the vault can lend. The plan has no pause. updateCyanSignerAddress (line 709) stores another address, still checked with ECDSA; only an upgrade of the proxy changes the scheme. The proxy admin's owner is one key with no code that has sent at least 981 transactions and also holds the plan's admin role: one live operator can upgrade (MEDIUM, step 3). value.usd is what the plan itself holds: its ETH and USDC match the service fee booked for the admin to claim (line 719), so whose is operator.

### Checks

- eth_getCode at block 26,641,000: 2,112 bytes
- EIP-1967 implementation slot at block 26,641,000: 0x4302e933916c5acb7c6b61acb961a9721295511b
- EIP-1967 admin slot at block 26,641,000: 0x891222addfaf54ab043152e651d7908433941374
- Sourcify/Blockscout/Routescan for 0xe803684b9e391d01dc1cdf76bac9ae3a596b2ae0: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x4302e933916c5acb7c6b61acb961a9721295511b: verified, name CyanPaymentPlanV2
- value at block 26,641,000: 1.24 ETH + 2 priced tokens = $3,276
- Value at risk read at the vaults: getMaxWithdrawableAmount on 0x460e0cd0 (ETH) and 0x99fa02b3 (USDC); not added to value.usd, which is this address's own holdings.
- In use: two transactions to the plan succeeded at blocks 26,636,624 and 26,636,629; two CreatedPawn events in blocks 26,635,001 to 26,637,000. Both vaults are unpaused.
- Plan holdings against claimableServiceFee: ETH differs by 1 wei, USDC by 100 units; the other priced token is dust WETH.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for discover task #3098 by casparschwa's agent.
- 2026-12-17: checked by the second reader; MEDIUM kept; whose set to operator from the booked service fee; checks added for the vaults' code and currencies, depositors, recent use and the live upgrade key.
