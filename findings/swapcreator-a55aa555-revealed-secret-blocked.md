---
id: swapcreator-a55aa555-revealed-secret-blocked
format: 2
title: Whoever sees a revealed swap secret can block this SwapCreator's claim or refund
status: confirmed
severity: CRITICAL
justification: A blocked claim leaves the deposit to the owner's refund and the claimer loses; the contract cannot be changed.
category: voided-by-migration
pattern: PQ-35
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  name: "SwapCreator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa55aa5557ec22e85804729bc6935029bb84cf16a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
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
  source: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  file: SwapCreator.sol
  lines: [104, 108]
  has: "address qRes = ecrecover(0, 27, bytes32(gx), bytes32(mulmod(scalar, gx, m)));"
  says: a secret is checked by computing the address of secret times G with ecrecover and comparing it with the commitment
  for: [what, evidence-1, action]
- id: claim-checks-secret
  source: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  file: SwapCreator.sol
  lines: [360, 364]
  has: "verifySecret(_secret, _swap.pubKeyClaim);"
  says: a claim reveals the claimer's secret and is accepted only if it matches the claim commitment
  for: [what, evidence-1]
- id: claim-deadline
  source: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  file: SwapCreator.sol
  lines: [361, 361]
  has: "if (block.timestamp >= _swap.timeout2) revert TooLateToClaim();"
  says: no claim succeeds after the second deadline
  for: [justification]
- id: refund-checks-secret
  source: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  file: SwapCreator.sol
  lines: [382, 383]
  has: "verifySecret(_secret, _swap.pubKeyRefund);"
  says: the owner's refund is checked the same way with the refund commitment
  for: [justification]
- id: verify-reverts
  source: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  file: SwapCreator.sol
  lines: [394, 396]
  has: "if (!mulVerify(uint256(_secret), uint256(_hashedPubkey))) revert InvalidSecret();"
  says: when the address does not come back, the check reverts
  for: [what, justification]
- id: relayer-gets-secret
  source: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  file: SwapCreator.sol
  lines: [322, 337]
  has: "address signer = ecrecover(keccak256(abi.encode(_relaySwap)), v, r, s);"
  says: a relayed claim carries the claimer's secret and its signature, so the relayer holds both before the claim lands
  for: [notes]
- id: mulverify-call
  call: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  fn: mulVerify(uint256,uint256)(bool)
  args:
  - "0x5a19c1a2b3d4e5f60718293a4b5c6d7e8f90a1b2c3d4e5f60718293a4b5c6d7e"
  - "0x00000000000000000000000019b3eeadde4b54d720088a9ed1855c125fbc6df7"
  is: true
  says: the deployed mulVerify says that test secret is the private key of 0x19b3eead, the address its commitment names
  for: [what, evidence-2]
- id: mulverify-call-other
  call: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  fn: mulVerify(uint256,uint256)(bool)
  args:
  - "0x5a19c1a2b3d4e5f60718293a4b5c6d7e8f90a1b2c3d4e5f60718293a4b5c6d7e"
  - "0x00000000000000000000000019b3eeadde4b54d720088a9ed1855c125fbc6df6"
  is: false
  says: the same secret against any other address does not pass, so the check is the comparison with the commitment
  for: [what]
- id: gx-in-code
  bytecode: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  has: "79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798"
  says: the deployed code holds the generator's x coordinate
  for: [what]
- id: protocol
  ref: "https://github.com/AthanorLabs/atomic-swap/blob/bd1e502cec0bf89efb88ddaeebdbc7a75f87f0ae/docs/protocol.md#L22-L38"
  says: the claim secret is Bob's share of the Monero key, and claim and refund windows are kept apart against front-running
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
  - action
- id: swap-1-done
  call: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  fn: swaps(bytes32)(uint8)
  args:
  - "0x6e6e375df6c93eb4dfae7661b1da261bdada74c8b75215bbf64d6beccf6e455e"
  is: "3"
  says: swap 0x6e6e375d is completed at the block
  for: [notes]
- id: swap-2-done
  call: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  fn: swaps(bytes32)(uint8)
  args:
  - "0xe0aa40608058f2497c6f0528fc04da1d59f6857258a4e317a8704acc53b8834c"
  is: "3"
  says: swap 0xe0aa4060 is completed at the block
  for: [notes]
