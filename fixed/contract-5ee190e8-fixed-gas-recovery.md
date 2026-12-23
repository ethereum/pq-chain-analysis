---
id: contract-5ee190e8-fixed-gas-recovery
format: 2
title: A 1,168-copy wallet's two-signature payout fails for good under EIP-8151
status: confirmed
severity: CRITICAL
justification: The STATICCALL to the precompile gets a fixed 3,072 gas; no proxy or upgrade path exists.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ee190e83ed4f83182da958c10582d60849486af'
  code: decompiled
  code_url: code/0x08b417379dea69621e151474a028a33ed19219a26491e1387695cf7e130d59e1.sol
  copies: 1168
  family: cb74eed3c5a8d79fc97559dd179a9eb0
  upgradeable: 'no'
value:
  usd: 9
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Sign a transfer of the 0.005 ETH to a new wallet before EIP-8151 activates; this code has no upgrade path.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x5ee190e83ed4f83182da958c10582d60849486af'
  has: 6001610c00fa
  says: the precompile is called with a fixed 3,072 gas
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x5ee190e83ed4f83182da958c10582d60849486af'
  has: 63f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb8114610098
  says: the dispatcher lists the two payouts, three owner setters and two getters
  for:
  - what
- id: owner-check
  bytecode: '0x5ee190e83ed4f83182da958c10582d60849486af'
  has: '805415811517'
  says: the first recovered signer's storage flag must be non-zero
  for:
  - evidence-2
  - what
- id: priv-check
  bytecode: '0x5ee190e83ed4f83182da958c10582d60849486af'
  has: '90506003815414158115'
  says: the second recovered signer's storage flag must equal 3
  for:
  - evidence-2
  - what
- id: execute
  bytecode: '0x5ee190e83ed4f83182da958c10582d60849486af'
  has: 6024356044356000808a61010684865af1
  says: after both recoveries, the call's destination and calldata come from the signed message, forwarding all
    remaining gas
  for:
  - evidence-2
  - what
- id: addowner
  bytecode: '0x5ee190e83ed4f83182da958c10582d60849486af'
  has: '600435600081541415303314151715'
  says: adding an owner requires the slot to be empty and the caller to be this contract
  for:
  - what
- id: rmowner
  bytecode: '0x5ee190e83ed4f83182da958c10582d60849486af'
  has: '600435600181541415303314151715'
  says: removing an owner requires the flag to be 1 and the caller to be this contract
  for:
  - what
- id: selfcall
  bytecode: '0x5ee190e83ed4f83182da958c10582d60849486af'
  has: 6024356044356000808a
  says: the call's destination is CALLDATALOAD(0x24), not a hardcoded address, so it can be set to this contract
    itself
  for:
  - what
- id: no-proxy
  storage: '0x5ee190e83ed4f83182da958c10582d60849486af'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: o1
  storage: '0x5ee190e83ed4f83182da958c10582d60849486af'
  slot: '0x000000000000000000000000bb387ebbae5bcd99093351e8a353d486b0d56896'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0xbb387ebb… is a stored key
  for:
  - action
  - whose
- id: o2
  storage: '0x5ee190e83ed4f83182da958c10582d60849486af'
  slot: '0x0000000000000000000000009597b7bbb1ec8f735226c2dd7da46aad5a556303'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x9597b7bb… is a stored key
  for:
  - action
  - whose
- id: c1
  code: '0xbb387ebbae5bcd99093351e8a353d486b0d56896'
  is: empty
  says: key 1 has no code
  for:
  - action
- id: c2
  code: '0x9597b7bbb1ec8f735226c2dd7da46aad5a556303'
  is: empty
  says: key 2 has no code
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5ee190e83ed4f83182da958c10582d60849486af'
  is: '5000000000000000'
  says: the wallet holds 0.005 ETH
  for:
  - action
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-5ee190e8-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified wallet (1,168 copies; the card is this address''s 0.005 ETH): payouts need two ECDSA
    recoveries (an owner and a flag-3 co-signer) through a STATICCALL fixed at 3,072 gas, and its key-rotation setters
    run only through a self-call that needs the same recovery, so nothing survives activation. Re-rated HIGH to
    CRITICAL by the PQ-14 rule. The refuter asked for the action (the two keys sign the ETH out before activation)
    and whose (users); the author added both and a second refuter round agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0xc8: STATICCALL(3072, 0x01), then INVALID when it fails; 3,072 is below 3,200; no DELEGATECALL; node checks hold"
  claims: "decf6234ee782ac6e68c8212c6b55051bf546c103671ba77c66bca43a82ba25f"
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: The payout sender can warm the owner and privileged co-signer in the access list. Both 3,072-gas calls then cover 3,000 gas, including for a signed key change."
related: []
---

## What happens

A copy of a 1,168-wallet family: an owner and a privileged co-signer must each sign a payout. Both go through a STATICCALL given a fixed 3,072 gas, so every recovery fails and no payout runs. The owner setters run only through that same gated call, so a key cannot be rotated either.

## Evidence

- [Runtime bytecode](https://etherscan.io/address/0x5ee190e83ed4f83182da958c10582d60849486af#code) gives the ecrecover precompile a fixed 3,072 gas at a STATICCALL.
- [0x9d55b53f](https://etherscan.io/address/0x5ee190e83ed4f83182da958c10582d60849486af#code) checks one recovered address against any owner flag and a second against flag 3, then calls the signed destination.

## Reviewer notes

### Mechanism

Unverified code (heimdall decompile, checked against the raw runtime bytes). The dispatcher has 7 selectors: two payouts (0xf063042d, 0x9d55b53f), three owner-management setters (0x7065cb48 add, 0x173825d9 remove, 0x7fb372b0 move the privileged flag) and two getters (0x2f54bf6e isOwner, 0xc19d93fb a nonce). 0x9d55b53f recovers one signature and requires the signer's storage slot (keyed by the raw address, not a keccak mapping) to be non-zero, recovers a second and requires that signer's slot to equal 3 (the privileged co-signer), then calls the destination and calldata named in the signed message, forwarding all remaining gas (GAS, CALL at offset 0x2a6). Both recoveries run through the same STATICCALL(gas=0x0c00=3072, to=0x01) at byte offset 195. Under EIP-8151 a recovery needs at least 3,200 gas, so the call always fails and 0x9d55b53f (and the token-style 0xf063042d, gated the same way) never complete. The three setters each require msg.sender == address(this); the only way to reach them is for the owner and the flag-3 co-signer to jointly sign a message whose destination is this contract itself and whose data matches a setter selector, which still has to pass through the same broken recovery. So once the gas price changes, neither a payout nor an owner rotation can go through.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,168 addresses run this code.
- Ruled out: a second signature-check site: the STATICCALL to the precompile with gas 0x0c00 occurs exactly once in the runtime code (1,041 bytes total).
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty.
- Ruled out: an owner-rotation path independent of the broken recovery: the setters only run with msg.sender == this, reachable only by signing a payout that targets this contract itself, gated by the same STATICCALL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
