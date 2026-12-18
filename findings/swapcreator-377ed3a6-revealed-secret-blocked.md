---
id: swapcreator-377ed3a6-revealed-secret-blocked
format: 2
title: Whoever sees a revealed swap secret can block the claim for good
status: candidate
severity: CRITICAL
justification: A blocked claim lets the other side refund and also take the swapped funds; the contract cannot be changed.
category: voided-by-migration
pattern: PQ-35
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x377ed3a60007048df00135637521170628de89e5"
  name: "SwapCreator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x377ed3a60007048df00135637521170628de89e5#code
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
action: Stop new swaps on this contract before EIP-8151 activates, and check claim and refund secrets without ecrecover in a new one.
evidence_level: source
checks:
- id: mulverify
  source: "0x377ed3a60007048df00135637521170628de89e5"
  file: Secp256k1.sol
  lines: [16, 19]
  has: "address qRes = ecrecover(0, 27, bytes32(gx), bytes32(mulmod(scalar, gx, m)));"
  says: a secret is checked by computing the address of secret times G with ecrecover and comparing it with the commitment
  for: [what, evidence-1, justification]
- id: claim-checks-secret
  source: "0x377ed3a60007048df00135637521170628de89e5"
  file: SwapCreator.sol
  lines: [291, 301]
  has: "verifySecret(_secret, _swap.claimCommitment);"
  says: a claim reveals the claimer's secret and is accepted only if it matches the claim commitment
  for: [what, evidence-1]
- id: verify-reverts
  source: "0x377ed3a60007048df00135637521170628de89e5"
  file: SwapCreator.sol
  lines: [330, 332]
  has: "if (!mulVerify(uint256(_secret), uint256(_hashedPubkey))) revert InvalidSecret();"
  says: a secret whose address ecrecover does not return makes the claim or refund revert
  for: [what, justification]
- id: claim-deadline
  source: "0x377ed3a60007048df00135637521170628de89e5"
  file: SwapCreator.sol
  lines: [296, 297]
  has: "if (block.timestamp >= _swap.timeout2) revert TooLateToClaim();"
  says: after the second timeout nobody can claim
  for: [what, justification]
- id: refund-checks-secret
  source: "0x377ed3a60007048df00135637521170628de89e5"
  file: SwapCreator.sol
  lines: [307, 324]
  has: "verifySecret(_secret, _swap.refundCommitment);"
  says: the owner's refund reveals the owner's secret, is open again after the second timeout, and pays the owner
  for: [what, justification, notes]
- id: relayer-gets-secret
  source: "0x377ed3a60007048df00135637521170628de89e5"
  file: SwapCreator.sol
  lines: [250, 273]
  has: "_claim(_relaySwap.swap, _secret);"
  says: a relayed claim carries the claimer's secret, so the relayer holds it before the claim lands
  for: [notes]
- id: protocol
  ref: "https://github.com/AthanorLabs/atomic-swap/blob/bd1e502cec0bf89efb88ddaeebdbc7a75f87f0ae/docs/protocol.md#L22-L38"
  says: the claim secret is Bob's share of the Monero key, and claim and refund windows are kept apart against front-running
  for: [what, justification, notes]
- id: real-claim
  tx: "0x52c0cda4cd14f1f2fee2fd9ed8eba4662d2395f03e0beea59cb00d7979268677"
  to: "0x377ed3a60007048df00135637521170628de89e5"
  ok: true
  says: a real claim of 2026-10-16 revealed its secret and was paid
  for: [evidence-2]
- id: secret-is-key
  call: "0x377ed3a60007048df00135637521170628de89e5"
  fn: mulVerify(uint256,uint256)(bool)
  args:
  - "0x07313c4bd55d94e10e2bfd4308941f38c43498ca45845dda76f0b6c0a00603e4"
  - "0xa037e53ab07b3e4f35073078c94cd68e0fc7c861b9a4336acdf67c7fc4296c0b"
  is: true
  says: the secret that claim revealed is the private key of 0xc94cd68e, the address its commitment names
  for: [evidence-2, what]
- id: key-address-empty
  code: "0xc94cd68e0fc7c861b9a4336acdf67c7fc4296c0b"
  is: empty
  says: that address holds no code, so whoever has the secret can still give it a delegation
  for: [notes, evidence-2]
- id: replay-today
  replay: "0x52c0cda4cd14f1f2fee2fd9ed8eba4662d2395f03e0beea59cb00d7979268677"
  run: today
  ok: true
  says: the real claim succeeds when replayed as it was
  for: [notes]
- id: replay-eip8151
  replay: "0x52c0cda4cd14f1f2fee2fd9ed8eba4662d2395f03e0beea59cb00d7979268677"
  run: eip8151
  ok: true
  says: under EIP-8151 with no code at the secret's address the claim still succeeds
  for: [notes]
- id: replay-signer-code
  replay: "0x52c0cda4cd14f1f2fee2fd9ed8eba4662d2395f03e0beea59cb00d7979268677"
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with code at the address of the revealed secret the claim reverts
  for: [notes]
- id: replay-signer-delegated
  replay: "0x52c0cda4cd14f1f2fee2fd9ed8eba4662d2395f03e0beea59cb00d7979268677"
  run: eip8151_signer_delegated
  ok: true
  says: with a 7702 delegation there instead, the claim succeeds
  for: [notes]
