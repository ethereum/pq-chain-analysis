---
id: sportcrypt-7d9ca3a6-rotate-signer-before-migrating
format: 2
title: SportCrypt admins must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an admin moves its account to real code; the owner can add another admin first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d9ca3a698e7926f7bb00e4da761acf27b0e55fd'
  name: SportCrypt
  code: verified
  code_url: https://etherscan.io/address/0x7d9ca3a698e7926f7bb00e4da761acf27b0e55fd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new admin with addAdmin, and remove the old one, before moving an admin's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7d9ca3a698e7926f7bb00e4da761acf27b0e55fd'
  file: SportCrypt.sol
  line: 214
  has: address signer = ecrecover(
  says: claim recovers the signer of the final price with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: admins
  source: '0x7d9ca3a698e7926f7bb00e4da761acf27b0e55fd'
  file: SportCrypt.sol
  line: 215
  has: require(admins[signer]);
  says: the recovered signer must be in the stored admin list
  for:
  - evidence-1
  - justification
  - what
- id: refused
  call: '0x7d9ca3a698e7926f7bb00e4da761acf27b0e55fd'
  fn: claim(uint256,uint8,bytes32,bytes32,uint8)()
  args:
  - 1
  - 50
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - 27
  reverts: true
  says: a final price signed by a non-admin key is refused for an unsettled match
  for:
  - what
- id: zero-not-admin
  call: '0x7d9ca3a698e7926f7bb00e4da761acf27b0e55fd'
  fn: isAdmin(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address, which a recovery of an account with real code returns, is not an admin
  for:
  - what
- id: add-admin
  source: '0x7d9ca3a698e7926f7bb00e4da761acf27b0e55fd'
  file: SportCrypt.sol
  lines:
  - 20
  - 26
  has: function addAdmin(address addr) external onlyOwner
  says: the owner adds and removes admins
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7d9ca3a698e7926f7bb00e4da761acf27b0e55fd'
  fn: getOwner()(address)
  is: '0x8948e4b00deb0a5adb909f4dc5789d20d0851d71'
  says: the owner that can change the admin list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x8948e4b00deb0a5adb909f4dc5789d20d0851d71'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x8948e4b00deb0a5adb909f4dc5789d20d0851d71'
  is: 1311
  says: the owner's key has sent 1,311 transactions
  for:
  - action
  - justification
- id: recover-funds
  source: '0x7d9ca3a698e7926f7bb00e4da761acf27b0e55fd'
  file: SportCrypt.sol
  lines:
  - 251
  - 258
  has: uint recoveryTimestamp = uint(m.firstTradeTimestamp) + ((matchId & 0xFF) * 7 * 86400);
  says: recoverFunds lets anyone finalize a traded match after a delay set in its id, without a signature
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7d9ca3a698e7926f7bb00e4da761acf27b0e55fd'
  is: 0
  says: the contract holds no ETH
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
- who: r-7d9ca3a6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): SportCrypt claim settles a match only on an ECDSA signature
    from an address in its admin list (no ERC-1271 branch, no fixed gas); the owner (keyless, 1,311 txs) can addAdmin/removeAdmin,
    and anyone can recoverFunds after a match''s delay. Correction: the author''s question (which admins are set)
    is removed; addAdmin emits no event and XATU holds no history for this 2018 contract, but no sentence depends
    on it, as the refuter also says. Holds 0 ETH. The refuter agrees.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored signer, role, admin list or owner, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "a2d431c3e6b0460378c0c0b4d33f55224f50fe8114cae3952c6d48a23197f1b7"
related: []
---

## What happens

SportCrypt settles a match when an admin signs its final price with ECDSA. An admin whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can change the admins; anyone can settle a traded match after a delay set in its id. It holds no ETH at the block.

## Evidence

- [claim](https://etherscan.io/address/0x7d9ca3a698e7926f7bb00e4da761acf27b0e55fd#code) recovers the signer of the final price with ECDSA and requires it to be in the admin list.
- [addAdmin and removeAdmin](https://etherscan.io/address/0x7d9ca3a698e7926f7bb00e4da761acf27b0e55fd#code) let the owner, an account without code, change the admin list.

## Reviewer notes

### Mechanism

claim (lines 207-242) finalizes an unsettled match only if ecrecover of the signed (contract, matchId, finalPrice) hash returns an address in admins (lines 213-215); otherwise it reverts. Under EIP-8151 an admin whose account has real code recovers to zero, which is not an admin, so its signatures are refused. addAdmin and removeAdmin (lines 20-26) are onlyOwner and replace admins; the owner at the block is an account with no code and 1,311 transactions. recoverFunds (lines 244-261) lets anyone finalize a traded match after firstTradeTimestamp plus (matchId & 0xFF) weeks, at the price in bits 8-15 of the id, with no signature. Withdrawals (lines 139-152) need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an admin with code: claim has none (lines 213-215).
- Ruled out: a closed path: the owner's account has no code and has sent 1,311 transactions, so it can add an admin.
- Ruled out: the zero address as an admin: isAdmin(0x0) is false, so a failed recovery is refused.
- Ruled out: maker orders in trade and cancelOrder are checked against the maker's own signature; that is a separate issue of the same contract, not this card's.
- Ruled out: a gas amount fixed in code: both calls to the precompile pass the remaining gas minus 25,710 (bytes 61646e5a03f1), not a constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
