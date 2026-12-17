---
id: legionpreliquidsalev1-845f2d59-claim-signer
format: 2
title: Forged Legion signature can take tokens supplied to this ended sale
status: confirmed
severity: MEDIUM
justification: A forged signature can claim the whole token balance once the project supplies it; the fix needs a new sale deployment.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26647000
contract:
  address: "0x845f2d599187f74357aa16497f09b93ec776429a"
  name: "LegionPreLiquidSaleV1"
  project: legion
  label:
  code: verified
  code_url: https://etherscan.io/address/0x845f2d599187f74357aa16497f09b93ec776429a#code
  proxy_of:
  copies: 47
  family: 250c395d3bcb6c4ea2db9c08d47a5ff3
  upgradeable: "no"
  admin: "0x4a7aca57a685c9e893f60a716415e5e588500533"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Distribute this sale's tokens through a contract with post-quantum claim checks instead of supplying them here.
evidence_level: source
checks:
- id: clone
  bytecode: "0x845f2d599187f74357aa16497f09b93ec776429a"
  has: 3d3d3d3d363d3d37363d733cd9e6a79446d8331101252f6ca8d943ac1777ef5af43d3d93803e602a57fd5bf3
  says: the address is a minimal clone that delegate-calls 0x3cd9…77ef with no other logic
  for:
  - upgradeable
- id: size
  code: "0x845f2d599187f74357aa16497f09b93ec776429a"
  is: contract
  bytes: 44
  says: the clone's code is 44 bytes, so its whole code is the fixed delegate-call
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code it runs has no upgrade function
  for:
  - evidence-3
  - upgradeable
- id: name
  source: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  file: src/LegionPreLiquidSaleV1.sol
  line: 37
  has: contract LegionPreLiquidSaleV1 is
  says: the code is LegionPreLiquidSaleV1
  for:
  - name
- id: team
  source: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  file: src/LegionPreLiquidSaleV1.sol
  line: 16
  has: If you find a bug, please contact security[at]legion.cc
  says: the verified source names Legion as its team
  for:
  - project
- id: claim-sig
  source: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  file: src/LegionPreLiquidSaleV1.sol
  line: 466
  has: _verifyValidPosition(signature, SaleAction.CLAIM_TOKEN_ALLOCATION);
  says: claiming tokens checks Legion's signature
  for:
  - what
  - evidence-1
  - justification
- id: cache
  source: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  file: src/LegionPreLiquidSaleV1.sol
  lines:
  - 447
  - 460
  has: position.cachedTokenAllocationRate = tokenAllocationRate;
  says: the caller's arguments set the cached allocation rate and SAFT hash before the check
  for:
  - what
  - evidence-1
  - justification
- id: amount
  source: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  file: src/LegionPreLiquidSaleV1.sol
  lines:
  - 477
  - 484
  has: uint256 totalAmount = saleStatus.askTokenTotalSupply * position.cachedTokenAllocationRate / 1e18;
  says: the claimed token amount is computed from the caller-supplied allocation rate
  for:
  - what
  - evidence-1
  - justification
- id: payout
  source: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  file: src/LegionPreLiquidSaleV1.sol
  line: 508
  has: SafeTransferLib.safeTransfer(saleStatus.askToken, msg.sender, amountToDistributeOnClaim);
  says: the claim pays the caller from the sale's ask token balance
  for:
  - what
  - evidence-1
- id: recover
  source: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  file: src/LegionPreLiquidSaleV1.sol
  line: 1019
  has: if (_data.recover(signature) != saleConfig.legionSigner) revert Errors.InvalidSignature();
  says: the signature is recovered with ECDSA and must equal the stored legionSigner
  for:
  - what
  - evidence-1
  - justification
- id: ecrecover
  source: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
  - justification
