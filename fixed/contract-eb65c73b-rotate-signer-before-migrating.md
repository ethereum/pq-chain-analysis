---
id: contract-eb65c73b-rotate-signer-before-migrating
format: 2
title: Renegade token withdrawals stop if the backend key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the backend key moves to real code; the administrator can set a new backend key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb65c73b346c779d8dca89887fce97897f831f30'
  code: bytecode
  code_url: https://etherscan.io/address/0xeb65c73b346c779d8dca89887fce97897f831f30#code
  proxy_of: '0x736ce4566713bc09258e2522111d0d9ac3e34115'
  copies: 1
  upgradeable: 'yes'
  admin: '0x59a78c58ba691b248d65af9315f9858d7a9648ca'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new backend key with updateBackend before the current backend account moves to real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0x736ce4566713bc09258e2522111d0d9ac3e34115'
  has: 611f2d90919063ffffffff16565b9050600160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: after the ECDSA recovery the code compares the recovered address with the address in storage slot 1
  for:
  - evidence-1
  - justification
  - what
- id: recover-gas
  bytecode: '0x736ce4566713bc09258e2522111d0d9ac3e34115'
  has: 5b6020604051602081039080840390855afa15
  says: the recovery's staticcall forwards all remaining gas
  for:
  - notes
- id: badsig
  call: '0xeb65c73b346c779d8dca89887fce97897f831f30'
  data: '0xb54d5bed0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004152b3774c49bda26d458c0eed1e3fdb146c8c331c24bd508f6ce1effa20aec38158309bc5daaaa9ae7e6ac4087d3ae7972796ebfa6f5af696a1e1b105bab1dfa91c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Invalid signature
  says: withdraw rejects a valid ECDSA signature from a key that is not the backend
  for:
  - evidence-1
  - what
- id: backend
  call: '0xeb65c73b346c779d8dca89887fce97897f831f30'
  data: '0xb03e5a8c'
  from: '0x1bd1a05655a3b2de7008eb164b30a9b7468da252'
  is: '0x00000000000000000000000006c8797568b7c3a85f5c37f6ea81ecc876406fa0'
  says: the backend key the administrator reads at the block
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: backend-slot
  storage: '0xeb65c73b346c779d8dca89887fce97897f831f30'
  slot: '0x1'
  is: '0x00000000000000000000000006c8797568b7c3a85f5c37f6ea81ecc876406fa0'
  says: storage slot 1, which the signature check compares with, holds the backend key
  for:
  - evidence-2
- id: backend-code
  code: '0x06c8797568b7c3a85f5c37f6ea81ecc876406fa0'
  is: empty
  says: the backend account has no code at the block
  for:
  - evidence-2
  - justification
- id: backend-only
  call: '0xeb65c73b346c779d8dca89887fce97897f831f30'
  data: '0x6f9fb98a'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Only the Renegade Backend can perform this action
  says: the code calls the slot-1 key the Renegade Backend
  for:
  - action
- id: admin
  call: '0xeb65c73b346c779d8dca89887fce97897f831f30'
  data: '0x05296c98'
  from: '0x1bd1a05655a3b2de7008eb164b30a9b7468da252'
  is: '0x0000000000000000000000001bd1a05655a3b2de7008eb164b30a9b7468da252'
  says: the administrator at the block
  for:
  - action
  - evidence-3
  - justification
- id: admin-slot
  storage: '0xeb65c73b346c779d8dca89887fce97897f831f30'
  slot: '0x0'
  is: '0x0000000000000000000000001bd1a05655a3b2de7008eb164b30a9b7468da252'
  says: storage slot 0 holds the administrator
  for:
  - evidence-3
- id: admin-code
  code: '0x1bd1a05655a3b2de7008eb164b30a9b7468da252'
  is: empty
  says: the administrator account has no code at the block
  for:
  - action
  - evidence-3
  - justification
- id: rotate
  call: '0xeb65c73b346c779d8dca89887fce97897f831f30'
  fn: updateBackend(address)(address)
  args:
  - '0x00000000000000000000000000000000000000b1'
  from: '0x1bd1a05655a3b2de7008eb164b30a9b7468da252'
  is: '0x00000000000000000000000000000000000000b1'
  says: the administrator can set a new backend key at the block
  for:
  - action
  - evidence-3
  - justification
- id: rotate-gate
  call: '0xeb65c73b346c779d8dca89887fce97897f831f30'
  fn: updateBackend(address)(address)
  args:
  - '0x00000000000000000000000000000000000000b1'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Only the Renegade administrator can perform this action
  says: another caller cannot set the backend key
  for:
  - action
  - evidence-3
  - justification
