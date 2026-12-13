---
id: creatortokentransfervalidator-0000721c-entry-by-own-signature-only
format: 2
title: Accounts with real code can no longer register as EOAs in this NFT validator
status: candidate
severity: INFORMATIONAL
justification: Only an account that moves to real code before registering is refused; registering first keeps it
  listed.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000721c310194ccfc01e523fc93c9cccfa2a0ac'
  name: CreatorTokenTransferValidator
  project: limit-break
  code: verified
  code_url: https://etherscan.io/address/0x0000721c310194ccfc01e523fc93c9cccfa2a0ac#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 820
impact: liveness
action: Register with verifySignature before moving an account to real code if it must receive tokens of collections
  at level 4 or 6.
evidence_level: source
checks:
- id: rec
  source: '0x0000721c310194ccfc01e523fc93c9cccfa2a0ac'
  file: contracts/utils/EOARegistry.sol
  line: 53
  has: if(_msgSender() != ECDSA.recover(signedMessageHash, signature)) {
  says: verifySignature requires the ECDSA signature to recover to the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recvrs
  source: '0x0000721c310194ccfc01e523fc93c9cccfa2a0ac'
  file: contracts/utils/EOARegistry.sol
  line: 77
  has: if(msg.sender != ECDSA.recover(signedMessageHash, v, r, s)) {
  says: verifySignatureVRS requires the same
  for:
  - what
- id: store
  source: '0x0000721c310194ccfc01e523fc93c9cccfa2a0ac'
  file: contracts/utils/EOARegistry.sol
  line: 57
  has: eoaSignatureVerified[_msgSender()] = true;
  says: a matching signature lists the caller as an EOA
  for:
  - evidence-1
  - justification
  - what
- id: isv
  source: '0x0000721c310194ccfc01e523fc93c9cccfa2a0ac'
  file: contracts/utils/EOARegistry.sol
  line: 88
  has: return eoaSignatureVerified[account];
  says: the EOA status is only the stored flag, which stays once set
  for:
  - justification
- id: msg
  call: '0x0000721c310194ccfc01e523fc93c9cccfa2a0ac'
  fn: MESSAGE_TO_SIGN()(string)
  is: EOA
  says: the message signed is the fixed text EOA
  for:
  - evidence-1
- id: zero
  source: '0x0000721c310194ccfc01e523fc93c9cccfa2a0ac'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 152
  - 154
  has: if (signer == address(0)) {
  says: a recovery that returns nothing is rejected
  for:
  - what
- id: gate
  source: '0x0000721c310194ccfc01e523fc93c9cccfa2a0ac'
  file: contracts/utils/CreatorTokenTransferValidator.sol
  lines:
  - 171
  - 176
  has: if (!isVerifiedEOA(to)) {
  says: under receiver constraint EOA a receiver must be listed or on the collection's permitted contract receiver
    allowlist
  for:
  - action
  - evidence-2
  - what
- id: lvl4
  call: '0x0000721c310194ccfc01e523fc93c9cccfa2a0ac'
  fn: transferSecurityPolicies(uint8)(uint8,uint8)
  args:
  - 4
  is:
  - 1
  - 2
  says: level 4 has receiver constraint EOA
  for:
  - action
  - evidence-2
  - what
- id: lvl6
  call: '0x0000721c310194ccfc01e523fc93c9cccfa2a0ac'
  fn: transferSecurityPolicies(uint8)(uint8,uint8)
  args:
  - 6
  is:
  - 2
  - 2
  says: level 6 has receiver constraint EOA
  for:
  - action
  - evidence-2
  - what
- id: team
  source: '0x0000721c310194ccfc01e523fc93c9cccfa2a0ac'
  file: contracts/utils/CreatorTokenTransferValidator.sol
  line: 12
  has: '@author Limit Break, Inc.'
  says: the verified source names Limit Break as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0000721c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Limit Break CreatorTokenTransferValidator: an account is listed as an EOA only when its own ECDSA
    signature of the message checks out; levels 4 and 6 require a listed receiver, and nothing changes them. An
    account that takes real code before registering cannot register, while listed accounts stay listed and a collection''s
    allowlist can still add a receiver: INFORMATIONAL PQ-21 (re-rated from LOW), candidate with the collections
    using levels 4 or 6 open. Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rec and store (EOARegistry.sol:53,57) list the caller only on its own ECDSA signature; gate with lvl4 and lvl6 require a listed receiver at those levels"
  claims: "51c9fe1fd028f1468f59b498ef8376a600f22e2849a4bd2c2cda20a1e6b7aaa9"
related: []
---

## What happens

This NFT transfer validator lists an account as an EOA only on the account's own ECDSA signature. Collections at levels 4 and 6 send tokens only to listed accounts or their own allowlist. An account that takes real code before listing can no longer list; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignature](https://etherscan.io/address/0x0000721c310194ccfc01e523fc93c9cccfa2a0ac#code) lists the caller only if the ECDSA signature of "EOA" recovers to the caller.
- [applyCollectionTransferPolicy](https://etherscan.io/address/0x0000721c310194ccfc01e523fc93c9cccfa2a0ac#code) refuses a receiver that is neither listed nor on the collection's allowlist at levels 4 and 6.

## Reviewer notes

### Mechanism

verifySignature and verifySignatureVRS (EOARegistry.sol lines 48-84) recover an ECDSA signature of the fixed message "EOA" with OpenZeppelin ECDSA.recover, which reverts when ecrecover returns zero (ECDSA.sol 152-154), and require the recovered address to equal msg.sender; they then set eoaSignatureVerified[msg.sender] (lines 57, 81). isVerifiedEOA (line 88) only reads that mapping, so an account listed before it takes real code stays listed. applyCollectionTransferPolicy (CreatorTokenTransferValidator.sol lines 159-192) is called by a collection for each transfer; when the collection's level has receiver constraint EOA (levels 4 and 6, transferSecurityPolicies read at the block as (1,2) and (2,2)), it reverts unless the receiver is listed or is on the collection's permitted contract receiver allowlist (lines 171-176), which the allowlist's owner manages (lines 416-424). Under EIP-8151 ecrecover returns nothing for an account with real code, so such an account cannot register; an EIP-7702 delegation still recovers. The contract has no owner or upgrade path and holds nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct registration without a signature: the only writes to eoaSignatureVerified are in verifySignature and verifySignatureVRS (lines 57, 81), both behind the recovery.
- Ruled out: a rated issue that breaks by itself: listed accounts stay listed (isVerifiedEOA reads only the mapping, line 88), and the recovery forwards all gas through Solidity's ecrecover; nothing fails unless an account moves to real code.
- Ruled out: a signature rechecked later: the signature is checked once, by the caller itself, and only the resulting flag is read afterwards.
- Ruled out: levels 3 and 5 (receiver NoCode) refuse receivers with code whatever EIP-8151 does (lines 165-170); not part of this notice.
- Ruled out: an unused implementation: the address is not a proxy and the dossier records 820 transactions calling it in the 90 days to the block.

### Questions

- Which collections use this validator at security level 4 or 6 at block 26,438,999 (SetTransferSecurityLevel events, topic 0xb39d8f1e6f05413a407e46fc950eb92e9f5b3d65a47c3f0bdc7a2741a6ec0f7d)? The card cannot yet say whose transfers rely on the EOA list.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
