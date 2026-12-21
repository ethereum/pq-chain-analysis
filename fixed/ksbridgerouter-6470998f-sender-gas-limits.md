---
id: ksbridgerouter-6470998f-sender-gas-limits
format: 2
title: Swap-and-bridge calls sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real call fails under EIP-8151 at the gas its sender gave; the code passes all gas, so the fix
  rests on more gas.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6470998fc57f74682ebde0739119608c37a6cdc0'
  name: KSBridgeRouter
  code: verified
  code_url: https://etherscan.io/address/0x6470998fc57f74682ebde0739119608c37a6cdc0#code
  copies: 2
  family: ff6ffc744b6ff29881c26916bd8a9c3b
  admin: '0x69694c738fe96c41ecce3588fa5759d717cf9cc6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 91
impact: liveness
action: Tell wallets and integrators to re-estimate gas limits for swap-and-bridge calls through this router under
  EIP-8151.
evidence_level: executed
checks:
- id: recover
  source: '0x6470998fc57f74682ebde0739119608c37a6cdc0'
  file: src/KSBridgeRouter.sol
  line: 169
  has: _checkRole(SIGNER_ROLE, ECDSA.recover(hash, signature));
  says: ksExecute recovers the payload's signer and accepts only a holder of the signing role
  for:
  - evidence-1
  - justification
  - what
- id: hub
  source: '0x6470998fc57f74682ebde0739119608c37a6cdc0'
  file: src/KSBridgeRouter.sol
  line: 63
  has: Called by the allowance hub to swap and then bridge the tokens.
  says: the verified source says the allowance hub calls this function
  for:
  - what
- id: ecdsa
  source: '0x6470998fc57f74682ebde0739119608c37a6cdc0'
  file: lib/ks-common-sc/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover builtin, which forwards all remaining gas
  for:
  - evidence-3
  - what
- id: allgas
  bytecode: '0x6470998fc57f74682ebde0739119608c37a6cdc0'
  has: 82805260015afa
  says: the call to the recovery precompile is PUSH1 0x01 GAS STATICCALL, so no gas amount is fixed
  for:
  - action
  - evidence-3
  - justification
  - what
- id: role
  call: '0x6470998fc57f74682ebde0739119608c37a6cdc0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x631cf2487c312cf0659f9b6b93ec93dffefbf83e'
  is: true
  says: the account the cited transaction's signature recovers holds the signing role at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x631cf2487c312cf0659f9b6b93ec93dffefbf83e'
  is: empty
  says: the signing account has no code, so EIP-8151 still returns it and only the price changes
  for:
  - notes
- id: paused
  call: '0x6470998fc57f74682ebde0739119608c37a6cdc0'
  fn: paused()(bool)
  is: false
  says: the router is not paused at the block, so its swap-and-bridge call runs
  for:
  - notes
- id: tx
  tx: '0xfb207b5831e03dcbac39ffd0f35acc524ff0990cf304fc43540cf34a5364af63'
  to: '0x455c51505e90819abdc691b98aee6a11ed41d618'
  ok: true
  says: the transaction was sent to the allowance hub and succeeded
  for:
  - evidence-2
  - what
- id: today
  replay: '0xfb207b5831e03dcbac39ffd0f35acc524ff0990cf304fc43540cf34a5364af63'
  run: today
  ok: true
  says: replayed as it was sent, the transaction succeeds as in its receipt
  for:
  - evidence-2
  - what
- id: tight
  replay: '0xfb207b5831e03dcbac39ffd0f35acc524ff0990cf304fc43540cf34a5364af63'
  run: eip8151
  ok: false
  says: replayed under EIP-8151 with the same gas limit, the transaction fails
  for:
  - action
  - evidence-2
  - justification
  - what
