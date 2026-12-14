---
id: brightervault-dba6c9c3-rotate-signer-before-migrating
format: 2
title: Brighter vault's report signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can rotate the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdba6c9c3ca0ebf3cb29e792a7427355963e07756'
  name: BrighterVault
  project: brighter
  code: verified
  code_url: https://etherscan.io/address/0x1e816991aac691bff6e558c1e818f756b0a84afb#code
  proxy_of: '0x1e816991aac691bff6e558c1e818f756b0a84afb'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb582aa48eb9d0bd58e16dd4e98637161310be280'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Rotate the signer in vault and controller (setTradingPnlSigner, setReportSigner) before that account takes
  real code; 7702 still verifies.
evidence_level: source
checks:
- id: recover
  source: '0x1e816991aac691bff6e558c1e818f756b0a84afb'
  file: src/BrighterVault.sol
  line: 1608
  has: address recovered = ECDSA.recover(message, signature);
  says: the report signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1e816991aac691bff6e558c1e818f756b0a84afb'
  file: src/BrighterVault.sol
  lines:
  - 1609
  - 1611
  has: if (recovered != botConfig.tradingPnlSigner) {
  says: the recovered address must equal the stored trading-PnL signer or the settle reverts
  for:
  - evidence-1
  - what
- id: signer
  call: '0xdba6c9c3ca0ebf3cb29e792a7427355963e07756'
  fn: getTradingPnlSigner()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the stored signer at the block
  for:
  - what
- id: bot
  call: '0xdba6c9c3ca0ebf3cb29e792a7427355963e07756'
  fn: getBotAddress()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the bot and the signer are the same account
  for:
  - notes
- id: signer-eoa
  code: '0x686103772635b9930529b4525685b1b2898c392d'
  is: empty
  says: the signer account holds no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x686103772635b9930529b4525685b1b2898c392d'
  min: 1
  says: the signer account is an active key with 1,070 transactions
  for:
  - notes
- id: rotate
  source: '0x1e816991aac691bff6e558c1e818f756b0a84afb'
  file: src/BrighterVault.sol
  lines:
  - 732
  - 737
  has: function setTradingPnlSigner(address newSigner) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - justification
- id: owner
  call: '0xdba6c9c3ca0ebf3cb29e792a7427355963e07756'
  fn: owner()(address)
  is: '0xb582aa48eb9d0bd58e16dd4e98637161310be280'
  says: the owner that can replace the signer
  for:
  - notes
- id: owner-nonce
  nonce: '0xb582aa48eb9d0bd58e16dd4e98637161310be280'
  min: 1
  says: the owner Safe has sent 1 transaction and can act
  for:
  - justification
- id: threshold
  call: '0xb582aa48eb9d0bd58e16dd4e98637161310be280'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a multisig that needs 2 of its signatures
  for:
  - notes
- id: legacy
  source: '0x1e816991aac691bff6e558c1e818f756b0a84afb'
  file: src/BrighterVault.sol
  line: 339
  has: if (address(settlementController) != address(0)) revert LegacySettleDisabled();
  says: the legacy signed settle path reverts while a controller is wired
  for:
  - evidence-2
  - what
- id: controller
  call: '0xdba6c9c3ca0ebf3cb29e792a7427355963e07756'
  fn: getSettlementController()(address)
  is: '0x252433e21e0e0be906b556dc6c9ba83edbe02cd3'
  says: a settlement controller is wired at the block
  for:
  - evidence-2
  - what
- id: controller-code
  code: '0x252433e21e0e0be906b556dc6c9ba83edbe02cd3'
  is: contract
  says: the wired controller holds live code
  for:
  - notes
- id: controllerpath
  source: '0x1e816991aac691bff6e558c1e818f756b0a84afb'
  file: src/BrighterVault.sol
  lines:
  - 382
  - 388
  has: function settleEpochFromControllerRaw(uint256 rawLighterUsdcBalance, uint256 timestamp) external
  says: the controller path takes the controller's balance with no signature check in the vault
  for:
  - evidence-2
- id: erc1271
  bytecode: '0x1e816991aac691bff6e558c1e818f756b0a84afb'
  has: '0x1626ba7e'
  absent: true
  says: the code has no ERC-1271 entry for a signer with code
  for:
  - notes
- id: asset
  call: '0xdba6c9c3ca0ebf3cb29e792a7427355963e07756'
  fn: asset()(address)
  is: '0x0f4f28ff93132aff25506fc5f970ef9f48a6a96e'
  says: the vault's asset token
  for:
  - notes
- id: token-symbol
  call: '0x0f4f28ff93132aff25506fc5f970ef9f48a6a96e'
  fn: symbol()(string)
  is: USDb
  says: the asset is the USDb token
  for:
  - notes
- id: held
  call: '0x0f4f28ff93132aff25506fc5f970ef9f48a6a96e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdba6c9c3ca0ebf3cb29e792a7427355963e07756'
  is: '107795557489000000000000'
  says: the USDb the vault holds at the block
  for:
  - what
  - whose
- id: supply
  call: '0xdba6c9c3ca0ebf3cb29e792a7427355963e07756'
  fn: totalSupply()(uint256)
  is: '38240410372210250745589'
  says: the shares outstanding
  for:
  - what
  - whose
- id: share-symbol
  call: '0xdba6c9c3ca0ebf3cb29e792a7427355963e07756'
  fn: symbol()(string)
  is: sUSDb
  says: the vault's shares are the sUSDb token
  for:
  - what
- id: whose-owner
  call: '0x0f4f28ff93132aff25506fc5f970ef9f48a6a96e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb582aa48eb9d0bd58e16dd4e98637161310be280'
  is: 0
  says: the owner Safe holds no shares
  for:
  - whose
- id: whose-bot
  call: '0x0f4f28ff93132aff25506fc5f970ef9f48a6a96e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x686103772635b9930529b4525685b1b2898c392d'
  is: 0
  says: the bot holds no shares
  for:
  - whose
- id: unpaused
  call: '0xdba6c9c3ca0ebf3cb29e792a7427355963e07756'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - what
- id: epoch
  call: '0xdba6c9c3ca0ebf3cb29e792a7427355963e07756'
  fn: getCurrentEpochId()(uint256)
  is: 49
  says: the vault is on epoch 49
  for:
  - what
- id: project
  call: '0xdba6c9c3ca0ebf3cb29e792a7427355963e07756'
  fn: name()(string)
  is: Brighter Vault
  says: the vault's on-chain name names the Brighter project
  for:
  - project
- id: controller-signer
  call: '0x252433e21e0e0be906b556dc6c9ba83edbe02cd3'
  fn: reportSigner()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the wired controller stores the same account as its report signer
  for:
  - what
- id: controller-setter
  call: '0x252433e21e0e0be906b556dc6c9ba83edbe02cd3'
  fn: setReportSigner(address)
  args:
  - '0x686103772635b9930529b4525685b1b2898c392d'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: the controller's setReportSigner(address) reverts OwnableUnauthorizedAccount (0x118cdaa7) for a non-owner,
    so the live signer is rotatable
  for:
  - action
  - what
- id: controller-comment
  source: '0x1e816991aac691bff6e558c1e818f756b0a84afb'
  file: src/BrighterVault.sol
  line: 360
  has: the controller verified the full signed raw-sample report
  says: the vault's own source says the live controller path verifies the signed report outside the vault
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0xdba6c9c3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action: rotating only the vault''s setTradingPnlSigner does not protect settlement — the same account
    (0x6861...392d) is also the wired controller''s stored reportSigner (0x2524...2cd3 reportSigner()) and the live
    settle path verifies the report there (the vault''s own source, line 360: ''the controller verified the full
    signed raw-sample report''), so the controller''s owner-guarded setReportSigner must rotate too; tools/find.py
    shows no row for the controller, so the registry records this live depen (the card was edited after this answer)'
- who: reader-52, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Brighter vault 0xdba6c9c3 (PQ-17, INFORMATIONAL): a live sUSDb vault whose legacy settle path
    verifies an ECDSA report against a stored signer; that path sleeps while a settlement controller settles, and
    the wired controller verifies the SAME account''s signed report, so if that account takes real code both settle
    paths fail until the owner rotates the key in both contracts (setTradingPnlSigner and the controller''s owner-guarded
    setReportSigner). Refuter agreed with two objections, both resolved. (1) The original card left the controller''s
    signature check outside the card: the refuter showed the controller 0x252433e2 stores the same account 0x686103772635b9930529b4525685b1b2898c392d
    as reportSigner() (verified call), the vault''s source line 360 says the controller verified the full signed
    raw-sample report, and setReportSigner reverts OwnableUnauthorizedAccount for a non-owner (verified); I re-read
    the vault source comment and the refuter''s checks myself, corrected the card - what-3 now says both paths fail
    and the action names both setters - added the three controller checks to the card, re-submitted, ACCEPTED. A
    row for the controller itself follows as its own card. (2) owner-nonce says text claimed 31 transactions while
    the check found 1 (owner Safe, threshold 2): says corrected to 1. Settled re-rated from LOW to INFORMATIONAL:
    a migration notice - the break needs the signer account itself to take code, an act the holder chooses, and
    the owner can rotate before it.'
- who: "reader-52"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block; the one-way wind-down claim settled in source: setSettlementController requires pending rent zero and everWired forbids re-wiring."
  claims: "fca691813e20daed7f2944e5b64287cfa0f8bb024a2724fa686266724731ce1c"
related: []
---

## What happens

This live vault holds 107,795.557489 USDb for its sUSDb holders. Its legacy path checks a report against a stored ECDSA signer but sleeps while a controller settles. The controller verifies the same signer's report: if that account takes real code, both paths fail until the owner rotates it in both.

## Evidence

- [The verified source](https://etherscan.io/address/0x1e816991aac691bff6e558c1e818f756b0a84afb#code) recovers the report's signature with ECDSA and reverts unless it matches the stored signer.
- While a [settlement controller](https://etherscan.io/address/0x252433e21e0e0be906b556dc6c9ba83edbe02cd3#code) is wired, the legacy path reverts and the controller path checks no signature here.

## Reviewer notes

### Mechanism

settleEpoch (bot or owner, not paused) is this vault's only signature check. It reverts while a settlement controller is wired, checks the settle interval and the report's timestamp, then hashes (chain id, this vault, epoch id, settle attempt nonce, reported balance, timestamp) and recovers the signature with ECDSA; the recovered address must equal the stored trading-PnL signer or the call reverts. Under EIP-8151 a recovery of an account that holds real code returns nothing, so a signer account that has taken real code cannot settle on this path; an EIP-7702 delegation still recovers. setTradingPnlSigner (onlyOwner) replaces the signer at any time; initialize requires one to be set. The wired-controller path, settleEpochFromControllerRaw, checks no signature here: the controller passes the raw sampled balance and the vault settles. At the block the controller is wired, so the signed path is dormant. The owner revives it only by clearing the controller, a one-way wind-down that requires the controller's pending rent to be zero and forbids wiring any controller again. The controller stores the same account as its reportSigner and the vault's own source says the controller verified the full signed raw-sample report, so the live path signs against that account too and fails with it; setReportSigner (onlyOwner) rotates it there. The signer, bot and report signer are the same EOA, with 1,070 transactions and no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the runtime code has no isValidSignature selector and the verified source's only recovery is the ECDSA one at line 1608.
- Ruled out: A second signature consumer in this vault: the vault's only recovery is the ECDSA one at line 1608, called only from settleEpoch (line 349); the controller path (lines 382-388) checks no signature in the vault, and the wired controller's own stored reportSigner covers that path's signature check.
- Ruled out: A fixed-gas recovery: the ECDSA library call forwards all remaining gas and fixes no gas amount, and the study's tables hold no replay for this family.
- Ruled out: That the dormant legacy path makes this vault unaffected: the owner can revive it by clearing the controller, after which the legacy path is the only settle path.
- Ruled out: Copies: this proxy is the only address running this code in the row's family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
