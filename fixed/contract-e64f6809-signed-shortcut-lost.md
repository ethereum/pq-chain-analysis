---
id: contract-e64f6809-signed-shortcut-lost
format: 2
title: Minters lose signed bridge minting when their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A minter whose account takes real code loses signed bridge mints; it can still mint by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe64f6809b6675b4955f0fd831cc72511811202a5'
  code: bytecode
  code_url: https://etherscan.io/address/0xe64f6809b6675b4955f0fd831cc72511811202a5#code
  proxy_of: '0x23fc5247ddc138dd2012c13b292e36b98fc694a8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a minter's account moves to real code, mint by direct calls from it, or have the owner add a new
  minter key with setMinter.
evidence_level: bytecode
checks:
- id: recover-to-minter
  bytecode: '0x23fc5247ddc138dd2012c13b292e36b98fc694a8'
  has: 5afa158015612045573d6000803e3d6000fd5b505050602060405103516112b256
  says: bridgeIn calls the recovery with all remaining gas and passes the recovered address to the minter lookup
  for:
  - evidence-1
  - justification
  - what
- id: bridge-ok
  call: '0xe64f6809b6675b4955f0fd831cc72511811202a5'
  data: '0x6c7644ec000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000001cc2e10379ebb56264a87f31f6d7235e190e7e4fb3e39af6f9a3d6e48e4f054e31696d643484ef89b510f97f384b467509d61dcf579babc349fc595a268c421b79'
  override:
    '0xe64f6809b6675b4955f0fd831cc72511811202a5':
      stateDiff:
        '0x587ad5d28129e3845fa797894cd9310dec60fd53bf0db883aa2d0ec02b959fe5': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a bridge instruction signed by a key made a minter (storage override) mints
  for:
  - evidence-1
  - justification
  - what
- id: bridge-bad
  call: '0xe64f6809b6675b4955f0fd831cc72511811202a5'
  data: '0x6c7644ec000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000001cc2e10379ebb56264a87f31f6d7235e190e7e4fb3e39af6f9a3d6e48e4f054e31696d643484ef89b510f97f384b467509d61dcf579babc349fc595a268c421b79'
  reverts_with: '0x8baa579f'
  says: the same instruction signed by a key that is not a minter is refused
  for:
  - evidence-1
  - justification
  - what
- id: mint-seq
  bytecode: '0x23fc5247ddc138dd2012c13b292e36b98fc694a8'
  has: 5b610a1d336112b2565b610a5357
  says: mint looks up the caller in the minter set before minting
  for:
  - evidence-2
  - justification
  - what
- id: mint-direct-ok
  call: '0xe64f6809b6675b4955f0fd831cc72511811202a5'
  from: '0xff73f6b027e74232107ca67b41b6b838aa324a8d'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a minter mints by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-direct-bad
  call: '0xe64f6809b6675b4955f0fd831cc72511811202a5'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf8d2906c'
  says: a caller that is not a minter cannot mint
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x23fc5247ddc138dd2012c13b292e36b98fc694a8'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: minter-a
  call: '0xe64f6809b6675b4955f0fd831cc72511811202a5'
  fn: isMinter(address)(bool)
  args:
  - '0xff73f6b027e74232107ca67b41b6b838aa324a8d'
  is: true
  says: 0xff73f6b0 is a minter
  for:
  - evidence-3
- id: minter-b
  call: '0xe64f6809b6675b4955f0fd831cc72511811202a5'
  fn: isMinter(address)(bool)
  args:
  - '0xa0d355b1822efd58bd0e30e61687aca3fbb74ab0'
  is: true
  says: 0xa0d355b1 is a minter
  for:
  - evidence-3
- id: code-a
  code: '0xff73f6b027e74232107ca67b41b6b838aa324a8d'
  is: empty
  says: the first minter is an account without code
  for:
  - evidence-3
- id: code-b
  code: '0xa0d355b1822efd58bd0e30e61687aca3fbb74ab0'
  is: contract
  says: the second minter is a contract
  for:
  - evidence-3
- id: supply
  call: '0xe64f6809b6675b4955f0fd831cc72511811202a5'
  fn: totalSupply()(uint256)
  is: 0
  says: nothing is minted at the block
  for:
  - what