- id: no-upgrade
  selector: "0x377ed3a60007048df00135637521170628de89e5"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for: [justification, action]
- id: no-proxy
  storage: "0x377ed3a60007048df00135637521170628de89e5"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [justification, action]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims settled: mulVerify checks secrets with ecrecover (16-19), verifySecret reverts InvalidSecret (330-332), the real claim revealed the secret, and no upgrade or proxy exists"
  claims: "11a10b2f39774082e9e69b8b0f7c073be53b6a38f2573b64b12dc5f072ac6a76"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Kept claims rest on running checks (ecrecover use, the real claim, the key's empty address, no upgrade path); sentences only an unrecorded replay proves are now Questions, so a candidate."
  claims: "d7810a5371509368600566384ea7665533e831dd6e3a8acc3a285777f70792f1"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The secret is checked as a key through ecrecover against a committed address (the generator and key checks); whoever gives that address code first gains from the failed reveal and will not vouch, and the empty answer comes from code, not gas. The rating is unchanged."
  claims: "ab47438e6b00c656c8164d3c12914b91d03c291f63631aa245a5a1860cd1af04"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is settled: mulVerify checks the revealed secret with ecrecover (Secp256k1.sol:17), the real claim's secret maps to the empty commitment address, and no upgrade path or duplicate exists."
  claims: "377446ebdbd70d9739448c84580a6dc8234b806fa86bb29612d09859a59beb98"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: verifySecret reverts when ecrecover returns nothing, the real claim paid and revealed the key of the empty address 0xc94cd68e, and no upgrade, proxy or second claim path exists."
  claims: "46e4d70c962d8991a9e904eb4568324e85986c2347386bbcb19794e217f278e8"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: mulVerify checks the revealed secret with ecrecover against the commitment, the real claim paid and its key's address is empty, with no exit but claim and refund."
  claims: "d7810a5371509368600566384ea7665533e831dd6e3a8acc3a285777f70792f1"
related: []
---

## What happens

Swaps pay out when one side reveals a secret key, checked with ecrecover. Whoever sees it first can give its address code: the claim fails, and the other side refunds and takes the swap with the secret. No amendment helps: who gave it code gains, and code, not gas, empties the answer.

## Evidence

- [The verified source](https://etherscan.io/address/0x377ed3a60007048df00135637521170628de89e5#code) checks each secret as
  `ecrecover(0, 27, gx, secret·gx)`, and the claim reverts when the address does not come back.
- [A real claim](https://etherscan.io/tx/0x52c0cda4cd14f1f2fee2fd9ed8eba4662d2395f03e0beea59cb00d7979268677) revealed a
  key whose address holds no code.

## Reviewer notes

### Mechanism

`claim` and `claimRelayer` call `_claim`, which runs `verifySecret(_secret, claimCommitment)`; `refund` runs it with
the refund commitment. `verifySecret` calls `mulVerify`, which computes `ecrecover(0, 27, gx, secret·gx mod n)`, the
address of secret·G, and compares it with the commitment's low 160 bits. The revealed secret is the private key of
that address. Under EIP-7851 its holder gives the address `0xef0101||delegate` with one EIP-7702 authorization signed
with the secret and one call that runs `SETSELFDELEGATE`; the write lands at the end of that transaction, and from
then on EIP-8151's `ecrecover` returns nothing for it, so `verifySecret` reverts `InvalidSecret` for that secret
forever. Who learns the claim secret before the claim lands: the owner (Alice) and anyone reading the public mempool,
a relayer handed a signed relay request (it carries the secret), the block builder, or anyone once a first claim
failed on chain. Put first, the blocking transaction makes the claim revert; no claim succeeds after `timeout2`, and
`refund` (open to the owner after `timeout2`) pays the owner back, while the protocol makes the claim secret Bob's
share of the Monero spend key, so the owner also takes the Monero. The same holds for the owner's refund secret: Bob
can block a refund made before `timeout1` with it, sweep the Monero, and claim after `timeout1`. The protocol keeps
claim and refund windows apart precisely so that a secret seen in the mempool cannot be raced
(`docs/protocol.md`, line 31); blocking the check needs no race.

### Checks

- Block 26,588,000: no proxy slot, no upgrade function, no owner; the contract holds nothing between swaps.
- Activity: 13 transactions in the 90 days to the block (Blockscout's list of transactions to the address), five
  swaps, the last on 2026-11-29; first use June 2023.
- `mulVerify(secret, commitment)` returns true for the secrets of the claims of 2026-10-16 and 2026-11-29.

### Questions

- Rests on replays of tx 0x52c0cda4cd14f1f2fee2fd9ed8eba4662d2395f03e0beea59cb00d7979268677, which the published record lacks: that the claim, replayed, succeeds today and under EIP-8151, reverts with ordinary code or `0xef0101` at the secret's address, and succeeds with `0xef0100` there. The claims of 2026-10-15, 2026-10-10, 2026-10-09 and 2026-11-29, said to behave the same with 300,000 more gas, have no published run either.

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #282).
- 2026-12-09: confirmed for #669 by a reader other than the finder (parithosh:01a25b38-79e8, Zhipu (GLM)); the
- 2026-12-18: rewritten for the amended EIP-8151.
  mempool question settled: it decides how easily a secret is seen early, not whether the check can be blocked.
- 2026-12-13: claims resting on unrecorded replays moved to Questions (#2320)
