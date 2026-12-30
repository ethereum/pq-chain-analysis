---
id: gateway-00004080-rotate-signer-before-migrating
format: 2
title: "Transfers through this gateway are stuck if its vault key moves to real code"
status: confirmed
severity: HIGH
justification: "If the vault's account takes real code, transfers on their way are stuck; only the gateway's own admin can upgrade it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00004080d86e1077ce96e67c1b167ff105025307'
  name: Gateway
  code: verified
  code_url: https://etherscan.io/address/0xaeefd74bc036f1b94ac8c05d0410968cd874e45c#code
  proxy_of: '0xaeefd74bc036f1b94ac8c05d0410968cd874e45c'
  copies: 4
  family: 0ccd8021c1de94990de93f465562100f
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Rotate the vault to a new key with a vault-signed migration order before its address takes real code."
evidence_level: source
checks:
- id: authority
  call: "0x00004080d86e1077ce96e67c1b167ff105025307"
  fn: "authority()(address)"
  is: "0xacc31a6756b60304c03d6626fc98c062e4539cca"
  says: "the gateway asks this AccessManager who may upgrade it"
  for: [justification, notes]
- id: upgrade-role
  call: "0xacc31a6756b60304c03d6626fc98c062e4539cca"
  fn: "getTargetFunctionRole(address,bytes4)(uint64)"
  args: ["0x00004080d86e1077ce96e67c1b167ff105025307", "0x4f1ef286"]
  is: 0
  says: "upgradeToAndCall on the gateway belongs to role 0, the admin role"
  for: [justification, notes]
- id: upgrade-holder
  call: "0xacc31a6756b60304c03d6626fc98c062e4539cca"
  fn: "hasRole(uint64,address)(bool,uint32)"
  args: ["0", "0xaaaaee7549a61282f2b4ca1766f46249d9e71aaa"]
  is: [true, 0]
  says: "0xaaaaee75 holds that role, with no delay"
  for: [justification, notes]
- id: upgrade-holder-2
  call: "0xacc31a6756b60304c03d6626fc98c062e4539cca"
  fn: "hasRole(uint64,address)(bool,uint32)"
  args: ["0", "0x9987463102993e177b107e0ce97a0420428d1999"]
  is: [true, 0]
  says: "so does 0x99874631"
  for: [notes]
- id: ecdsa
  source: '0xaeefd74bc036f1b94ac8c05d0410968cd874e45c'
  file: contracts/Gateway.sol
  line: 127
  has: address signer = ECDSA.recover(hash, signature);
  says: the order signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xaeefd74bc036f1b94ac8c05d0410968cd874e45c'
  file: contracts/Gateway.sol
  lines:
  - 128
  - 131
  has: if (tssAddr != vaultAddr) revert invalid_vault();
  says: the recovered address must be the vault's, and the vault must be the stored active or retired one
  for:
  - evidence-1
  - justification
  - what
- id: migrate
  source: '0xaeefd74bc036f1b94ac8c05d0410968cd874e45c'
  file: contracts/Gateway.sol
  lines:
  - 99
  - 100
  has: _updateTSS(txItem.orderId, bridgeItem.sequence, bridgeItem.payload);
  says: a signed MIGRATE order calls _updateTSS
  for:
  - action
  - evidence-2
  - justification
- id: update
  source: '0xaeefd74bc036f1b94ac8c05d0410968cd874e45c'
  file: contracts/Gateway.sol
  lines:
  - 109
  - 114
  has: activeTssAddress = Utils.getAddressFromPublicKey(newVault);
  says: _updateTSS installs the new vault key
  for:
  - action
  - evidence-2
  - justification
- id: vault
  call: '0x00004080d86e1077ce96e67c1b167ff105025307'
  fn: activeTssAddress()(address)
  is: '0xbd2fA76D44F1783E26115f8272dcD5f96c81b75d'
  says: the vault address set at the block
  for:
  - evidence-1
  - what
- id: active
  call: '0x00004080d86e1077ce96e67c1b167ff105025307'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused
  for:
  - what
- id: vaultcode
  code: '0xbd2fa76d44f1783e26115f8272dcd5f96c81b75d'
  is: empty
  says: the vault address has no code at the block
  for:
  - justification
- id: deposit
  source: '0xaeefd74bc036f1b94ac8c05d0410968cd874e45c'
  file: contracts/base/BaseGateway.sol
  line: 146
  has: address outToken = _safeReceiveToken(token, user, amount);
  says: users' tokens are taken in on deposit
  for:
  - whose
