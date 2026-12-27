---
id: swapcreator-d3d19539-revealed-secret-blocked
format: 2
title: Whoever sees a revealed swap secret can block this SwapCreator's claim
status: confirmed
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
  whose: users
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
  for: [what, evidence-1, action]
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
  - action
- id: open-swap
  call: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  fn: swaps(bytes32)(uint8)
  args:
  - "0xe2d180bae03bdc955e16a11b8133a7b3c3618585c0df650bace932367a8291d6"
  is: "1"
  says: the swap 0xe2d180ba is still pending at the block, neither claimed nor refunded
  for: [whose, notes]
- id: done-swap
  call: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  fn: swaps(bytes32)(uint8)
  args:
  - "0x309744d92f597a44bc68f72331c17f844a07453d6fc605da6fa6d6fca998f751"
  is: "3"
  says: a claimed swap reads 3 (completed), so 1 is the pending stage
  for: [notes]
- id: open-swap-new
  logs: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  topic: "0x91446ce035ac29998b5473504609a5ef5e961005daba4630a1684b63be848f56"
  from: 17138657
  to: 17138657
  has: "e2d180bae03bdc955e16a11b8133a7b3c3618585c0df650bace932367a8291d6"
  says: the swap 0xe2d180ba was opened at block 17,138,657
  for: [whose, notes]
- id: open-swap-amount
  logs: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  topic: "0x91446ce035ac29998b5473504609a5ef5e961005daba4630a1684b63be848f56"
  from: 17138657
  to: 17138657
  has: "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001dd7c1681d0000"
  says: it escrows 0.0084 ETH (asset zero, value 8,400,000,000,000,000 wei), the contract's whole balance
  for: [whose, notes]
- id: open-swap-deadlines
  logs: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  topic: "0x91446ce035ac29998b5473504609a5ef5e961005daba4630a1684b63be848f56"
  from: 17138657
  to: 17138657
  has: "00000000000000000000000000000000000000000000000000000000644aaea700000000000000000000000000000000000000000000000000000000644abcb7"
  says: its deadlines are 1682615975 and 1682619575 (2023-04-27 17:19:35 and 18:19:35 UTC)
  for: [notes]
- id: upgrade-attempt
  call: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  data: "0x3659cfe6000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: an upgradeTo call reverts; the contract has no upgrade function
  for: [justification, notes]
- id: no-upgrade-selectors
  selector: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall entry
  for: [justification, notes]
- id: no-owner
  selector: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  fn: owner()
  absent: true
  says: the code has no owner() entry
  for: [justification, notes]
- id: impl-slot
  storage: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 implementation slot is empty; the contract is not a proxy
  for: [justification, notes]
- id: late-claim
  call: "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  data: "0x5cb9691600000000000000000000000032a7f12eded464047d9c6d2cefa0f3889b9c9c4d0000000000000000000000009017f022ae58452949f092363505b0196142ec3b0d5280b64ac59c979df5acdf57d6018141d1eaadf2037439555702612b4cc952afb95c576d8418c8f3a3a0af7e484834842b2c5f42722227e7912ae99640e33300000000000000000000000000000000000000000000000000000000644aaea700000000000000000000000000000000000000000000000000000000644abcb70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001dd7c1681d00007ad62ac3c1da1ff0a19e7a954e17cc8d94eb615be3e086b0ac39b510f9b9ee510000000000000000000000000000000000000000000000000000000000000001"
  from: "0x9017f022ae58452949f092363505b0196142ec3b"
  reverts_with: "0x497df9d1"
  says: the pending swap's claimer, claiming with its terms at the block, is refused TooLateToClaim
  for: [justification, notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xd3d19539d61bb0e7617e499c7262594e71ca1c66"
  is: "8400000000000000"
  says: the contract holds 0.0084 ETH, the pending swap's whole deposit
  for: [whose, notes]
sources:
- who: "skylenet:T-01a28dff-a686-74ea-b573-ed7ebd08aeaf, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover secret check (SwapCreator.sol:135-139, 387-389), late claim refused 0x497df9d1, upgradeTo reverts, empty EIP-1967 slot, balance 0.0084 ETH = pending swap deposit"
  claims: "8d955094deee0c3db479b6b7414f9d1e9bd82a14ce9013a20ca79f0dd52c6f6b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover secret check (SwapCreator.sol:135-139, 387-389), late claim refused 0x497df9d1, upgradeTo reverts, empty EIP-1967 slot, balance 0.0084 ETH = pending swap deposit"
  claims: "ada681a0cbf676bb5dee933fe089325ac922d6aefd76ff617c850cce0455a892"
- who: "siriusthemaster:reader-5441, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: the runnable checks pass; the claim checks the revealed swap secret, so code at that address blocks the claim."
  claims: "ada681a0cbf676bb5dee933fe089325ac922d6aefd76ff617c850cce0455a892"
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
- Its whole balance, 0.0084 ETH, is the deposit of one swap, `0xe2d180ba`, opened at block 17,138,657 and still
  pending at the block. Both its deadlines passed in April 2023, so only its owner's refund, which reveals the refund
  secret, can release it.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: checked by parithosh:01a25a43-beea (#3705): the escrow is one pending swap's deposit; the question is settled.
