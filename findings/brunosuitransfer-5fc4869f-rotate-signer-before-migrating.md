---
id: brunosuitransfer-5fc4869f-rotate-signer-before-migrating
format: 2
title: BRUNO deposits to Sui stop if the deposit signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code; the owner can name a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  name: BrunoSuiTransfer
  code: verified
  code_url: https://etherscan.io/address/0x5fc4869f435ff54e3884342ec221d146c4c71172#code
  copies: 2
  family: 4f8c4e57017660d447e7d6cdcd89fbba
  upgradeable: 'no'
  admin: '0x81cfeb354f1c19811d8a91adba6068eacf0e76c4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Name a new signing key with setWhitelistAdmin before moving the current key's account to real code.
evidence_level: source
checks:
- id: deposit
  source: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  file: contracts/BrunoSuiTransfer.sol
  lines:
  - 566
  - 583
  has: _verifySignature(
  says: deposit checks the signature when whitelist mode is off, then runs the deposit
  for:
  - evidence-1
  - what
- id: recover
  source: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  file: contracts/BrunoSuiTransfer.sol
  lines:
  - 655
  - 659
  has: if (recoveredSigner != whitelistAdmin) {
  says: the ECDSA recovery must equal the stored whitelistAdmin
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  file: contracts/BrunoSuiTransfer.sol
  line: 747
  has: acceptedToken.safeTransferFrom(msg.sender, treasuryWallet, amount);
  says: the deposit moves the sender's tokens to the treasury
  for:
  - what
- id: oz-zero
  source: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is treated as an invalid signature
  for:
  - what
- id: setter
  source: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  file: contracts/BrunoSuiTransfer.sol
  lines:
  - 1033
  - 1038
  has: function setWhitelistAdmin(address newWhitelistAdmin) external onlyOwner {
  says: the owner replaces the signing key
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  fn: owner()(address)
  is: '0x81cfeb354f1c19811d8a91adba6068eacf0e76c4'
  says: the owner is 0x81cf...76c4
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x81cfeb354f1c19811d8a91adba6068eacf0e76c4'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: admin-key
  call: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  fn: whitelistAdmin()(address)
  is: '0x29a493869c2f15ef9539d2aa2568f62be4abf398'
  says: the signing key is 0x29a4...f398
  for:
  - notes
- id: admin-eoa
  code: '0x29a493869c2f15ef9539d2aa2568f62be4abf398'
  is: empty
  says: the signing key's account has no code
  for:
  - notes
- id: wl-off
  call: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  fn: whitelistEnabled()(bool)
  is: 'false'
  says: signature mode is on
  for:
  - what
- id: unpaused
  call: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  fn: paused()(bool)
  is: 'false'
  says: deposits are not paused
  for:
  - what
- id: cap
  source: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  file: contracts/BrunoSuiTransfer.sol
  lines:
  - 711
  - 717
  has: if (currentDailyAmount + amount > overallDailyLimit) {
  says: a deposit reverts if it would exceed the overall daily cap
  for:
  - what
- id: cap-limit
  call: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  fn: overallDailyLimit()(uint256)
  is: '5000000000000000000000000'
  says: the overall daily cap is 5e24 token units
  for:
  - what
- id: cap-left
  call: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  fn: getRemainingOverallDailyLimit()(uint256)
  is: '5000000000000000000000000'
  says: the whole daily cap is unused at the block, so deposits fit under it
  for:
  - what
- id: token
  call: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  fn: acceptedToken()(address)
  is: '0x43a65a2170022159a0a1694b2eec3bbb0a8f3ec8'
  says: the accepted token is 0x43a6...3ec8
  for:
  - what
- id: symbol
  call: '0x43a65a2170022159a0a1694b2eec3bbb0a8f3ec8'
  fn: symbol()(string)
  is: BRUNO
  says: the accepted token is BRUNO
  for:
  - what
- id: treasury
  call: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  fn: treasuryWallet()(address)
  is: '0x29a493869c2f15ef9539d2aa2568f62be4abf398'
  says: the treasury is the same account as the signing key
  for:
  - notes
- id: pending
  call: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: no-renounce
  source: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  file: contracts/BrunoSuiTransfer.sol
  lines:
  - 1163
  - 1165
  has: revert OwnershipRenounceDisabled();
  says: ownership cannot be renounced
  for:
  - notes
- id: toggle
  source: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  file: contracts/BrunoSuiTransfer.sol
  lines:
  - 903
  - 906
  has: function toggleWhitelist(bool enabled) external onlyAdmin {
  says: the owner or an admin can switch to whitelist mode
  for:
  - notes
- id: admins
  call: '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  fn: adminCount()(uint256)
  is: '0'
  says: no admins are set
  for:
  - notes
- id: eth-here
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: bruno-here
  call: '0x43a65a2170022159a0a1694b2eec3bbb0a8f3ec8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5fc4869f435ff54e3884342ec221d146c4c71172'
  is: '0'
  says: the contract holds no BRUNO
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
- who: r-5fc4869f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BrunoSuiTransfer 0x5fc4869f: deposit() moves a depositor''s BRUNO (0x43a6...3ec8) to treasuryWallet
    only when OZ ECDSA 5.1 recovers whitelistAdmin from a signed approval. At block 26438999 whitelistAdmin and
    treasuryWallet are both 0x29a4...f398, an account with no code. whitelistEnabled is false and the contract is
    not paused, so the path is live. The owner 0x81cf...76c4 (no code, no pending transfer, renounceOwnership disabled)
    can swap the key with setWhitelistAdmin or turn on whitelist mode. The contract holds no ETH and no BRUNO. Under
    EIP-8151 a zero recovery reverts as ECDSAInvalidSignature, so deposits stop only if the key''s account moves
    to real code. Rated INFORMATIONAL, liveness, rotate-signer-before-migrating PQ-17, confirmed. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks establish a live ECDSA deposit path trusting whitelistAdmin, owner-controlled signer rotation, and zero ETH and BRUNO balances; no duplicate exists."
  claims: "32a56b4816728165fb785f31b9e979d78f2dd85a4f113a2db0943a65afd3d73d"
related: []
---

## What happens

This contract sends a depositor's BRUNO to the treasury and records a Sui wallet, only on an approval its stored key signs with ECDSA. If that key's account takes real code, deposits stop; an EIP-7702 delegation still works. It holds no ETH and no BRUNO.

## Evidence

- [deposit](https://etherscan.io/address/0x5fc4869f435ff54e3884342ec221d146c4c71172#code) requires the ECDSA signer to equal whitelistAdmin, which the owner replaces with setWhitelistAdmin.

## Reviewer notes

### Mechanism

deposit (lines 559-584) checks, while whitelistEnabled is false, _verifySignature (lines 612-663): it hashes user, amount, the Sui wallet, the user's nonce, deadline, this address and chain id under the Ethereum signed-message prefix, recovers with OpenZeppelin ECDSA 5.1 and reverts unless the result equals whitelistAdmin. _executeDeposit then checks the overall daily cap (line 711) and moves amount of the accepted token (BRUNO, 0x43a6...3ec8) from the sender to treasuryWallet. Under EIP-8151 ecrecover returns zero for a signer whose account has real code; OpenZeppelin's tryRecover turns a zero result into ECDSAInvalidSignature, so deposit reverts. At the block whitelistAdmin is 0x29a4...f398, an account without code that also is treasuryWallet; whitelistEnabled is false, the contract is not paused, and getRemainingOverallDailyLimit returns 5e24, equal to overallDailyLimit, so the signed path is live. setWhitelistAdmin (lines 1033-1038, onlyOwner) replaces the key; the owner 0x81cf...76c4 is an account without code, no transfer is pending, and renounceOwnership always reverts. The owner (or an admin; adminCount is 0) can also switch to whitelist mode with toggleWhitelist, where listed addresses deposit without a signature on other terms.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature has none (lines 612-663).
- Ruled out: a rated issue: OpenZeppelin ECDSA calls ecrecover with all gas, and nothing here fails with nobody migrating.
- Ruled out: a closed path: whitelistEnabled is false, the contract is not paused, the daily cap has 5e24 left (its full overallDailyLimit) and whitelistAdmin is a nonzero account without code.
- Ruled out: a direct path on the same terms: whitelist mode (toggleWhitelist, addToWhitelist) needs the owner or an admin to act and lets listed addresses deposit any amount without a signed approval, a different act.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
