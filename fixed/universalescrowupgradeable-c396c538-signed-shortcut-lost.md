---
id: universalescrowupgradeable-c396c538-signed-shortcut-lost
format: 2
title: Escrow manager loses signed issuance approvals if its account takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the manager key takes real code; it can still whitelist tokens directly for plain issuances.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc396c538343c5aaceeae693bd4ab40de7ad400d5"
  name: "UniversalEscrowUpgradeable"
  project: brickken
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc396c538343c5aaceeae693bd4ab40de7ad400d5#code
  proxy_of: "0x415a0b6ab8720e2fd858587e583cedfd9a4cf3ae"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Whitelist payment tokens with configPaymentTokens directly once the manager key will take real code.
evidence_level: source
checks:
- id: signed-issuance
  source: "0x415a0b6ab8720e2fd858587e583cedfd9a4cf3ae"
  file: contracts/universal-escrow/EscrowIssuance.sol
  lines: [164, 165]
  has: "require(hasRole(EscrowRoles.ESCROW_MANAGER_ROLE, signer), SignatureErrors.InvalidSigner(signer));"
  says: the signed newIssuance requires an escrow manager's signature, then whitelists the payment token
  for: [what, evidence-1]
- id: recover
  source: "0x415a0b6ab8720e2fd858587e583cedfd9a4cf3ae"
  file: contracts/utils/SignatureAuth.sol
  line: 52
  has: "signer = ECDSA.recoverCalldata(_hashTypedDataV4(structHash), signature);"
  says: the signer is recovered with ECDSA
  for: [what, evidence-1]
- id: plain-issuance
  source: "0x415a0b6ab8720e2fd858587e583cedfd9a4cf3ae"
  file: contracts/universal-escrow/EscrowIssuance.sol
  lines: [19, 25]
  has: "return _newIssuance(issuedToken, issuance);"
  says: the plain newIssuance creates an issuance for an already whitelisted payment token, with no signature
  for: [justification, evidence-2]
- id: config
  source: "0x415a0b6ab8720e2fd858587e583cedfd9a4cf3ae"
  file: contracts/universal-escrow/UniversalEscrowUpgradeable.sol
  line: 40
  has: "function configPaymentTokens(address[] calldata tokens, bool[] calldata statuses) external whenNotGloballyPaused onlyRole(EscrowRoles.ESCROW_MANAGER_ROLE) {"
  says: the manager whitelists payment tokens directly
  for: [justification, action, evidence-2]
- id: manager
  call: "0xc396c538343c5aaceeae693bd4ab40de7ad400d5"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x3b2a61e18f61be1272a467c8cbf17c05fd965ec69fdf24c3f07f078a6071aeea", "0xb8912c444df799e3cf405417734cae16a86d3114"]
  is: "true"
  says: 0xb8912c44 is an escrow manager
  for: [what]
- id: config-manager
  call: "0xc396c538343c5aaceeae693bd4ab40de7ad400d5"
  data: "0x472de8f8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0xb8912c444df799e3cf405417734cae16a86d3114"
  is: "0x"
  says: the manager's direct configPaymentTokens goes through at the block
  for: [justification, action]
- id: config-stranger
  call: "0xc396c538343c5aaceeae693bd4ab40de7ad400d5"
  data: "0x472de8f8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: anyone else is refused
  for: [justification]
- id: team
  source: "0x415a0b6ab8720e2fd858587e583cedfd9a4cf3ae"
  file: contracts/universal-escrow/UniversalEscrowUpgradeable.sol
  line: 14
  has: "/// @custom:security-contact tech@brickken.com"
  says: the verified source names Brickken as its security contact
  for: [project]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signed newIssuance needs a manager's ECDSA signature (EscrowIssuance.sol:164-165); the manager's configPaymentTokens and the plain newIssuance do it directly"
  claims: "ff34ffabdaae98b39743ea0c568ffa16bffcfb77415b5c97f0f2cacf3772997c"
related: []
---

## What happens

This escrow's signed newIssuance takes an escrow manager's ECDSA signature and whitelists the issuance's payment token on the fly. If the manager's account takes real code, that signature stops counting; the manager still whitelists tokens directly and issuers use the plain newIssuance.

## Evidence

- [The signed newIssuance](https://etherscan.io/address/0x415a0b6ab8720e2fd858587e583cedfd9a4cf3ae#code) recovers an escrow manager's signature with ECDSA.
- [configPaymentTokens](https://etherscan.io/address/0x415a0b6ab8720e2fd858587e583cedfd9a4cf3ae#code) lets the manager whitelist tokens directly; the plain newIssuance needs no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of UniversalEscrowUpgradeable 0x415a0b6a. The signed newIssuance (EscrowIssuance lines 31-39) calls _verifyManagerSignature (lines 153-172), which recovers the signer through SignatureAuth (ECDSA.recoverCalldata, line 52), requires ESCROW_MANAGER_ROLE and whitelists the payment token. The plain newIssuance (lines 19-26) needs an already whitelisted token, which the manager sets directly with configPaymentTokens (line 40). Under EIP-8151 a manager with real code loses only the signed shortcut.

### Checks

- Header facts at block 26,590,000; row 432 of the post-snapshot proxy rows (#524), family `0x6ef2f827`, alone in its family.
- RoleGranted and RoleRevoked logs from creation (block 26,456,257) to the block: 0xb8912c44 got ESCROW_MANAGER_ROLE at creation, nothing revoked; it has no code. configPaymentTokens is checked with USDC. The verified source names Brickken (security contact).
- eth_getCode at block 26,590,000: 76 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x415a0b6ab8720e2fd858587e583cedfd9a4cf3ae
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- the verified source of 0x415a0b6ab8720e2fd858587e583cedfd9a4cf3ae can upgrade: _authorizeUpgrade in UniversalEscrowUpgradeable does not always revert
- Sourcify/Blockscout for 0xc396c538343c5aaceeae693bd4ab40de7ad400d5: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x415a0b6ab8720e2fd858587e583cedfd9a4cf3ae: verified, name UniversalEscrowUpgradeable
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation and its role logs (task #561).
- 2026-12-10: second reading (#1449): team named from the verified source.
