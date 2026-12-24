---
id: contract-a774431e-7702-own-key-only
format: 2
title: This account's own key stops counting if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-12-20
block: 26671451
contract:
  address: '0xa774431ee28ae99a8daa6b01dd762612c075c7b0'
  code: bytecode
  code_url: https://etherscan.io/address/0xa774431ee28ae99a8daa6b01dd762612c075c7b0#code
  copies: 5
  family: '0xd4404d65ed0563a7ccb3a149b9c392baf480b0fe9315a9ef754e0e53cfd517d8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xa774431ee28ae99a8daa6b01dd762612c075c7b0'
  is: delegation
  target: '0x00f8ecddb8441a37dd3b7bc2f88973242d020a49'
  bytes: 23
  says: the account's code is a 23-byte EIP-7702 delegation to 0x00f8ecddb8441a37dd3b7bc2f88973242d020a49
  for:
  - action
  - evidence-2
  - justification
  - what
- id: logic
  code: '0x00f8ecddb8441a37dd3b7bc2f88973242d020a49'
  is: contract
  bytes: 6756
  says: the delegate's code is 6,756 bytes of unverified logic
  for:
  - evidence-1
  - justification
  - what
- id: selexec
  selector: '0x00f8ecddb8441a37dd3b7bc2f88973242d020a49'
  fn: execute((address,uint256,bytes)[],uint256,uint256,bytes)
  says: the delegate exposes execute(calls, nonce, deadline, signature) as 0x74b506ec
  for:
  - evidence-1
  - what
- id: sel1271
  selector: '0x00f8ecddb8441a37dd3b7bc2f88973242d020a49'
  fn: isValidSignature(bytes32,bytes)
  says: the delegate exposes isValidSignature(bytes32,bytes) as 0x1626ba7e
  for:
  - evidence-1
  - what
- id: legacyabs
  selector: '0x00f8ecddb8441a37dd3b7bc2f88973242d020a49'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector 0x20c13b0b is absent from the delegate
  for:
  - notes
- id: ec
  bytecode: '0x00f8ecddb8441a37dd3b7bc2f88973242d020a49'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the delegate builds the ecrecover input, pushes address 1 and calls the precompile with all gas
  for:
  - action
  - evidence-1
  - what
- id: cmpexec
  bytecode: '0x00f8ecddb8441a37dd3b7bc2f88973242d020a49'
  has: 6001600160a01b0382163014155b15610978
  says: execute masks the recovered address, compares it with ADDRESS and branches to its revert on mismatch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp1271
  bytecode: '0x00f8ecddb8441a37dd3b7bc2f88973242d020a49'
  has: 6001600160a01b03821630145b156104dc
  says: isValidSignature masks the recovered address, compares it with ADDRESS and branches to its failure return
    on mismatch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmpb80c
  bytecode: '0x00f8ecddb8441a37dd3b7bc2f88973242d020a49'
  has: 6001600160a01b0382163014155b15610aa6
  says: the 0xb80c4cc3 signature path compares the recovered address with ADDRESS and reverts on mismatch
  for:
  - evidence-1
  - what
- id: cmpself1
  bytecode: '0x00f8ecddb8441a37dd3b7bc2f88973242d020a49'
  has: '333014610447'
  says: executeSelf requires CALLER to equal ADDRESS (NotSelf otherwise)
  for:
  - notes
- id: cmpself2
  bytecode: '0x00f8ecddb8441a37dd3b7bc2f88973242d020a49'
  has: 333014610bd4
  says: the 0xe4a3d22f entry point requires CALLER to equal ADDRESS (NotSelf otherwise)
  for:
  - notes
- id: registry
  call: '0xa774431ee28ae99a8daa6b01dd762612c075c7b0'
  fn: registry()(address)
  is: '0xb00de7635a25d2019303817078da4060619d8b3b'
  says: the delegate names 0xb00de7635a25d2019303817078da4060619d8b3b as its registry
  for:
  - notes
- id: isrelsel
  bytecode: '0x00f8ecddb8441a37dd3b7bc2f88973242d020a49'
  has: 63541d5548
  says: the delegate calls the registry's isRelayer(address) selector 0x541d5548
  for:
  - notes
- id: sweepgate
  call: '0xa774431ee28ae99a8daa6b01dd762612c075c7b0'
  data: '0x7ef47d890000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xc64891a5'
  says: sweep from a caller outside the registry's relayer list is refused (NotRelayer)
  for:
  - notes
- id: execselfgate
  call: '0xa774431ee28ae99a8daa6b01dd762612c075c7b0'
  data: '0x114cbac900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x29c3b7ee'
  says: executeSelf from another caller is refused (NotSelf)
  for:
  - notes
- id: execother
  call: '0xa774431ee28ae99a8daa6b01dd762612c075c7b0'
  data: '0x74b506ec00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000006ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041adcd1dd9dd1eb42d60483099c1056b0b94cbc13f1f54e3d1ca91c80a68eb9cfd765c5b302350b95253e1ec1c07e2051c09abe5da48f8663e0a8e610b41e6892b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x5cd5d233'
  says: execute with a valid signature by another key for the stored nonce and an open deadline reverts BadSignature
  for:
  - evidence-3
  - what
- id: sigother
  call: '0xa774431ee28ae99a8daa6b01dd762612c075c7b0'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410f7ab7fdc86593590dfcf2e79ffe37056ed62d7191979e42979d39942847fbb904f14566b0640bb3c10128294cda733f61fa74f3dc846979c55115e92b0a1b751b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: isValidSignature returns the failure value for a valid signature by another key
  for:
  - evidence-3
  - what
