---
id: kelexatomicswaprouterv5-2ca2dc65-revealed-secret-blocked
format: 2
title: Whoever sees a revealed swap secret can block this router's claim or refund
status: confirmed
severity: CRITICAL
justification: A blocked claim leaves the deposit to the owner, a blocked refund to the claimer later; nothing can change the router.
category: voided-by-migration
pattern: PQ-35
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x2ca2dc65aca8aefdba7f86f8347e0d9db7864300"
  name: "KelexAtomicSwapRouterV5"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2ca2dc65aca8aefdba7f86f8347e0d9db7864300#code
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
- id: scalar
  source: "0x2ca2dc65aca8aefdba7f86f8347e0d9db7864300"
  file: src/v5/KelexAtomicSwapRouterV5.sol
  lines: [405, 416]
  has: "bytes32(mulmod(s, SECP256K1_GX, SECP256K1_N))"
  says: scalarToAddress gets the address of secret times G from ecrecover (hash 0, v 27, r = gx) and reverts on no answer
  for: [what, evidence-1, justification]
- id: claim-secret
  source: "0x2ca2dc65aca8aefdba7f86f8347e0d9db7864300"
  file: src/v5/KelexAtomicSwapRouterV5.sol
  line: 302
  has: "if (scalarToAddress(secret) != swap.claimCommitment) revert InvalidSecret();"
  says: a claim reveals the claimer's secret and is accepted only if its address is the claim commitment
  for: [what, evidence-1, justification]
- id: claim-window
  source: "0x2ca2dc65aca8aefdba7f86f8347e0d9db7864300"
  file: src/v5/KelexAtomicSwapRouterV5.sol
  lines: [298, 300]
  has: "if (block.timestamp >= swap.timeout1 && block.timestamp < swap.timeout2) {"
  says: claims are refused between the two deadlines and open again after the second
  for: [evidence-2, justification]
- id: refund-secret
  source: "0x2ca2dc65aca8aefdba7f86f8347e0d9db7864300"
  file: src/v5/KelexAtomicSwapRouterV5.sol
  line: 391
  has: "if (scalarToAddress(refundSecret) != swap.refundCommitment) revert InvalidSecret();"
  says: a refund reveals the owner's refund secret and is checked the same way
  for: [what, evidence-2, justification]
- id: refund-after
  source: "0x2ca2dc65aca8aefdba7f86f8347e0d9db7864300"
  file: src/v5/KelexAtomicSwapRouterV5.sol
  lines: [388, 390]
  has: "if (block.timestamp < swap.timeout1) {"
  says: a refund is accepted only from the first deadline on
  for: [evidence-2, justification]
- id: owner-deposits
  source: "0x2ca2dc65aca8aefdba7f86f8347e0d9db7864300"
  file: src/v5/KelexAtomicSwapRouterV5.sol
  line: 439
  has: "if (swap.owner != msg.sender) revert Unauthorized();"
  says: a swap's owner is the account that locks its own funds in it
  for: [whose]
- id: ownerless
  source: "0x2ca2dc65aca8aefdba7f86f8347e0d9db7864300"
  file: src/v5/KelexAtomicSwapRouterV5.sol
  line: 5
  has: "ownerless, immutable"
  says: the source declares the router ownerless and immutable
  for: [justification, action, notes]
- id: no-proxy
  storage: "0x2ca2dc65aca8aefdba7f86f8347e0d9db7864300"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable, justification]
- id: no-upgrade
  selector: "0x2ca2dc65aca8aefdba7f86f8347e0d9db7864300"
  fn: "upgradeTo(address)"
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification, action]
- id: no-owner
  call: "0x2ca2dc65aca8aefdba7f86f8347e0d9db7864300"
  fn: "owner()(address)"
  reverts: true
  says: the router answers no owner
  for: [justification, action]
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
  note: "tools/verify_card.py, another model, from --prepare: all claims settled: scalarToAddress uses ecrecover (405-416), claim and refund check secrets against commitments (302, 391) within the stated windows, and the router is ownerless and immutable"
  claims: "d9bb9fe461f52061ab312e4db5f70fb2a07808b380eaead1f432973934a028d5"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The secret is checked as a key through ecrecover against a committed address (the generator and key checks); whoever gives that address code first gains from the failed reveal and will not vouch, and the empty answer comes from code, not gas. The rating is unchanged."
  claims: "b93d1bda7f566705d3c0daa0e4f48ccc08b3282be7982913c5edbd96ee83bfaf"
