---
id: kelexatomicswaprouterv6-5410a746-revealed-secret-blocked
format: 2
title: Whoever sees a revealed swap secret can block this router's claim or refund
status: confirmed
severity: CRITICAL
justification: A blocked claim leaves the deposit to the owner's refund, a blocked refund locks it, and nothing can change the router.
category: voided-by-migration
pattern: PQ-35
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x5410a7466409ea17f353ebb8d0e1f130294bb050"
  name: "KelexAtomicSwapRouterV6"
  project: kelex
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5410a7466409ea17f353ebb8d0e1f130294bb050#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Check claim and refund secrets without ecrecover in a new router before EIP-8151 activates, and move swaps to it.
evidence_level: source
checks:
- id: project-kelex
  source: "0x5410a7466409ea17f353ebb8d0e1f130294bb050"
  file: "src/v6/KelexAtomicSwapRouterV6.sol"
  line: 5
  has: "atomic swap router for Kelex"
  says: "the router's own source names Kelex as the project it serves"
  for: [project]
- id: scalar
  source: "0x5410a7466409ea17f353ebb8d0e1f130294bb050"
  file: src/v6/KelexAtomicSwapRouterV6.sol
  lines: [412, 423]
  has: "bytes32(mulmod(s, SECP256K1_GX, SECP256K1_N))"
  says: scalarToAddress gets the address of secret times G from ecrecover (hash 0, v 27, r = gx) and reverts on no answer
  for: [what, evidence-1, justification]
- id: claim-secret
  source: "0x5410a7466409ea17f353ebb8d0e1f130294bb050"
  file: src/v6/KelexAtomicSwapRouterV6.sol
  line: 310
  has: "if (scalarToAddress(secret) != swap.claimCommitment) revert InvalidSecret();"
  says: a claim reveals the claimer's secret and is accepted only if its address is the claim commitment
  for: [what, evidence-1, justification]
- id: claim-deadline
  source: "0x5410a7466409ea17f353ebb8d0e1f130294bb050"
  file: src/v6/KelexAtomicSwapRouterV6.sol
  lines: [306, 308]
  has: "if (block.timestamp >= swap.timeout1) {"
  says: a claim is refused from the first deadline on
  for: [evidence-2, justification]
- id: refund-secret
  source: "0x5410a7466409ea17f353ebb8d0e1f130294bb050"
  file: src/v6/KelexAtomicSwapRouterV6.sol
  line: 396
  has: "if (scalarToAddress(refundSecret) != swap.refundCommitment) revert InvalidSecret();"
  says: a refund reveals the owner's refund secret and is checked the same way
  for: [what, evidence-2, justification]
- id: refund-after
  source: "0x5410a7466409ea17f353ebb8d0e1f130294bb050"
  file: src/v6/KelexAtomicSwapRouterV6.sol
  lines: [393, 395]
  has: "if (block.timestamp < swap.timeout1) {"
  says: a refund is accepted only from the first deadline on
  for: [evidence-2, justification]
- id: refund-owner
  source: "0x5410a7466409ea17f353ebb8d0e1f130294bb050"
  file: src/v6/KelexAtomicSwapRouterV6.sol
  line: 361
  has: "if (msg.sender != swap.owner) revert Unauthorized();"
  says: only the swap's owner may refund it
  for: [evidence-2]
- id: owner-deposits
  source: "0x5410a7466409ea17f353ebb8d0e1f130294bb050"
  file: src/v6/KelexAtomicSwapRouterV6.sol
  line: 446
  has: "if (swap.owner != msg.sender) revert Unauthorized();"
  says: a swap's owner is the account that locks its own funds in it
  for: [whose]
- id: ownerless
  source: "0x5410a7466409ea17f353ebb8d0e1f130294bb050"
  file: src/v6/KelexAtomicSwapRouterV6.sol
  line: 5
  has: "Ownerless, immutable"
  says: the source declares the router ownerless and immutable, for Kelex
  for: [justification, action, notes]
- id: no-proxy
  storage: "0x5410a7466409ea17f353ebb8d0e1f130294bb050"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable, justification]
