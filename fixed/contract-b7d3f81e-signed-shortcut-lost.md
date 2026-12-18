---
id: contract-b7d3f81e-signed-shortcut-lost
format: 2
title: Identity account loses signed execution once its key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key's account takes real code; it can still call executeBySender itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7d3f81e857692d13e9d63b232a90f4a1793189e'
  code: bytecode
  code_url: https://etherscan.io/address/0xb7d3f81e857692d13e9d63b232a90f4a1793189e#code
  copies: 127
  family: 69199e4594d19c1aec316b82da064dea
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Send this identity's transactions with executeBySender from a key whose account takes real code, instead
  of relayed signatures.
evidence_level: source
checks:
- id: proxy
  bytecode: '0xb7d3f81e857692d13e9d63b232a90f4a1793189e'
  has: 73bdf97b0f5fa78beae684d9fb67dd45f11b996e463660008037600080366000846127105a03f4
  says: the code delegate-calls every call to the Identity implementation at 0xbdf97b0f
  for:
  - what
- id: recover
  source: '0xbdf97b0f5fa78beae684d9fb67dd45f11b996e46'
  file: Identity.sol
  line: 353
  has: address signer = SignatureValidator.recoverAddr(hash, signatures[i]);
  says: execute recovers each transaction's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: priv-signed
  source: '0xbdf97b0f5fa78beae684d9fb67dd45f11b996e46'
  file: Identity.sol
  line: 355
  has: require(privileges[signer] >= uint8(PrivilegeLevel.Transactions), 'INSUFFICIENT_PRIVILEGE_TRANSACTION');
  says: the recovered signer must hold the transactions privilege stored in the identity
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: direct
  source: '0xbdf97b0f5fa78beae684d9fb67dd45f11b996e46'
  file: Identity.sol
  lines:
  - 369
  - 372
  has: require(privileges[msg.sender] >= uint8(PrivilegeLevel.Transactions), 'INSUFFICIENT_PRIVILEGE_SENDER');
  says: executeBySender runs the same transactions for a privileged caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  call: '0xb7d3f81e857692d13e9d63b232a90f4a1793189e'
  fn: nonce()(uint256)
  is: '170'
  says: the identity has run 170 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b7d3f81e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AdEx/Ambire Identity (verified Identity.sol behind a delegate fixed in the bytecode; 127 copies
    of the code). execute recovers a plain ECDSA signature and requires privileges[signer] >= Transactions; executeBySender
    checks the same threshold on msg.sender and runs the same executeCall with no signature. No ERC-1271 path. Moved
    rotate-signer-before-migrating LOW -> signed-shortcut-lost INFORMATIONAL PQ-19. The deploy-time key still holds
    level 3 and is an EOA. Candidate: which addresses hold a privilege (only the LogPrivilegeChanged logs show it).
    The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers signer and requires privileges[signer] (Identity.sol:353,355); executeBySender (369-372) runs the same txns for a privileged caller; proxy bytecode and nonce 170 confirmed"
  claims: "0b255cdedfb814ef6a218dad9c8829826364defc4bdfe43f3dae004e742e05bb"
related: []
---

## What happens

This identity runs relayed transactions when a key with the transactions privilege signs them with ECDSA. A key whose account takes real code no longer passes; an EIP-7702 delegation keeps working, and the key can still call executeBySender directly.

## Evidence

- [execute](https://sourcify.dev/#/lookup/0xbdf97b0f5fa78beae684d9fb67dd45f11b996e46) recovers the signer with ecrecover and requires its stored privilege.
- [executeBySender](https://sourcify.dev/#/lookup/0xbdf97b0f5fa78beae684d9fb67dd45f11b996e46) runs the same transactions for a privileged caller, without a signature.

## Reviewer notes

### Mechanism

The 120-byte code at this address delegate-calls every call to the fixed implementation 0xbdf97b0f5fa78beae684d9fb67dd45f11b996e46 (verified Identity, solc 0.5.6). execute (lines 336-367) hashes each transaction, recovers the signer with ecrecover (SignatureValidator.recoverAddr, line 128) and requires privileges[signer] >= Transactions (line 355). executeBySender (lines 369-384) runs the same Transaction list with the same nonce when privileges[msg.sender] >= Transactions (line 372), with no signature. setAddrPrivilege (line 323) can only be called by the identity itself, so keys change through execute or executeBySender. The identity's nonce is 170 at the block, so it has run transactions; it holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 127 addresses run this code.
- Ruled out: rotate-signer-before-migrating (the old root issue): the key holder keeps a direct call for the same act (executeBySender, line 372), so this is the signed shortcut, not a lost key.
- Ruled out: an ERC-1271 path for a privileged key with code: execute has none (lines 353-355).
- Ruled out: executeRoutines (lines 386-430) checks no signature: it needs a routine authorization stored by the identity and the relayer as caller, so it is not affected.
- Ruled out: a fixed gas amount on the recovery: ecrecover is called by Solidity with all gas; the proxy forwards gas minus 10,000.

### Questions

- Which addresses hold a privilege in this identity: only LogPrivilegeChanged logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
