---
id: mixinsafeguard-5cfe246e-signed-shortcut-lost
format: 2
title: A Safe guard's observer key loses its signed role when its account takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the observer's account takes real code; an EIP-7702 delegation keeps matching.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  name: MixinSafeGuard
  code: verified
  code_url: https://etherscan.io/address/0x5cfe246e7f5d2473e34d0f2b33552076a682d68c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before the observer's account takes real code, keep it an EIP-7702 delegation or confirm by approved hashes;
  a new key needs a fresh guard.
evidence_level: source
checks:
- id: guard-slot
  storage: '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  says: the Safe's guard slot holds this guard at the study block
  for:
  - what
- id: observer
  call: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  fn: safeObserver(address)(address)
  args:
  - '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  is: '0x6861c35e1d0050f8281ba15a9b62fe3c7c4f0fff'
  says: the guard's stored observer key for this Safe
  for:
  - what
- id: timelock
  call: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  fn: safeTimelock(address)(uint256)
  args:
  - '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  is: 8760
  says: the registered wait is 8,760 hours, one year
  for:
  - evidence-1
  - what
- id: last-write
  call: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  fn: safeLastTxTime(address)(uint256)
  args:
  - '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  is: 1793901359
  says: the guard's last write for the Safe is 1,793,901,359, 2026-11-05 17:55:59 UTC
  for:
  - notes
- id: threshold
  call: '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  fn: getThreshold()(uint256)
  args: []
  is: 2
  says: the Safe's threshold is 2
  for:
  - what
- id: safe-owners
  call: '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  fn: getOwners()(address[])
  args: []
  is:
  - '0x0cb983aa39d3876d2fa90e237e0be62e3ce81dd1'
  - '0x6861c35e1d0050f8281ba15a9b62fe3c7c4f0fff'
  - '0xa528a6939e9e409fefcd8c4cb063a62eba0817ea'
  says: three owners; the observer 0x6861c35e1d0050f8281ba15a9b62fe3c7c4f0fff is the middle address
  for:
  - what
- id: obs-code
  code: '0x6861c35e1d0050f8281ba15a9b62fe3c7c4f0fff'
  is: empty
  says: the observer key's account holds no code at the block, so its ordinary signature still matches today
  for:
  - justification
- id: observer-stored
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  line: 61
  has: address observer = safeObserver[msg.sender];
  says: the key the guard compares against is the stored observer
  for:
  - evidence-1
  - what
- id: recovers-first
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  line: 62
  has: address currentSigner = recoverSignerAddress(signatures, txHash, 0);
  says: the guard recovers the first signature of each guarded transaction
  for:
  - evidence-1
  - what
- id: recovers-second
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  line: 64
  has: currentSigner = recoverSignerAddress(signatures, txHash, 1);
  says: when the first is not the observer, the guard recovers the second
  for:
  - evidence-1
  - what
- id: ascending-owner
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/Safe.sol
  line: 331
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: a verified blob's entries are strictly ascending owners, so the observer, the middle address, lands among
    the first two entries
  for:
  - what
- id: lock
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  line: 71
  has: require(block.timestamp > lockTime, "Safe is locked");
  says: a match with the observer makes the transaction wait past the last execution by the registered hours
  for:
  - evidence-1
  - what
- id: timelock-hours
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  lines:
  - 68
  - 70
  has: safeTimelock[msg.sender] *
  says: the wait is the stored timelock counted in hours
  for:
  - what
- id: reset-clock
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  line: 76
  has: safeLastTxTime[msg.sender] = block.timestamp;
  says: every guarded execution restarts the clock the wait is counted from
  for:
  - what
