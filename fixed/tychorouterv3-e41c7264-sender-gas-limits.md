---
id: tychorouterv3-e41c7264-sender-gas-limits
format: 2
title: Tight-gas swaps through this router fail once signature checks cost more
status: candidate
severity: LOW
justification: A swap sent with no gas margin runs out under the new price; its sender fixes it by giving more gas.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe41c726421007e133a59365432fe886a73b45126'
  name: TychoRouterV3
  code: verified
  code_url: https://etherscan.io/address/0xe41c726421007e133a59365432fe886a73b45126#code
  copies: 1
value:
  usd: 52
  basis: held
activity:
  txs_90d: 762
impact: liveness
action: Tell wallets and integrators to re-estimate gas limits for swaps through this router under EIP-8151 before
  the fork.
evidence_level: executed
checks:
- id: fee-optional
  source: '0xe41c726421007e133a59365432fe886a73b45126'
  file: src/TychoRouterV3.sol
  line: 1438
  has: if (p.clientFeeReceiver == address(0)) {
  says: no signature is checked when no client fee receiver is set
  for:
  - what
- id: ecdsa
  source: '0xe41c726421007e133a59365432fe886a73b45126'
  file: src/TychoRouterV3.sol
  line: 1473
  has: ECDSA.tryRecoverCalldata(digest, p.clientSignature);
  says: the client fee signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xe41c726421007e133a59365432fe886a73b45126'
  file: src/TychoRouterV3.sol
  line: 1476
  has: '&& recovered == p.clientFeeReceiver'
  says: the recovered address must be the client fee receiver
  for:
  - evidence-1
- id: erc1271
  source: '0xe41c726421007e133a59365432fe886a73b45126'
  file: src/TychoRouterV3.sol
  line: 1481
  has: if (!SignatureChecker.isValidERC1271SignatureNowCalldata(
  says: when ECDSA does not match, the fee receiver is asked through ERC-1271
  for:
  - evidence-1
- id: permit2-call
  source: '0xe41c726421007e133a59365432fe886a73b45126'
  file: src/TychoRouterV3.sol
  line: 540
  has: permit2.permit(msg.sender, permitSingle, signature);
  says: sequentialSwapPermit2 has Permit2 check the sender's permit signature
  for:
  - what
- id: forward-all
  source: '0xe41c726421007e133a59365432fe886a73b45126'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, which forwards all remaining gas
  for:
  - action
  - justification
- id: tx
  tx: '0xba1598fcd39d8a7416b701d2342ff35e1bd34ddd9b1dd2c9171796d268f2903b'
  to: '0x0d96c02b9839af4616cdb3baa3f9a30c799a73d9'
  ok: true
  says: the swap was sent by an account to itself and succeeded
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0xba1598fcd39d8a7416b701d2342ff35e1bd34ddd9b1dd2c9171796d268f2903b'
  run: today
  ok: true
  says: replayed as it was sent, the transaction succeeds
  for:
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0xba1598fcd39d8a7416b701d2342ff35e1bd34ddd9b1dd2c9171796d268f2903b'
  run: eip8151
  ok: false
  says: replayed under EIP-8151 with the same gas limit, the transaction reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fees-log
  logs: '0xe41c726421007e133a59365432fe886a73b45126'
  topic: '0x90d361ec764fa5642d6f3c5dc38434ac048b8ece7df64dcfa2331ea2114f4480'
  from: 26435938
  to: 26435938
  has: 767c98a730e584bcaa9e2f1bd6d125880cd1b8f4
  says: in that block the router paid a client fee to the fee receiver whose signature it recovered
  for:
  - evidence-2
- id: permit-log
  logs: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  topic: '0xc6a377bfc4eb120024a8ac08eef205be16b817020812c73223e81d1bdb9708ec'
  topics:
  - '0x0000000000000000000000000d96c02b9839af4616cdb3baa3f9a30c799a73d9'
  from: 26435938
  to: 26435938
  min: 1
  says: Permit2 accepted a permit of the sender in that block
  for:
  - notes
- id: sender-code
  code: '0x0d96c02b9839af4616cdb3baa3f9a30c799a73d9'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the sender's account holds an EIP-7702 delegation
  for:
  - notes
- id: not-paused
  call: '0xe41c726421007e133a59365432fe886a73b45126'
  fn: paused()(bool)
  is: false
  says: swaps are not paused at the block
  for:
  - notes
- id: vault-paused
  call: '0xe41c726421007e133a59365432fe886a73b45126'
  fn: vaultPaused()(bool)
  is: true
  says: the vault functions are paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e41c7264, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Tycho RouterV3: a real Permit2 swap that succeeds today reverts under EIP-8151 at its sender''s gas
    limit (311,479 of 315,326 used, the 1/64 pattern of an inner call out of gas); the router fixes no gas amount,
    and the fee signer and the 7702 sender still recover. LOW PQ-18, kept a candidate (no eip8151_more_gas replay).
    Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the replay-8151 run in the study's dossier reverts with the sender's limit; ECDSA.sol:190 forwards all gas, so the limit, not code, is short"
  claims: "216527d375818768469ddd70899c955c22e5c6b556fe77994390bb818f7151f3"
related: []
---

## What happens

The router checks a client fee signature with ECDSA when a fee receiver is set, and its Permit2 swaps also have Permit2 check the sender's signature. A real swap that succeeds today reverts under EIP-8151 with the gas its sender gave.

## Evidence

- [_verifyClientSignature](https://etherscan.io/address/0xe41c726421007e133a59365432fe886a73b45126#code) recovers the fee receiver's signature with ECDSA, then asks ERC-1271.
- [A real swap](https://etherscan.io/tx/0xba1598fcd39d8a7416b701d2342ff35e1bd34ddd9b1dd2c9171796d268f2903b) that succeeded reverts when replayed under EIP-8151 with the same gas limit.

## Reviewer notes

### Mechanism

sequentialSwapPermit2 (TychoRouterV3.sol 516-545) calls _verifyClientSignature (1428-1486): with a fee receiver set, it builds an EIP-712 digest, recovers it with OpenZeppelin ECDSA.tryRecoverCalldata (Solidity ecrecover, all remaining gas forwarded) and accepts if it equals clientFeeReceiver; otherwise it asks the receiver through ERC-1271. It then calls permit2.permit(msg.sender, ...). In the replayed transaction the sender 0x0d96...73d9, an account with an EIP-7702 delegation, sends to itself a batch: an approve to Permit2, then sequentialSwapPermit2 on this router. Permit2 logged the permit for that sender and the router logged fees paid to 0x767c...f8b4, the recovered fee receiver. Inside the router call there are two recoveries: the router's own of the fee receiver, and the one Permit2 reaches through the sender's delegated code. Under EIP-8151 each costs more; the replay used 311,479 gas and reverted, against 297,700 used today. Nothing in this router fixes a gas amount, so the failure comes from the limit the sender's wallet chose.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the recovery is Solidity's ecrecover through OpenZeppelin ECDSA, which forwards all remaining gas (ECDSA.sol line 190).
- Ruled out: A migration notice for the fee receiver: if its account takes real code, ECDSA fails and the router asks it through ERC-1271 (TychoRouterV3.sol line 1481); an EIP-7702 delegation keeps recovering.
- Ruled out: A paused path: paused() is false at the block, so swaps run; vaultPaused() is true, which stops only the vault functions, not the Permit2 swap that fails.
- Ruled out: Whether the card belongs to the sender's account instead: the transaction goes to the sender's own address, an EOA with an EIP-7702 delegation, whose batch only forwards to this router; both extra recoveries happen inside the router's call. The reader may weigh this.
- Ruled out: Copies: the dossier lists no other address running this code.

### Questions

- The dossier has no eip8151_more_gas replay of 0xba1598fc...903b, so that more gas makes this swap succeed under EIP-8151 rests on the code forwarding all gas to the recovery; how much more it needs is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
