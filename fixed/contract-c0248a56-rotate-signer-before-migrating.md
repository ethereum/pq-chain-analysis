---
id: contract-c0248a56-rotate-signer-before-migrating
format: 2
title: Payment contract's quote signatures stop verifying if its signer takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes code, and the owner re-keys it, keeping old quotes valid for a window.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc0248a56411938f22c150b06bb8744d9278d7751"
  name: BoltUtilSplitRouter
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc0248a56411938f22c150b06bb8744d9278d7751#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc381ab6549a97475e8a4086bc8725c7f21c9d833"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new quoteSigner before replacing the signer account's code; the owner can do it at once.
evidence_level: source
checks:
- id: name
  source: "0xc0248a56411938f22c150b06bb8744d9278d7751"
  file: BoltUtilSplitRouter.sol
  line: 19
  has: contract BoltUtilSplitRouter is ReentrancyGuard, Ownable2Step
  says: the verified contract names itself BoltUtilSplitRouter
  for: [name]
- id: recover
  source: "0xc0248a56411938f22c150b06bb8744d9278d7751"
  file: BoltUtilSplitRouter.sol
  line: 87
  has: isQuoteSigner(ECDSA.recover(digest, signature))
  says: paying an invoice needs a signature recovering to the current or grace-window quote signer
  for: [what, evidence-1]
- id: pay-guards
  source: "0xc0248a56411938f22c150b06bb8744d9278d7751"
  file: BoltUtilSplitRouter.sol
  line: 78
  has: require(!paused && allowedToken[token], "unavailable");
  says: pay runs only while the router is not paused and for an allowed token
  for: [what, notes]
- id: rekey
  source: "0xc0248a56411938f22c150b06bb8744d9278d7751"
  file: BoltUtilSplitRouter.sol
  lines: [56, 64]
  has: quoteSigner = next
  says: the owner rotates the signer with a grace window of at most one day for old invoices, or revokes the old key at once
  for: [action, justification]
- id: signer
  call: "0xc0248a56411938f22c150b06bb8744d9278d7751"
  fn: quoteSigner()(address)
  is: "0xab0d2cb23e680dcd0290d132ba7385ad15de607e"
  says: the stored quote signer at the block
  for: [what, evidence-2]
- id: signer-code
  code: "0xab0d2cb23e680dcd0290d132ba7385ad15de607e"
  is: empty
  says: the signer's account is a plain key today, so it still signs
  for: [justification]
- id: chain-guard
  call: "0xc0248a56411938f22c150b06bb8744d9278d7751"
  fn: expectedChainId()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the quotes are bound to mainnet's chain id
  for: [what]
- id: paused
  call: "0xc0248a56411938f22c150b06bb8744d9278d7751"
  fn: paused()(bool)
  is: false
  says: the router is not paused at the block
  for: [evidence-2, notes]
- id: usdc-allowed
  call: "0xc0248a56411938f22c150b06bb8744d9278d7751"
  fn: allowedToken(address)(bool)
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: true
  says: USDC is an allowed payment token at the block
  for: [evidence-2, notes]
- id: usdt-allowed
  call: "0xc0248a56411938f22c150b06bb8744d9278d7751"
  fn: allowedToken(address)(bool)
  args: ["0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: true
  says: USDT is an allowed payment token at the block
  for: [notes]
- id: allowed-logs
  logs: "0xc0248a56411938f22c150b06bb8744d9278d7751"
  topic: "0x9a8e30a8658b96ab3f034ce4bac6806278b4aee5880ccdd1ac35e4ed5bb31d23"
  from: 26541310
  to: 26542309
  count: 2
  says: TokenAllowed fired twice in the first 1,000 blocks after deployment, for USDT and USDC
  for: [notes]
- id: owner
  call: "0xc0248a56411938f22c150b06bb8744d9278d7751"
  fn: owner()(address)
  is: "0xc381ab6549a97475e8a4086bc8725c7f21c9d833"
  says: the owner who rotates the quote signer
  for: [admin, notes]
- id: owner-code
  code: "0xc381ab6549a97475e8a4086bc8725c7f21c9d833"
  is: empty
  says: the owner is a plain key at the block
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L453
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a262bb-a804-7019-8993-34a5de3c62ed, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pay (BoltUtilSplitRouter.sol:87) needs isQuoteSigner(ECDSA.recover); live: paused() false, USDC and USDT allowed; setQuoteSigner (55) re-keys"
  claims: "197507565ec78e6d4942dbeb6ea6cd29b799acd8dc65e48211de9ec96011051b"
- who: "casparschwa:T-01a262bb-a804-7019-8993-34a5de3c62ed, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pay (BoltUtilSplitRouter.sol:87) needs isQuoteSigner(ECDSA.recover); live: paused() false, USDC and USDT allowed; setQuoteSigner (55) re-keys"
  claims: "8127633840732dbb45a08cfcbfe0e9133ba14d4be24f273f353f17664fc691fb"
related: []
---

## What happens

A payment router settles invoices in allowed stablecoins: the payer calls pay with an invoice signed by the stored quote signer, a plain key. The path is live, with USDC and USDT allowed and no pause. A signer that takes real code stops every payment until the owner re-keys.

## Evidence

- The [verified code](https://etherscan.io/address/0xc0248a56411938f22c150b06bb8744d9278d7751#code) reverts "signature" unless the recovered signer passes isQuoteSigner, which honors the previous signer for a grace window.
- `quoteSigner()` reads 0xab0d2cb2…607e, a plain key, `paused()` false and `allowedToken(USDC)` true at block 26,590,000 ([the account](https://etherscan.io/address/0xc0248a56411938f22c150b06bb8744d9278d7751)).

## Reviewer notes

### Mechanism

BoltUtilSplitRouter.sol (100 lines, verified on Sourcify and Etherscan). pay (line 76) checks the pause flag and the token allow-list (line 78), the chain id, an unused payment id, the deadline and the recipients, then recovers a personal-message signature over the invoice with OZ ECDSA.recover and requires isQuoteSigner (line 87): the current quoteSigner, or the previous one before previousSignerValidUntil. The code never asks the signer's account through ERC-1271. setQuoteSigner (line 55) is onlyOwner, with a grace window of at most one day. Under EIP-8151 a signer account with real code stops every payment until the owner re-keys.

### Checks

- The signed path is live: not paused, USDC and USDT allowed (both TokenAllowed events in the first 1,000 blocks after the deployment at block 26,541,310; later windows were not read).
- Ruled out: a direct twin. A payer can send tokens to a merchant directly, but that does not mark the invoice paid, so it is not the same act.
- The owner (Ownable2Step) is a plain key at the block. previousQuoteSigner() and previousSignerValidUntil() read zero (no rotation yet).
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode; re-judged from verified source the same day when Blockscout verified the contract (task #536, rows 421 to 500).
- 2026-12-11: confirmed on #1553; the card no longer calls the code unverified, evidence is source, and the guards (pause, allowed tokens) were read: live; rating stands.
