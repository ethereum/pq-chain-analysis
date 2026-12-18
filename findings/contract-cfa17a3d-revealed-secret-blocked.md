---
id: contract-cfa17a3d-revealed-secret-blocked
format: 2
title: Whoever sees a revealed swap secret can block this router's claim or refund
status: confirmed
severity: CRITICAL
justification: A blocked claim leaves the deposit to the owner, a blocked refund to the claimer later; the admin sets only fees.
category: voided-by-migration
pattern: PQ-35
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xcfa17a3d42d10c5abd3d7692c187016d90845d28"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcfa17a3d42d10c5abd3d7692c187016d90845d28#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9507ef8aabaf7b763b0c7fd707a346a5c1ad072c"
value:
  usd: 87
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Check claim and refund secrets without ecrecover in a new router before EIP-8151 activates, and move swaps to it.
evidence_level: bytecode
checks:
- id: generator
  bytecode: "0xcfa17a3d42d10c5abd3d7692c187016d90845d28"
  has: "7f79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817989060405191848352601b"
  says: the code pushes the secp256k1 generator's x and sets v to 27, the setup of the multiply-by-G use of ecrecover
  for: [what, evidence-1]
- id: scalar-one
  call: "0xcfa17a3d42d10c5abd3d7692c187016d90845d28"
  fn: "scalarToAddress(bytes32)(address)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  says: scalarToAddress(1) returns the address of private key 1, so the router computes a key's address
  for: [what, evidence-1, evidence-2]
- id: claim-sel
  selector: "0xcfa17a3d42d10c5abd3d7692c187016d90845d28"
  fn: "claim((address,address,address,uint256,address,uint16,uint16,address,address,uint64,uint64,uint256),bytes32,(address,address,bytes,address,uint256,uint256,bytes))"
  says: the code dispatches the claim of the verified Kelex routers, with the same swap layout
  for: [what]
- id: refund-sel
  selector: "0xcfa17a3d42d10c5abd3d7692c187016d90845d28"
  fn: "refund((address,address,address,uint256,address,uint16,uint16,address,address,uint64,uint64,uint256),bytes32)"
  says: the code dispatches the owner's refund with a secret, as the verified Kelex routers
  for: [what, justification]
- id: admin-fee
  selector: "0xcfa17a3d42d10c5abd3d7692c187016d90845d28"
  fn: "setProtocolFee(uint16,address)"
  says: the admin can set the protocol fee and its recipient
  for: [justification]
- id: admin-router
  selector: "0xcfa17a3d42d10c5abd3d7692c187016d90845d28"
  fn: "setApprovedDexRouter(address,bool)"
  says: the admin can approve the DEX routers a claim may pay through
  for: [justification]
- id: admin-transfer
  selector: "0xcfa17a3d42d10c5abd3d7692c187016d90845d28"
  fn: "transferAdmin(address)"
  says: the admin role can be handed to another address
  for: [notes]
- id: no-proxy
  storage: "0xcfa17a3d42d10c5abd3d7692c187016d90845d28"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable, justification]
- id: no-upgrade
  selector: "0xcfa17a3d42d10c5abd3d7692c187016d90845d28"
  fn: "upgradeTo(address)"
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification, action]
- id: no-owner
  call: "0xcfa17a3d42d10c5abd3d7692c187016d90845d28"
  fn: "owner()(address)"
  reverts: true
  says: the router answers no owner
  for: [justification, action]
- id: whose
  source: '0xf6d20ad1ec2702d908f545d05d55fbefd56c084b'
  file: src/KelexAtomicSwapRouter.sol
  line: 444
  has: if (swap.owner != msg.sender) revert Unauthorized();
  says: the verified Kelex router, whose claim and refund selectors this code dispatches, takes a new swap only from the owner who locks the funds
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: all claims settled: scalarToAddress(1) gives the key-1 address, the claim and refund selectors dispatch, and the admin surface is only the fee, router and transfer setters"
  claims: "2664c4902b7d9646364fbdf7dd64025dbdd76ba387fcf96eed929b871268f86c"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the verified Kelex router, whose claim and refund selectors this code dispatches, takes a new swap only from the owner who locks the funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "7eadecdc35fd1cce38c97e85805e12bc6391e5ed7d9f4b1cefb8d2c752ad0a38"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The secret is checked as a key through ecrecover against a committed address (the generator and key checks); whoever gives that address code first gains from the failed reveal and will not vouch, and the empty answer comes from code, not gas. The rating is unchanged."
  claims: "e19ffc9be78d35316d31f0dbb79c2995ba16d6da9e904fb44b0c9af7b8eac975"
