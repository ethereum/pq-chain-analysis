---
id: proxy-00000000-rotate-signer-before-migrating
format: 2
title: Router's signed fills stop if its fill signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the fill signer's account takes real code; the owner can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000000004598d17aad017bf0734a364c5588b'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0x000000000004598d17aad017bf0734a364c5588b#code
  copies: 4
  family: 084bc264d64e31c2e0e92511f24135b1
  upgradeable: 'yes'
  admin: '0x61e8ac0a758afeefbd556f713ecf0a8cbd00288f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15702
impact: liveness
action: Set a new fill signer with setAtomicFillSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: impl
  call: '0x000000000004598d17aad017bf0734a364c5588b'
  fn: implementation()(address)
  is: '0x5b46c09abf741d94d49bfb886bd1dba0a5743ddb'
  says: the proxy stores implementation 0x5b46c09a...
  for:
  - upgradeable
- id: impl-slot
  storage: '0x000000000004598d17aad017bf0734a364c5588b'
  slot: '0x911c5a209f08d5ec5e'
  is: '0x0000000000000000000000005b46c09abf741d94d49bfb886bd1dba0a5743ddb'
  says: the beacon implementation slot holds 0x5b46c09a...
  for:
  - notes
- id: fallback-src
  source: '0x000000000004598d17aad017bf0734a364c5588b'
  file: node_modules/@rhinestone/compact-utils/src/aux/Proxy.sol
  line: 48
  has: _delegate(implementation());
  says: every call the proxy does not handle itself is delegate-called to the stored implementation
  for:
  - notes
