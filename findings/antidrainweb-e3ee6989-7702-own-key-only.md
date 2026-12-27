---
id: antidrainweb-e3ee6989-7702-own-key-only
format: 2
title: AntidrainWeb account's signatures stop counting if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; an EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3ee69895834ba3971ca1bac9126be1636fd2ece'
  name: AntidrainWeb
  code: bytecode
  code_url: https://etherscan.io/address/0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5#code
  copies: 267
  family: '0x939ba9b9cdfd66ccbabd6c336e7ae6706f8a4e7b7ef23f8265355dba657137c9'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the account's ETH out first, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xe3ee69895834ba3971ca1bac9126be1636fd2ece'
  is: delegation
  target: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  says: the account's code is an EIP-7702 delegation to AntidrainWeb
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xe3ee69895834ba3971ca1bac9126be1636fd2ece'
  is: 118
  says: the account's nonce is 118
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe3ee69895834ba3971ca1bac9126be1636fd2ece'
  is: '445073359242848'
  says: the account holds about 0.00045 ETH
  for:
  - evidence-3
  - what
  - whose
- id: name
  source: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  file: src/AntidrainWeb.sol
  line: 24
  has: contract AntidrainWeb {
  says: the matched source names the logic AntidrainWeb
  for:
  - name
  - what
- id: own
  source: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  file: src/AntidrainWeb.sol
  line: 317
  has: if (_recover(hash, signature) == address(this)) return 0x1626ba7e;
  says: the account's ERC-1271 answer is yes only when the signature recovers the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mv20
  source: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  file: src/AntidrainWeb.sol
  line: 394
  has: if (_recover(_digest(account, structHash), signature) != account) revert InvalidSignature();
  says: the relay moves an account's tokens only on a signature that recovers to that account
  for:
  - action
  - evidence-2
  - what
- id: nft
  source: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  file: src/AntidrainWeb.sol
  line: 453
  has: if (_recover(_digest(account, structHash), signature) != account) revert InvalidSignature();
  says: the same holds for moving NFTs
  for:
  - evidence-2
  - what
- id: resc
  source: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  file: src/AntidrainWeb.sol
  line: 736
  has: if (_recover(_digest(account, structHash), signature) != account) revert InvalidSignature();
  says: and for a rescue
  for:
  - evidence-2
  - what
- id: exec
  source: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  file: src/AntidrainWeb.sol
  line: 525
  has: if (msg.sender != _SELF) revert Unauthorized();
  says: in the account, the moving functions answer only the delegate's own address
  for:
  - evidence-2
  - what
- id: paused
  call: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  fn: paused()(bool)
  is: 'false'
  says: the relay is not paused at the block
  for:
  - notes
- id: blocked
  call: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  fn: blocked(address)(bool)
  args:
  - '0xe3ee69895834ba3971ca1bac9126be1636fd2ece'
  is: 'false'
  says: the account is not blocked from the relay
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e3ee6989, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegated to AntidrainWeb, whose ERC-1271 (line 317) and asset-moving paths
    (394, 453, 736) accept only the account''s own key via ecrecover. Installed as real code it would lock its 0.00045
    ETH: INFORMATIONAL PQ-20 (re-rated from LOW), impact funds-locked. Not paused, not blocked. Author and refuter
    agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the logic's ERC-1271 and rescue paths accept only the account's own recovered key (own, mv20, nft, resc); deleg and bal read as stated"
  claims: "e39034957c8c98590144107922ab76ceb01d4412ec4e048df74f7d583a05edfe"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 267, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "cd0fd9f3dc19d19ab8ffcd15c1232615c8131e8240408fa15b0ba82d1595f06e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: On Ethereum the delegate's source is only a match of the same address on other chains, so bytecode is right; the issue, rating and other claims hold as the checks show."
  claims: "afb51ca760dba9076f8bd2c14b1c6874231f1cdd833a9d5957572a88ce290cf0"
related: []
---

## What happens

This account runs AntidrainWeb through an EIP-7702 delegation, which keeps working. Its ERC-1271 answer, and the rescue service moving its assets, accept only a signature by the account's own key. As real code its key would recover nothing and it could not send transactions, so its ETH would stay.

## Evidence

- The [logic](https://etherscan.io/address/0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5#code) answers ERC-1271 with yes only when the signature recovers the account itself.
- Its [rescue service](https://etherscan.io/address/0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5#code) moves an account's tokens, NFTs or a rescue only on a signature that recovers to that account.
- The [account](https://etherscan.io/address/0xe3ee69895834ba3971ca1bac9126be1636fd2ece) delegates to this logic, has nonce 118 and holds about 0.00045 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to AntidrainWeb 0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5. isValidSignature (line 317) answers yes only when _recover returns the account itself. The delegate also runs a rescue relay at its own address: moveERC20, moveNFT and rescue recover a signature over the account's request and require it to be that account (lines 394, 453, 736), then call executeMoveERC20, executeMoveNFT or executeRescue on the account, which answer only the delegate's own address (line 525 and the like). The relay's guards at the block: paused() is false and blocked(account) is false; the owner 0x1b42529ac1f527e457e520fb9db2db65819ab6c4 (nonce 78) can pause or block through pause and blockAccount, set only at the delegate's own address. firstRescued(account) is true: the account has used the relay. _recover gives the precompile all remaining gas. As a delegation the account keeps recovering under EIP-8151; if it took this logic as real code, ecrecover would return nothing for it, the relay's delegation check would also refuse it, and EIP-3607 would stop it sending, so its ETH would stay.

### Checks

- Etherscan shows source for the delegate on Ethereum only as a match of the same address on other chains, such as Arbitrum, where it is verified. The source lines are read from that match.
- Header facts: this address alone, at block 26,438,999; 267 accounts delegate to this code.
- Ruled out: another key moving the account's assets: each relay path compares the recovered signer with the account (lines 394, 453, 736), and the account's execute functions answer only the delegate's own address (line 525).
- Ruled out: breaks-by-itself: _recover calls ecrecover with all remaining gas (line 999); no fixed gas amount.
- Ruled out: the family replay 0x827c42117bb1ffe07555923746382cb4a74524f526083c83e86888c2305cb004 (signer 0x8c65bbdb6152ea89055f78bc6f060aaf1bdea351, another account) is not cited: it is another account's, and with real code placed at the signer the relay's delegation check (lines 775-792) also refuses it, so the revert does not isolate the recovery; it succeeds under EIP-8151 alone and with the signer delegated.
- Ruled out: other accounts delegating to the same logic: 0x1537ab5a6376963db73c7ca58339de4c4fd4247b (delegated, 0.0000158 ETH at the block, its own card) and 0x8c65bbdb6152ea89055f78bc6f060aaf1bdea351 (delegated, 0.00000997 ETH at the block); the study counts 268 accounts with this code, and this one holds the most.
- Ruled out: project: the source names a person as author and the Antidrain web app, not a team slug the chain or the team confirms; left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: rewritten from re-run checks.
- 2026-12-24: copies 268 -> 267, every account on the delegate at block 26,438,999 (#3670).
- 2026-12-27: code facts corrected (#5760): the delegate has no verified source of its own here.
