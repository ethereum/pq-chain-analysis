---
id: underlyingoftadapter-d58e8c1c-rotate-signer-before-migrating
format: 2
title: Signed bridge sends stop if the fee signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fee signer moves to real code; the admin Safe can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd58e8c1c83d598ad76b5f0e26b4a25cdb885d190'
  name: UnderlyingOFTAdapter
  project: zircuit
  code: verified
  code_url: https://etherscan.io/address/0x7e28319490ed729a1926e62dc528cc7d08270039#code
  proxy_of: '0x7e28319490ed729a1926e62dc528cc7d08270039'
  copies: 3
  family: e8f04f06332bc70e7a10d6b033a5f8e6
  upgradeable: 'yes'
  admin: '0xc0a7c631f50abaaab9942839720803e16a24172d'
value:
  usd: 1745
  whose: users
  basis: held
activity:
  txs_90d: 56
impact: liveness
action: Replace the fee signer with setFeeSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: validate
  source: '0x7e28319490ed729a1926e62dc528cc7d08270039'
  file: contracts/vault/underlying-adapter/UnderlyingOFTAdapter.sol
  line: 424
  has: ECDSA.validateSigner(hash, _signature, $.feeSigner);
  says: the fee signature is checked against the stored fee signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x7e28319490ed729a1926e62dc528cc7d08270039'
  file: contracts/common/ECDSA.sol
  lines:
  - 12
  - 23
  has: if (signer == tryRecover(hash, v, r, s)) return;
  says: only a 65-byte ECDSA signature that recovers to the signer passes; anything else reverts
  for:
  - evidence-1
  - what
- id: unsigned
  source: '0x7e28319490ed729a1926e62dc528cc7d08270039'
  file: contracts/vault/underlying-adapter/UnderlyingOFTAdapter.sol
  lines:
  - 320
  - 332
  has: if (msg.value > _fee.nativeFee)
  says: sends without a fee signature skip the signature check and only cap msg.value
  for:
  - what
- id: setter
  source: '0x7e28319490ed729a1926e62dc528cc7d08270039'
  file: contracts/vault/underlying-adapter/UnderlyingOFTAdapter.sol
  lines:
  - 430
  - 436
  has: ) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setFeeSigner replaces the fee signer and only the default admin role can call it
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0xd58e8c1c83d598ad76b5f0e26b4a25cdb885d190'
  slot: '0x4e766ba3471462bbbcc2d2a93b1922e99a88adbc44e04ab94a42c7461cdcd703'
  is: '0x00000000000000000000000088909ed19313d67b48c808cc2855237249a320c3'
  says: the stored fee signer at the block
  for:
  - notes
- id: signercode
  code: '0x88909ed19313d67b48c808cc2855237249a320c3'
  is: empty
  says: the fee signer has no code at the block
  for:
  - notes
- id: admin
  call: '0xd58e8c1c83d598ad76b5f0e26b4a25cdb885d190'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc0a7c631f50abaaab9942839720803e16a24172d'
  is: true
  says: the Safe holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0xc0a7c631f50abaaab9942839720803e16a24172d'
  fn: getThreshold()(uint256)
  is: 3
  says: the admin Safe needs three owner signatures
  for:
  - evidence-2
- id: lock
  source: '0x7e28319490ed729a1926e62dc528cc7d08270039'
  file: contracts/common/layer-zero/OFTAdapterUpgradeable.sol
  line: 139
  has: innerToken().safeTransferFrom(_from, address(this), amountSentLD);
  says: the adapter locks the tokens that senders bridge
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd58e8c1c83d598ad76b5f0e26b4a25cdb885d190'
  is: 1745638463
  says: the adapter holds 1,745.64 USDC at the block
  for:
  - whose
- id: paused
  call: '0xa39e03c2dd4a2ce57c9cfcef10caf94e33f9073c'
  fn: paused()(bool)
  is: false
  says: the factory that gates sends is not paused
  for:
  - notes
- id: factory
  storage: '0xd58e8c1c83d598ad76b5f0e26b4a25cdb885d190'
  slot: '0x8966bd06582120daaa799b40d38db4a297fbd3a3fa513ac4922e8ed389049e00'
  is: '0x000000000000000000000000a39e03c2dd4a2ce57c9cfcef10caf94e33f9073c'
  says: the factory this adapter asks whether it is paused
  for:
  - notes
- id: team
  source: '0x7e28319490ed729a1926e62dc528cc7d08270039'
  file: contracts/vault/underlying-adapter/UnderlyingOFTAdapter.sol
  line: 69
  has: zircuit.finance.storage.UnderlyingOFTAdapter
  says: the verified source names Zircuit's storage namespace
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d58e8c1c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Zircuit UnderlyingOFTAdapter (verified proxy): fee-signed sends check a plain ecrecover against
    the stored fee signer, no ERC-1271 path; a 3-of-5 admin Safe can replace it with setFeeSigner, and unsigned
    sends keep working: migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. Holds 1,745.64 USDC
    locked by senders. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature checks ECDSA.validateSigner against stored feeSigner (line 424); setFeeSigner is DEFAULT_ADMIN_ROLE, held by Safe 0xc0a7 with threshold 3"
  claims: "ad9291984d25f8da9896838afff3a572212f2d597a3e2a504860f3be890f6a58"
related: []
---

## What happens

This bridge adapter accepts fee-signed sends only when its stored fee signer approves them with ECDSA; plain sends need no signature. If that signer's account moves to real code, signed sends revert; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x7e28319490ed729a1926e62dc528cc7d08270039#code) checks the fee signature with ECDSA against the stored fee signer, with no ERC-1271 path.
- [setFeeSigner](https://etherscan.io/address/0x7e28319490ed729a1926e62dc528cc7d08270039#code) replaces that key; a Safe with a threshold of three holds the admin role that calls it.

## Reviewer notes

### Mechanism

The signed send entry points (send with an approved value and signature, and sendWithPermit with a quote signature) call _sendInternal with _useFeeSignature true. _validateSignature (UnderlyingOFTAdapter.sol, lines 397-425) checks the deadline and msg.value, hashes the request, marks the hash used and calls ECDSA.validateSigner against the stored feeSigner. validateSigner (ECDSA.sol, lines 7-24) accepts only a 65-byte signature whose ecrecover result equals the signer, else reverts. On success the surplus msg.value goes to the keeper (lines 336-344). The fee signer at the block is 0x88909ed19313d67b48c808cc2855237249a320c3, an account with no code. setFeeSigner (lines 430-436) is restricted to DEFAULT_ADMIN_ROLE, held at the block by the Safe 0xc0a7c631f50abaaab9942839720803e16a24172d (threshold 3), which also holds UPGRADE_MANAGER. The plain send and the 7-argument sendWithPermit pass _useFeeSignature false and check no fee signature. The factory is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a fee signer with code: validateSigner has none (ECDSA.sol, lines 7-24).
- Ruled out: an unset or contract key: the fee signer slot holds 0x88909ed19313d67b48c808cc2855237249a320c3, which has no code at the block.
- Ruled out: a paused contract: the factory's paused() returns false at the block.
- Ruled out: a fixed gas amount: ecrecover is called from Solidity, which forwards the available gas.
- Ruled out: the token permit in sendWithPermit is the USDC token's own check of the sender, not this contract's, and a failed permit is caught (lines 365-385).
- Ruled out: the other two addresses running this code are not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
