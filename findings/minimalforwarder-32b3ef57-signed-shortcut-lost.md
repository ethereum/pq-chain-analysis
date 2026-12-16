---
id: minimalforwarder-32b3ef57-signed-shortcut-lost
format: 2
title: MinimalForwarder relay stops for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed relay is lost: the user can still call the target directly, so nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32b3ef579fef906ca142f53480589e2ed9aa18dd'
  name: MinimalForwarder
  code: verified
  code_url: https://etherscan.io/address/0x32b3ef579fef906ca142f53480589e2ed9aa18dd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to call the target directly once their account takes real code; the relayed path stops working
  for them.
evidence_level: source
checks:
- id: verify
  source: '0x32b3ef579fef906ca142f53480589e2ed9aa18dd'
  file: '@openzeppelin/contracts/metatx/MinimalForwarder.sol'
  lines:
  - 35
  - 40
  has: return _nonces[req.from] == req.nonce && signer == req.from;
  says: verify recovers the signer with ECDSA and requires it to equal the request's from and the nonce to match
  for:
  - evidence-1
  - what
- id: execute
  source: '0x32b3ef579fef906ca142f53480589e2ed9aa18dd'
  file: '@openzeppelin/contracts/metatx/MinimalForwarder.sol'
  lines:
  - 42
  - 52
  has: 'req.to.call{gas: req.gas, value: req.value}( abi.encodePacked(req.data, req.from) );'
  says: execute requires verify, bumps the nonce and calls the target with the request's data and value
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x32b3ef579fef906ca142f53480589e2ed9aa18dd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is checked with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x32b3ef579fef906ca142f53480589e2ed9aa18dd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 176
  has: if (signer == address(0))
  says: a zero address from ecrecover is returned as InvalidSignature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revert
  source: '0x32b3ef579fef906ca142f53480589e2ed9aa18dd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with ECDSA: invalid signature when no signer is recovered'
  for:
  - evidence-3
  - what
- id: emptycall
  call: '0x32b3ef579fef906ca142f53480589e2ed9aa18dd'
  fn: verify((address,address,uint256,uint256,uint256,bytes),bytes)(bool)
  args:
  - - '0x0000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000002'
    - 0
    - 0
    - 0
    - 0x
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  reverts_with: 'ECDSA: invalid signature'
  says: a zeroed signature, whose recovery returns no address, makes verify revert
  for:
  - evidence-3
  - what
- id: n1271
  bytecode: '0x32b3ef579fef906ca142f53480589e2ed9aa18dd'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is not in the runtime code
  for:
  - notes
- id: erc2771
  source: '0x32b3ef579fef906ca142f53480589e2ed9aa18dd'
  file: '@openzeppelin/contracts/metatx/MinimalForwarder.sol'
  line: 10
  has: Simple minimal forwarder to be used together with an ERC2771 compatible contract
  says: the contract is a minimal forwarder for ERC2771-compatible targets
  for:
  - action
  - justification
  - what
- id: noproxy
  storage: '0x32b3ef579fef906ca142f53480589e2ed9aa18dd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: gasall
  bytecode: '0x32b3ef579fef906ca142f53480589e2ed9aa18dd'
  has: 5afa
  says: the call to the precompile is preceded by GAS, so it forwards all remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-32b3ef57, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MinimalForwarder at 0x32b3ef579fef906ca142f53480589e2ed9aa18dd relays EIP-712 ECDSA-signed requests
    only when the recovered signer equals req.from; ECDSA.recover calls ecrecover and a zero recovery reverts, and
    no ERC-1271 selector is present. Under EIP-8151 an account with real code loses only this relayed path while
    the direct call to the target stays open, so this is INFORMATIONAL PQ-19 (liveness). The address is not a proxy,
    has no copies, holds /bin/bash and had 0 transactions in 90 days. Refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: verify recovers with ECDSA and requires signer == req.from and nonce match, execute calls the target, a zero recovery reverts, and no ERC-1271 selector exists; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "935fda952f914129823024d5861c5691841b950e6ff4284dd4383fadaf4e131b"
related: []
---

## What happens

MinimalForwarder relays a user's ECDSA-signed request, calling the target with its data and value. Under EIP-8151 an account with real code recovers to no address, so verify reverts and relayed calls fail. The user can still call the target directly.

## Evidence

- The [verified source](https://etherscan.io/address/0x32b3ef579fef906ca142f53480589e2ed9aa18dd#code) recovers the signer with ECDSA and requires it to equal the request's `from` and the nonce to match (lines 35-40).
- `execute` requires that check, increments the nonce and calls the target with the request's data and value ([source](https://etherscan.io/address/0x32b3ef579fef906ca142f53480589e2ed9aa18dd#code), lines 42-52).
- When recovery returns no address, `verify` reverts with `ECDSA: invalid signature` ([contract](https://etherscan.io/address/0x32b3ef579fef906ca142f53480589e2ed9aa18dd#code)).

## Reviewer notes

### Mechanism

`verify` (MinimalForwarder.sol, lines 35-40) hashes the ForwardRequest as EIP-712 typed data, recovers the signer with `ECDSA.recover` and returns true only when `_nonces[req.from] == req.nonce` and `signer == req.from`. `ECDSA.recover` calls `tryRecover`, which calls the `ecrecover` precompile (ECDSA.sol line 173); when it returns the zero address, `tryRecover` returns `InvalidSignature` and `recover` reverts with `ECDSA: invalid signature` (lines 173-176 and 26-27). `execute` (lines 42-52) requires `verify`, increments the nonce and calls `req.to` with `req.gas`, `req.value` and `abi.encodePacked(req.data, req.from)`. There is no ERC-1271 path. Under EIP-8151 the precompile returns no address for an account with real code, so that user's `verify` reverts and `execute` fails; the same call to `req.to` can be sent by the user directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no `isValidSignature` selector (0x1626ba7e) in the 5,396-byte runtime code, and `verify` only calls `ECDSA.recover`; a signer with real code has no other signature path here.
- Ruled out: Fixed gas: no fixed amount is given to the precompile; `ecrecover` is Solidity's builtin call (ECDSA.sol line 173) and forwards all gas, while `req.gas` caps only the call to `req.to` (execute, line 50). The dossier has no replay or transaction that fails under EIP-8151 alone.
- Ruled out: Signature re-checked later: `verify` and the call it authorises happen in the same `execute` call (line 47).
- Ruled out: Unused implementation: the address is not a proxy (EIP-1967 implementation slot is 0) and no other address runs this code (copies 1); it is usable directly.
- Ruled out: State at block 26,438,999: 5,396 bytes of code; the header reads $0 held and 0 transactions in the 90 days to the block; the dossier has no scan, signer or use leads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
