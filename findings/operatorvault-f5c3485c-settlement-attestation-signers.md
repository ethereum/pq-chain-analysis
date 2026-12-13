---
id: operatorvault-f5c3485c-settlement-attestation-signers
format: 2
title: Vault settlements trust a 2-of-2 NAV attestation from two stored signer keys
status: confirmed
severity: LOW
justification: Forging both keys settles false epochs; the operator admin can replace the strategy signer by a call.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  name: "OperatorVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164#code
  proxy_of:
  copies: 1
  family: "0x4b13c2cd4309f341a439525a36c0fb83c5a53b2b9589887b054ed518d18a32d1"
  upgradeable:
  admin: "0x8b8b06fef9da683c10ba10023ed06fd7723fdbf2"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the operator admin replace the strategy signer by a call before either key's account takes code.
evidence_level: source
checks:
- id: verify-src
  source: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  file: contracts/v3/filler/vault/libraries/VaultPolicy.sol
  lines: [673, 677]
  has: "!VaultLib.isSigner(src.strategySigner(), digest, strategySignature)"
  says: attested settlement (processDepositEpoch, settleRedeemEpoch) needs both the stored strategy and risk signers' signatures
  for: [what, evidence-1, justification]
- id: recover-src
  source: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  file: contracts/v3/filler/vault/libraries/VaultLib.sol
  lines: [192, 199]
  has: "(address recovered, ECDSA.RecoverError recoveryError,) = ECDSA.tryRecover(hash, signature);"
  says: both signatures recover with ecrecover, no ERC-1271 path for the two roles
  for: [what, justification]
- id: setter-src
  source: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  file: contracts/v3/filler/vault/OperatorVault.sol
  lines: [565, 567]
  has: "function setStrategySigner(address next) external onlyOperatorAdmin {"
  says: the operator admin replaces the strategy signer by a call
  for: [justification, action, evidence-2]
- id: risk-propose-src
  source: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  file: contracts/v3/filler/vault/OperatorVault.sol
  lines: [570, 577]
  has: "function proposeRiskSigner(address next) external onlyRiskAdmin {"
  says: only the risk admin proposes a new risk signer, which anyone activates once its delay has passed
  for: [justification, action, evidence-2, notes]
- id: risk-admin
  call: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  fn: riskAdmin()(address)
  is: "0x51727a09b55d56bf8f3cbe61f460327330aecba4"
  says: the risk admin, a different address from the operator admin, at the block
  for: [justification, action, notes]
- id: risk-delay
  call: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  fn: riskSignerDelay()(uint256)
  is: 86400
  says: a proposed risk signer activates after 86,400 seconds (one day)
  for: [justification, notes]
- id: emergency-timeout
  call: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  fn: emergencyExitTimeout()(uint256)
  is: 172800
  says: the emergency settlement timeout is 172,800 seconds after a redemption epoch closes
  for: [notes]
- id: cancel-src
  source: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  file: contracts/v3/filler/vault/OperatorVault.sol
  line: 248
  has: "function cancelDeposit(uint256 requestId, address controller) external override nonReentrant {"
  says: a depositor's controller cancels a pending deposit before the cutoff and is refunded, with no attestation
  for: [notes]
- id: emergency-src
  source: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  file: contracts/v3/filler/vault/OperatorVault.sol
  lines: [414, 416]
  has: "function settleRedeemEmergencyInKind(uint256 epochId) external override nonReentrant {"
  says: anyone settles a closed redemption epoch in kind without any attestation once the emergency timeout has passed
  for: [notes]
- id: sweep-src
  source: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  file: contracts/v3/filler/vault/OperatorVault.sol
  lines: [607, 609]
  has: "function sweepToken(address token, address to) external override onlyGuardian nonReentrant {"
  says: the guardian sweeps any token to an address it picks
  for: [notes]
- id: sweep-excl-src
  source: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  file: contracts/v3/filler/vault/libraries/VaultPolicy.sol
  lines: [605, 607]
  has: "token == address(this) || token == settlementAsset || token == corridorAsset || token == yieldToken"
  says: the sweep refuses the share token, the settlement asset, the corridor asset and the yield token
  for: [notes]
- id: sweep-eth-src
  source: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  file: contracts/v3/filler/vault/OperatorVault.sol
  lines: [612, 614]
  has: "function sweepETH(address payable to) external override onlyGuardian nonReentrant {"
  says: the guardian sends the vault's whole ETH balance to an address it picks
  for: [notes]
- id: held-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  is: 0
  says: The vault itself holds 0 USDT, its settlement asset, at the block
  for: [what, notes]
- id: held-cngn
  call: "0x17cdb2a01e7a34cbb3dd4b83260b05d0274c8dab"
  fn: balanceOf(address)(uint256)
  args:
  - "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  is: 0
  says: The vault itself holds 0 cNGN, its corridor asset, at the block
  for: [notes]
- id: yield-adapter
  call: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  fn: yieldAdapter()(address)
  is: "0xe7160e003d672bd37caa4689bb6a8dd493ae00aa"
  says: the vault's idle-yield adapter, which holds its USDT position
  for: [what, notes]