- id: nonce
  nonce: '0xa774431ee28ae99a8daa6b01dd762612c075c7b0'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-2
- id: storednonce
  call: '0xa774431ee28ae99a8daa6b01dd762612c075c7b0'
  fn: nonce()(uint256)
  is: '6'
  says: the delegate's stored nonce for this account is 6
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa774431ee28ae99a8daa6b01dd762612c075c7b0'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a774431e, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-168, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Unverified EIP-7702 delegate 0x00f8ecdd (6,756 bytes): execute (0x74b506ec), isValidSignature
    (0x1626ba7e) and 0xb80c4cc3 all recover with ecrecover (all gas) and compare the recovered address with ADDRESS;
    a valid signature by another key reverts execute (BadSignature 0x5cd5d233) and returns failure from isValidSignature;
    legacy 0x20c13b0b absent; other entry points are self-only or registry-relayer gated; no stored key. PQ-20 migration
    notice, INFORMATIONAL, liveness (value.usd 0; ETH balance 0), bytecode candidate. Verifier correction: evidence-2
    now says holds no ETH (backed by bal) rather than no priced tokens. Fix: keep the delegation or move to logic
    with another key. Refuter agreed.'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: 23-byte 7702 delegation to 0x00f8ecdd, ecrecover compared with ADDRESS on all signed paths, another key reverts/fails, other paths self- or relayer-gated, no duplicates."
  claims: "ee19e468fef8d64dc6865aded556bcfebfd8c2934ba3ef638c8f4dc3ef6596d4"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. The logic accepts a signature only when it recovers to the account's own address; another key is refused. As real code its own key would recover nothing and it could not send transactions, so its actions stop.

## Evidence

- The [logic's bytecode](https://etherscan.io/address/0x00f8ecddb8441a37dd3b7bc2f88973242d020a49#code) calls ecrecover and compares the result with the account's own address.
- The [account](https://etherscan.io/address/0xa774431ee28ae99a8daa6b01dd762612c075c7b0) delegates to this logic, its nonce is 1, and it holds no ETH at the block.
- On the [account](https://etherscan.io/address/0xa774431ee28ae99a8daa6b01dd762612c075c7b0), execute reverts BadSignature and isValidSignature returns failure for a valid signature by another key.

## Reviewer notes

### Mechanism

The account's code is a 23-byte EIP-7702 delegation to 0x00f8ecddb8441a37dd3b7bc2f88973242d020a49, a 6,756-byte unverified contract. execute(calls,nonce,deadline,signature) (0x74b506ec) checks the deadline, requires the stored nonce (0x80ff53fb...a00, reads 6), computes the EIP-712 hashExecute digest, splits the 65-byte signature, calls ecrecover (address 1) with all gas (STATICCALL at 0x118f), and requires the recovered address to be ADDRESS (0x0957, else BadSignature 0x5cd5d233); it increments the stored nonce and runs the calls. isValidSignature(bytes32,bytes) (0x1626ba7e) recovers the same way and returns the magic value only when the recovered address equals ADDRESS (0x04c3), else 0xffffffff; the legacy selector 0x20c13b0b is absent. A third signed selector 0xb80c4cc3(uint256,uint256,bytes) has the same ADDRESS compare (0x0a85). executeSelf (0x114cbac9) and 0xe4a3d22f(uint256) require CALLER == ADDRESS (0x0429, 0x0bb6, else NotSelf 0x29c3b7ee). sweep (0x7ef47d89) and 0xcda09908 call registry 0xb00de7635a25d2019303817078da4060619d8b3b isRelayer(msg.sender) (0x541d5548, else NotRelayer 0xc64891a5) and check the tenant; they take no signature. No slot holds an address or key: only the stored nonce (0x80ff53fb...a00) and tenant (0x80ff53fb...a01) are read; no TSTORE or TLOAD instruction appears. Under EIP-8151 ecrecover returns nothing when the recovered account has real code (a delegation still recovers), and EIP-3607 stops an account with real code sending transactions.

### Checks

- Header facts: this address alone, at block 26,671,451.
- Ruled out: breaks-by-itself: no fixed gas amount; the ecrecover STATICCALL forwards all gas, and an EIP-7702 delegation still recovers under EIP-8151.
- Ruled out: another key: all three signed entry points compare the recovered address with ADDRESS; a valid signature by another key reverts execute (BadSignature 0x5cd5d233) and fails isValidSignature.
- Ruled out: stored key or other signer: no storage slot holds an address or key; the only SLOADs read the stored nonce and the tenant; the legacy 0x20c13b0b selector is absent.
- Ruled out: direct path: executeSelf and 0xe4a3d22f require msg.sender == ADDRESS (NotSelf 0x29c3b7ee); sweep and 0xcda09908 require a registry relayer (NotRelayer 0xc64891a5) and the tenant check; none takes a signature.
- Ruled out: no vouch: no TSTORE or TLOAD instruction appears in the disassembly, so this logic never writes the amended text's transient-storage vouch.
- Ruled out: in use: account nonce 1; stored nonce reads 6, so its signed path was used; the tool's value.usd is 0 and its ETH balance is 0 (bal), so the impact is liveness.
- Ruled out: team not stated: no verified source or on-chain name for this account or its delegate.
- Ruled out: 90-day activity was not read.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 5 (#3670).