- id: upgrade-src
  source: '0x000000000004598d17aad017bf0734a364c5588b'
  file: node_modules/solady/src/utils/UpgradeableBeacon.sol
  line: 148
  has: function upgradeTo(address newImplementation) public virtual onlyOwner {
  says: the owner can replace the implementation
  for:
  - upgradeable
- id: owner
  call: '0x000000000004598d17aad017bf0734a364c5588b'
  fn: owner()(address)
  is: '0x61e8ac0a758afeefbd556f713ecf0a8cbd00288f'
  says: the owner is 0x61e8ac0a...
  for:
  - evidence-3
  - upgradeable
- id: owner-nonce
  nonce: '0x61e8ac0a758afeefbd556f713ecf0a8cbd00288f'
  min: 3256
  says: the owner's account has sent thousands of transactions, so its key is live
  for:
  - upgradeable
- id: recover
  bytecode: '0x5b46c09abf741d94d49bfb886bd1dba0a5743ddb'
  has: 6020600160805f825afa51905f6060526040523d6116095750505050506115c9565b6001600160a01b03160361181a57
  says: the signed path calls the ecrecover precompile with all remaining gas and compares the recovered address
    with the stored signer
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x5b46c09abf741d94d49bfb886bd1dba0a5743ddb'
  has: 7fc4b2004c4b34d318073de888df54afc687a3e138e1c2fb1900864361208d103954169384156118825780604014611842576041146115d657
  says: the signed path loads the stored fill signer, reverts if it is unset, and accepts 64- or 65-byte signatures
  for:
  - evidence-1
  - justification
  - what
- id: mismatch
  bytecode: '0x5b46c09abf741d94d49bfb886bd1dba0a5743ddb'
  has: 5b7fcd017cfa
  says: a recovered address other than the stored signer reverts with error 0xcd017cfa
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x5b46c09abf741d94d49bfb886bd1dba0a5743ddb'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: signer
  storage: '0x000000000004598d17aad017bf0734a364c5588b'
  slot: '0xc4b2004c4b34d318073de888df54afc687a3e138e1c2fb1900864361208d1039'
  is: '0x0000000000000000000000012eeda3e941852d4e4a530e5e07bb58e900691248'
  says: the stored fill signer is 0x2eeda3e9...
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x2eeda3e941852d4e4a530e5e07bb58e900691248'
  is: empty
  says: the fill signer's account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x2eeda3e941852d4e4a530e5e07bb58e900691248'
  is: 0
  says: the fill signer's account has never sent a transaction
  for:
  - evidence-2
- id: setter-selector
  selector: '0x5b46c09abf741d94d49bfb886bd1dba0a5743ddb'
  fn: setAtomicFillSigner(address)
  says: the implementation has setAtomicFillSigner
  for:
  - action
  - evidence-3
- id: setter
  bytecode: '0x5b46c09abf741d94d49bfb886bd1dba0a5743ddb'
  has: 7f63d5fbb05ca49b29322ab8f13531f337b892124cc5d4c5f79ea11c61670fd49660206001600160a01b0361101f61198a565b6110276121de565b16807fffffffffffffffffffffffff00000000000000000000000000000000000000007fc4b2004c4b34d318073de888df54afc687a3e138e1c2fb1900864361208d1039541617
  says: setAtomicFillSigner checks the caller's role, then writes the new address into the signer slot and emits
    FillSignerSet
  for:
  - action
  - evidence-3
  - justification
  - what
- id: role-gate
  bytecode: '0x5b46c09abf741d94d49bfb886bd1dba0a5743ddb'
  has: 5b335f9081527f9f3a03bfea4d0ecbe152bfafa7190631993237a7ac2a7440c2a09461c1bf4211602052604090205460ff161561221657565b7fe2517d3f000000000000000000000000000000000000000000000000000000005f523360045261100160245260445ffd
  says: the setter's role check reads the caller's flag in mapping 0x9f3a03bf... and reverts for role 0x1001 otherwise
  for:
  - action
  - evidence-3
  - justification
- id: owner-role
  storage: '0x000000000004598d17aad017bf0734a364c5588b'
  slot: '0xcfebf6ec95d89f1a3c3ac9d10aa0a4057da0b9101ad04f954990ef47966af3c2'
  is: 1
  says: the owner's flag in the setter's role mapping is set
  for:
  - action
  - evidence-3
  - justification
- id: owner-hasrole
  call: '0x000000000004598d17aad017bf0734a364c5588b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000001001'
  - '0x61e8ac0a758afeefbd556f713ecf0a8cbd00288f'
  is: true
  says: the owner holds role 0x1001
  for:
  - notes
- id: used
  tx: '0x019ca5a4eaa565a3de60cc02581a9e29a5d35e9b12846e0cd5c2816f06a6d9da'
  to: '0x000000000004598d17aad017bf0734a364c5588b'
  ok: true
  says: a call to the signed function of this address succeeded at block 26,344,204
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64c5588b-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Beacon-style router proxy whose own code is verified (''Proxy'') and whose implementation 0x5b46c09a
    (a custom slot) is unverified, read from bytecode and a decompile: signed fills need an ECDSA signature from
    the stored fill signer 0x2eeda3e9, a key account; no ERC-1271; the owner, a live key account holding role 0x1001,
    replaces it with setAtomicFillSigner. Re-rated from LOW to INFORMATIONAL PQ-17; a candidate on bytecode evidence.
    The refuter agrees. The header names no proxy_of, since the tool reads the custom slot as no proxy; the notes
    name the implementation.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that pass at the block: a stored, replaceable ECDSA fill signer recovered with all remaining gas and no ERC-1271 path, and a setter the live owner holds the role for. That fits PQ-17 INFORMATIONAL, and the open questions keep the card a candidate."
  claims: "bce8cd1090039a438f5bb863b556bdfe84d3cf3afbbfdc577d768c4c4c0188dd"
related: []
---

## What happens

The router's signed fill function accepts a call only when ECDSA recovers the stored fill signer from its signature. If that signer's account takes real code, the function reverts until a new signer is set; an EIP-7702 delegation keeps working.

## Evidence

- [The router's code](https://etherscan.io/address/0x5b46c09abf741d94d49bfb886bd1dba0a5743ddb#code) recovers the signer with all remaining gas and reverts unless it equals the stored signer.
- The stored [fill signer](https://etherscan.io/address/0x2eeda3e941852d4e4a530e5e07bb58e900691248) has no code and has never sent a transaction.
- [setAtomicFillSigner](https://etherscan.io/address/0x5b46c09abf741d94d49bfb886bd1dba0a5743ddb#code) replaces the signer; the router's owner holds the role it requires.

## Reviewer notes

### Mechanism

The address is a beacon-style proxy: its fallback delegate-calls the implementation it stores (slot 0x911c5a209f08d5ec5e), 0x5b46c09a..., which is unverified. The function with selector 0x00000000 (the one real transactions call) loads the fill signer from slot 0xc4b2004c..., accepts a 64- or 65-byte signature, calls the ecrecover precompile with all remaining gas, and reverts with error 0xcd017cfa when the recovered address differs from the stored signer. setAtomicFillSigner (0x12e827f4) checks the caller's flag in role mapping 0x9f3a03bf..., reverting with AccessControlUnauthorizedAccount(caller, 0x1001) otherwise, and writes the new signer into the same slot. The owner 0x61e8ac0a... holds role 0x1001 at the block and can also upgrade the implementation. The header names no proxy_of: the tool reads this custom slot as no proxy and the address's own (proxy) code as verified; the implementation's code is unverified.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has neither the 0x1626ba7e nor the 0x20c13b0b selector, and the only call on the signed path is to the precompile.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: an unset key: the signer slot holds 0x2eeda3e9..., the one address the study's traces saw recovered (1,424 times up to block 26,438,893).
- Ruled out: an implementation not in use: this address is the proxy itself and is called (a successful call to the signed function in transaction 0x019ca5a4..., block 26,344,204).

### Questions

- Do the router's unsigned routing functions (selectors 0x0fbb12dc and 0x69d68c98) let a caller perform the same fills without the fill signer's signature? Their bytecode has no signature check, and the decompiled reading cannot tell what they route.
- Who holds the fill signer key 0x2eeda3e9..., and do other accounts than the owner hold role 0x1001 (RoleGranted logs since deployment)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
