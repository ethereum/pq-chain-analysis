---
id: contract-e3271628-7702-own-key-only
format: 2
title: Account's delegated transfer logic accepts only its own key, not real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the account keeps its EIP-7702 delegation; with real code its own key stops counting
  here.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3271628c58633664d0b4d00f6f967267b0b1b68'
  code: verified
  code_url: https://etherscan.io/address/0xf67b710f95eb8aa07a3180f0addd469fe6e6bde0#code
  copies: 5875
  family: '0xa8738ea70a77e71c899ab8d0478e81fd587b896bfb6b93d0bfc8040204b0c130'
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the account's funds out, before giving this account real code.
evidence_level: source
checks:
- id: deleg
  code: '0xe3271628c58633664d0b4d00f6f967267b0b1b68'
  is: delegation
  target: '0xf67b710f95eb8aa07a3180f0addd469fe6e6bde0'
  says: the account holds an EIP-7702 delegation to CTOCDelegate
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: recover
  source: '0xf67b710f95eb8aa07a3180f0addd469fe6e6bde0'
  file: src/CTOCDelegate.sol
  line: 104
  has: address signer = ecrecover(digest, v, r, s);
  says: executeTransfer recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: self
  source: '0xf67b710f95eb8aa07a3180f0addd469fe6e6bde0'
  file: src/CTOCDelegate.sol
  lines:
  - 107
  - 108
  has: signer != address(this)
  says: the recovered signer must be the account the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xf67b710f95eb8aa07a3180f0addd469fe6e6bde0'
  file: src/CTOCDelegate.sol
  line: 115
  has: IERC20Minimal(token).transfer(to, amount);
  says: a valid signature moves tokens from the account
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe3271628c58633664d0b4d00f6f967267b0b1b68'
  is: '1995247921436198'
  says: the account holds about 0.002 ETH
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
- who: r-e3271628, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xe3271628 is an account delegating by EIP-7702 to the verified CTOCDelegate, whose executeTransfer
    accepts only a signature from the account''s own key (lines 104-108), with no other signed path. It keeps working
    while delegated and locks the account''s about 0.002 ETH if the account takes real code. PQ-20, INFORMATIONAL
    (re-rated from LOW), funds-locked. The other accounts on this code are their own rows. Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all five checks ok: account holds 7702 delegation to CTOCDelegate; executeTransfer (lines 104-115) recovers and requires signer==address(this), then moves tokens; account holds 0.002 ETH"
  claims: "98c84e0c1182dcf002d67fd5154e64b2bbd68d0c6730651beeeb111b77bb9197"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 5,875, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "e5e3732b5c0beaaa258aee838e8344520c9adfb2d3348b72cbd35da68e9d3eeb"
related: []
---

## What happens

This account delegates to CTOCDelegate, whose executeTransfer sends tokens from the account when the account's own key signs the request. An EIP-7702 delegation keeps working. If the account takes real code, its key no longer counts here; it holds about 0.002 ETH.

## Evidence

- [executeTransfer](https://etherscan.io/address/0xf67b710f95eb8aa07a3180f0addd469fe6e6bde0#code) recovers the signer and reverts unless it is the account itself.
- [The account](https://etherscan.io/address/0xe3271628c58633664d0b4d00f6f967267b0b1b68) holds an EIP-7702 delegation to that code.

## Reviewer notes

### Mechanism

The account 0xe327...1b68 holds the delegation indicator to CTOCDelegate (0xf67b...bde0). executeTransfer (lines 73-116) checks the deadline, builds an EIP-712 digest whose domain uses address(this), recovers the signer with ecrecover (line 104) and reverts unless it equals address(this), the account itself (line 107). It then calls token.transfer from the account (line 115). Under EIP-8151 an account with a delegation indicator still recovers, so this works today. If the account takes real code, ecrecover returns nothing for it and this check fails; an account with real code also cannot send transactions itself (EIP-3607), so what it holds would need another way out in its new code.

### Checks

- Header facts: this address alone, at block 26,438,999; 5,875 accounts delegate to this code.
- Ruled out: an ERC-1271 or stored-key path: executeTransfer compares the recovered address with address(this) only (lines 104-108); the code has no other key.
- Ruled out: breaks by itself: the dossier lists no replays and no recoveries in the trace window for this code; nothing here gives the precompile a fixed gas amount (plain ecrecover, line 104).
- Ruled out: direct path: while the account is a delegated EOA its key also sends transactions directly; that ends when it takes real code.
- Ruled out: other accounts delegating to the same code (5,876 in the family) are their own rows; this card is this account's state only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 5,876 -> 5,875, every account on the delegate at block 26,438,999 (#3670).
