---
id: vaulttoken-d3441df8-rotate-signer-before-migrating
format: 2
title: Vault share token's fee-approved sends stop if its fee signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fee signer's account takes real code; an admin can set a new signer, and plain send stays.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xd3441df8f6400f00ddea78e5d34dd32e3850438e"
  name: "VaultToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd3441df8f6400f00ddea78e5d34dd32e3850438e#code
  proxy_of: "0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc0a7c631f50abaaab9942839720803e16a24172d"
value:
  usd: 0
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
  source: '0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e'
  file: contracts/vault/vault/VaultToken.sol
  line: 398
  has: ECDSA.validateSigner(hash, _signature, $.feeSigner);
  says: a fee-approved send needs a signature of the stored fee signer
  for:
  - what
  - evidence-1
- id: ecrecover
  source: '0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e'
  file: contracts/common/ECDSA.sol
  line: 36
  has: signer = ecrecover(hash, v, r, s);
  says: recovered with ecrecover only
  for:
  - what
  - evidence-1
- id: signed-branch
  source: '0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e'
  file: contracts/vault/vault/VaultToken.sol
  lines:
  - 287
  - 296
  has: '} else _validateFees(_sendParam, _fee);'
  says: only the signed send overload checks it; the plain send checks the fee itself
  for:
  - what
  - justification
- id: set-signer
  source: '0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e'
  file: contracts/vault/vault/VaultToken.sol
  lines:
  - 403
  - 405
  has: ) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setFeeSigner is the admin's
  for:
  - justification
  - action
  - evidence-2
- id: fee-signer
  storage: '0xd3441df8f6400f00ddea78e5d34dd32e3850438e'
  slot: '0xe0913ae125bb6bd87bc7d157a02ebd350d4fb7b6de4f250370254c3648545404'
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
  logs: '0xd3441df8f6400f00ddea78e5d34dd32e3850438e'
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
  logs: '0xd3441df8f6400f00ddea78e5d34dd32e3850438e'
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
  claims: "bb7bd7bd096b0de0111651de2a55fb96edef59ade6e4ef6fdf7b7301f6600bc4"
related: [underlyingoftadapter-c6c3c39f-rotate-signer-before-migrating]
---

## What happens

This vault share token (a LayerZero OFT) has a send that takes a native fee approved by a backend fee signer,
recovered with ecrecover. If that signer's account takes real code, fee-approved sends stop until an admin sets a
new signer; the plain send still works.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e#code) accepts a fee approval only if ecrecover returns the stored fee signer; plain send checks the fee without it.
- The token's [stored fee signer](https://etherscan.io/address/0xd3441df8f6400f00ddea78e5d34dd32e3850438e#readContract) is a plain account; setFeeSigner lets its admin replace it.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of VaultToken 0xba25342c. The signed send overload (lines 188-226) reaches
_enqueueWithdrawal with _useFeeSignature (line 287), which calls _validateSignature (lines 373-399): the hash is
recovered by the local ECDSA.validateSigner (ecrecover, ECDSA.sol line 36) and compared with feeSigner. The plain
send (lines 155-186) checks the fee with _validateFees instead (line 296). setFeeSigner (lines 403-408) is
DEFAULT_ADMIN_ROLE's. Under EIP-8151 a fee signer whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 965 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0xc0a7c631f50abaaab9942839720803e16a24172d
- the verified source of 0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e can upgrade: _authorizeUpgrade in VaultToken does not always revert
- Sourcify/Blockscout for 0xd3441df8f6400f00ddea78e5d34dd32e3850438e: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e: verified, name VaultToken
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: feeSigner (namespaced storage, offset 4) 0x8890...20c3, no code, nonce 0, the same key as the UnderlyingOFTAdapter entry 0xc6c3c39f; nothing priced held; DEFAULT_ADMIN_ROLE has one holder, the Safe proxy 0xc0a7...7 2d over the SafeL2 singleton 0x29fcb43b (granted at creation in block 26,478,918, never revoked).
- Not judged here: the token's own DVN configuration, another issue.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified implementation (task #558, row 143).
- 2026-12-09: confirmed by a second reading: DEFAULT_ADMIN_ROLE's holders are read from the proxy's whole log history (blocks 26,478,918 to 26,590,000): one grant, never revoked.
