---
id: contract-94c9d55f-signer-key
format: 2
title: "Whitechain bridge accepts deposits on one relayer's forgeable signature"
status: confirmed
severity: LOW
justification: "The signature guards only deposits; forging it takes nothing the bridge holds, and an upgrade can change it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x94c9d55f064980ed1faf0abb42f3548700619039"
  name:
  project:
  label:
  code: bytecode
  code_url: "https://etherscan.io/address/0xd09d5dec00e48a148ab2bf74a5c6f82325d39d41#code"
  proxy_of: "0xd09d5dec00e48a148ab2bf74a5c6f82325d39d41"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 70076
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the bridge to check a post-quantum relayer signature on deposits."
evidence_level: source
checks:
- id: "recover"
  source: "0xd09d5dec00e48a148ab2bf74a5c6f82325d39d41"
  file: "contracts/main/libraries/ECDSAChecks.sol"
  line: 42
  has: "signer = _messageHash.recover"
  says: "the deposit signature is recovered with ECDSA"
  for:
  - what
  - evidence-1
  - justification
- id: "role"
  source: "0xd09d5dec00e48a148ab2bf74a5c6f82325d39d41"
  file: "contracts/main/modules/bridge/Bridge.sol"
  line: 656
  has: "require(hasRole(RELAYER_ROLE, signer)"
  says: "the recovered address must hold the relayer role"
  for:
  - what
  - evidence-1
- id: "grant"
  source: "0xd09d5dec00e48a148ab2bf74a5c6f82325d39d41"
  file: "@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol"
  lines: [151, 168]
  has: "function revokeRole(bytes32 role, address account)"
  says: "the role's admin can grant and revoke the relayer role"
  for:
  - evidence-2
  - action
- id: "roleadmin"
  call: "0x94c9d55f064980ed1faf0abb42f3548700619039"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "RELAYER_ROLE is administered by DEFAULT_ADMIN_ROLE"
  for:
  - evidence-2
- id: "relayer"
  call: "0x94c9d55f064980ed1faf0abb42f3548700619039"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4", "0x01831f1fc1f797dd40c4f22cbc08ee62ba8fee55"]
  is: "true"
  says: "the key seen signing deposits holds the relayer role at the block"
  for:
  - what
  - evidence-1
- id: "admin-safe"
  call: "0x94c9d55f064980ed1faf0abb42f3548700619039"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xef61f36f79af4b3f06bb5c5d65aad7bed6ec27af"]
  is: "true"
  says: "0xef61f36f holds DEFAULT_ADMIN_ROLE at the block"
  for:
  - evidence-2
- id: "up-ok"
  call: "0x94c9d55f064980ed1faf0abb42f3548700619039"
  data: "0x3659cfe6000000000000000000000000d09d5dec00e48a148ab2bf74a5c6f82325d39d41"
  from: "0xef61f36f79af4b3f06bb5c5d65aad7bed6ec27af"
  is: "0x"
  says: "the default admin can upgrade the contract at the block"
  for:
  - justification
  - action
- id: "up-other"
  call: "0x94c9d55f064980ed1faf0abb42f3548700619039"
  data: "0x3659cfe6000000000000000000000000d09d5dec00e48a148ab2bf74a5c6f82325d39d41"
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
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The deposit check recovers the relayer by ECDSA and requires its role; payouts check the relayer as sender, and the default admin can upgrade (eth_call), so LOW holds: nothing can be taken through this check."
  claims: "a8c77d4bc5833235271ddf898eaddf9296ed6c68cb1910405f5f71c04ad2f046"
related:
- bridge-94c9d55f-rotate-signer-before-migrating
---

## What happens

This bridge takes a deposit only with an ECDSA signature from its relayer over the deposit's terms, such as the fee. A quantum attacker who derives that key can sign its own terms and skip the fee. Payouts don't use this check, so the locked tokens aren't exposed by it.

## Evidence

- [_validateECDSA](https://etherscan.io/address/0xd09d5dec00e48a148ab2bf74a5c6f82325d39d41#code) recovers the signer of each deposit and requires the relayer role.
- The role's admin, since block 26,636,412 a [new account](https://etherscan.io/address/0xef61f36f79af4b3f06bb5c5d65aad7bed6ec27af), can replace the relayer.

## Reviewer notes

### Mechanism

bridgeTokens (Bridge.sol 173-245) calls _validateECDSA (622-659). receiveTokens, which pays out, checks the relayer as msg.sender, not by signature. The relayer's account key is itself an ordinary ECDSA key; that exposure is the account's, not this check's. Rated LOW (exposure rubric): the check guards an auxiliary step through which nothing can be taken.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xd09d5dec00e48a148ab2bf74a5c6f82325d39d41
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0xd09d5dec00e48a148ab2bf74a5c6f82325d39d41 can upgrade: _authorizeUpgrade in Bridge does not always revert
- Sourcify for 0x94c9d55f064980ed1faf0abb42f3548700619039: verified, name ERC1155CollectionProxy
- Sourcify and Etherscan (a Similar Match only) for 0xd09d5dec00e48a148ab2bf74a5c6f82325d39d41: not verified; Etherscan shows only a Similar Match of 0x3162d5e16eb13ffbc9e40d7e5b351a62360a5d07, a lead
- value at block 26,700,000: 0.07 ETH + 1 priced token = $70,076
- Ruled out: a signature check on payouts: receiveTokens has none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by the lead (#5268) on the archive node and Etherscan; value.whose set to users: the bridge holds deposits locked for Whitechain, which receiveTokens releases to their recipients.