- who: "skylenet:T-01a2af0a-3cab-714c-83e1-be8b29d84128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: scalarToAddress uses ecrecover on the secret, claim and refund check commitments in the stated windows, and the router is ownerless and immutable with $0 held."
  claims: "b93d1bda7f566705d3c0daa0e4f48ccc08b3282be7982913c5edbd96ee83bfaf"
related: []
---

## What happens

Swaps here pay the claimer, or refund the owner from the first deadline, when each reveals a secret key checked with ecrecover. Whoever sees a secret first can give its address code, and the reveal then fails. No amendment helps: who gave it code gains, and code, not gas, empties the answer.

## Evidence

- [The verified source](https://etherscan.io/address/0x2ca2dc65aca8aefdba7f86f8347e0d9db7864300#code) checks each
  secret as `ecrecover(0, 27, gx, secret·gx)` and reverts when that address does not come back.
- [Claims](https://etherscan.io/address/0x2ca2dc65aca8aefdba7f86f8347e0d9db7864300#code) are refused between the two
  deadlines and the owner's refund opens at the first: a blocked claim leaves the deposit to the owner, a blocked
  refund to the claimer after the second.

## Reviewer notes

### Mechanism

`claim` is open in the READY stage before `timeout1` and again from `timeout2`; it requires `scalarToAddress(secret)`
to equal `claimCommitment`. `refund` (the owner) and `refundWithSig` run `_executeRefund`, open from `timeout1` on,
which requires `scalarToAddress(refundSecret)` to equal `refundCommitment`. `scalarToAddress` calls
`ecrecover(0, 27, gx, secret·gx mod n)` and reverts when it returns zero. Each secret is the private key of the
address it must produce. Under EIP-7851 whoever sees it before the transaction lands (the counterparty, the public
mempool, a relayer, a builder) gives that address `0xef0101||delegate` with one authorization and one call; EIP-8151's
`ecrecover` then returns nothing for it and that claim or refund reverts for good. A blocked claim: the owner refunds
from `timeout1` and keeps the claimer's secret. A blocked refund: the claimer, who saw the owner's refund secret,
claims from `timeout2`. V6's source says it closes two audit-identified design flaws of this V5.

### Checks

- Block 26,588,000: not a proxy, no upgrade or owner function; the source says ownerless and immutable. Held nothing.
- Use: none by 26,591,968; created at 26,572,252 (2026-12-06) by Kelex's deployer `0x5807a52e`, which later deployed V6
  (`0x5410a746`, its own entry).
- Calls simulated on the node (`eth_simulateV1` on the state of block 26,588,000: an ETH swap created and set ready,
  then each call at a later time): the claim passes before `timeout1` and from `timeout2` on and reverts between them; the owner's refund with its secret passes from `timeout1` on and reverts before; another caller's refund and a wrong secret revert.
- Found by a scan of every block from 24,700,000 to 26,589,000 for transactions whose input holds the generator's x
  (task #282): created after the study's code snapshot.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #282); filed as its own entry on the owner's request (one per version).
- 2026-12-09: confirmed for #669 by a reader other than the finder (parithosh:01a25b38-79e8, Zhipu (GLM)). Which
- 2026-12-18: rewritten for the amended EIP-8151.
  router Kelex sends users to decides neither filing nor rating (the owner's rule of 2026-12-07: "file everything
  we find"; the entry stands as its own card on the owner's one-per-version request), and the other-chain loss is
  off this contract.