- id: no-upgrade
  selector: "0x5410a7466409ea17f353ebb8d0e1f130294bb050"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification, action]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims settled: scalarToAddress uses ecrecover (412-423), claims close at timeout1 (306-308) while only the owner's checked refund continues (361, 396), and the router is ownerless and immutable"
  claims: "aebd45da3eb8a6b182333942c0a0a988c3752dcb2dc9970c8db94153021d35fa"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team line holds: the router's own source names Kelex as the project it serves (line 5); the swap, claim, refund and ownerless checks re-run at the block."
  claims: "b211cdb3b58d7d550a0f4b7ed55c99abf1edd666f8feb929ddff0b2cbe9e4ce0"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The secret is checked as a key through ecrecover against a committed address (the generator and key checks); whoever gives that address code first gains from the failed reveal and will not vouch, and the empty answer comes from code, not gas. The rating is unchanged."
  claims: "030fd2ae397f04022393ccfb61c26175fd3bae3934a8e35f52c31f0b264c2e72"
related: []
---

## What happens

Swaps here pay the claimer, or refund the owner after the first deadline, when each reveals a secret key checked with ecrecover. Whoever sees a secret first can give its address code, and the reveal then fails. No amendment helps: who gave it code gains, and code, not gas, empties the answer.

## Evidence

- [The verified source](https://etherscan.io/address/0x5410a7466409ea17f353ebb8d0e1f130294bb050#code) checks each
  secret as `ecrecover(0, 27, gx, secret·gx)` and reverts when that address does not come back.
- [Claims](https://etherscan.io/address/0x5410a7466409ea17f353ebb8d0e1f130294bb050#code) close at the first deadline
  and the owner's refund opens there, so a blocked claim leaves the deposit to the owner.

## Reviewer notes

### Mechanism

`claim` is open only in the READY stage and before `timeout1`; it requires `scalarToAddress(secret)` to equal
`claimCommitment`. `refund` (the owner) and `refundWithSig` run `_executeRefund`, open from `timeout1` on, which
requires `scalarToAddress(refundSecret)` to equal `refundCommitment`. `scalarToAddress` calls
`ecrecover(0, 27, gx, secret·gx mod n)` and reverts when it returns zero. Each secret is the private key of the
address it must produce. Under EIP-7851 whoever sees it before the transaction lands (the counterparty, the public
mempool, a relayer, a builder) gives that address `0xef0101||delegate` with one authorization and one call; EIP-8151's
`ecrecover` then returns nothing for it and that claim or refund reverts for good. A blocked claim: the owner refunds
after `timeout1` and, in a swap against Monero or Bitcoin, holds the claimer's secret too. A blocked refund: no other
path returns the deposit (claims close at `timeout1`), so it stays locked. Claims can also be relayed with an EIP-712
signature of the claimer (`_verifyClaimAuthorization`), a separate notice for claimers whose accounts take real code.

### Checks

- Block 26,588,000: not a proxy, no upgrade or owner function; the source says ownerless and immutable. Held nothing.
- Use: none by 26,591,968, the router created at 26,572,790 (no transaction to it on Blockscout, no log on the node).
- Its deployer `0x5807a52e` made six more routers with the same check from 26,517,957: `0xf6d20ad1`
  (KelexAtomicSwapRouter, verified), `0x2ca2dc65` (V5, verified), and unverified `0xcfa17a3d`, `0xe1422bef`,
  `0x2a17459e`, `0xee612fd2` (the generator next to `v` 27 in each); only `0xe1422bef` and `0x2a17459e` logged events
  (three each).
- Found by a scan of every block from 24,700,000 to 26,589,000 for transactions whose input holds the generator's x
  (task #282): this router was created after the study's code snapshot.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #282).
- 2026-12-09: confirmed for #669 by a reader other than the finder (parithosh:01a25b38-79e8, Zhipu (GLM)). Which
- 2026-12-18: rewritten for the amended EIP-8151.
  router Kelex sends users to decides neither filing nor rating (the owner's rule of 2026-12-07: "file everything
  we find"), and the other-chain loss is off this contract (its source names the Monero and Bitcoin legs).