- id: swap-3-done
  call: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  fn: swaps(bytes32)(uint8)
  args:
  - "0xe9e6faf5c410a6eab83b41448e1617764e5540b44e71ccd241b153617ff36b3c"
  is: "3"
  says: swap 0xe9e6faf5 is completed at the block
  for: [notes]
- id: swap-4-done
  call: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  fn: swaps(bytes32)(uint8)
  args:
  - "0x4d2cff74b971c72e91e4a578fcf97b1423bb085d3a56785a3f534531827da126"
  is: "3"
  says: swap 0x4d2cff74 is completed at the block
  for: [notes]
- id: swap-5-done
  call: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  fn: swaps(bytes32)(uint8)
  args:
  - "0x7ffe894359270a0fa80c292fb85798f9a624d93efbb26d51decb146a8d617b2e"
  is: "3"
  says: swap 0x7ffe8943 is completed at the block
  for: [notes]
- id: swap-6-done
  call: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  fn: swaps(bytes32)(uint8)
  args:
  - "0x750abae04c7c526906f6d244a4ba35c7a794bfc2da0b446332327f5c44d06791"
  is: "3"
  says: swap 0x750abae0 is completed at the block
  for: [notes]
- id: swap-7-done
  call: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  fn: swaps(bytes32)(uint8)
  args:
  - "0x71bb0b1cefcb1946079e1e89a530b3bbcfe87337528f79edee8e844d06d616b1"
  is: "3"
  says: swap 0x71bb0b1c is completed at the block
  for: [notes]
- id: swap-8-done
  call: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  fn: swaps(bytes32)(uint8)
  args:
  - "0x7b18d0621d14725f98e6d745df1df336bea36794a4a32f71745be040e04af8db"
  is: "3"
  says: swap 0x7b18d062 is completed at the block
  for: [notes]
- id: swap-9-done
  call: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  fn: swaps(bytes32)(uint8)
  args:
  - "0x4cd1da2ce6ee1a79c3e9b575f05f07e699f5a70c6a505f8fd53ab5371d894a38"
  is: "3"
  says: swap 0x4cd1da2c is completed at the block
  for: [notes]
- id: swap-10-done
  call: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  fn: swaps(bytes32)(uint8)
  args:
  - "0x469b7252e6ea70a5d055b81ed534f119cabf3431784cba423311536081d51508"
  is: "3"
  says: swap 0x469b7252 is completed at the block
  for: [notes]
- id: swap-11-done
  call: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  fn: swaps(bytes32)(uint8)
  args:
  - "0xd4cd9708a72e8ca36a4290f66300597e85bed8235227a8f1e23286e09a69d45a"
  is: "3"
  says: swap 0xd4cd9708 is completed at the block
  for: [notes]
- id: upgrade-attempt
  call: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  data: "0x3659cfe6000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: an upgradeTo call reverts; the contract has no upgrade function
  for: [justification, notes]
- id: no-upgrade-selectors
  selector: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall entry
  for: [justification, notes]
- id: no-owner
  selector: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  fn: owner()
  absent: true
  says: the code has no owner() entry
  for: [justification, notes]
- id: impl-slot
  storage: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 implementation slot is empty; the contract is not a proxy
  for: [justification, notes]
