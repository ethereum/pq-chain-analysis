---
id: legionpreliquidsalev1-845f2d59-claim-signer
format: 2
title: Forged Legion signature can take tokens supplied to this ended sale
status: candidate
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
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Before supplying ask tokens, deploy a new sale with post-quantum claim verification and migrate investors.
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
  says: the clone's code is 44 bytes, so it holds nothing beyond the fixed delegate-call
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x3cd9e6a79446d8331101252f6ca8d943ac1777ef"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code it runs has no upgrade function
  for:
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
  - whose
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
  - action
  - justification
- id: regowner
  call: "0x58ddd0816120cab3e646dd57b9722b016552aed7"
  fn: owner()(address)
  is: "0x4a7aca57a685c9e893f60a716415e5e588500533"
  says: the registry owner is the Legion bouncer
  for:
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
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related: [legionpreliquidsalev1-053f89ea-rotate-signer-before-migrating]
---

## What happens

LegionPreLiquidSaleV1 lets an investor claim tokens only with a signature from Legion's signer. A quantum attacker who recovers that key can claim the sale's whole token balance to themselves once tokens are supplied; the sale is ended and no tokens are supplied yet.

## Evidence

- [claimAskTokenAllocation](https://etherscan.io/address/0x3cd9e6a79446d8331101252f6ca8d943ac1777ef#code) caches the caller's allocation rate and recovers the stored legionSigner from the signature with ECDSA.
- The [sale](https://etherscan.io/address/0x845f2d599187f74357aa16497f09b93ec776429a) ended with its USDC withdrawn and no ask token supplied; Legion and the project can supply tokens later.
- Legion's [bouncer](https://etherscan.io/address/0x4a7aca57a685c9e893f60a716415e5e588500533#code) can set a new signer through the registry, but the clone cannot be upgraded.

## Reviewer notes

### Mechanism

The clone delegates to LegionPreLiquidSaleV1 0x3cd9e6a7…77ef. claimAskTokenAllocation(investAmount, tokenAllocationRate, saftHash, signature) (lines 431-510) overwrites the caller's cached SAFT fields from the arguments (lines 447-460), checks _verifyCanClaimTokenAllocation (askTokensSupplied true, caller not settled; lines 909-921), then _verifyValidPosition (lines 996-1020): it requires position.investedCapital == cachedInvestAmount (a fresh caller sets investAmount 0 and passes, lines 1000-1003) and recovers (msg.sender, address(this), block.chainid, cachedInvestAmount, cachedTokenAllocationRate, cachedSAFTHash, CLAIM_TOKEN_ALLOCATION) with ECDSA against legionSigner. A forged key signs this; totalAmount = askTokenTotalSupply * cachedTokenAllocationRate / 1e18 (line 478), so rate 1e18 yields the whole supply, and line 508 pays amountToDistributeOnClaim to msg.sender (the rest goes to a vesting contract for msg.sender at line 503). Guards: hasEnded true, refund period over, isCanceled false, paused false, askToken zero and askTokensSupplied false today.

### Checks

- Header facts from tools/new_finding.py at block 26,647,000: 44-byte clone of 0x3cd9…77ef, verified; value.usd 0 (100 USDC units left, USDC is priced but rounds to $0); the sale invested and withdrew 1,332,765 USDC (status check) and holds no ask token.
- The path is dormant, not closed: publishTgeDetails (onlyLegion, lines 229-258) sets the ask token and total supply after the sale ends, then supplyAskTokens (onlyProject, lines 273-302) supplies the tokens, which opens claimAskTokenAllocation. The bouncer 0x4a7a…0533 (owner: 2-of-3 Safe 0x17c6…c63b) can sync the signer; rotating keeps ECDSA, so a new sale deployment is needed.
- invest reverts now (hasEnded true); withdrawExcessCapital needs position.investedCapital >= amount, which a fresh caller lacks. Family: 47 copies; 0xf255…403 is the other used sale (557,013 USDC raised and withdrawn) and is filed too; the rest are uninitialized.
- Ruled out: no tokens are at risk until Legion publishes TGE details and the project supplies ask tokens.

### History

- 2026-12-17: filed from discover task #3241 at block 26,647,000.
