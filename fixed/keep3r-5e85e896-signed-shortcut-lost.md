---
id: keep3r-5e85e896-signed-shortcut-lost
format: 2
title: Accounts with real code lose Keep3r permit and signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an account moves to real code; approve and delegate still work by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  name: Keep3r
  code: verified
  code_url: https://etherscan.io/address/0x5e85e89612b448d79b4e865645caa347e60b0e3f#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders and voters to use approve and delegate directly once their accounts take real code.
evidence_level: source
checks:
- id: symbol
  source: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  file: Keep3r.sol
  line: 480
  has: string public constant symbol = "KPR";
  says: the token's symbol is KPR
  for:
  - what
- id: permit-rec
  source: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  file: Keep3r.sol
  line: 1335
  has: address signatory = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  file: Keep3r.sol
  lines:
  - 1336
  - 1337
  has: 'require(signatory == owner, "permit: unauthorized");'
  says: permit requires a non-zero recovered address equal to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  file: Keep3r.sol
  lines:
  - 1338
  - 1340
  has: allowances[owner][spender] = amount;
  says: after the signed deadline, permit sets the allowance; no other guard
  for:
  - evidence-1
- id: dbs-rec
  source: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  file: Keep3r.sol
  line: 546
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - evidence-2
  - what
- id: dbs-zero
  source: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  file: Keep3r.sol
  line: 547
  has: 'require(signatory != address(0), "delegateBySig: sig");'
  says: delegateBySig reverts when ecrecover returns nothing
  for:
  - what
- id: dbs-do
  source: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  file: Keep3r.sol
  line: 550
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
- id: delegate
  source: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  file: Keep3r.sol
  lines:
  - 529
  - 530
  has: return _delegate(msg.sender, delegatee);
  says: delegate does the same act for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  file: Keep3r.sol
  lines:
  - 1314
  - 1315
  has: allowances[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deployed
  code: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  is: contract
  says: the token's code is deployed at the block, so its signed paths run
  for:
  - what
- id: no1271
  bytecode: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: supply
  call: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  fn: totalSupply()(uint256)
  is: '0'
  says: no KPR exists at the block
  for:
  - what
- id: gov
  call: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  fn: governance()(address)
  is: '0x2d407ddb06311396fe14d4b49da5f0471447d45c'
  says: governance is set
  for:
  - what
- id: gov-mint
  source: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  file: Keep3r.sol
  lines:
  - 964
  - 966
  has: 'require(msg.sender == governance, "mint: !gov");'
  says: only governance mints KPR
  for:
  - what
- id: gov-votes
  source: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  file: Keep3r.sol
  lines:
  - 822
  - 824
  has: 'require(msg.sender == governance, "addVotes: !gov");'
  says: only governance adds votes
  for:
  - what
- id: weight
  source: '0x5e85e89612b448d79b4e865645caa347e60b0e3f'
  file: Keep3r.sol
  line: 606
  has: uint delegatorBalance = votes[delegator].add(bonds[delegator][address(this)]);
  says: delegation moves assigned votes plus bonded KPR, not a balance
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5e85e896, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title/state: ''KPR holders'' and ''no pause or flag guards it'' present a live token, but per
    Blockscout no KPR was ever minted or moved here (0 token transfers; 3 deployer txs on 2020-10-27); the card
    should state the signed paths are dormant with zero supply, reopenable only by a governance mint (needs totalSupply()
    and governance() at block 26438999 to confirm); title/what-2: delegation weight here is governance-assigned
    votes plus bonds (_delegate line 606), not KPR balance; ''KPR holders lose si (the card was edited after this
    answer)'
- who: reader-119, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Keep3r''s permit and delegateBySig check
    ECDSA only; approve and delegate stay open by direct call. Reader correction after the refuter disagreed: totalSupply
    (0) and governance were read at the block, the card says no KPR exists yet and only governance can mint it or
    add votes, and it speaks of accounts and voters, since delegation moves assigned votes plus bonded KPR (line
    606), not a balance; a claim that no votes exist was dropped as unread. The card check accepted the corrected
    card.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (Keep3r.sol:1335-1340) and delegateBySig (546-550) rely on ECDSA alone with no guard; approve (1315) and delegate (530) remain; supply 0 and governance read at the block"
  claims: "dc8cc50d41f534beb85e8acfd4dfe8ee7ab4f6c918e070dd2df54c3a61148ae9"
related: []
---

## What happens

This Keep3r token sets allowances by permit and delegates votes by delegateBySig, each checked with ECDSA only. An account that takes real code loses both and keeps approve and delegate; an EIP-7702 delegation keeps working. No KPR exists at the block; only governance can mint it or add votes.

## Evidence

- [permit](https://etherscan.io/address/0x5e85e89612b448d79b4e865645caa347e60b0e3f#code) recovers the signer with ecrecover and requires it to equal the owner; no pause or flag guards it.
- [delegateBySig](https://etherscan.io/address/0x5e85e89612b448d79b4e865645caa347e60b0e3f#code) delegates for the recovered signer; delegate and approve do the same acts for the caller.

## Reviewer notes

### Mechanism

permit (lines 1331-1343) hashes the EIP-712 permit with the owner's nonce, recovers the signer with ecrecover (line 1335), requires a non-zero result equal to owner (lines 1336-1337) and the deadline (line 1338), then sets the allowance. delegateBySig (lines 542-551) recovers the signer (line 546), requires it non-zero, checks its nonce and the expiry, and delegates its votes. Under EIP-8151 ecrecover returns nothing for an account with real code, so both revert at the zero check. approve (line 1315) and delegate (line 530) do the same acts for msg.sender. Neither signed function has a pause, phase or cap; the code has no upgrade path, so the signed paths stay callable. At the block totalSupply is 0 and governance is 0x2d40...d45c, which alone can mint KPR (lines 964-966) or add votes (822-824); delegation moves assigned votes plus bonded KPR (line 606), so no account holds KPR to approve; votes were not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers with code: no isValidSignature in the source; raw ecrecover only.
- Ruled out: a stored signer (PQ-17): the recovered address is compared with the owner argument or used as the delegator.
- Ruled out: a dormant path: neither signed function reads a pause, flag, window or cap.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