- id: guard-called
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/Safe.sol
  line: 177
  has: Guard(guard).checkTransaction(
  says: the Safe's execution calls its guard's pre-execution check with the signature blob
  for:
  - what
- id: ecdsa-plain
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  line: 104
  has: return ecrecover(txHash, v, r, s);
  says: the plain-signature match is a plain ecrecover, which the change empties for an account with real code
  for:
  - justification
  - what
- id: ecdsa-ethsign
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  line: 100
  has: return ecrecover(signedHash, v - 4, r, s);
  says: the eth_sign form is recovered with ecrecover the same way
  for:
  - justification
  - what
- id: guard-v0
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  line: 89
  has: return address(uint160(uint256(r)));
  says: a contract-signature entry (v 0) is matched from its r value, with no recovery
  for:
  - what
- id: guard-v1-branch
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  lines:
  - 90
  - 93
  has: '} else if (v == 1) {'
  says: the guard's approved-hash branch takes the signer from r with no recovery
  for:
  - action
  - evidence-2
  - what
- id: guard-v1-r
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  line: 93
  has: return address(uint160(uint256(r)));
  says: an approved-hash signature (v 1) is matched from its r value, with no recovery
  for:
  - evidence-2
  - what
- id: safe-v1
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/Safe.sol
  line: 321
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: the Safe accepts an approved-hash entry when the hash was approved or the sender is the owner
  for:
  - action
  - evidence-2
  - what
- id: approvehash
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/Safe.sol
  lines:
  - 342
  - 344
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: an owner approves a transaction hash by calling the Safe directly, which an account with real code can still
    do
  for:
  - action
  - evidence-2
- id: approvehash-owner
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/Safe.sol
  line: 343
  has: require(owners[msg.sender] != address(0), "GS030");
  says: only a stored owner can approve a hash, so the act stays the observer's
  for:
  - evidence-2
- id: one-shot
  source: '0x5cfe246e7f5d2473e34d0f2b33552076a682d68c'
  file: contracts/MixinSafeGuard.sol
  lines:
  - 14
  - 18
  has: Safe is already guarded
  says: the registration refuses a Safe that already has an observer, so the stored key cannot be replaced on this
    guard
  for:
  - action
- id: singleton
  storage: '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  slot: '0x0'
  is: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  says: the proxy's singleton slot holds the 1.4.1 mastercopy whose verified source the Safe.sol checks read
  for:
  - notes
- id: mastercopy-approvehash
  selector: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  fn: approveHash(bytes32)
  says: the mastercopy's runtime code has approveHash, the function the approved-hash path needs
  for:
  - notes
- id: other-deploy
  call: '0xd1bb6a77bdbc868b4b15f795e9eaa7665e8c6203'
  fn: safeObserver(address)(address)
  args:
  - '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  is: '0x0000000000000000000000000000000000000000'
  says: the family's other deployment holds no observer entry for this Safe
  for:
  - notes
- id: safe-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  is: 750000000006789000000
  says: the Safe held 750 ETH at the block
  for:
  - evidence-3
- id: safe-xin
  call: '0xa974c709cfb4566686553a20790685a47aceaa33'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb'
  is: 81000000000000000000000
  says: the Safe held 81,000 XIN at the block
  for:
  - evidence-3
- id: xin-symbol
  call: '0xa974c709cfb4566686553a20790685a47aceaa33'
  fn: symbol()(string)
  args: []
  is: XIN
  says: the token is XIN
  for:
  - evidence-3
- id: xin-decimals
  call: '0xa974c709cfb4566686553a20790685a47aceaa33'
  fn: decimals()(uint8)
  args: []
  is: 18
  says: XIN has 18 decimals, so the balance is 81,000 tokens
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5cfe246e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to its fitting issue: the guard deployment registered for Safe 0xA82bCC5b (its guard slot
    names this address) keeps matching its stored observer key after that account takes real code, through approved-hash
    and contract-signature entries that use no ecrecover, so the row''s PQ-17 rotation claim does not apply; the
    plain-signature delay trigger that dies on migration is PQ-19 signed-shortcut-lost (card mixinsafeguard-5cfe246e-signed-shortcut-lost,
    INFORMATIONAL). The registered wait is 8,760 hours and every execution restarts it; the observer key cannot
    be replaced on this deployment (one-shot guardSafe) — a different key needs a fresh guard copy plus the Safe''s
    setGuard. Balances re-checked against decimals: the watched Safe holds 750 ETH and 81,000 XIN, the guard itself
    0 ETH. Both readers agree.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims are settled by the brief's re-run checks and source: the guard matches the observer's entries by plain ecrecover, takes v0/v1 from r, and the observer's approveHash direct call survives."
  claims: "6b81269054b0fb03b2b75fa2d4149fffa31af39045442f35c56742e72cbc6bb1"
related: []
---

## What happens

The guard stores an observer key for a 2-of-3 Safe and blocks any transaction the observer co-signs until a year past the Safe's last execution. Once the observer's account takes real code, its ordinary signature stops matching; approved hashes and contract signatures still match.

## Evidence

- The [guard](https://etherscan.io/address/0x5cfe246e7f5d2473e34d0f2b33552076a682d68c#code) recovers the first two signatures of each guarded transaction and, when one matches the stored observer, blocks the transaction for its registered hours.
- The [approved-hash form](https://etherscan.io/address/0x5cfe246e7f5d2473e34d0f2b33552076a682d68c#code) of a signature is matched from its r value with no recovery; an owner sets it by calling the Safe directly.
- The Safe it watches held [750 ETH and 81,000 XIN](https://etherscan.io/address/0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb) at the block.

## Reviewer notes

### Mechanism

execTransaction verifies the owner signatures first, then calls the guard with the blob that passed (Safe.sol 172, 177): threshold 2, entries strictly ascending owners (line 331). The guard rebuilds the signed hash (lines 48-59) and compares the recovered first entry, else the second, with the stored observer (lines 61-65). A v 27/28 or eth_sign entry is recovered with plain ecrecover (lines 100, 104); v 0 and v 1 entries are taken from r with no recovery (lines 88-93). On a match the transaction must be later than the last execution by the stored 8,760 hours (lines 67-72), and the post-execution hook restarts that clock after every execution (line 76): a transaction the observer joins stays blocked while the Safe transacts. The observer is the middle of the three owner addresses, so its entry always lands among the first two. When the observer's account takes real code, ecrecover returns nothing for its ordinary entries and the match fails; the v 1 approved-hash entry still matches, set by the observer's own approveHash call (Safe.sol 342-344, accepted at 321), and a v 0 entry matches when the account's code answers the legacy isValidSignature check (line 315). guardSafe runs once per Safe (lines 14-18): no function replaces the stored key; a different observer needs a fresh deployment of this guard, set by setGuard. The observer's account is a plain key at the block; its holder is not shown. The guard's last write for the Safe is 2026-11-05, the placed transaction's day.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no effect on transactions without the observer's signature: the guard only adds the wait when a recovered entry equals the observer (lines 61-72); a mismatch falls through and the transaction runs.
- Ruled out: the rotation claim the row was added under: approved-hash (v 1) and contract-signature (v 0) entries match the stored key with no recovery, so the key keeps working once its account takes code and nothing needs rotating; the row is filed under the signed-shortcut issue instead.
- Ruled out: a way to fake the match: a v 1 entry naming the observer without its approval fails the Safe's own check first (GS025, contracts/Safe.sol line 321), so the guard's match always follows a blob the Safe verified.
- Ruled out: other deployments of this guard code: the family's other deployment holds no observer entry for this Safe; this card covers this address and the Safe its guard slot names. Whether other Safes register this guard was not scanned.
- Ruled out: the sender-gas-limit issue of the same placed transaction: a separate filed card covers this address for it; this notice does not.
- Ruled out: a 7702 delegation at the observer: the change still recovers the delegation form, so the notice covers only accounts that take real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
