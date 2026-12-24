---
id: antidrainweb-1537ab5a-7702-own-key-only
format: 2
title: AntidrainWeb account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x1537ab5a6376963db73c7ca58339de4c4fd4247b'
  name: AntidrainWeb
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5#code
  proxy_of: null
  copies: 267
  family: '0x939ba9b9cdfd66ccbabd6c336e7ae6706f8a4e7b7ef23f8265355dba657137c9'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x1537ab5a6376963db73c7ca58339de4c4fd4247b'
  is: delegation
  target: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  says: the account's code is an EIP-7702 delegation to 0x4aacf559
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x1537ab5a6376963db73c7ca58339de4c4fd4247b'
  is: 102
  says: the account's nonce is 102
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1537ab5a6376963db73c7ca58339de4c4fd4247b'
  is: '15782091093356'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  file: AntidrainWeb.sol
  has: contract AntidrainWeb {
  says: the verified logic is AntidrainWeb
  for:
  - name
  - what
  line: 24
- id: own
  source: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  file: AntidrainWeb.sol
  has: if (_recover(hash, signature) == address(this)) return 0x1626ba7e;
  says: the account's ERC-1271 answer is yes only when the signature recovers the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 317
- id: mv20
  source: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  file: AntidrainWeb.sol
  has: if (_recover(_digest(account, structHash), signature) != account) revert InvalidSignature();
  says: the service moves an account's tokens only on a signature that recovers to that account
  for:
  - evidence-2
  - what
  line: 394
- id: nft
  source: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  file: AntidrainWeb.sol
  has: if (_recover(_digest(account, structHash), signature) != account) revert InvalidSignature();
  says: the same holds for moving NFTs
  for:
  - evidence-2
  - what
  line: 453
- id: resc
  source: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  file: AntidrainWeb.sol
  has: if (_recover(_digest(account, structHash), signature) != account) revert InvalidSignature();
  says: and for a rescue
  for:
  - evidence-2
  - what
  line: 736
- id: exec
  source: '0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5'
  file: AntidrainWeb.sol
  has: if (msg.sender != _SELF) revert Unauthorized();
  says: in the account, the moving functions answer only the delegate's own address
  for:
  - evidence-2
  - what
  line: 525
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok; the delegate's writing entry points all need the account's own signature or call, as the stranger and self probes show."
  claims: "732057043fb7923b077308ba4687ec86e5ed07f36020447aea194ec1330427a7"
related: []
---

## What happens

This account runs AntidrainWeb through an EIP-7702 delegation, which keeps working. Its ERC-1271 answer, and the service that moves its assets for it, accept only a signature by the account's own key. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5#code) answers ERC-1271 with yes only when the signature recovers the account itself.
- Its [sponsored service](https://etherscan.io/address/0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5#code) moves an account's tokens, NFTs or a rescue only on a signature that recovers to that account.
- The [account](https://etherscan.io/address/0x1537ab5a6376963db73c7ca58339de4c4fd4247b) delegates to this logic, has nonce 102 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to AntidrainWeb 0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5 (verified). isValidSignature (line 317) answers yes only when _recover returns the account itself. The delegate also runs a sponsored service at its own address: moveERC20, moveNFT and rescue recover a signature over the account's request and require it to be that account (lines 394, 453, 736), then call executeMoveERC20, executeMoveNFT or executeRescue on the account, which answer only the delegate's own address (line 525 and the like). The owner, fee wallet, pause and block list are settings of that service, set only at the delegate's own address. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 3 new accounts delegating to 0x4aacf559e3e7ed62d1b73ac81b5f5109404aebd5; type-4 authorizations since 2026-10-20 show 12 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key moving the account's assets: each service path compares the recovered signer with the account, and the account's execute functions answer only the delegate's own address.
- Ruled out: breaks-by-itself: _recover calls the precompile with all remaining gas.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 14 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): read in full against the verified source.
- 2026-12-24: copies 3 -> 267, every account on the delegate at block 26,438,999 (#3670).