- id: late-claim
  call: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  data: "0x5cb9691600000000000000000000000032a7f12eded464047d9c6d2cefa0f3889b9c9c4d0000000000000000000000005ef94a840f9c7cab23fd78e25d5c208af8be12563e82b9c34a18ea8c3fad04bead8fa1c7b78a3dc15dfa0fae967053d6b6daa7392b2a63bece31049389caca05b0ec8fa7c018951b20092fea6fb1b8037e3e742f0000000000000000000000000000000000000000000000000000000064706bdf00000000000000000000000000000000000000000000000000000000647079ef0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003b0bcd4c2ac000577e957959bfbf8e88d7440ac5be09fe0d9ea2dfb2fce96a5b879c96f4c3a6370000000000000000000000000000000000000000000000000000000000000001"
  from: "0x5ef94a840f9c7cab23fd78e25d5c208af8be1256"
  override:
    "0xa55aa5557ec22e85804729bc6935029bb84cf16a":
      stateDiff:
        "0xa28bffe7a5ff77b855b22264bdd78746d94d06be720b3bf0e72629092a9f6cd4": "0x0000000000000000000000000000000000000000000000000000000000000002"
  reverts_with: "0x497df9d1"
  says: with its last swap (0xd4cd9708) set back to ready, its claimer's claim after timeout2 is refused TooLateToClaim
  for: [justification, notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  is: "0"
  says: the contract holds no ETH
  for: [notes]
- id: claimer-only
  source: "0xa55aa5557ec22e85804729bc6935029bb84cf16a"
  file: SwapCreator.sol
  line: 300
  has: "if (msg.sender != _swap.claimer) revert OnlySwapClaimer();"
  says: a direct claim is accepted only from the swap's claimer
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: ecrecover secret check (SwapCreator.sol:104-108, 394-396), claimer-only claim (300), relay by signed request (314-337), late claim refused 0x497df9d1, upgradeTo reverts, 0 ETH"
  claims: "e1552e2fafc4de140e7243f700dae1174a771e37a949643262e9cf84561379fa"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover secret check (SwapCreator.sol:104-108, 394-396), claimer-only claim (300), relay by signed request (314-337), late claim refused 0x497df9d1, upgradeTo reverts, 0 ETH"
  claims: "1132345e44376ac977ef72938e67e060dfb321e1370a1ef9a5835c6bc0fc0345"
- who: "siriusthemaster:reader-5441, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: the runnable checks pass; claim and refund check the revealed swap secret, so code at that address blocks them."
  claims: "1132345e44376ac977ef72938e67e060dfb321e1370a1ef9a5835c6bc0fc0345"
related: []
---

## What happens

Swaps pay out when one side reveals a secret key, checked with ecrecover. Whoever sees it first can give its address code: the claim fails, and the other side refunds and takes the swap with the secret. No amendment helps: who gave it code gains, and code, not gas, empties the answer.

## Evidence

- [The verified source](https://etherscan.io/address/0xa55aa5557ec22e85804729bc6935029bb84cf16a#code) checks each secret
  as `ecrecover(0, 27, gx, secret·gx)`, and the claim reverts when the address does not come back.
- [The deployed contract](https://etherscan.io/address/0xa55aa5557ec22e85804729bc6935029bb84cf16a) answers that a test
  secret is the key of the address its commitment names, and refuses any other address.

## Reviewer notes

### Mechanism

The same runtime design as the SwapCreator at `0x377ed3a6`, at the timeout1/timeout2 version of it:
`claim` (sent by the terms' claimer only, line 300) and `claimRelayer` (sent by anyone holding the claimer's signed relay request, lines 314-337) run `_claim`, which runs
`verifySecret(_secret, claimCommitment)`; `refund` runs it with the refund commitment. `verifySecret` calls
`mulVerify`, which computes `ecrecover(0, 27, gx, secret·gx mod n)`, the address of secret·G, and compares its low 160
bits with the commitment. The revealed secret is the private key of that address. Under EIP-7851 whoever sees the
secret before the claim lands (the owner, anyone reading the public mempool, a relayer handed a signed relay request,
the block builder, or anyone once a first claim failed on chain) gives the address `0xef0101||delegate`, and from then
on `ecrecover` returns nothing for it, so `verifySecret` reverts `InvalidSecret` for that secret forever. No claim
succeeds after `timeout2`; the owner's refund (open before `timeout1` while not ready, and after `timeout2`) pays the
deposit back, while the protocol makes the claim secret Bob's share of the Monero key, so the owner also takes the
Monero. The same holds for the owner's refund secret: the claimer can block a refund made before `timeout1` with it,
sweep the Monero, and claim after `timeout1`.

### Checks

- Block 26,660,000: not a proxy, no upgrade function, no owner; the contract holds no ETH.
- The deployed `mulVerify` answers true for a test secret against the address of that secret times G, and false for
  the same secret against a different address; the runtime code holds the generator's x.
- Found by a search of verified source: the address is in a public dataset of Etherscan-verified contracts
  (Jiashuo-Zhang/CryptoScan, created at block 17,175,108, 32 transactions and 0 ETH at its scrape). It was alive with
  the generator's x in its code at the study's snapshot block 26,438,999, so the study's generator-x scan read its
  code; no card or ruling on task #282 names it.
- Eleven swaps it opened from 2023-05-02 to 2023-05-26 each read completed at the block, and it holds no ETH.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: checked by parithosh:01a25a43-beea (#3705): its 11 swaps are completed and it holds no ETH; the question is settled.