- id: name
  call: '0xe64f6809b6675b4955f0fd831cc72511811202a5'
  fn: name()(string)
  is: testup
  says: the token's name
  for:
  - what
- id: owner
  call: '0xe64f6809b6675b4955f0fd831cc72511811202a5'
  fn: owner()(address)
  is: '0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4'
  says: the owner
  for:
  - action
- id: owner-nonce
  nonce: '0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4'
  min: 140
  says: the owner has sent transactions and is live
  for:
  - action
- id: setminter-ok
  call: '0xe64f6809b6675b4955f0fd831cc72511811202a5'
  from: '0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4'
  data: '0xcf456ae70000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the owner can add a minter
  for:
  - action
- id: setminter-bad
  call: '0xe64f6809b6675b4955f0fd831cc72511811202a5'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xcf456ae70000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x30cd7471'
  says: no one else can add a minter
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e64f6809, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: testup token proxy (unverified implementation 0x23fc5247): bridgeIn mints on a minter''s ECDSA signature,
    while mint lets the same minter act directly; PQ-19 notice, INFORMATIONAL, since a minter whose account takes
    real code loses only the signed shortcut. Refuter agreed with no objections; use stays open (supply zero), so
    the card remains a candidate.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridgeIn's recovered signer goes straight to the minter lookup (bridge-ok/bridge-bad), and mint stays open by direct call to a minter (mint-direct-ok), with no ERC-1271 path."
  claims: "eaaa2db1548ad3d466983e144a3db60c68ad322ec68b520474aed6e3bde8155b"
related: []
---

## What happens

This upgradeable token, named testup, mints when a minter signs a bridge instruction or when a minter calls mint directly. A minter whose account takes real code loses the signed path but keeps the direct one; an EIP-7702 delegation keeps working. Its supply is zero.

## Evidence

- [bridgeIn](https://etherscan.io/address/0x23fc5247ddc138dd2012c13b292e36b98fc694a8#code) recovers the signer of an instruction and mints only when that address is a minter.
- [mint](https://etherscan.io/address/0x23fc5247ddc138dd2012c13b292e36b98fc694a8#code) lets a minter mint by a direct call, with no signature.
- [Two minters are set](https://etherscan.io/address/0xe64f6809b6675b4955f0fd831cc72511811202a5): one account without code and one contract.

## Reviewer notes

### Mechanism

The proxy runs unverified UUPS code at 0x23fc5247. bridgeIn((id, amount, to, v, r, s)) returns early on a zero amount, refuses an id already fulfilled, hashes the instruction under an EIP-712 domain, and sends it to the ecrecover precompile with all remaining gas (GAS before STATICCALL at 0x2033). The recovered address goes straight to the minter lookup at 0x12b2 (mapping keyed by keccak of a fixed seed and the address); a non-minter gives status 3, which reverts with 0x8baa579f. A minter's signature marks the id fulfilled and mints amount to `to`. A signed call with a key made a minter by a storage override succeeds at the block; the same call without it reverts. mint(to, amount) checks isMinter(msg.sender) (0x0a14), reverts 0xf8d2906c for others, and mints with no signature. setMinter is owner-only (0x30cd7471 for others); the owner is an account without code with 140 transactions. Two minters are set: 0xff73f6b0, an account without code that has sent nothing, and 0xa0d355b1, a contract, which can only use mint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a minter with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a fixed gas amount to the precompile: the recovery forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: a signature rechecked later: a minter that migrates can still fulfil a pending instruction with a direct mint, so this is a notice.
- Ruled out: permit beside approve for holders is a second signed shortcut of the same kind; the supply is zero, so no holder has one at the block.
- Ruled out: an unused implementation: this is the proxy, initialized, with an owner and two minters; no other account runs this code in the study's scan.

### Questions

- Has bridgeIn or mint ever been called at this address? The supply is zero at the block and the dossier holds no record of use; its Transfer logs since deployment at block 15,763,681 need a scan.
- Who holds the minter key 0xff73f6b027e74232107ca67b41b6b838aa324a8d, which has never sent a transaction?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
