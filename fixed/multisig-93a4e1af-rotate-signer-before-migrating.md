---
id: multisig-93a4e1af-rotate-signer-before-migrating
format: 2
title: Multisig stops executing if its one owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can replace its key with setOwners
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93a4e1af91c97561df697c2092c371141b6828c8'
  name: MultiSig
  code: verified
  code_url: https://etherscan.io/address/0x93a4e1af91c97561df697c2092c371141b6828c8#code
  copies: 2
  family: ea45a93a0670a109f45ac3bab12c192d
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the owner key with setOwners, sent through execute, before moving the owner's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x93a4e1af91c97561df697c2092c371141b6828c8'
  file: contracts/lib/utils/Multisig.sol
  line: 93
  has: address recovered = ecrecover(totalHash, sigV[i], sigR[i], sigS[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0x93a4e1af91c97561df697c2092c371141b6828c8'
  file: contracts/lib/utils/Multisig.sol
  line: 94
  has: require(recovered > lastAdd && isOwner[recovered], "Invalid recovered address");
  says: each recovered address must be a stored owner, in ascending order
  for:
  - evidence-1
  - justification
  - what
- id: thresholdreq
  source: '0x93a4e1af91c97561df697c2092c371141b6828c8'
  file: contracts/lib/utils/Multisig.sol
  line: 83
  has: require(sigR.length == threshold, "Threshold requirement not met");
  says: execute needs exactly threshold signatures
  for:
  - evidence-1
  - what
- id: executor
  source: '0x93a4e1af91c97561df697c2092c371141b6828c8'
  file: contracts/lib/utils/Multisig.sol
  line: 85
  has: require(executor == msg.sender || executor == address(0), "Invalid executor address");
  says: the executor argument only restricts who submits; the caller is not a signer
  for:
  - what
- id: selfonly
  source: '0x93a4e1af91c97561df697c2092c371141b6828c8'
  file: contracts/lib/utils/Multisig.sol
  lines:
  - 67
  - 70
  has: require(msg.sender == address(this), "Can only be called by multisig");
  says: setOwners can only be called by the multisig itself, that is through execute
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setowners
  source: '0x93a4e1af91c97561df697c2092c371141b6828c8'
  file: contracts/lib/utils/Multisig.sol
  lines:
  - 35
  - 54
  has: ownersArr = owners_;
  says: setOwners_ clears the old owners and writes the new owners and threshold
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0x93a4e1af91c97561df697c2092c371141b6828c8'
  fn: threshold()(uint256)
  is: 1
  says: the threshold is one signature
  for:
  - what
- id: ownerslen
  storage: '0x93a4e1af91c97561df697c2092c371141b6828c8'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owners array holds one owner
  for:
  - what
  - whose
- id: owner0
  call: '0x93a4e1af91c97561df697c2092c371141b6828c8'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0xa75c4cd164c60fc31f29e7f8f93e01f5e8ba9c90'
  says: the one owner is 0xa75c...9c90
  for:
  - what
  - whose
- id: ownermap
  storage: '0x93a4e1af91c97561df697c2092c371141b6828c8'
  slot: '0xbbe1a73424181a75209b86c68f680826e647e1c8045368b799bddb1ef008849a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: isOwner[0xa75c...9c90] is true, so its signature counts today
  for:
  - action
- id: ownercode
  code: '0xa75c4cd164c60fc31f29e7f8f93e01f5e8ba9c90'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: ownernonce
  nonce: '0xa75c4cd164c60fc31f29e7f8f93e01f5e8ba9c90'
  is: 8
  says: the owner key has sent 8 transactions, so it is live
  for:
  - evidence-3
- id: walletnonce
  call: '0x93a4e1af91c97561df697c2092c371141b6828c8'
  fn: nonce()(uint256)
  is: 6
  says: the multisig has executed six calls
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x93a4e1af91c97561df697c2092c371141b6828c8'
  is: 0
  says: the multisig holds no ETH
  for:
  - evidence-3
- id: no1271
  selector: '0x93a4e1af91c97561df697c2092c371141b6828c8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: gasall
  bytecode: '0x93a4e1af91c97561df697c2092c371141b6828c8'
  has: 855afa15801561041f
  says: the recovery's STATICCALL takes GAS, forwarding all remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-93a4e1af, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A 1-of-1 multisig whose owners setOwners replaces, called by the multisig itself through execute
    (source lines 35-54, 67-70), so it is not a wallet with fixed signers: moved to rotate-signer-before-migrating,
    PQ-17, INFORMATIONAL (was HIGH). At block 26,438,999 its one owner has no code and has sent transactions, the
    threshold is 1, it holds 0 ETH and has executed 6 calls; the owner must replace its key with setOwners before
    its account takes real code. The old note''s ''no function changes the owners'' is wrong. The refuter agreed
    with every part. One question stays open (which contracts name this multisig as owner or admin), so it stays
    a candidate.'
- who: "reader-16"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute accepts only ecrecover'd isOwner signatures (Multisig.sol:83-94), setOwners is self-only (67-70); node: threshold 1, one codeless owner 0xa75c..9c90"
  claims: "6c96c93de0272cdcfe6877a7cd2318a69410a53cebc4b02aff535f1cded36243"
related: []
---

## What happens

This multisig runs a call only with ECDSA signatures of its owners; it has one owner and a threshold of one. If that owner's account takes real code, its signature stops counting and the wallet can no longer run calls or replace its owners. An EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0x93a4e1af91c97561df697c2092c371141b6828c8#code) recovers each signature with ECDSA and needs as many owners as the threshold, in ascending order.
- [setOwners](https://etherscan.io/address/0x93a4e1af91c97561df697c2092c371141b6828c8#code) replaces the owners and threshold; only the multisig itself can call it, through execute.
- The [owner](https://etherscan.io/address/0xa75c4cd164c60fc31f29e7f8f93e01f5e8ba9c90) is an account without code that has sent 8 transactions; the multisig holds no ETH.

## Reviewer notes

### Mechanism

execute (lines 73-114) requires exactly threshold signatures (line 83), hashes the call with EIP-712 and the stored nonce, recovers each signature with ecrecover (line 93) and requires each recovered address to be an owner and above the previous one (line 94). It then increments nonce and calls the destination. The executor argument only restricts who may submit (line 85); the caller never counts as a signer. setOwners (lines 67-70) requires msg.sender to be the multisig itself, so the owners change only through execute; setOwners_ (lines 35-54) clears the old owners and writes the new set and threshold. At the block: threshold 1, one owner 0xa75c...9c90 (an account without code, nonce 8, isOwner true), wallet nonce 6 (six executed calls), 0 ETH. If that owner's account takes real code, ecrecover returns nothing for it, execute always reverts, and setOwners can no longer be reached, so the wallet is frozen with whatever it holds or controls.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: execute has none (lines 91-96), and the runtime code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a direct path without signatures: no function runs a call except execute; the executor argument only restricts the submitter (line 85), and setOwners needs the multisig as caller (line 68).
- Ruled out: a break with nobody migrating: the recovery forwards all remaining gas (GAS before STATICCALL in the runtime code), so no fixed gas amount fails under the new price.
- Ruled out: the earlier claim that no function changes the owners (a fixed signer): setOwners replaces them through execute (lines 67-70 and 35-54), so this is a rotation notice.
- Ruled out: the earlier removal as not affected because the signer is settable: a settable owner set is a rotation notice, and with threshold 1 the single owner must rotate before migrating.
- Ruled out: an unused implementation: the address holds its own owners and threshold, set by its constructor, and its nonce of 6 shows six executed calls.

### Questions

- Which contracts name this multisig as their owner or admin (this needs logs), so that a reader can tell what stops if its owner migrates unprepared?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
