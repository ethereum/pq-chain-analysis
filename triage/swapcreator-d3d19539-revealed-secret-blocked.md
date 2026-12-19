---
id: swapcreator-d3d19539-revealed-secret-blocked
format: 2
title: Whoever sees a revealed swap secret can block this SwapCreator's claim
status: candidate
severity: CRITICAL
justification: A blocked claim leaves the deposit to the owner's refund and the claimer loses; the contract cannot be changed.
category: voided-by-migration
pattern: PQ-35
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  name: "SwapCreator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd3d19539d61bb0e7617e499c7262594e71ca1c66#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 13
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Stop new swaps on this contract before EIP-8151 activates, and check claim and refund secrets without ecrecover in a new one.
evidence_level: source
checks:
- id: mulverify
  source: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  file: SwapCreator.sol
  lines: [135, 139]
  has: "address qRes = ecrecover(0, 27, bytes32(gx), bytes32(mulmod(scalar, gx, m)));"
  says: a secret is checked by computing the address of secret times G with ecrecover and comparing it with the commitment
  for: [what, evidence-1]
- id: claim-checks-secret
  source: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  file: SwapCreator.sol
  lines: [355, 358]
  has: "verifySecret(_s, _swap.pubKeyClaim);"
  says: a claim reveals the claimer's secret and is accepted only if it matches the claim commitment
  for: [what, evidence-1]
- id: claim-deadline
  source: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  file: SwapCreator.sol
  lines: [353, 354]
  has: "if (block.timestamp >= _swap.timeout1) revert TooLateToClaim();"
  says: no claim succeeds after the first deadline
  for: [justification]
- id: refund-checks-secret
  source: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  file: SwapCreator.sol
  lines: [375, 376]
  has: "verifySecret(_s, _swap.pubKeyRefund);"
  says: the owner's refund is checked the same way with the refund commitment
  for: [justification]
- id: verify-reverts
  source: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  file: SwapCreator.sol
  lines: [387, 389]
  has: "if (!mulVerify(uint256(_s), uint256(_hashedPubkey))) revert InvalidSecret();"
  says: when the address does not come back, the check reverts
  for: [what, justification]
- id: relayer-gets-secret
  source: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  file: SwapCreator.sol
  lines: [328, 330]
  has: "function claimRelayer(Swap memory _swap, bytes32 _s, uint256 fee) public"
  says: a relayed claim carries the claimer's secret, so the relayer holds it before the claim lands
  for: [notes]
- id: mulverify-call
  call: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  fn: mulVerify(uint256,uint256)(bool)
  args:
  - "0x5a19c1a2b3d4e5f60718293a4b5c6d7e8f90a1b2c3d4e5f60718293a4b5c6d7e"
  - "0x00000000000000000000000019b3eeadde4b54d720088a9ed1855c125fbc6df7"
  is: true
  says: the deployed mulVerify says that test secret is the private key of 0x19b3eead, the address its commitment names
  for: [what, evidence-2]
- id: mulverify-call-other
  call: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  fn: mulVerify(uint256,uint256)(bool)
  args:
  - "0x5a19c1a2b3d4e5f60718293a4b5c6d7e8f90a1b2c3d4e5f60718293a4b5c6d7e"
  - "0x00000000000000000000000019b3eeadde4b54d720088a9ed1855c125fbc6df6"
  is: false
  says: the same secret against any other address does not pass, so the check is the comparison with the commitment
  for: [what]
- id: gx-in-code
  bytecode: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  has: "79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798"
  says: the deployed code holds the generator's x coordinate
  for: [what]
- id: protocol
  ref: "https://github.com/AthanorLabs/atomic-swap/blob/bd1e502cec0bf89efb88ddaeebdbc7a75f87f0ae/docs/protocol.md#L22-L38"
  says: the claim secret is Bob's share of the Monero key, and claim and refund windows are kept apart against front-running
  for: [notes]
- id: design-home
  ref: "https://github.com/AthanorLabs/atomic-swap/blob/bd1e502cec0bf89efb88ddaeebdbc7a75f87f0ae/ethereum/contracts/Secp256k1.sol#L14-L17"
  says: the same mulVerify check, in the swap's own repository
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: "skylenet:T-01a28dff-a686-74ea-b573-ed7ebd08aeaf, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Swaps pay out when one side reveals a secret key, checked with ecrecover. Whoever sees it first can give its address code: the claim fails even for the claimer, and the other side refunds and takes the swap. No amendment helps: who gave it code gains, and code, not gas, empties the answer.

## Evidence

- [The verified source](https://etherscan.io/address/0xd3d19539d61bb0e7617e499c7262594e71ca1c66#code) checks each secret
  as `ecrecover(0, 27, gx, secret·gx)`, and the claim reverts when the address does not come back.
- [The deployed contract](https://etherscan.io/address/0xd3d19539d61bb0e7617e499c7262594e71ca1c66) answers that a test
  secret is the key of the address its commitment names, and refuses any other address.

## Reviewer notes

### Mechanism

The same runtime design as the SwapCreator at `0x377ed3a6`, an earlier version of it: `claim` and the
trusted-forwarder `claimRelayer` run `_claim`, which runs `verifySecret(_s, claimCommitment)`; `refund` runs it with
the refund commitment. `verifySecret` calls `mulVerify`, which computes `ecrecover(0, 27, gx, secret·gx mod n)`, the
address of secret·G, and compares its low 160 bits with the commitment. The revealed secret is the private key of that
address. The claim is gated to the swap's claimer (an ERC-2771 trusted forwarder passes the real sender through
`_msgSender()`), but the check fails for the claimer too: under EIP-7851 whoever sees the secret before the claim
lands (the owner, anyone reading the public mempool, a relayer handed a relay request, the block builder, or anyone
once a first claim failed on chain) gives the address `0xef0101||delegate`, and from then on `ecrecover` returns
nothing for it, so `verifySecret` reverts `InvalidSecret` for that secret forever. No claim succeeds after `timeout1`,
and the owner's refund (open before `timeout0` and after `timeout1`) pays the deposit back, while the protocol makes
the claim secret Bob's share of the Monero key, so the owner also takes the Monero.

### Checks

- Block 26,660,000: not a proxy, no upgrade function, no owner; the contract holds 0.0084 ETH.
- The deployed `mulVerify` answers true for a test secret against the address of that secret times G, and false for
  the same secret against a different address; the runtime code holds the generator's x.
- Found by a search of verified source: the address is in a public dataset of Etherscan-verified contracts
  (Jiashuo-Zhang/CryptoScan, source verified 2023-04-25, created at block 17,123,416, 19 transactions and 0.0084 ETH
  at its scrape). It was alive with the generator's x in its code at the study's snapshot block 26,438,999, so the
  study's generator-x scan read its code; no card or ruling on task #282 names it.
- A read of its logs for claim, new-swap and refund events over the 90 days to the block found none, with a few
  chunk reads that failed and could hide events; activity is otherwise not established here (no explorer key).

### Questions

- Whose the 0.0084 ETH in the escrow is, and whether a swap was live at the block: the swaps mapping is keyed by the
  terms' hash, which no check here can recover, and the lifetime use (19 transactions at the dataset's scrape) is not
  established by any check. This keeps the entry a candidate.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