related: []
---

## What happens

Swaps here pay the claimer, or refund the owner between two deadlines, when each reveals a secret key checked with ecrecover. Whoever sees a secret first can give its address code, and the reveal then fails. No amendment helps: who gave it code gains, and code, not gas, empties the answer.

## Evidence

- [The unverified code](https://etherscan.io/address/0xcfa17a3d42d10c5abd3d7692c187016d90845d28#code) computes a key's
  address with `ecrecover(0, 27, gx, key·gx)` and dispatches the claim and the refund of the verified Kelex routers.
- [The code](https://etherscan.io/address/0xcfa17a3d42d10c5abd3d7692c187016d90845d28#code) answers `scalarToAddress(1)`
  with the address of private key 1: claims and refunds rest on that recovery.

## Reviewer notes

### Mechanism

The code is unverified. Its claim (`0x201710ef`) and refund (`0x7868bd97`) selectors are those of the verified Kelex
routers, so the swap and claim parameters have the same layout; `scalarToAddress` (`0x030e5c42`) is the same
recovery: `ecrecover(0, 27, gx, secret·gx mod n)`. A claim (READY stage) reveals the claim secret, the owner's refund
the refund secret; each is the private key of the commitment it must match. Under EIP-7851 whoever sees a secret
before the transaction lands (the counterparty, the mempool, a builder) gives its address `0xef0101||delegate` with
one authorization and one call, and EIP-8151's `ecrecover` then returns nothing for it: that claim or refund reverts
for good. A blocked claim leaves the deposit to the owner's refund between the deadlines (after `timeout2` nothing
pays it out); a blocked refund leaves it to the claimer after `timeout2`. Its protocol fee is 25 basis points, paid to `0x9507ef8a`. It also holds 0.0608 ETH sent to it by a plain transfer on 2026-11-28.

### Checks

- Block 26,588,000: not a proxy, no upgrade function, no owner(). `admin()` answers `0x9507ef8a`, also the fee
  recipient; its functions, by selector and in decompiled code, set the protocol fee (at most 25 basis points), approve
  DEX routers and hand the role over. None was seen to move escrowed funds or change the secret checks.
- Use: created at 26,517,957 (2026-11-28) by Kelex's deployer `0x5807a52e`. No swap by 26,591,968 (Blockscout, node logs).
- Calls simulated on the node (`eth_simulateV1` on the state of block 26,588,000: an ETH swap created and set ready,
  then each call at a later time): the claim passes before `timeout1` and from `timeout2` on and reverts between them; the owner's refund with its secret passes only between `timeout1` and `timeout2`; another caller's refund and a wrong secret revert.
- Found by a scan of every block from 24,700,000 to 26,589,000 for transactions whose input holds the generator's x
  (task #282): created after the study's code snapshot.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #282); filed as its own entry on the owner's request (one per version).
- 2026-12-09: confirmed for #669 (parithosh:01a25b38-79e8, Zhipu (GLM)); which router Kelex sends users to and the
- 2026-12-18: rewritten for the amended EIP-8151.
  other-chain loss decide neither filing nor rating (the owner's rule of 2026-12-07).
- 2026-12-09: the admin question settled on the confirming read: the dispatcher's selectors at the block are the
  swap surface, the fee and admin set and constants; none touches escrowed funds or the secret checks.
- 2026-12-12: value.whose set to users and backed by the verified Kelex router's own rule that a swap is created only by the owner who locks its funds (task #2225).
