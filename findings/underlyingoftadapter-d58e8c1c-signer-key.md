---
id: underlyingoftadapter-d58e8c1c-signer-key
format: 2
title: "Bridge adapter honours fee quotes signed with one forgeable ECDSA key"
status: confirmed
severity: LOW
justification: "Forging a quote only changes the fee a sender pays; the admin Safe can upgrade it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd58e8c1c83d598ad76b5f0e26b4a25cdb885d190"
  name: "UnderlyingOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd58e8c1c83d598ad76b5f0e26b4a25cdb885d190#code
  proxy_of: "0x7e28319490ed729a1926e62dc528cc7d08270039"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc0a7c631f50abaaab9942839720803e16a24172d"
value:
  usd: 1000
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the adapter to check fee quotes with a post-quantum signature."
evidence_level: source
checks:
- id: "validate"
  source: "0x7e28319490ed729a1926e62dc528cc7d08270039"
  file: "contracts/vault/underlying-adapter/UnderlyingOFTAdapter.sol"
  line: 424
  has: "ECDSA.validateSigner(hash, _signature, $.feeSigner);"
  says: "the fee signature is checked against the stored fee signer"
  for:
  - what
  - evidence-1
  - action
- id: "ecdsa"
  source: "0x7e28319490ed729a1926e62dc528cc7d08270039"
  file: "contracts/common/ECDSA.sol"
  lines: [12, 23]
  has: "if (signer == tryRecover(hash, v, r, s)) return;"
  says: "only a 65-byte ECDSA signature that recovers to the signer passes; anything else reverts"
  for:
  - what
  - evidence-1
  - justification
- id: "unsigned"
  source: "0x7e28319490ed729a1926e62dc528cc7d08270039"
  file: "contracts/vault/underlying-adapter/UnderlyingOFTAdapter.sol"
  lines: [320, 332]
  has: "if (msg.value > _fee.nativeFee)"
  says: "sends without a fee signature skip the signature check and only cap msg.value"
  for:
  - what
- id: "setter"
  source: "0x7e28319490ed729a1926e62dc528cc7d08270039"
  file: "contracts/vault/underlying-adapter/UnderlyingOFTAdapter.sol"
  lines: [430, 436]
  has: ") external onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: "setFeeSigner replaces the fee signer and only the default admin role can call it"
  for:
  - evidence-2
- id: "signer"
  storage: "0xd58e8c1c83d598ad76b5f0e26b4a25cdb885d190"
  slot: "0x4e766ba3471462bbbcc2d2a93b1922e99a88adbc44e04ab94a42c7461cdcd703"
  is: "0x00000000000000000000000088909ed19313d67b48c808cc2855237249a320c3"
  says: "the stored fee signer at the block"
  for:
  - what
  - evidence-1
- id: "admin"
  call: "0xd58e8c1c83d598ad76b5f0e26b4a25cdb885d190"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xc0a7c631f50abaaab9942839720803e16a24172d"]
  is: true
  says: "the Safe holds the default admin role"
  for:
  - evidence-2
  - justification
- id: "threshold"
  call: "0xc0a7c631f50abaaab9942839720803e16a24172d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the admin Safe needs three owner signatures"
  for:
  - evidence-2
- id: "lock"
  source: "0x7e28319490ed729a1926e62dc528cc7d08270039"
  file: "contracts/common/layer-zero/OFTAdapterUpgradeable.sol"
  line: 139
  has: "innerToken().safeTransferFrom(_from, address(this), amountSentLD);"
  says: "the adapter locks the tokens that senders bridge"
  for:
  - whose
  - notes
- id: "paused"
  call: "0xa39e03c2dd4a2ce57c9cfcef10caf94e33f9073c"
  fn: "paused()(bool)"
  is: false
  says: "the factory that gates sends is not paused"
  for:
  - notes
- id: "up-ok"
  call: "0xd58e8c1c83d598ad76b5f0e26b4a25cdb885d190"
  data: "0x4f1ef2860000000000000000000000007e28319490ed729a1926e62dc528cc7d0827003900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc0a7c631f50abaaab9942839720803e16a24172d"
  is: "0x"
  says: "the admin Safe can upgrade the contract at the block"
  for:
  - justification
  - action
- id: "up-other"
  call: "0xd58e8c1c83d598ad76b5f0e26b4a25cdb885d190"
  data: "0x4f1ef2860000000000000000000000007e28319490ed729a1926e62dc528cc7d0827003900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: _validateSignature (line 424) checks the stored fee signer with ECDSA only on quoted sends, unquoted sends skip it (320-332), and the 3-signature Safe holds the admin role and can upgrade"
  claims: "8b41dc4960624d8798805d61514772777b9e8b4310bb69ab5d7f39146e1680b6"
related:
- underlyingoftadapter-d58e8c1c-rotate-signer-before-migrating
---

## What happens

This adapter sends users' USDC to another chain. A user's send can carry a fee quote signed with ECDSA by one stored signer. A quantum attacker who derives that key can sign its own quotes. Sends without a quote need no signature, and the locked USDC doesn't leave on this check.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x7e28319490ed729a1926e62dc528cc7d08270039#code) recovers the quote's signer with ECDSA and requires the stored fee signer.
- A [3-signature Safe](https://etherscan.io/address/0xc0a7c631f50abaaab9942839720803e16a24172d) can replace the fee signer.

## Reviewer notes

### Mechanism

send with a signature and sendWithPermit call _sendInternal with _useFeeSignature true; _validateSignature (UnderlyingOFTAdapter.sol 397-425) checks the quote and passes surplus value to the keeper. Releases come through LayerZero messages, which its DVNs check: a separate exposure. Rated LOW (exposure rubric): the check guards only the fee.

### Checks

- eth_getCode at block 26,700,000: 965 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x7e28319490ed729a1926e62dc528cc7d08270039
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xc0a7c631f50abaaab9942839720803e16a24172d
- the verified source of 0x7e28319490ed729a1926e62dc528cc7d08270039 can upgrade: _authorizeUpgrade in UnderlyingOFTAdapter does not always revert
- Sourcify for 0xd58e8c1c83d598ad76b5f0e26b4a25cdb885d190: verified, name ERC1967Proxy
- Sourcify for 0x7e28319490ed729a1926e62dc528cc7d08270039: verified, name UnderlyingOFTAdapter
- value at block 26,700,000: 0.00 ETH + 1 priced token = $1,000
- Ruled out: a release on this signature: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; whose set to users (it locks what users bridge); LOW kept.
