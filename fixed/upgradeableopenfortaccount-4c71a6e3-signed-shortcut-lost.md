---
id: upgradeableopenfortaccount-4c71a6e3-signed-shortcut-lost
format: 2
title: Openfort account owner loses user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can still call execute directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4c71a6e30d623f7ae2bb082690111fb404c9ca14"
  name: "UpgradeableOpenfortAccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4c71a6e30d623f7ae2bb082690111fb404c9ca14#code
  proxy_of: "0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab"
  copies: 6
  family: "0x19ca38d45da39a3006ddaf7ec728c041452b64691926be222b7f8adba3857833"
  upgradeable: "yes"
  admin: "0xae7d3094c1198fa2642216ff298020730adc84e1"
value:
  usd: 14
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call execute directly, or transfer ownership, before the owner's account takes real code.
evidence_level: source
checks:
- id: userop-recover
  source: '0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab'
  file: contracts/core/base/BaseOpenfortAccount.sol
  line: 286
  has: address signer = hash.recover(userOp.signature);
  says: a user operation's signer is recovered with ECDSA
  for:
  - what
  - evidence-1
- id: userop-owner
  source: '0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab'
  file: contracts/core/base/BaseOpenfortAccount.sol
  line: 289
  has: if (owner() == signer) return 0;
  says: and passes if it is the owner
  for:
  - what
  - evidence-1
- id: erc1271-recover
  source: '0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab'
  file: contracts/core/base/BaseOpenfortAccount.sol
  lines:
  - 87
  - 88
  has: address signer = digest.recover(_signature);
  says: isValidSignature also answers only for an ECDSA signature of the owner
  for:
  - what
- id: direct
  source: '0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab'
  file: contracts/core/base/BaseOpenfortAccount.sol
  line: 303
  has: if (msg.sender != address(entryPoint()) && msg.sender != owner()) {
  says: execute and executeBatch also accept a direct call from the owner
  for:
  - justification
  - action
  - evidence-2
- id: owner
  call: '0x4c71a6e30d623f7ae2bb082690111fb404c9ca14'
  fn: owner()(address)
  is: '0xae7d3094c1198fa2642216ff298020730adc84e1'
  says: the owner is 0xae7d...84e1
  for:
  - evidence-2
- id: owner-code
  code: '0xae7d3094c1198fa2642216ff298020730adc84e1'
  is: empty
  says: the owner's account has no code
  for:
  - justification
- id: guardians
  call: '0x4c71a6e30d623f7ae2bb082690111fb404c9ca14'
  fn: guardianCount()(uint256)
  is: '0'
  says: the account has no recovery guardians
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Second reading: user operations and ERC-1271 answers accept only ECDSA recovery of the owner (or a session key); execute accepts the EntryPoint or the owner directly, and the owner has no code at the block."
  claims: "f7aed4e945a518bee24068e58e90ab255c694460e15fe6b7ecbc58da795e5f9f"
related: []
---

## What happens

This Openfort smart account runs user operations and answers ERC-1271 checks on ECDSA signatures of its owner, a
plain address. If the owner's account takes real code, those signatures stop counting; the owner can still call
execute directly. An EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab#code) accepts a user operation only if ECDSA recovers the owner or a session key; isValidSignature checks the owner the same way.
- [execute](https://etherscan.io/address/0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab#code) accepts the EntryPoint or a direct call from the owner 0xae7d...84e1, a plain account.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of UpgradeableOpenfortAccount 0x6e4a235c (EntryPoint v0.6). _validateSignature
(BaseOpenfortAccount, lines 278-297) recovers the eth-signed user operation hash with OpenZeppelin's ECDSA and
accepts the owner or a registered session key; isValidSignature (lines 84-89) answers only for the owner's ECDSA
signature. execute, executeBatch and the session-key functions accept the EntryPoint or the owner directly
(_requireFromEntryPointOrOwner, lines 302-306), and _authorizeUpgrade is onlyOwner. Under EIP-8151 an owner whose
account has real code is not recovered, so only the signed routes are lost.

### Checks

- eth_getCode at block 26,590,000: 287 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0xae7d3094c1198fa2642216ff298020730adc84e1
- the verified source of 0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab can upgrade: _authorizeUpgrade in UpgradeableOpenfortAccount does not always revert
- Sourcify/Blockscout for 0x4c71a6e30d623f7ae2bb082690111fb404c9ca14: verified, name BlockExplorer
- Sourcify/Blockscout for 0x6e4a235c5f72a1054abfeb24c7ee6b48acde90ab: verified, name UpgradeableOpenfortAccount
- value at block 26,590,000: 0.00 ETH + 1 priced token = $14
- Block 26,590,000: owner 0xae7d...84e1 has no code and nonce 0 (it signs user operations only); no guardians; not locked; the account holds $14.
- Copies: rows 112 to 117 of #558 (six accounts on this implementation); this is the richest, and a wallet is rated as one wallet.
- Ruled out: guardian recovery, which also recovers ECDSA signatures (BaseRecoverableAccount, lines 382-404): this account has no guardians.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified implementation (task #558, rows 112-117).
