---
id: hyperion-6bc48075-rotate-signer-before-migrating
format: 2
title: "Users' tokens stay locked if this bridge's validators take real code"
status: candidate
severity: CRITICAL
justification: "Users' deposits would be locked for good: a payout and a new validator set both need the validators' signatures."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  name: Hyperion
  code: verified
  code_url: https://etherscan.io/address/0x6bc48075f283e1c2b048e94765c3398b5b057497#code
  copies: 4
  family: f809a25c2db066c7d6704cdff2b56b34
  upgradeable: 'no'
  admin: '0x7e62c5e7eba41fc8c25e605749c476c0236e0604'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 6
impact: funds-locked
unfixed: third-party
action: "Replace any validator key with updateValset before moving that validator's account to real code."
evidence_level: source
checks:
- id: name
  source: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  file: contracts/Hyperion.sol
  line: 60
  has: contract Hyperion is
  says: the contract is named Hyperion
  for:
  - what
- id: ecdsa
  source: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  file: contracts/Hyperion.sol
  line: 209
  has: return _signer == ecrecover(messageDigest, _v, _r, _s);
  says: a validator signature is checked only by comparing the signer with the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  file: contracts/Hyperion.sol
  lines:
  - 300
  - 309
  has: function updateValset(
  says: updateValset takes a new validator set, the current one and their signatures
  for:
  - action
  - justification
  - what
- id: setcp
  source: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  file: contracts/Hyperion.sol
  line: 363
  has: state_lastValsetCheckpoint = newCheckpoint;
  says: the new set's checkpoint replaces the stored one
  for:
  - action
  - justification
  - what
- id: nopause
  source: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  file: contracts/Hyperion.sol
  line: 309
  has: external whenNotPaused
  says: updateValset runs only while the contract is not paused
  for:
  - what
- id: paused
  call: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: thr
  call: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  fn: state_powerThreshold()(uint256)
  args: []
  is: '1431655765'
  says: a power threshold is set
  for:
  - what
- id: setter
  source: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  file: 'contracts/Hyperion.sol'
  lines:
  - 341
  - 363
  has: 'checkValidatorSignatures('
  says: 'updateValset stores a new checkpoint only after the current set''s signatures pass the threshold'
  for:
  - notes
- id: open-submit
  source: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  file: 'contracts/Hyperion.sol'
  lines:
  - 398
  - 415
  has: ') external nonReentrant whenNotPaused {'
  says: 'submitBatch has no caller check, only reentrancy and pause guards'
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: users-deposit
  source: "0x6bc48075f283e1c2b048e94765c3398b5b057497"
  file: "contracts/Hyperion.sol"
  lines: [548, 552]
  has: 'IERC20(_tokenContract).safeTransferFrom('
  says: "sendToHelios moves the user's tokens into the bridge"
  for: [what, justification, notes, whose]
- id: sweep
  source: "0x6bc48075f283e1c2b048e94765c3398b5b057497"
  file: "contracts/Hyperion.sol"
  line: 615
  has: 'IERC20(_tokenContract).safeTransfer(msg.sender, _amount);'
  says: "testnetWithdraw pays its caller, the owner"
  for: [what, justification, notes]
- id: sweep-owner
  source: "0x6bc48075f283e1c2b048e94765c3398b5b057497"
  file: "contracts/Hyperion.sol"
  line: 609
  has: ') external onlyOwner {'
  says: "only the owner can call testnetWithdraw"
  for: [what, justification, notes]
- id: payout
  source: "0x6bc48075f283e1c2b048e94765c3398b5b057497"
  file: "contracts/Hyperion.sol"
  line: 499
  has: 'IERC20(_tokenContract).safeTransfer('
  says: "submitBatch pays tokens out"
  for: [what, justification, notes]
- id: owner
  call: '0x6bc48075f283e1c2b048e94765c3398b5b057497'
  fn: owner()(address)
  is: '0x7e62c5e7eba41fc8c25e605749c476c0236e0604'
  says: "the bridge's owner"
  for: [what, notes]
- id: owner-code
  code: '0x7e62c5e7eba41fc8c25e605749c476c0236e0604'
  is: empty
  says: "the owner is an account with no code"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x6bc48075, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: validator signatures are checked with ecrecover alone and updateValset stores
    a new set''s checkpoint; reader corrections after two reviewer rejections (unproven): the batch and power-threshold
    sentences and the owner-shortcut remark, no check reading them, were cut; refuter agreed on the earlier draft.'
related: []
---

## What happens

Users send tokens to another chain through this bridge and get them back only when validators above its power threshold sign with ECDSA. If enough of them take real code, payouts stop, and so does the only way to name new ones. The owner can take the tokens, but only for itself.

## Evidence

- [verifySig](https://etherscan.io/address/0x6bc48075f283e1c2b048e94765c3398b5b057497#code) compares the signer with the ecrecover result, with no ERC-1271 call.

## Reviewer notes

### Mechanism

ecdsa shows each validator signature is matched with ecrecover. rotate shows updateValset takes the current set and signatures; setcp shows it stores the new checkpoint. nopause shows it runs only while not paused; paused reads false. Amended text: submitBatch takes any caller (open-submit); the validator's code never runs there to vouch, and only updateValset signed by the current set (setter) replaces the set. sendToHelios (520) takes users' tokens and submitBatch (398) pays them back. testnetWithdraw (606) lets the owner take any token for itself. An owner's own choice to pay is no way out for users (the census on #6055). No update path: CRITICAL.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for validators with code: ecdsa shows the only signer check is ecrecover.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-28: INFORMATIONAL to CRITICAL: users' deposits wait on the validators' signatures, and the owner's withdrawal pays the owner (the census's rule on #6055, #6070).
- 2026-12-29: the owner was read (#6034).