- id: not-paused
  call: '0xeb65c73b346c779d8dca89887fce97897f831f30'
  data: '0xb187bd26'
  from: '0x1bd1a05655a3b2de7008eb164b30a9b7468da252'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the contract is not paused at the block
  for:
  - what
- id: token
  call: '0xeb65c73b346c779d8dca89887fce97897f831f30'
  data: '0x5bafdd63'
  is: '0x000000000000000000000000b933f9220459bba16cd911a95b2dab41db598e97'
  says: the token the contract pays out
  for:
  - what
- id: token-symbol
  call: '0xb933f9220459bba16cd911a95b2dab41db598e97'
  fn: symbol()(string)
  is: RNG
  says: the token's symbol is RNG
  for:
  - what
- id: balance
  call: '0xb933f9220459bba16cd911a95b2dab41db598e97'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeb65c73b346c779d8dca89887fce97897f831f30'
  is: '2892000000000000000000'
  says: the contract holds 2,892 RNG at the block
  for:
  - what
- id: sweep
  call: '0xeb65c73b346c779d8dca89887fce97897f831f30'
  data: '0x5fc8a87a0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1bd1a05655a3b2de7008eb164b30a9b7468da252'
  is: 0x
  says: the administrator can pull tokens with adminWithdrawal without a signature
  for:
  - notes
- id: no1271
  selector: '0x736ce4566713bc09258e2522111d0d9ac3e34115'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - what
- id: no1271-legacy
  selector: '0x736ce4566713bc09258e2522111d0d9ac3e34115'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy isValidSignature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-eb65c73b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running 0x736ce456). PQ-17 INFORMATIONAL, filed as a candidate because the implementation
    is unverified (bytecode evidence): withdraw pays RNG only on an ECDSA signature from the backend key in slot
    1 (keyless), no ERC-1271, all gas forwarded; the administrator (keyless, nonce 0, presumed live) can updateBackend,
    pause, and adminWithdrawal without a signature. Holds 2,892 unpriced RNG; whose left empty. The refuter disassembled
    the code independently and agrees.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source or the disassembled code and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored key or role, no ERC-1271 path exists, and the stated party can replace the key or upgrade as the calls show; candidates keep their open questions; no other card covers this address."
  claims: "63e84a2ed2c6360880486c2fc51d21aea7174c79bdd6348080b6fad8ba01dd32"
related: []
---

## What happens

This contract pays out its RNG tokens to a caller who brings an ECDSA signature of the stored backend key. It is not paused and holds 2,892 RNG at the block. If the backend account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x736ce4566713bc09258e2522111d0d9ac3e34115#code) compares the recovered signer with the stored backend key and reverts with "Invalid signature" otherwise.
- The backend key at the block is [0x06c8…6fa0](https://etherscan.io/address/0x06c8797568b7c3a85f5c37f6ea81ecc876406fa0), an account without code.
- The [administrator](https://etherscan.io/address/0x1bd1a05655a3b2de7008eb164b30a9b7468da252), an account without code, can replace the backend key with updateBackend.

## Reviewer notes

### Mechanism

Unverified implementation 0x736ce456... behind this transparent proxy (EIP-712 domain name myrenegade, version 1). withdraw(string,uint256,bytes) (0xb54d5bed, entry 0x1318) reverts when paused (slot 2 byte 20), then calls an internal check (0x20c3) that builds an EIP-712 digest, recovers it with OpenZeppelin ECDSA (staticcall to the precompile forwarding all gas, 0x270f-0x2711) and compares the result with slot 1, the backend key (0x21a4-0x21f4), reverting "Invalid signature". It then refuses a reused withdrawal ID or signature and transfers the token in slot 2 (RNG) to the caller. updateBackend (0xc0ed969a) and updateAdmin (0xe2f273bd) are gated on the administrator in slot 0; at the block the administrator 0x1bd1a056... (no code, nonce 0, presumed live) can call updateBackend, and another caller is refused. The administrator can also pull tokens with adminWithdrawal (0x5fc8a87a) without any signature, and pause or unpause. The backend 0x06c87975... has no code and nonce 0. Proxy upgrades go through ProxyAdmin 0x59a78c58....

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile passes GAS (bytes 855afa at 0x270f).
- Ruled out: an ERC-1271 path for a backend with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: the backend key being unset or already a contract: slot 1 holds 0x06c8797568b7c3a85f5c37f6ea81ecc876406fa0, which has no code at the block.
- Ruled out: a paused contract: isPaused (0xb187bd26), read as the administrator, returns false.
- Ruled out: a voucher the backend cannot take back: the administrator can pull the tokens directly with adminWithdrawal and can pause withdrawals, so a holder of a signed withdrawal does not rely on it alone; filed as a notice.
- Ruled out: whose tokens the contract holds is not settled: the RNG token is not priced, value is 0, and whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