- id: other-replay
  replay: '0xe588336d0a0d64cb07b2a051470957696dde4dcdcdd84ffa835f907cb8395935'
  run: eip8151
  ok: true
  says: the family's other real transaction has room and still succeeds under EIP-8151
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6470998f, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Kept LOW, PQ-18 (breaks at activation), a candidate because no eip8151_more_gas run exists, so the
    card gives no gas figure. The cited transaction calls the allowance hub, which checks nothing, and one generic
    call to this router''s ksExecute, whose ECDSA recovery of a SIGNER_ROLE holder is the only signature check there;
    the code forwards all gas. The receipt''s 252,229 looks loose but a parent-block bisection needs 279,546 against
    the 280,442 limit (896 spare), under one cold recovery''s 3,100 increase; the refuter re-ran the bisection.
    The KyberSwap executor''s second recovery is named in ruled_out; more gas covers both. Refuter agreed; no corrections.
    Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the router's own ECDSA recovery of a SIGNER_ROLE holder is the only signature check on the path; the cited transaction succeeds today and its dossier replay fails under EIP-8151 at the 280,442 limit; the code forwards all gas"
  claims: "ae3da9a04684837c12607121b10dbcdd6cdcf764d2540aedb7367f73135235c0"
related: []
---

## What happens

KSBridgeRouter swaps and bridges for an allowance hub only on a signature from a holder of its signing role. A real swap-and-bridge transaction that succeeded today fails under EIP-8151 with the gas its sender gave. The check gives the recovery all remaining gas, so the sender's limit decides.

## Evidence

- [The signature check](https://etherscan.io/address/0x6470998fc57f74682ebde0739119608c37a6cdc0#code) recovers the signer with ECDSA and accepts only a holder of the signing role.
- [This swap-and-bridge transaction](https://etherscan.io/tx/0xfb207b5831e03dcbac39ffd0f35acc524ff0990cf304fc43540cf34a5364af63) succeeded today and fails replayed under EIP-8151 at the same limit.
- [The recovery](https://etherscan.io/address/0x6470998fc57f74682ebde0739119608c37a6cdc0#code) is the ecrecover precompile given all remaining gas, so no amount is fixed.

## Reviewer notes

### Mechanism

ksExecute (src/KSBridgeRouter.sol line 66) is called from the allowance hub's generic call and verifies the payload first: _verifySignature (lines 164-170) hashes the chain id, this address, msg.sender and the params and calls _checkRole(SIGNER_ROLE, ECDSA.recover(hash, signature)) at line 169. ECDSA.recover (ECDSA.sol line 190) is the ecrecover builtin, a STATICCALL to 0x01 given all remaining gas (bytecode 82805260015afa), so the contract fixes no gas amount. Transaction 0xfb207b58... (block 26,398,285) calls the hub's permitTransferAndExecute with empty permit arrays and one generic call to this router's ksExecute, so the router's recovery of 0x631cf2... (a SIGNER_ROLE holder with no code) is the only check in the hub and router. At the parent block 26,398,284 the same call succeeds with 279,600 gas and fails at 279,500, so the 280,442 limit leaves about 900 gas, below one cold recovery's 3,100 increase. The swap route's own 65-byte signature is checked by KyberSwap's aggregation executor, a second increase that is not this contract's. Replayed under EIP-8151 the transaction fails using 277,264 of 280,442 gas, 3,178 unused, the 1/64 pattern of an inner call out of gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the precompile call is PUSH1 0x01 GAS STATICCALL (82805260015afa), so the recovery gets all remaining gas.
- Ruled out: code at the recovered signer: 0x631cf2487c312cf0659f9b6b93ec93dffefbf83e has no code and holds SIGNER_ROLE, so EIP-8151 still returns it and only the price changes.
- Ruled out: a paused path: paused() is false.
- Ruled out: the allowance hub as the failing contract: the transaction's hub call carries no permits and one generic call to this router, so the hub checks no signature.
- Ruled out: a second recovery: the swap route's 65-byte signature is checked by KyberSwap's aggregation executor (0x8f10b468...), and the family's other replay uses 6,200 more gas under EIP-8151, two cold recoveries' worth; the measured margin (about 900 gas) is below one cold recovery's 3,100 increase, so this contract's own check alone accounts for the failure.
- Ruled out: a separate migration notice: the signer is a role holder that grantRole can replace, its own card on this address.
- Ruled out: copies: 2 addresses run this code; this card is this address's own.

### Questions

- No replay of 0xfb207b5831e03dcbac39ffd0f35acc524ff0990cf304fc43540cf34a5364af63 with more gas is recorded (run eip8151_more_gas), so that a higher limit makes it succeed rests on the code giving the recovery all remaining gas; a run with more gas would settle it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