- id: payout
  source: '0xaeefd74bc036f1b94ac8c05d0410968cd874e45c'
  file: contracts/base/BaseGateway.sol
  line: 207
  has: function _bridgeTokenIn(
  says: incoming transfers pay the receiver named in the order
  for:
  - whose
- id: setter
  source: '0xaeefd74bc036f1b94ac8c05d0410968cd874e45c'
  file: contracts/Gateway.sol
  lines:
  - 32
  - 33
  has: 'require(activeTss.length == 0 && _tss.length != 0);'
  says: 'setTssAddress sets a vault key only while none is set'
  for:
  - notes
- id: open-submit
  source: '0xaeefd74bc036f1b94ac8c05d0410968cd874e45c'
  file: contracts/Gateway.sol
  lines:
  - 66
  - 69
  has: 'function bridgeIn(address sender, bytes32 orderId, bytes calldata params, bytes calldata signature)'
  says: 'bridgeIn has no caller check, only pause and reentrancy guards'
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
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
- who: r-00004080, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gateway proxy (verified): bridgeIn pays incoming orders only on an ECDSA signature recovering
    to the stored vault address (no code, nonce 0), no ERC-1271; the current vault can install a new key by signing
    a MIGRATE order. PQ-17, INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "skylenet:T-01a2bd96-b4b4-77f2-bdcd-5038629a1be2, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridgeIn recovers the order hash to the stored active vault key and only a vault-signed MIGRATE order or the AccessManager role-0 upgrade replaces it; the vault has no code."
  claims: "f6053c500da128a6cad11afc71f4cdaa6a341d6128d458183321f3b1da0b5309"
related: []
---

## What happens

This gateway pays a bridged transfer to its receiver only when the stored vault key signs the order. If that key's account takes real code, no transfer arrives, and the key can't be replaced, because that needs its own signature. Only an upgrade by the gateway's admin frees the money.

## Evidence

- [bridgeIn](https://etherscan.io/address/0xaeefd74bc036f1b94ac8c05d0410968cd874e45c#code) recovers the signature with ECDSA and requires the vault address stored in the gateway.
- A [migration order](https://etherscan.io/address/0xaeefd74bc036f1b94ac8c05d0410968cd874e45c#code) signed by the current vault installs a new vault key.

## Reviewer notes

### Mechanism

bridgeIn (Gateway.sol, lines 66-107) marks the order executed, decodes the item and calls _checkVaultSignature (lines 119-138): ECDSA.recover of the order hash must equal the address of the vault public key in the item, and that address must equal activeTssAddress (or retireTssAddress for sequences up to retireSequence). TRANSFER and REFUND orders then mint or pay out to the receiver. A MIGRATE order, signed the same way, calls _updateTSS (lines 109-117), which moves the active key to retired and installs the new public key. setTssAddress (restricted) works only while no key is set (line 33). Upgrades go through _authorizeUpgrade, restricted by the AccessManager authority. At block 26,438,999 the gateway is not paused, the active vault address 0xbd2f...b75d has no code. Amended text: bridgeIn takes any caller (open-submit); the vault's code never runs there to vouch, and only a vault-signed MIGRATE order (migrate, update) replaces the key, since setTssAddress works only while no key is set (setter); otherwise an AccessManager upgrade. An update exists: _authorizeUpgrade is restricted by the AccessManager 0xacc31a67, which gives upgradeToAndCall on this gateway to role 0, its admin role. Two contracts hold that role at the block, 0xaaaaee75 and 0x99874631, with no delay. Only their upgrade prevents the lock: HIGH.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a vault with code: _checkVaultSignature has none (lines 119-138); OpenZeppelin ECDSA.recover only.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile with all remaining gas, so nothing breaks under the change with nobody migrating.
- Ruled out: a restricted setter that replaces a set key: setTssAddress requires activeTss to be empty (line 33).
- Ruled out: the project: the source imports a library published under @mapprotocol, which does not show who runs this gateway, so no project is named.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: rewritten from re-run checks.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-28: INFORMATIONAL to HIGH: transfers on their way need the vault's signature, and only an upgrade frees them (the census's rule on #6055, #6070).
- 2026-12-28: who can upgrade is shown: the AccessManager's admin role and two holders of it (the census on #6097).
- 2026-12-30: the gateway is paused since block 26,706,346, so no transfer arrives while the pause lasts; the finding is unchanged (#6541).