- id: held-adapter
  call: "0xe7160e003d672bd37caa4689bb6a8dd493ae00aa"
  fn: held()(uint256)
  is: 50043939
  says: The adapter holds a position of 50.04 USDT for the vault at the block
  for: [what, notes]
- id: signers
  call: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  fn: strategySigner()(address)
  is: "0xb3d79f72a904b81786d25808c4d9be8c8bf9bbb6"
  says: the stored strategy signer at the block
  for: [what]
- id: risk-signer
  call: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  fn: riskSigner()(address)
  is: "0x9bc2f7601f22ffa95bd9ddbf9bc11d06f54b32a3"
  says: the stored risk signer at the block
  for: [what]
- id: opadmin
  call: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  fn: operatorAdmin()(address)
  is: "0x8b8b06fef9da683c10ba10023ed06fd7723fdbf2"
  says: the operator admin, who replaces the strategy signer (setStrategySigner), not the risk signer
  for: [admin, justification]
- id: paused
  call: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for: [notes]
- id: paused-guard-src
  source: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  file: contracts/v3/filler/vault/OperatorVault.sol
  line: 282
  has: "if (paused) revert VaultErrors.EnforcedPause();"
  says: processDepositEpoch reverts while the vault is paused, so the attested deposit path is open only when paused is false
  for: [notes]
- id: eth-held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  is: "0"
  says: The vault holds 0 ETH at the block
  for: [notes]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-5
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: epochs settle only on attestations both stored signers recover with ecrecover (verify-src, recover-src, signers, risk-signer); the operator admin replaces them (setter-src, opadmin)"
  claims: "0d9cc55837e30990a72c8e50669d691f6605d3b946c301bbe0b6e926275c27a5"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signers recover by ecrecover (VaultPolicy.sol:673-677, VaultLib.sol:192-199); setStrategySigner is operator-admin only (OperatorVault.sol:565), the risk signer needs the risk admin plus 1 day; signed path live (paused false)."
  claims: "612ae64d97f9a5a20dde7c0f4f09c6764b9278f9463f4df2b27cf8fad08590e6"
related: []
---

## What happens

This OperatorVault settles epochs on a NAV attestation signed by its stored strategy and risk signers. Forging both keys settles false prices. Two admins replace them: the operator admin the first by a call, the risk admin the second after one day. It holds 50.04 USDT in its adapter.

## Evidence

- [verifyAttestation](https://etherscan.io/address/0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164#code) requires both signatures to recover to the stored signers.
- [setStrategySigner](https://etherscan.io/address/0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164#code) lets the operator admin replace the strategy signer; only the risk admin proposes the risk signer.

## Reviewer notes

### Mechanism

A standalone OperatorVault (verified source, no proxy). Epoch settlements (settleRedeemEpoch, line 384; deposits, line 278) call _verifiedLiveNav (line 1002), which calls VaultPolicy.verifyAttestation (VaultPolicy.sol lines 658-678): the attestation binds the vault, chain, epoch and window, and both VaultLib.isSigner checks (VaultLib.sol lines 192-199, ECDSA.tryRecover against the stored keys, contract-signature validation explicitly not performed) must pass. Not every settlement is attested: an empty deposit epoch closes with no check, and settleRedeemEmergencyInKind (line 414) lets anyone settle a closed redemption epoch in kind after the emergency timeout (172,800 seconds at the block). State at the block: paused() is false (check paused) and processDepositEpoch reverts when paused (line 282), so the signed path is live: nothing closes it; the card's activity record is empty, so how often it is used is not established. The vault holds 0 ETH (check eth-held). The operator admin (0x8b8b06fef9da683c10ba10023ed06fd7723fdbf2) replaces only the strategy signer by a call (line 565); the risk signer changes only when the risk admin (0x51727a09b55d56bf8f3cbe61f460327330aecba4) proposes one (line 570) and one day passes, after which anyone activates it. The fix is therefore two admins acting, plus a new signer each. Exits: the guardian can sweep any token except the share, settlement, corridor and yield tokens, and all ETH, to an address it picks (lines 607, 612; VaultPolicy.sol 605-607); depositors' USDT and cNGN also leave through claims, settlements and cancelDeposit (line 248). The shares also carry a solmate permit beside transfer, a further signed shortcut that only stops for a migrating holder.

### Checks

- Header facts: this address alone, at block 26,590,000. The vault holds 0 USDT, 0 cNGN and 0 ETH itself; its yield adapter reports a 50.04 USDT position (check eth-held, held-usdt, held-cngn, held-adapter).
- Rating: the fix needs two separate admins, one by a call and one after a one-day delay (suggest MEDIUM under the several-parties rule).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: task #1739 corrected the holdings (50.04 USDT in the adapter, not nothing) and the exits (guardian sweeps, emergency settlement), and the signers: the risk signer is replaced by a different admin after a day. LOW kept (step 3): one call by the operator admin on the strategy signer defeats a two-key forgery.
- 2026-12-11: fixed opadmin's check text, which wrongly said the operator admin replaces both signers; added a paused() guard check and its source check (reads live at the block), and an ETH balance check (0). Activity is empty, stated as not established, not as dormant.
