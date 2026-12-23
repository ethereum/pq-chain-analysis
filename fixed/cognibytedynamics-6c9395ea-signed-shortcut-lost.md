---
id: cognibytedynamics-6c9395ea-signed-shortcut-lost
format: 2
title: Token owner loses signed trading switch if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the owner's signed switch stops if its account takes real code; it can still call activateTrading
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  name: CogniByteDynamics
  code: verified
  code_url: https://etherscan.io/address/0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x528291f761dc2efa3930320c962474ac356fa8c1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use activateTrading or updateSwapEnabled directly instead of a signed message once the owner's account takes
  real code.
evidence_level: source
checks:
- id: permit-fn
  source: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  file: CogniByteDynamics.sol
  lines:
  - 613
  - 637
  has: function activateTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: activateTradingWithPermit is external and takes the signature as v, r, s
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  file: CogniByteDynamics.sol
  line: 632
  has: address sender = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover from the fixed digest
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  file: CogniByteDynamics.sol
  line: 633
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: flags
  source: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  file: CogniByteDynamics.sol
  lines:
  - 635
  - 636
  has: bTradingActive = true; bSwapEnabled = true;
  says: the signed path sets the trading and swap flags to true
  for:
  - evidence-1
  - what
- id: direct
  source: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  file: CogniByteDynamics.sol
  lines:
  - 510
  - 513
  has: function activateTrading() external onlyOwner { bTradingActive = true; bSwapEnabled = true; }
  says: the owner sets the same two flags by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-only
  source: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  file: CogniByteDynamics.sol
  lines:
  - 30
  - 31
  has: require(owner() == _msgSender(), "Invalid owner");
  says: onlyOwner admits the owner's own call
  for:
  - justification
- id: swap-setter
  source: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  file: CogniByteDynamics.sol
  lines:
  - 655
  - 658
  has: function updateSwapEnabled(bool enabled) external onlyOwner { bSwapEnabled = enabled; }
  says: the owner sets the swap flag directly
  for:
  - action
  - justification
- id: transfer-ownership
  source: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  file: CogniByteDynamics.sol
  line: 39
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand the role to another address
  for:
  - notes
- id: owner
  call: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  fn: owner()(address)
  is: '0x528291f761dc2efa3930320c962474ac356fa8c1'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-eoa
  code: '0x528291f761dc2efa3930320c962474ac356fa8c1'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: owner-live
  nonce: '0x528291f761dc2efa3930320c962474ac356fa8c1'
  is: 28
  says: the owner has sent transactions
  for:
  - notes
- id: trading
  call: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  fn: bTradingActive()(bool)
  is: true
  says: trading is on at the block
  for:
  - evidence-2
  - what
- id: swap
  call: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  fn: bSwapEnabled()(bool)
  is: true
  says: the tax swap is on at the block
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: selector
  selector: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  fn: activateTradingWithPermit(uint8,bytes32,bytes32)
  says: the runtime code carries the activateTradingWithPermit selector
  for:
  - evidence-1
- id: tax-swap
  source: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  file: CogniByteDynamics.sol
  lines:
  - 581
  - 585
  has: if (bSwapEnabled && canSwap && !bSwapping &&
  says: bSwapEnabled gates the swapBack tax swap on transfers
  for:
  - what
- id: self-balance
  call: '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  is: '7971418377348529440093052'
  says: the contract holds its own CBD tokens at the block
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9'
  is: 0
  says: the contract holds no ETH at the block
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
- who: r-6c9395ea, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19): activateTradingWithPermit recovers an ECDSA signer and requires
    owner(), while the onlyOwner activateTrading sets the same two flags directly (lines 510-513); bTradingActive
    and bSwapEnabled are already true at the block and no function turns bTradingActive off; INFORMATIONAL migration
    notice since the owner can still open trading directly. Fix: call activateTrading directly if the owner account
    takes real code. No corrections: the author''s draft and the refuter''s agreement stand.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: activateTradingWithPermit (CogniByteDynamics.sol:613-637) recovers owner via ecrecover and sets both flags; activateTrading (:510) does the same for the owner; owner is a code-less EOA."
  claims: "dd0d0fe15523f99ce0de3ee0014e884a03c9c036aee9d1380b8fa22bcc1f262f"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: activateTradingWithPermit (CogniByteDynamics.sol:613-637) recovers owner via ecrecover and sets both flags; activateTrading (:510) does the same for the owner; owner is a code-less EOA."
  claims: "dd0d0fe15523f99ce0de3ee0014e884a03c9c036aee9d1380b8fa22bcc1f262f"
related: []
---

## What happens

This token turns trading and its tax swap on when anyone submits a message the owner signed with ECDSA, or when the owner calls activateTrading. If the owner's account takes real code, the signed message stops counting; an EIP-7702 delegation keeps working. Trading is already on at this date.

## Evidence

- [activateTradingWithPermit](https://etherscan.io/address/0x6c9395ea2f2e3536c93b8e3d6e5ec81f37ebe9b9#code) recovers the signer with ECDSA and requires the owner; activateTrading sets the same flags for the owner.
- [The owner](https://etherscan.io/address/0x528291f761dc2efa3930320c962474ac356fa8c1) is an account without code; trading and the tax swap are already on at this date.

## Reviewer notes

### Mechanism

activateTradingWithPermit (CogniByteDynamics.sol, lines 613-637) builds a fixed EIP-712 digest ('Enable Trading', nonce 0), calls the ecrecover precompile through Solidity with all gas (line 632) and requires the result to equal owner() (line 633), then sets bTradingActive and bSwapEnabled to true (lines 635-636). activateTrading (lines 510-513) sets the same two flags for the owner with no signature, and updateSwapEnabled (lines 655-658) lets the owner set bSwapEnabled either way. owner() is 0x528291f761dc2efa3930320c962474ac356fa8c1 at the block, an account with no code and 28 transactions; transferOwnership (line 39) lets it hand the role on. At the block bTradingActive and bSwapEnabled are both true, and no function sets bTradingActive back to false, so the signed path today only re-sets flags that are already on. Under EIP-8151 the recovery returns nothing if the owner's account has real code, so the signed call reverts; the owner keeps the act by calling activateTrading or updateSwapEnabled.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: activateTradingWithPermit has none (lines 613-637) and the ERC-1271 selector is absent from the runtime code.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas (line 632), not a literal gas limit.
- Ruled out: a stored key to rotate (the old row): the recovered address is the owner, and the owner can do the same act by a direct call, so this is a lost signed shortcut, not a lost key.
- Ruled out: a rated issue: the signature is checked in the same call that uses it, nothing is locked, and no other function in the source recovers a signature.
- Ruled out: the contract holds about 7.97 million of its own CBD tokens and no ETH at the block; the signed path moves no tokens.
- Ruled out: the owner is a live account without code: owner() at the block is 0x528291f761dc2efa3930320c962474ac356fa8c1, its code is empty and its nonce is 28.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
