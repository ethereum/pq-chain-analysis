---
id: hypernativeguard-00a18e41-signed-shortcut-lost
format: 2
title: Safe guard keeper loses its signed approval once its account has real code
status: confirmed
severity: INFORMATIONAL
justification: A keeper with real code can still approve by direct call; only its signed shortcut stops working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00a18e414fc59c2284d72b4bfdd0222bde3b1946'
  name: HypernativeGuard
  code: verified
  code_url: https://etherscan.io/address/0x00a18e414fc59c2284d72b4bfdd0222bde3b1946#code
  copies: 41
  family: 7e54a8142a20868dc11b9d5c1ac70ba7
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve Safe transactions with approveHash from the keeper account once it has real code, or have the Safe
  grant a new keeper.
evidence_level: source
checks:
- id: ecdsa
  source: '0x00a18e414fc59c2284d72b4bfdd0222bde3b1946'
  file: src/HypernativeGuard.sol
  lines:
  - 401
  - 402
  has: ECDSA.tryRecover(txHash, keeperSignature)
  says: the keeper signature is recovered with ECDSA and must recover an address with the keeper role
  for:
  - evidence-1
  - justification
  - what
- id: accept
  source: '0x00a18e414fc59c2284d72b4bfdd0222bde3b1946'
  file: src/HypernativeGuard.sol
  lines:
  - 376
  - 386
  has: revert UnapprovedHash();
  says: a valid keeper signature or an approved hash lets the transaction pass; otherwise it reverts
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x00a18e414fc59c2284d72b4bfdd0222bde3b1946'
  file: src/HypernativeGuard.sol
  lines:
  - 427
  - 430
  has: function approveHash(bytes32 txHash) public onlyKeeper
  says: the keeper approves the same transaction hash by a direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x00a18e414fc59c2284d72b4bfdd0222bde3b1946'
  file: src/HypernativeGuard.sol
  lines:
  - 572
  - 575
  has: function grantKeeperRole(address _keeper) public onlyGuardedSafe
  says: the Safe can grant the keeper role to another address
  for:
  - action
