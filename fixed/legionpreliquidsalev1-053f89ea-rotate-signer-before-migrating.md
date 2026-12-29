---
id: legionpreliquidsalev1-053f89ea-rotate-signer-before-migrating
format: 2
title: Legion sale's signer must be replaced before its key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until Legion's signer moves to real code; Legion can then replace the signer through its registry.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x053f89ea3020e1cdf41f3671ed2cab0b7eeaeb22'
  name: LegionPreLiquidSaleV1
  project: legion
  code: verified
  code_url: https://etherscan.io/address/0x053f89ea3020e1cdf41f3671ed2cab0b7eeaeb22#code
  copies: 47
  family: 250c395d3bcb6c4ea2db9c08d47a5ff3
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a new signer in Legion's address registry and sync this sale before moving the signer key's account
  to real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x053f89ea3020e1cdf41f3671ed2cab0b7eeaeb22'
  has: 3d3d3d3d363d3d37363d733cd9e6a79446d8331101252f6ca8d943ac1777ef5af43d3d93803e602a57fd5bf3
  says: the address is a minimal clone that delegate-calls 0x3cd9e6a7... with no other logic
  for:
  - upgradeable
- id: clone-size
  code: '0x053f89ea3020e1cdf41f3671ed2cab0b7eeaeb22'
  is: contract
  bytes: 44
  says: the clone's code is 44 bytes, so it holds nothing beyond the fixed delegate-call
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x3cd9e6a79446d8331101252f6ca8d943ac1777ef'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code it runs has no upgrade function
  for:
  - upgradeable
- id: name
  source: '0x3cd9e6a79446d8331101252f6ca8d943ac1777ef'
  file: src/LegionPreLiquidSaleV1.sol
  line: 37
  has: contract LegionPreLiquidSaleV1 is
  says: the code is LegionPreLiquidSaleV1
  for:
  - name
- id: team
  source: '0x3cd9e6a79446d8331101252f6ca8d943ac1777ef'
  file: src/LegionPreLiquidSaleV1.sol
  line: 16
  has: If you find a bug, please contact security[at]legion.cc
  says: the verified source names Legion as its team
  for:
  - project
- id: invest-sig
  source: '0x3cd9e6a79446d8331101252f6ca8d943ac1777ef'
  file: src/LegionPreLiquidSaleV1.sol
  line: 172
  has: _verifyValidPosition(signature, SaleAction.INVEST);
  says: invest checks Legion's signature
  for:
  - what
- id: invest-transfer
  source: '0x3cd9e6a79446d8331101252f6ca8d943ac1777ef'
  file: src/LegionPreLiquidSaleV1.sol
  line: 178
  has: SafeTransferLib.safeTransferFrom(saleConfig.bidToken, msg.sender, address(this), amount);
  says: the sale holds the investors' own capital
  for:
  - whose
- id: claim-sig
  source: '0x3cd9e6a79446d8331101252f6ca8d943ac1777ef'
  file: src/LegionPreLiquidSaleV1.sol
  line: 466
  has: _verifyValidPosition(signature, SaleAction.CLAIM_TOKEN_ALLOCATION);
  says: claiming tokens checks Legion's signature
  for:
  - what
- id: withdraw-sig
  source: '0x3cd9e6a79446d8331101252f6ca8d943ac1777ef'
  file: src/LegionPreLiquidSaleV1.sol
  line: 622
  has: _verifyValidPosition(signature, SaleAction.WITHDRAW_EXCESS_CAPITAL);
  says: withdrawing excess capital checks Legion's signature
  for:
  - what
- id: recover
  source: '0x3cd9e6a79446d8331101252f6ca8d943ac1777ef'
  file: src/LegionPreLiquidSaleV1.sol
  line: 1019
  has: if (_data.recover(signature) != saleConfig.legionSigner) revert Errors.InvalidSignature();
  says: the signature is recovered with ECDSA and must equal the stored legionSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x3cd9e6a79446d8331101252f6ca8d943ac1777ef'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: signer-is-legion
  source: '0x3cd9e6a79446d8331101252f6ca8d943ac1777ef'
  file: src/interfaces/ILegionPreLiquidSaleV1.sol
  line: 209
  has: The signer address of Legion.
  says: the stored signer is Legion's own key
  for:
  - action
  - what
