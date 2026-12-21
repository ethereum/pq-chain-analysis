---
id: underlyingoftadapter-c6c3c39f-rotate-signer-before-migrating
format: 2
title: OFT adapter's fee-approved sends stop if its fee signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fee signer's account takes real code; an admin can set a new signer, and plain send stays.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc6c3c39fb71b7fa105aca56862a6d236f0817422"
  name: "UnderlyingOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc6c3c39fb71b7fa105aca56862a6d236f0817422#code
  proxy_of: "0x7e28319490ed729a1926e62dc528cc7d08270039"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc0a7c631f50abaaab9942839720803e16a24172d"
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh fee signer with setFeeSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: validate
  source: '0x7e28319490ed729a1926e62dc528cc7d08270039'
  file: contracts/vault/underlying-adapter/UnderlyingOFTAdapter.sol
  line: 424
  has: ECDSA.validateSigner(hash, _signature, $.feeSigner);
  says: a fee-approved send needs a signature of the stored fee signer
  for:
  - what
  - evidence-1
- id: ecrecover
  source: '0x7e28319490ed729a1926e62dc528cc7d08270039'
  file: contracts/common/ECDSA.sol
  line: 36
  has: signer = ecrecover(hash, v, r, s);
  says: recovered with ecrecover only
  for:
  - what
  - evidence-1
- id: signed-branch
  source: '0x7e28319490ed729a1926e62dc528cc7d08270039'
  file: contracts/vault/underlying-adapter/UnderlyingOFTAdapter.sol
  lines:
  - 320
  - 321
  has: if (_useFeeSignature) {
  says: only the signed send overload checks it; the plain send does not
  for:
  - what
  - justification
- id: set-signer
  source: '0x7e28319490ed729a1926e62dc528cc7d08270039'
  file: contracts/vault/underlying-adapter/UnderlyingOFTAdapter.sol
  lines:
  - 430
  - 432
  has: ) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setFeeSigner is the admin's
  for:
  - justification
  - action
  - evidence-2
- id: fee-signer
  storage: '0xc6c3c39fb71b7fa105aca56862a6d236f0817422'
  slot: '0x4e766ba3471462bbbcc2d2a93b1922e99a88adbc44e04ab94a42c7461cdcd703'
  is: '0x00000000000000000000000088909ed19313d67b48c808cc2855237249a320c3'
  says: the fee signer stored at the block is 0x8890...20c3
  for:
  - evidence-2
- id: signer-code
  code: '0x88909ed19313d67b48c808cc2855237249a320c3'
  is: empty
  says: the fee signer's account has no code
  for:
  - justification
- id: admin-granted
  logs: '0xc6c3c39fb71b7fa105aca56862a6d236f0817422'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 26478918
  count: 1
  has: '0x000000000000000000000000c0a7c631f50abaaab9942839720803e16a24172d'
  says: DEFAULT_ADMIN_ROLE's only grant names the Safe 0xc0a7...7 2d
  for:
  - notes
- id: admin-kept
  logs: '0xc6c3c39fb71b7fa105aca56862a6d236f0817422'
  topic: '0xf6391f5c32dd9dfbc8edaf94bc16ce15ee2e790a3bc8f3f5a3f8c002a4b0eb9f'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 26478918
  count: 0
  says: and no grant of it was ever revoked
  for:
  - notes
- id: admin-safe
  storage: '0xc0a7c631f50abaaab9942839720803e16a24172d'
  slot: '0x0'
  is: '0x00000000000000000000000029fcb43b46531bca003ddc8fcb67ffe91900c762'
  says: the admin is a Safe proxy over the SafeL2 singleton 0x29fcb43b
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Second reading: only the signed send overload checks the fee signature, by ecrecover against the stored feeSigner; the signer is plain and DEFAULT_ADMIN_ROLE's one holder, the admin Safe, is read from the logs."
  claims: "54cbda1fab9aff49bffc54893bb645b29fb252808623e05f8c731000d69f7813"
related: []
---

## What happens

This LayerZero adapter bridges deposits to a vault composer. One of its send functions takes a native fee approved
by a backend fee signer, recovered with ecrecover. If that signer's account takes real code, fee-approved sends stop
until an admin sets a new signer; the plain send still works.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x7e28319490ed729a1926e62dc528cc7d08270039#code) accepts a fee approval only if ecrecover returns the stored fee signer; plain send skips it.
- The adapter's [stored fee signer](https://etherscan.io/address/0xc6c3c39fb71b7fa105aca56862a6d236f0817422#readContract) is a plain account; setFeeSigner lets its admin replace it.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of UnderlyingOFTAdapter 0x7e283194. send with an approved value, deadline and
signature (lines 253-278) and sendWithPermit reach _sendInternal with _useFeeSignature (line 320), which calls
_validateSignature (lines 397-425): the hash is recovered by the local ECDSA.validateSigner (ecrecover, line 36)
and compared with feeSigner. The plain send (lines 125-148) takes no signature. setFeeSigner (lines 430-436) is
DEFAULT_ADMIN_ROLE's. Under EIP-8151 a fee signer whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 965 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x7e28319490ed729a1926e62dc528cc7d08270039
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0xc0a7c631f50abaaab9942839720803e16a24172d
- the verified source of 0x7e28319490ed729a1926e62dc528cc7d08270039 can upgrade: _authorizeUpgrade in UnderlyingOFTAdapter does not always revert
- Sourcify/Blockscout for 0xc6c3c39fb71b7fa105aca56862a6d236f0817422: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x7e28319490ed729a1926e62dc528cc7d08270039: verified, name UnderlyingOFTAdapter
- value at block 26,590,000: 0.00 ETH + 1 priced token = $4
- Block 26,590,000: feeSigner (namespaced storage, offset 3) 0x8890...20c3, no code, nonce 0; the adapter holds $4; DEFAULT_ADMIN_ROLE has one holder, the Safe proxy 0xc0a7...7 2d over the SafeL2 singleton 0x29fcb43b (granted at creation in block 26,478,918, never revoked).
- Not judged here: the adapter's own DVN configuration, another issue.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified implementation (task #558, row 133).
- 2026-12-09: confirmed by a second reading: DEFAULT_ADMIN_ROLE's holders are read from the proxy's whole log history (blocks 26,478,918 to 26,590,000): one grant, never revoked.