- id: earlyret
  source: '0x00a18e414fc59c2284d72b4bfdd0222bde3b1946'
  file: src/HypernativeGuard.sol
  lines:
  - 275
  - 277
  has: if (isPassThroughMode || msg.sender != safeAddress) {
  says: in pass-through mode, or when not called by its Safe, the guard checks nothing
  for:
  - what
- id: reopen
  source: '0x00a18e414fc59c2284d72b4bfdd0222bde3b1946'
  file: src/HypernativeGuard.sol
  lines:
  - 512
  - 515
  has: function disablePassThroughMode() public onlyKeeperOrSafe
  says: the keeper or the Safe can turn pass-through mode off
  for:
  - notes
- id: passthru
  call: '0x00a18e414fc59c2284d72b4bfdd0222bde3b1946'
  fn: isPassThroughMode()(bool)
  is: true
  says: the guard is in pass-through mode at the block
  for:
  - evidence-2
  - what
- id: safe
  call: '0x00a18e414fc59c2284d72b4bfdd0222bde3b1946'
  fn: safeAddress()(address)
  is: '0xa0483810d63a0498be4d1091bc0cada25e06270f'
  says: the Safe this guard serves
  for:
  - evidence-2
  - what
- id: guardslot
  storage: '0xa0483810d63a0498be4d1091bc0cada25e06270f'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: 0
  says: 'the Safe''s guard slot is empty: it has no guard set at the block'
  for:
  - evidence-2
  - what
- id: keepers
  call: '0x00a18e414fc59c2284d72b4bfdd0222bde3b1946'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xfc8737ab85eb45125971625a9ebdb75cc78e01d5c1fa80c4c6e5203f47bc4fab'
  is: 1
  says: one account holds the keeper role
  for:
  - notes
- id: keeper
  call: '0x00a18e414fc59c2284d72b4bfdd0222bde3b1946'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xfc8737ab85eb45125971625a9ebdb75cc78e01d5c1fa80c4c6e5203f47bc4fab'
  - 0
  is: '0xecea1c5b594cceed60b20979fde5213ae6550a26'
  says: the keeper account
  for:
  - notes
- id: keepercode
  code: '0xecea1c5b594cceed60b20979fde5213ae6550a26'
  is: empty
  says: the keeper account has no code at the block
  for:
  - notes
- id: singleton
  storage: '0xa0483810d63a0498be4d1091bc0cada25e06270f'
  slot: '0x0'
  is: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  says: the Safe runs the Safe 1.4.1 singleton
  for:
  - notes
- id: setguard
  selector: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  fn: setGuard(address)
  says: the Safe's singleton has setGuard, so its owners can set the guard again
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
- who: r-00a18e41, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: HypernativeGuard (verified): the keeper''s ECDSA approval is lost if its account takes real code,
    but the keeper can approve the same Safe hash directly with approveHash. Moved from rotate-signer-before-migrating
    to signed-shortcut-lost (PQ-19), INFORMATIONAL, confirmed; dormant (pass-through mode, Safe guard slot empty),
    reopenable by keeper or Safe. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: keeper signature via ECDSA.tryRecover (HypernativeGuard.sol:401) with approveHash (427) as the direct twin; pass-through, empty guard slot, one EOA keeper read on the node"
  claims: "b7bd47d603c9984c4ed3ead0c3500b7ff458244194177deca587b9cc59574cad"
related: []
---

## What happens

This guard lets its Safe run a transaction that the keeper signs with ECDSA or approves by a direct call. A keeper account with real code loses only the signed way; an EIP-7702 delegation keeps it. Today the guard is in pass-through mode and its Safe has not set it, so it checks nothing.

## Evidence

- [checkTransaction](https://etherscan.io/address/0x00a18e414fc59c2284d72b4bfdd0222bde3b1946#code) accepts a keeper's ECDSA signature or a hash the keeper approved with approveHash, and reverts otherwise.
- [The guard](https://etherscan.io/address/0x00a18e414fc59c2284d72b4bfdd0222bde3b1946#readContract) is in pass-through mode, and its Safe's guard slot is empty.

## Reviewer notes

### Mechanism

checkTransaction (lines 262-303) returns at once when isPassThroughMode is set or the caller is not the immutable safeAddress (275-277). Otherwise _validateTransactionApproval recovers the keeper signature appended to the Safe signatures with ECDSA.tryRecover and accepts it when the recovered address holds KEEPER_ROLE (396-403, 376-378); else it accepts a hash approved in storage and reverts with UnapprovedHash (379-386). approveHash (427-430) is onlyKeeper, a direct call by the keeper account, and stores the same Safe transaction hash. Under EIP-8151 a keeper account with real code recovers nothing, so its signature fails, but approveHash still works from that account. The Safe can add keepers with grantKeeperRole (572-575). At the block: safeAddress 0xa0483810d63a0498be4d1091bc0cada25e06270f (Safe 1.4.1, singleton 0x41675c09...), one keeper 0xecea1c5b594cceed60b20979fde5213ae6550a26 with no code, isPassThroughMode true, no policy extensions, and the Safe's guard slot empty. The path is dormant, not closed: the keeper or the Safe can call disablePassThroughMode (512-515) and the Safe owners can set the guard again with setGuard, present on the singleton.

### Checks

- Header facts: this address alone, at block 26,438,999; 41 addresses run this code.
- Ruled out: An ERC-1271 path for a keeper with code: _checkKeeperSignature uses only ECDSA.tryRecover (lines 396-403).
- Ruled out: A key-rotation notice (the row's old issue): the keeper keeps the same act through approveHash by direct call, so nothing is lost but the signed shortcut.
- Ruled out: A closed path: pass-through mode and the unset guard can both be reversed by the keeper or the Safe (disablePassThroughMode, setGuard).
- Ruled out: A fault with nobody migrating: the recovery is a plain ECDSA.tryRecover with all gas forwarded; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