- id: signer-slot
  storage: '0x053f89ea3020e1cdf41f3671ed2cab0b7eeaeb22'
  slot: 10
  is: '0x00000000000000000000000018eafffa3238251e5cdd1293e61218849fd64916'
  says: the sale's stored signer is 0x18eafffa...
  for:
  - what
- id: signer-code
  code: '0x18eafffa3238251e5cdd1293e61218849fd64916'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: sync
  source: '0x3cd9e6a79446d8331101252f6ca8d943ac1777ef'
  file: src/LegionPreLiquidSaleV1.sol
  lines:
  - 813
  - 814
  has: saleConfig.legionSigner = ILegionAddressRegistry(saleConfig.addressRegistry).getLegionAddress(Constants.LEGION_SIGNER_ID);
  says: syncing reads the signer anew from Legion's address registry
  for:
  - action
  - justification
- id: only-legion
  source: '0x3cd9e6a79446d8331101252f6ca8d943ac1777ef'
  file: src/LegionPreLiquidSaleV1.sol
  line: 696
  has: function syncLegionAddresses() external onlyLegion {
  says: syncLegionAddresses is callable by the sale's Legion bouncer
  for:
  - action
- id: bouncer-slot
  storage: '0x053f89ea3020e1cdf41f3671ed2cab0b7eeaeb22'
  slot: 9
  is: '0x0000000000000000000000004a7aca57a685c9e893f60a716415e5e588500533'
  says: the sale's bouncer is 0x4a7aca57...
  for:
  - action
- id: registry-set
  source: '0x58ddd0816120cab3e646dd57b9722b016552aed7'
  file: src/LegionAddressRegistry.sol
  line: 47
  has: function setLegionAddress(bytes32 id, address updatedAddress) external onlyOwner {
  says: the registry's owner can set a new signer address
  for:
  - action
  - justification
- id: registry-owner
  call: '0x58ddd0816120cab3e646dd57b9722b016552aed7'
  fn: owner()(address)
  is: '0x4a7aCA57A685c9E893F60a716415E5e588500533'
  says: the registry's owner is the same bouncer
  for:
  - action
- id: bouncer-call
  source: '0x4a7aca57a685c9e893f60a716415e5e588500533'
  file: src/LegionBouncer.sol
  line: 56
  has: function functionCall(address target, bytes memory data) external onlyRoles(BROADCASTER_ROLE) {
  says: the bouncer forwards calls from its broadcasters
  for:
  - action
- id: bouncer-owner
  call: '0x4a7aca57a685c9e893f60a716415e5e588500533'
  fn: owner()(address)
  is: '0x17C61f4a7f41b96eb9c0D8805255b8411387c63b'
  says: the bouncer's owner is 0x17c61f4a...
  for:
  - action
- id: grant
  source: '0x4a7aca57a685c9e893f60a716415e5e588500533'
  file: lib/solady/src/auth/OwnableRoles.sol
  line: 207
  has: function grantRoles(address user, uint256 roles) public payable virtual onlyOwner {
  says: the bouncer's owner can grant the broadcaster role
  for:
  - action
- id: safe-owners
  call: '0x17c61f4a7f41b96eb9c0d8805255b8411387c63b'
  fn: getThreshold()(uint256)
  is: '2'
  says: the bouncer's owner is a multisig with threshold 2, a live owner
  for:
  - action
- id: invested
  storage: '0x053f89ea3020e1cdf41f3671ed2cab0b7eeaeb22'
  slot: 20
  is: '0x0'
  says: no capital is invested in the sale
  for:
  - what
- id: flags
  storage: '0x053f89ea3020e1cdf41f3671ed2cab0b7eeaeb22'
  slot: 26
  is: '0x0'
  says: the sale is neither canceled nor ended
  for:
  - what
- id: paused
  call: '0x053f89ea3020e1cdf41f3671ed2cab0b7eeaeb22'
  fn: paused()(bool)
  is: 'false'
  says: the sale is not paused
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x053f89ea3020e1cdf41f3671ed2cab0b7eeaeb22'
  is: '0'
  says: the sale holds no USDC, its bid token
  for:
  - what
- id: bid-token
  storage: '0x053f89ea3020e1cdf41f3671ed2cab0b7eeaeb22'
  slot: 6
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the sale's bid token is USDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-053f89ea, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Legion pre-liquid sale clone: invest, excess withdrawal and claims need an ECDSA signature from
    Legion''s stored signer; Legion''s bouncer (owned by a 2-of-3 Safe) can set a new signer in the registry and
    sync the sale. INFORMATIONAL PQ-17 notice, not LOW. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: invest, claim and withdrawExcessCapital call _verifyValidPosition, which requires recover == legionSigner (line 1019); the signer is re-synced from Legion's registry, whose owner is the bouncer"
  claims: "db7b3987a86d68f24684995d426c0b3574350b4f92210a06d5644c4c5ae8c7c6"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the sale's invest, claim and withdraw all check Legion's signature by precompile recovery; the signer is code-less, nothing is invested and the sync path is read"
  claims: "42521d0806b1c7f72fa72c1af52ba965d6df712d0ff7b87c4df68a40977080db"
related: []
---

## What happens

This Legion token sale lets investors invest, withdraw excess capital and claim tokens only with an ECDSA signature from Legion's stored signer. If that signer's account takes real code, those signatures stop counting; an EIP-7702 delegation keeps working. The sale is open and holds no capital.

## Evidence

- The [sale's code](https://etherscan.io/address/0x3cd9e6a79446d8331101252f6ca8d943ac1777ef#code) recovers the signer with ECDSA and requires it to equal the stored Legion signer.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal clone that delegate-calls 0x3cd9e6a7..., LegionPreLiquidSaleV1. invest, withdrawExcessCapital and claimAskTokenAllocation each call _verifyValidPosition, which hashes the investor's position with the sale's address and chain id, and requires ECDSA.recover of the signature to equal saleConfig.legionSigner (line 1019), else it reverts. The signer is read from Legion's address registry 0x58ddd081... by _syncLegionAddresses (lines 809-824), at initialization and through syncLegionAddresses, callable only by the stored legionBouncer 0x4a7aca57... (lines 59-62, 696-698). The registry's setLegionAddress is onlyOwner, and its owner is the same bouncer. The bouncer forwards calls from holders of its broadcaster role (functionCall, line 56); its owner, a 2-of-3 Safe 0x17c61f4a..., can grant that role (grantRoles, onlyOwner). So Legion can install a new signer in the registry and sync it into this sale. At the block the stored signer is 0x18eafffa..., an account with no code that has never sent a transaction; the sale is not paused, not ended and not canceled, and holds no capital (totalCapitalInvested 0, no USDC). refund and withdrawCapitalIfSaleIsCanceled need no signature but return capital only; they do not replace the signed acts.

### Checks

- Header facts: this address alone, at block 26,438,999; 47 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifyValidPosition only compares the ECDSA-recovered address with legionSigner (line 1019).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ECDSA, a plain ecrecover call with all gas (ECDSA.sol line 148).
- Ruled out: an unused implementation: this address is a clone initialized with its own configuration (registry, bouncer and signer in slots 8-10).
- Ruled out: a closed path: the sale is not paused (slot 0), not ended and not canceled (slot 26), so invest is still reachable.
- Ruled out: the implementation as a header fact: the clone keeps 0x3cd9e6a7... in its code, not in a slot or a getter, so the card states it in the mechanism only (bytecode check `clone`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the mechanical pass's probed caller was the stored legionSigner being replaced, not the registry's owner (the Legion bouncer, itself owned by a live 2-of-3 Safe) that actually gates setLegionAddress; properly gated, as this card already documents. Holds.
