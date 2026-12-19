---
id: contract-d559b576-rotate-signer-before-migrating
format: 2
title: Trusted-signer calls stop if this contract's signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd559b57670cdb6d8c2478efe2c897e818591e4ed#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x71fa21f899492a879bef526cbfca460bcefda9ab"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Propose and accept a fresh trusted signer before the current signer key's account takes real code.
evidence_level: onchain
checks:
- id: recover
  bytecode: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  has: "60015afa"
  says: the code calls the ecrecover precompile
  for: [what, evidence-1]
- id: signed-tx
  tx: "0x1cda97c17911a10323108cddded3df066694d0c714ee06affbe594d8f5c82730"
  to: "0xdb9b1e94b5b69df7e401ddbede43491141047db3"
  ok: true
  says: a real call of 0x6f24fc69 succeeded; in its trace the precompile returned the signer
  for: [what, evidence-1]
- id: signer
  call: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  fn: "trustedSigner()(address)"
  is: "0x143c663310dbbbf2b87319b4528c45fcdc4f2225"
  says: the signer is 0x143c...2225
  for: [evidence-2]
- id: signer-code
  code: "0x143c663310dbbbf2b87319b4528c45fcdc4f2225"
  is: "empty"
  says: the signer is a plain key
  for: [justification]
- id: setter-other
  call: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  data: "0xab404fb5000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: proposeTrustedSigner is refused to an outside caller
  for: [evidence-2]
- id: setter-owner
  call: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  data: "0xab404fb5000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x71fa21f899492a879bef526cbfca460bcefda9ab"
  is: "0x"
  says: and accepted from the owner 0x71fa...a9ab
  for: [justification, action, evidence-2]
- id: no-1271
  bytecode: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: pay-transfer
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics:
  - "0x0000000000000000000000008788512b8e41cb892966181dad61e14c3e3703e8"
  - "0x000000000000000000000000c1ba133ff85cd0fe17777efb9b92d5f07fa8c1c1"
  from: 26576956
  to: 26576956
  count: 1
  has: "4c4b40"
  says: in the cited call's block the payer 0x8788...03e8 sent 5 USDC straight to the order's recipient 0xc1ba...c1c1
  for: [what, evidence-1]
- id: pay-event
  logs: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  topic: "0x8f329d37d12cce02c917631bd7d6bc0c42f28585fca094361dfecca75443b538"
  topics:
  - "0x2998de854212e557472fad1546d62e1d3d8bf8101b8a7bd519ae2f152a48e61e"
  - "0x0000000000000000000000008788512b8e41cb892966181dad61e14c3e3703e8"
  - "0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  from: 26576956
  to: 26576956
  count: 1
  says: the contract logged the payment once, under the order id, the payer and the token
  for: [what, evidence-1]
- id: accept-owner
  call: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  data: "0x37b6ad22"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: acceptTrustedSigner is refused to an outside caller, so the owner completes the change too
  for: [justification, action, notes]
- id: delay
  bytecode: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  has: "60065462015180810180911161112157421061132357"
  says: acceptTrustedSigner reads the proposal time (slot 6), adds 86,400 seconds and reverts while the block time is earlier
  for: [what, action, notes]
- id: no-pending
  call: "0xd559b57670cdb6d8c2478efe2c897e818591e4ed"
  fn: "pendingSignerProposedAt()(uint256)"
  is: 0
  says: no signer change is pending
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pay (0x6f24fc69) replayed at 26,576,955 passes the signature with slot-4 signer 0x143c (plain key) and reverts InvalidSignature with another; owner-only 1-day signer rotation read on node"
  claims: "0dbbac69c6487041abd0232c24e09bf62abe0081eac6a63acee89a758194095a"
related: []
---

## What happens

This unverified contract lets a payer settle an order quoted by its trusted signer: the payer's tokens go straight to
the order's recipients if the signer's ECDSA signature recovers. If that key's account takes real code, payments stop
until the owner installs a new signer, a day after proposing it.

## Evidence

- [A real payment](https://etherscan.io/tx/0x1cda97c17911a10323108cddded3df066694d0c714ee06affbe594d8f5c82730) of 5 USDC
  went from the payer to the order's recipient and recovered the trusted signer with the ecrecover precompile.
- [The contract](https://etherscan.io/address/0xd559b57670cdb6d8c2478efe2c897e818591e4ed#readContract) names its signer, a plain key, which the owner alone can replace.

## Reviewer notes

### Mechanism

The code is unverified. 0x6f24fc69 takes an order (an id, the payer, the token, recipients, amounts, a deadline) and the
trusted signer's signature. In the cited call, sent by the payer `0x8788512b` through `0xdb9b1e94`, the precompile returns the trusted signer `0x143c6633`, 5 USDC moves from the payer to the recipient
`0xc1ba133f` and the contract logs the order id; it keeps nothing. proposeTrustedSigner and acceptTrustedSigner are the
owner's; accept reverts until 86,400 seconds after the proposal. Under EIP-8151 a signer whose account has real code is
not recovered.

### Checks

- Header facts at block 26,590,000; row 295 of the post-snapshot rows (#465, task #534), family `0x17718599`.
- The trusted signer has nonce 0; the owner is a contract. No signer change is pending at the block.
- The payment was read from the cited transaction's logs; the delay from the deployed code of acceptTrustedSigner.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #534).
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): 0x6f24fc69 pays a signer-quoted order
  from the payer's tokens straight to its recipients; the owner's signer change takes effect after one day.
