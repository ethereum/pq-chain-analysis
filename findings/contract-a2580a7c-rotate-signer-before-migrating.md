---
id: contract-a2580a7c-rotate-signer-before-migrating
format: 2
title: Vault key must move its role before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the vault account moves to real code; the vault can hand its role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2580a7c34d4ccc3b22acb2fd1e7018b929db201'
  code: bytecode
  code_url: https://etherscan.io/address/0xa2580a7c34d4ccc3b22acb2fd1e7018b929db201#code
  proxy_of: '0xb6c949102359d766ad3ef4ca2e479990541f47f4'
  copies: 2
  family: 3ecce44f9427e863487f39027f0a0563
  upgradeable: 'yes'
  admin: '0x2c6abd397bb7400d0a25f951b69202ed47aaa18b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Hand the vault role to a new key with setVault and acceptVault before moving the vault account to real code.
evidence_level: bytecode
checks:
- id: vault
  call: '0xa2580a7c34d4ccc3b22acb2fd1e7018b929db201'
  fn: vault()(address)
  is: '0x2c6abd397bb7400d0a25f951b69202ed47aaa18b'
  says: the stored vault address at the block
  for:
  - admin
  - evidence-2
  - what
- id: vault-eoa
  code: '0x2c6abd397bb7400d0a25f951b69202ed47aaa18b'
  is: empty
  says: the vault account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: vault-nonce
  nonce: '0x2c6abd397bb7400d0a25f951b69202ed47aaa18b'
  is: 76
  says: the vault key has sent 76 transactions
  for:
  - evidence-2
- id: invalid-other
  call: '0xa2580a7c34d4ccc3b22acb2fd1e7018b929db201'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a valid ECDSA signature by a key that is not the vault is refused
  for:
  - evidence-1
  - what
- id: valid-vault
  call: '0xa2580a7c34d4ccc3b22acb2fd1e7018b929db201'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xa2580a7c34d4ccc3b22acb2fd1e7018b929db201':
      stateDiff:
        '0xaf2988e4a29d6d966a4497eaf2fda6838f0c68f89a1077d8c2db141c8da1b700': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: 'the same signature is accepted once the vault slot holds its signer: the recovered address is compared
    with the vault'
  for:
  - evidence-1
  - justification
  - what
- id: set-vault
  call: '0xa2580a7c34d4ccc3b22acb2fd1e7018b929db201'
  from: '0x2c6abd397bb7400d0a25f951b69202ed47aaa18b'
  data: '0x6817031b0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: the vault can name a new pending vault
  for:
  - action
  - justification
- id: set-vault-owner
  call: '0xa2580a7c34d4ccc3b22acb2fd1e7018b929db201'
  from: '0xbe78a3bb30db6d40b6131cf213067168a3d2497d'
  data: '0x6817031b0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x62df0545'
  says: the owner cannot replace the vault (NotVault)
  for:
  - notes
- id: accept-vault
  call: '0xa2580a7c34d4ccc3b22acb2fd1e7018b929db201'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x0b2e1baf'
  override:
    '0xa2580a7c34d4ccc3b22acb2fd1e7018b929db201':
      stateDiff:
        '0xaf2988e4a29d6d966a4497eaf2fda6838f0c68f89a1077d8c2db141c8da1b70b': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: the pending vault can accept the role
  for:
  - action
  - justification
- id: upgrade-vault
  call: '0xa2580a7c34d4ccc3b22acb2fd1e7018b929db201'
  from: '0x2c6abd397bb7400d0a25f951b69202ed47aaa18b'
  data: '0x4f1ef286000000000000000000000000b6c949102359d766ad3ef4ca2e479990541f47f400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the vault can upgrade the proxy with upgradeToAndCall
  for:
  - admin
- id: upgrade-owner
  call: '0xa2580a7c34d4ccc3b22acb2fd1e7018b929db201'
  from: '0xbe78a3bb30db6d40b6131cf213067168a3d2497d'
  data: '0x4f1ef286000000000000000000000000b6c949102359d766ad3ef4ca2e479990541f47f400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x62df0545'
  says: the owner cannot upgrade the proxy (NotVault)
  for:
  - admin
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a2580a7c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-17, candidate on unverified code. Refuter agreed. contract.admin set to
    the vault 0x2c6a…a18b, backed by checks: upgradeToAndCall succeeds from the vault and reverts NotVault from
    the owner.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by state and simulated calls: isValidSignature refuses a valid signature by a non-vault key and accepts it once the vault slot holds its signer; the vault is a live key without code; setVault from the vault plus acceptVault hand the role over while the owner is refused; the vault can upgrade the proxy and the owner cannot, so the admin is the vault. It stays a candidate on unverified code with an open question."
  claims: "cc65de602b261cc88329317c5dd4f6cbc01c6b58ac8c25f9a14dcd19b90086f4"
related: []
---

## What happens

This contract answers ERC-1271 signature checks for itself by recovering an ECDSA signature and accepting it only when the signer is its stored vault address. If the vault account moves to real code, its signatures stop being accepted; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xb6c949102359d766ad3ef4ca2e479990541f47f4#code) returns the magic value for a signature by the stored vault and 0xffffffff for any other signer.
- The [vault](https://etherscan.io/address/0x2c6abd397bb7400d0a25f951b69202ed47aaa18b) is a key with no code that has sent 76 transactions.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy; its implementation is unverified. In the implementation's isValidSignature (selector 0x1626ba7e), a 65-byte signature with v 27 or 28 and a low s is passed to the ecrecover precompile with all gas; a zero result returns 0xffffffff; otherwise the result is compared with the vault address held at the first slot of a namespaced storage struct (0xaf29...b700, read by vault()). A match returns 0x1626ba7e. There is no code-size or ERC-1271 branch for a vault with code. setVault (only the vault) writes a pending vault at slot base+11, and acceptVault (only the pending vault) installs it. The vault also controls upgrades: upgradeToAndCall succeeds from the vault and reverts NotVault from owner(). owner() (0xbe78...) manages oracles, callers, swap routers and rescues, but cannot replace the vault (setVault from the owner reverts NotVault).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the oracle list as the signer: the only recovery compares with the vault slot, not with allowedOracles (disassembly at 0x0fdd-0x1045).
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL at 0x0fdc).
- Ruled out: a second path for a vault with code: isValidSignature has no code-size or ERC-1271 branch; the vault can still call setVault and upgradeToAndCall directly from its own account.
- Ruled out: the other address running this code was not reviewed here; its state can differ.

### Questions

- Which contracts ask this address for ERC-1271 signatures (Permit2, the output settler) and whose funds such signatures move is not established; it needs logs or the team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