- id: zero-invest
  source: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  file: src/LegionPreLiquidSaleV1.sol
  lines:
  - 1000
  - 1003
  has: if (position.investedCapital != position.cachedInvestAmount) {
  says: the signed amount must equal the caller's invested capital; a fresh caller passes with zero
  for:
  - what
  - justification
- id: status
  call: "0x845f2d599187f74357aa16497f09b93ec776429a"
  fn: saleStatusDetails()(address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool,bool)
  is:
  - "0x0000000000000000000000000000000000000000"
  - 0
  - "1332765000000"
  - "1332765000000"
  - 0
  - "1332765000000"
  - 1763218991
  - 1764428591
  - false
  - false
  - true
  says: ended 2025-11-15; 1,332,765 USDC invested and withdrawn; no ask token, tokens not supplied, not canceled
  for:
  - what
  - evidence-2
  - justification
- id: config
  call: "0x845f2d599187f74357aa16497f09b93ec776429a"
  fn: saleConfiguration()(uint256,uint256,uint256,uint256,uint256,address,address,address,address,address,address,address,address)
  is:
  - 1209600
  - 100
  - 0
  - 300
  - 100
  - "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  - "0xe43c63817ec2672aafffe173f92e4436035a4563"
  - "0x58ddd0816120cab3e646dd57b9722b016552aed7"
  - "0x4a7aca57a685c9e893f60a716415e5e588500533"
  - "0x18eafffa3238251e5cdd1293e61218849fd64916"
  - "0x17c61f4a7f41b96eb9c0d8805255b8411387c63b"
  - "0xe781a8e944359b00479adb012c3c939f3de5c65c"
  - "0x7832d6730aa93f6954ca158e392b21d0a95e9e5f"
  says: USDC sale; signer 0x18ea…4916, bouncer 0x4a7a…0533, registry 0x58dd…aed7, project admin 0xe43c…4563
  for:
  - what
  - evidence-2
  - justification
  - admin
- id: publish
  source: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  file: src/LegionPreLiquidSaleV1.sol
  lines:
  - 229
  - 258
  has: function publishTgeDetails(
  says: Legion can set the ask token and its total supply after the sale ends and the refund period passes
  for:
  - what
  - action
  - justification
- id: supply
  source: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  file: src/LegionPreLiquidSaleV1.sol
  lines:
  - 273
  - 302
  has: function supplyAskTokens(
  says: the project admin can supply the allocated ask tokens after TGE details are published
  for:
  - what
  - action
- id: paused
  call: "0x845f2d599187f74357aa16497f09b93ec776429a"
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - what
  - notes
- id: signercode
  code: "0x18eafffa3238251e5cdd1293e61218849fd64916"
  is: empty
  says: the signer has no code at the block, so its ECDSA key is what authorises claims
  for:
  - what
  - notes
- id: sync
  source: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  file: src/LegionPreLiquidSaleV1.sol
  lines:
  - 696
  - 700
  has: function syncLegionAddresses() external onlyLegion {
  says: the Legion bouncer can reload the signer from the registry
  for:
  - action
  - justification
  - admin
- id: setaddr
  source: "0x58ddd0816120cab3e646dd57b9722b016552aed7"
  file: src/LegionAddressRegistry.sol
  lines:
  - 47
  - 52
  has: function setLegionAddress(bytes32 id, address updatedAddress) external onlyOwner {
  says: the registry owner can set a new Legion signer address
  for:
  - evidence-3
  - action
  - justification
- id: regowner
  call: "0x58ddd0816120cab3e646dd57b9722b016552aed7"
  fn: owner()(address)
  is: "0x4a7aca57a685c9e893f60a716415e5e588500533"
  says: the registry owner is the Legion bouncer
  for:
  - evidence-3
  - action
  - admin
- id: bounceowner
  call: "0x4a7aca57a685c9e893f60a716415e5e588500533"
  fn: owner()(address)
  is: "0x17c61f4a7f41b96eb9c0d8805255b8411387c63b"
  says: the bouncer's owner is the Safe 0x17c6…c63b
  for:
  - action
- id: funcall
  source: "0x4a7aca57a685c9e893f60a716415e5e588500533"
  file: src/LegionBouncer.sol
  lines:
  - 56
  - 57
  has: function functionCall(address target, bytes memory data) external onlyRoles(BROADCASTER_ROLE) {
  says: a broadcaster calls the registry and the sale through the bouncer
  for:
  - action
- id: forged-claim
  call: "0x845f2d599187f74357aa16497f09b93ec776429a"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  data: "0x0af6f7d80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041522e9de5054b3b3acdfff00dafb2ca2f6e7b082a70304cd20d06f76a05e12e335e3d63fdb1e7524fffba251e4ec7f797f9c637d9f5ba9a823dc27c2b78747cdf1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    '0x845f2d599187f74357aa16497f09b93ec776429a':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x0000000000000000000000000000000000000000000000000000000000000012': '0x000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
        '0x0000000000000000000000000000000000000000000000000000000000000016': '0x0000000000000000000000000000000000000000000000056bc75e2d63100000'
        '0x000000000000000000000000000000000000000000000000000000000000001a': '0x0000000000000000000000000000000000000000000000000000000000010100'
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x84a71561ae428c085ab7765a87fe00e19ad54ab6900864c9bafdca9f401853e1': '0x0000000000000000000000000000000000000000000000056bc75e2d63100000'
  is: 0x
  says: with 100 WETH supplied and the stored signer replaced by a test key, a fresh caller's claim signed by that key for 10% of supply succeeds
  for:
  - what
  - evidence-1
  - justification
- id: real-signer
  call: "0x845f2d599187f74357aa16497f09b93ec776429a"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  data: "0x0af6f7d80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041522e9de5054b3b3acdfff00dafb2ca2f6e7b082a70304cd20d06f76a05e12e335e3d63fdb1e7524fffba251e4ec7f797f9c637d9f5ba9a823dc27c2b78747cdf1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    '0x845f2d599187f74357aa16497f09b93ec776429a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000012': '0x000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
        '0x0000000000000000000000000000000000000000000000000000000000000016': '0x0000000000000000000000000000000000000000000000056bc75e2d63100000'
        '0x000000000000000000000000000000000000000000000000000000000000001a': '0x0000000000000000000000000000000000000000000000000000000000010100'
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x84a71561ae428c085ab7765a87fe00e19ad54ab6900864c9bafdca9f401853e1': '0x0000000000000000000000000000000000000000000000056bc75e2d63100000'
  reverts_with: "0x8baa579f"
  says: the same claim against the real stored signer reverts with InvalidSignature, so the stored signer's signature is what admits the claim
  for:
  - what
  - justification
- id: invest-sig
  source: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  file: src/LegionPreLiquidSaleV1.sol
  line: 172
  has: _verifyValidPosition(signature, SaleAction.INVEST);
  says: every investment carried a signature of the same signer in its calldata, which exposes the signer's public key
  for:
  - notes
- id: signer-nonce
  nonce: "0x18eafffa3238251e5cdd1293e61218849fd64916"
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: registry-signer
  call: "0x58ddd0816120cab3e646dd57b9722b016552aed7"
  fn: getLegionAddress(bytes32)(address)
  args:
  - "0x4c4547494f4e5f5349474e455200000000000000000000000000000000000000"
  is: "0x18eafffa3238251e5cdd1293e61218849fd64916"
  says: the registry still names the same signer, so a sync today reloads the same signer
  for:
  - notes
- id: safe-threshold
  call: "0x17c61f4a7f41b96eb9c0d8805255b8411387c63b"
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe that owns the bouncer needs two signatures
  for:
  - action
  - notes
- id: safe-owners
  call: "0x17c61f4a7f41b96eb9c0d8805255b8411387c63b"
  fn: getOwners()(address[])
  is:
  - "0xa09b3e9b8be17cfb327adfb9f7756311ecff34d3"
  - "0xc175208f1c2b69e1d03eee8570bf18c0efe58f4f"
  - "0x05966f6bd4dcb360aeb673fbb70a26d390dd3925"
  says: the Safe has three owners
  for:
  - notes
- id: pause
  source: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  file: src/LegionPreLiquidSaleV1.sol
  lines:
  - 703
  - 706
  has: function pauseSale() external virtual onlyLegion {
  says: Legion's bouncer can pause the sale, which stops claims
  for:
  - action
  - notes
- id: emergency
  source: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  file: src/LegionPreLiquidSaleV1.sol
  lines:
  - 370
  - 376
  has: function emergencyWithdraw(address receiver, address token, uint256 amount) external onlyLegion {
  says: Legion's bouncer can move any token out of the sale
  for:
  - action
  - notes
- id: usdc-left
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0x845f2d599187f74357aa16497f09b93ec776429a"
  is: 100
  says: the sale holds 100 units of USDC, $0.0001
  for:
  - notes
- id: third-sale
  call: "0x053f89ea3020e1cdf41f3671ed2cab0b7eeaeb22"
  fn: saleStatusDetails()(address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,bool,bool)
  is:
  - "0x0000000000000000000000000000000000000000"
  - 0
  - 0
  - 0
  - 0
  - 0
  - 0
  - 0
  - false
  - false
  - false
  says: another copy of the same code is open with nothing invested
  for:
  - notes
- id: upgrade-attempt
  call: "0x845f2d599187f74357aa16497f09b93ec776429a"
  from: "0x4a7aca57a685c9e893f60a716415e5e588500533"
  data: "0x4f1ef2860000000000000000000000000000000000000000000000000000000000000bad00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  reverts: true
  says: upgradeToAndCall sent by Legion's bouncer, the sale's admin, reverts
  for:
  - evidence-3
  - notes
  - upgradeable
- id: invest-attempt
  call: "0x845f2d599187f74357aa16497f09b93ec776429a"
  from: "0x00000000000000000000000000000000000000aa"
  data: "0x625c282c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x8531bb56"
  says: invest reverts with SaleHasEnded at the block
  for:
  - notes
- id: excess-attempt
  call: "0x845f2d599187f74357aa16497f09b93ec776429a"
  from: "0x00000000000000000000000000000000000000aa"
  data: "0xcf154f7b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x4e487b710000000000000000000000000000000000000000000000000000000000000011"
  says: withdrawExcessCapital of 1 unit by a caller with no investment underflows before any signature is checked
  for:
  - notes
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimAskTokenAllocation (lines 431-510, 1019) pays a caller-set rate on a legionSigner ECDSA signature; forged-claim/real-signer calls and status (dormant, not supplied) settle it"
  claims: "d91f8cb1646a9a6bd50ae44c00f2e906bdfeb79c9b132f4cc1c0b2f673ab5e4c"
related: [legionpreliquidsalev1-053f89ea-rotate-signer-before-migrating, legionpreliquidsalev1-f255a403-claim-signer]
---

## What happens

This Legion sale pays out tokens only against a signature from Legion's one signer key, checked with ECDSA. The caller names its own share of supply in the signed message, so a quantum attacker with that key can claim every token supplied to the sale. The sale has ended; no tokens are supplied yet.

## Evidence

- [claimAskTokenAllocation](https://etherscan.io/address/0x3cd9e6a79446d8331101252f6ca8d943ac1777ef#code) caches the caller's allocation rate and recovers the stored legionSigner from the signature with ECDSA.
- The [sale](https://etherscan.io/address/0x845f2d599187f74357aa16497f09b93ec776429a) ended with its USDC withdrawn and no ask token supplied; Legion and the project can supply tokens later.
- Legion's [bouncer](https://etherscan.io/address/0x4a7aca57a685c9e893f60a716415e5e588500533#code) can set a new signer through the registry, but an upgrade call to the sale reverts.

## Reviewer notes

### Mechanism

The clone runs 0x3cd9…77ef. claimAskTokenAllocation(investAmount, tokenAllocationRate, saftHash, signature) (lines 431-510) overwrites the caller's cached SAFT fields from the arguments (lines 447-460), checks _verifyCanClaimTokenAllocation (askTokensSupplied true, caller not settled; lines 909-921), then _verifyValidPosition (lines 996-1020): it requires position.investedCapital == cachedInvestAmount (a fresh caller sets investAmount 0 and passes, lines 1000-1003) and recovers the hash of (caller, sale, chain id, the cached fields, CLAIM_TOKEN_ALLOCATION) with ECDSA against legionSigner. A forged key signs this; totalAmount = askTokenTotalSupply * cachedTokenAllocationRate / 1e18 (line 478), so a rate of totalTokensAllocated / askTokenTotalSupply takes all that was supplied, and line 508 pays amountToDistributeOnClaim to msg.sender (the rest to a vesting contract for msg.sender, line 503). Today: ended, refund period over, not canceled, not paused, no ask token, nothing supplied. With 100 WETH supplied in a state override and the stored signer replaced by a test key, a fresh caller's claim for 10% of a 1,000-token supply, signed by that key, succeeds and pays out all 100 WETH; the same claim against the real signer reverts with InvalidSignature.

### Checks

- Header facts at block 26,647,000: 44-byte clone of 0x3cd9…77ef, verified; value.usd 0. The sale holds 100 units of USDC and no ETH; investors put in 1,332,765 USDC, all withdrawn to the project and fee receivers (status check). No ask token is set.
- The path is dormant, not closed: publishTgeDetails (onlyLegion, lines 229-258) sets the ask token and total supply, then supplyAskTokens (onlyProject, lines 273-302) supplies them, which opens claimAskTokenAllocation for every investor. The forged claim above succeeds at the block, more than a year after the sale ended.
- Signer 0x18ea…4916 has no code and has never sent a transaction, but every investment carried its signature in calldata (line 172), so its public key is public. The registry still names it. Legion's bouncer 0x4a7a…0533 (owner: Safe 0x17c6…c63b, 2 of 3) can set a new signer and sync it, pause the sale (line 703) or pull tokens out (line 370); recovery stays ECDSA (line 1019), and an upgradeToAndCall from the bouncer reverts, so the fix is a new distribution contract (MEDIUM, step 3).
- invest reverts with SaleHasEnded; withdrawExcessCapital by a caller with no investment underflows before the signature check. Same code: 0xf255…63eb (557,013 USDC raised and withdrawn) has its own card; 0x053f…eb22 is open with nothing invested and has a migration notice.

### History

- 2026-12-17: filed from discover task #3241 at block 26,647,000.
- 2026-12-17: confirmed for #3272 by parithosh:01a25a43-beea. MEDIUM kept; whose cleared (value.usd 0); action reworded; forged-claim and real-signer calls, signer, Safe, pause and emergency checks added; upgrade, invest and excess-withdrawal attempts added.
