---
id: oppresale-851cdc49-rotate-signer-before-migrating
format: 2
title: OP Pass presale stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Purchases stop only if the signer key moves its account to real code; the owner can replace the signer
  before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  name: OPPresale
  code: verified
  code_url: https://etherscan.io/address/0x851cdc492ff2e65f980374ff90d051a93a871b3c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbbcf3e52f6e80a4c1e7ce280191ba1bb0c6b036'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorizedSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: notice
  source: '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  file: src/OPPresale.sol
  line: 13
  has: OP Pass presale using signature for whitelist verification
  says: the contract is the OP Pass presale, gated by signature
  for:
  - what
- id: pay
  source: '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  file: src/OPPresale.sol
  lines:
  - 148
  - 149
  has: if (msg.value != totalPrice) revert InvalidPayment();
  says: a purchase must pay pricePerUnit times quantity in ETH
  for:
  - what
- id: recover
  source: '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  file: src/OPPresale.sol
  lines:
  - 169
  - 170
  has: address signer = hash.recover(signature);
  says: the purchase digest is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  file: src/OPPresale.sol
  line: 172
  has: if (signer != authorizedSigner) revert InvalidSignature();
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: record
  source: '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  file: src/OPPresale.sol
  lines:
  - 174
  - 176
  has: purchases[buyer] += quantity;
  says: a valid purchase is recorded for the buyer
  for:
  - what
- id: ecdsa-zero
  source: '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is flagged InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-throw
  source: '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on that flag
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  file: src/OPPresale.sol
  lines:
  - 241
  - 245
  has: function setAuthorizedSigner(address _authorizedSigner) external onlyOwner {
  says: the owner installs a new non-zero signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-guard
  source: '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  file: src/OPPresale.sol
  line: 132
  has: external payable nonReentrant whenNotPaused {
  says: purchase is closed while paused
  for:
  - what
- id: unpause
  source: '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  file: src/OPPresale.sol
  lines:
  - 290
  - 292
  has: function unpause() external onlyOwner {
  says: the owner lifts the pause
  for:
  - evidence-2
  - what
- id: paused
  call: '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  fn: paused()(bool)
  is: 'true'
  says: the sale is paused
  for:
  - what
- id: signer
  call: '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  fn: authorizedSigner()(address)
  is: '0xBE1BCca8f56d019fC3EF6c4e7cCcfAdD41fa493f'
  says: the stored signer is 0xbe1bcca8
  for:
  - what
- id: signer-code
  code: '0xbe1bcca8f56d019fc3ef6c4e7cccfadd41fa493f'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: owner
  call: '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  fn: owner()(address)
  is: '0xcBBcF3E52F6E80a4C1E7ce280191ba1bb0c6B036'
  says: the owner is 0xcbbcf3e5
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xcbbcf3e52f6e80a4c1e7ce280191ba1bb0c6b036'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xcbbcf3e52f6e80a4c1e7ce280191ba1bb0c6b036'
  is: 51
  says: the owner has sent 51 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sold
  call: '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  fn: totalSold()(uint256)
  is: '252'
  says: 252 units have been sold
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x851cdc492ff2e65f980374ff90d051a93a871b3c'
  is: '0'
  says: the contract holds no ETH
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
- who: r-851cdc49, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OPPresale 0x851cdc49 (verified, not upgradeable). purchase checks the ETH payment, then recovers
    an EIP-712 Purchase digest with OpenZeppelin 5.1 ECDSA.recover and reverts unless the result equals the stored
    authorizedSigner. A zero recovery reverts with ECDSAInvalidSignature, so purchases stop if the signer''s account
    takes real code; an EIP-7702 delegation still works. There is no ERC-1271 path, and no other function records
    purchases. The owner 0xcbbcf3e5 is a plain account with nonce 51 and can replace the signer through setAuthorizedSigner.
    At block 26438999 the sale is paused (dormant), and the owner can unpause it. totalSold is 252, the signer 0xbe1bcca8
    has no code, and the contract holds no ETH. Rated INFORMATIONAL, PQ-17 rotate-signer-before-migrating; whose
    is null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned reads confirm purchase requires the stored ECDSA signer; the paused sale can reopen and its live owner can rotate the signer. No duplicate is filed."
  claims: "805a0c39749ee8e7feab871e99be3395b1fc50894977a052a3e7068e671e5a58"
related: []
---

## What happens

OPPresale records OP Pass purchases paid in ETH when one stored signer approves each buyer by ECDSA signature. If that signer's account takes real code, purchases revert; an EIP-7702 delegation keeps working. The sale is paused; its owner, a plain account, can unpause it and replace the signer.

## Evidence

- [purchase](https://etherscan.io/address/0x851cdc492ff2e65f980374ff90d051a93a871b3c#code) recovers the signer with ECDSA and reverts unless it equals authorizedSigner; a zero recovery reverts.
- The [owner](https://etherscan.io/address/0xcbbcf3e52f6e80a4c1e7ce280191ba1bb0c6b036), a plain account, replaces the signer with setAuthorizedSigner and lifts the pause with unpause.

## Reviewer notes

### Mechanism

purchase (OPPresale.sol, lines 127-179) is guarded by whenNotPaused, checks the recipient, quantity, an unused nonce, the buyer's cap and that msg.value equals pricePerUnit times quantity, then builds the EIP-712 Purchase digest over buyer (msg.sender), quantity, recipient and nonce, recovers it with OpenZeppelin ECDSA.recover (line 170) and reverts InvalidSignature unless the result equals the stored authorizedSigner (line 172). It then marks the nonce and adds the quantity to purchases[buyer] and totalSold. OpenZeppelin 5.1 ECDSA turns a zero recovery into ECDSAInvalidSignature() (ECDSA.sol, lines 148-150 and 172-173). Under EIP-8151 ecrecover returns zero when the signer's account has real code, so every purchase reverts; an EIP-7702 delegation still recovers. setAuthorizedSigner (lines 241-245) lets the owner install any non-zero signer. At block 26,438,999 the contract is paused, totalSold is 252, the signer 0xbe1bcca8 has no code, and the owner 0xcbbcf3e5 is a plain account that has sent 51 transactions and can call unpause (lines 290-292).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: purchase compares the ECDSA recovery with authorizedSigner and nothing else (lines 169-172).
- Ruled out: a direct path: no other function writes purchases or totalSold (lines 174-176 are the only writes); the owner can raise a wallet's cap but cannot record a purchase.
- Ruled out: an unset or already-migrated key: the stored signer 0xbe1bcca8 has no code (signer, signer-code).
- Ruled out: a path closed for good: the sale is paused, but the owner is a plain account that has sent 51 transactions and can unpause it (paused, unpause, owner, owner-code, owner-nonce).
- Ruled out: a break with nobody migrating: ecrecover is called through Solidity with all gas forwarded (ECDSA.sol, line 148); no gas amount is fixed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
