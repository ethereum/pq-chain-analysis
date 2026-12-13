---
id: stakedpikuv2-5da17ca1-signed-shortcut-lost
format: 2
title: Staked PIKU holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Only signed permits and delegations stop; approve and delegate by direct call stay open to every
  holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5da17ca137f1128d4be7ce574bc61f3ac4839df8'
  name: StakedPikuV2
  code: verified
  code_url: https://etherscan.io/address/0x5da17ca137f1128d4be7ce574bc61f3ac4839df8#code
  copies: 3
  family: a8a47f01f0b72cb62c6e94e9b1577a80
  upgradeable: 'no'
  admin: '0x27d12198852aca3fecb86f55832d8944cc7c6a56'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 192
impact: liveness
action: Use approve, delegate or incrementDelegation by direct call instead of signatures once your account takes
  real code.
evidence_level: source
checks:
- id: permit-rec
  source: '0x5da17ca137f1128d4be7ce574bc61f3ac4839df8'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-eq
  source: '0x5da17ca137f1128d4be7ce574bc61f3ac4839df8'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - what
- id: permit-apv
  source: '0x5da17ca137f1128d4be7ce574bc61f3ac4839df8'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 67
  has: _approve(owner, spender, value);
  says: a valid permit approves a spender of the holder's shares
  for:
  - evidence-1
  - whose
- id: dbs-rec
  source: '0x5da17ca137f1128d4be7ce574bc61f3ac4839df8'
  file: contracts/multiVotes/ERC20MultiVotes.sol
  line: 371
  has: address signer = ecrecover(
  says: delegateBySig recovers the signer with ecrecover
  for:
  - evidence-2
  - what
- id: dbs-do
  source: '0x5da17ca137f1128d4be7ce574bc61f3ac4839df8'
  file: contracts/multiVotes/ERC20MultiVotes.sol
  lines:
  - 382
  - 383
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
  - what
- id: approve
  source: '0x5da17ca137f1128d4be7ce574bc61f3ac4839df8'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets an allowance for the caller by direct call
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0x5da17ca137f1128d4be7ce574bc61f3ac4839df8'
  file: contracts/multiVotes/ERC20MultiVotes.sol
  lines:
  - 149
  - 150
  has: _delegate(msg.sender, newDelegatee);
  says: delegate delegates the caller's votes by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: incr
  source: '0x5da17ca137f1128d4be7ce574bc61f3ac4839df8'
  file: contracts/multiVotes/ERC20MultiVotes.sol
  lines:
  - 139
  - 140
  has: _incrementDelegation(msg.sender, delegatee, amount);
  says: incrementDelegation delegates an amount of the caller's votes by direct call
  for:
  - action
- id: held
  call: '0x2e4039e8e31475d65dc00293c366fdbfbbc02dc3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5da17ca137f1128d4be7ce574bc61f3ac4839df8'
  is: '46603395525925062101405552'
  says: the vault holds 46.6 million PIKU staked by its holders
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5da17ca1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Staked PIKU (verified): permit (OZ 4.x ECDSA, no ERC-1271), delegateBySig and delegateAmountBySig
    (ecrecover) fail for holders with real code; approve, delegate and incrementDelegation stay direct. Roles are
    checked against the caller, not a recovered signer. Moved from rotate-signer-before-migrating (PQ-17, LOW) to
    signed-shortcut-lost (PQ-19), INFORMATIONAL, confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:64-67) and delegateBySig/delegateAmountBySig (ERC20MultiVotes.sol:369-415) recover via ecrecover only; approve, delegate, incrementDelegation stay open by direct call"
  claims: "4df22fe2d37fd003ff29da5e2048432530ad555ba9b00134e49f9e4b6b916946"
related: []
---

## What happens

Staked PIKU holds stakers' PIKU and lets a holder approve a spender by permit or delegate votes by signature, both checked with ECDSA. A holder whose account takes real code loses these signed paths; direct approve and delegate still work, and an EIP-7702 delegation keeps signing.

## Evidence

- [permit](https://etherscan.io/address/0x5da17ca137f1128d4be7ce574bc61f3ac4839df8#code) recovers the signer with ECDSA and approves only when it equals the owner.
- [delegateBySig](https://etherscan.io/address/0x5da17ca137f1128d4be7ce574bc61f3ac4839df8#code) delegates the votes of the address ecrecover returns; delegate does the same for the caller.

## Reviewer notes

### Mechanism

permit (OpenZeppelin 4.9 ERC20Permit, lines 64-67) recovers the signer with ECDSA.recover, which calls ecrecover (ECDSA.sol line 139) with no ERC-1271 branch, requires it to equal owner and approves. delegateBySig and delegateAmountBySig (ERC20MultiVotes lines 369-415) call ecrecover directly, consume the signer's nonce and delegate the signer's votes. Under EIP-8151 a holder whose account has real code recovers nothing: permit reverts, and the BySig functions recover zero and revert. The same acts stay open by direct call: approve (ERC20 line 136), delegate (line 149), incrementDelegation (line 139). At the block the vault holds 46.6 million PIKU, equal to totalAssets, against stakers' shares; cooldown is 30 days.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a stored signer key: the roles (DEFAULT_ADMIN_ROLE, REWARDER_ROLE, BLACKLIST_MANAGER_ROLE) set by grantRole and revokeRole are checked against msg.sender by onlyRole, never against a recovered address; the earlier claim of a replaceable signer key does not fit this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: OpenZeppelin 4.9 ECDSA.recover only calls ecrecover (line 139), and the BySig functions call ecrecover directly.
- Ruled out: a break with nobody migrating: no fixed gas amount is given to the recovery (Solidity's ecrecover and ECDSA.recover forward gas), and the dossier lists no replays.
- Ruled out: copies: the dossier names 2 more addresses with this code but lists none; this card is about this address only, which 192 transactions called in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
