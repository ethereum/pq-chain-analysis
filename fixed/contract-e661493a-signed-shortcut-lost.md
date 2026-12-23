---
id: contract-e661493a-signed-shortcut-lost
format: 2
title: Token minters lose signed bridge mints once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A minter with real code can no longer sign bridge mints; it can still mint by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe661493a2f94cca7f0a7c0566290f9c12e69bd52'
  code: bytecode
  code_url: https://etherscan.io/address/0xe661493a2f94cca7f0a7c0566290f9c12e69bd52#code
  proxy_of: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  copies: 1
  upgradeable: 'yes'
  admin: '0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Mint by direct calls from a minter whose account takes real code, or replace it with setMinter before it
  migrates.
evidence_level: executed
checks:
- id: bridgein-sel
  selector: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: bridgeIn((uint256,uint256,address,uint8,bytes32,bytes32))
  says: the implementation has bridgeIn
  for:
  - what
- id: mint-sel
  selector: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: mint(address,uint256)
  says: the implementation has a direct mint
  for:
  - what
- id: erc1271-absent
  selector: '0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: signed-ok
  call: '0xe661493a2f94cca7f0a7c0566290f9c12e69bd52'
  data: '0x6c7644ec00000000000000000000000000000000000000000000000000000000000bde310000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000001b61ea5f37b6f30a3c4c1c000dba8f738efa33fe90ab87caa63867510d3eb0d414360e7e1dff36a7637447fc3787ff989d771d292c20d4e442f238cfaaf20a22ff'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0xe661493a2f94cca7f0a7c0566290f9c12e69bd52':
      stateDiff:
        '0xe5bd6c14e3ab2ace4a314c8ee54348c450ac2d79754037f82011b9e14c116bf4': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with test key 0xf39fd6e5 flagged as minter, any sender's bridgeIn carrying that key's ECDSA signature mints
    at the block
  for:
  - evidence-1
  - justification
  - what
- id: signed-other
  call: '0xe661493a2f94cca7f0a7c0566290f9c12e69bd52'
  data: '0x6c7644ec00000000000000000000000000000000000000000000000000000000000bde310000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000001b61ea5f37b6f30a3c4c1c000dba8f738efa33fe90ab87caa63867510d3eb0d414360e7e1dff36a7637447fc3787ff989d771d292c20d4e442f238cfaaf20a22ff'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x8baa579f'
  says: the same signed call reverts when the signer is not on the minter list
  for:
  - evidence-1
  - justification
  - what
- id: direct-mint
  call: '0xe661493a2f94cca7f0a7c0566290f9c12e69bd52'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000005'
  from: '0xff73f6b027e74232107ca67b41b6b838aa324a8d'
  is: 0x
  says: a minter mints by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: minter-eoa
  call: '0xe661493a2f94cca7f0a7c0566290f9c12e69bd52'
  fn: isMinter(address)(bool)
  args:
  - '0xff73f6b027e74232107ca67b41b6b838aa324a8d'
  is: true
  says: 0xff73f6b0 is a minter
  for:
  - evidence-2
- id: minter-eoa-code
  code: '0xff73f6b027e74232107ca67b41b6b838aa324a8d'
  is: empty
  says: that minter's account has no code, so its signature counts today
  for:
  - evidence-2
- id: minter-eoa-nonce
  nonce: '0xff73f6b027e74232107ca67b41b6b838aa324a8d'
  is: 0
  says: that minter has sent no transaction
  for:
  - evidence-2
- id: minter-contract
  call: '0xe661493a2f94cca7f0a7c0566290f9c12e69bd52'
  fn: isMinter(address)(bool)
  args:
  - '0x157a89674c9177a0152f05c094dddbc2492478a6'
  is: true
  says: 0x157a8967 is a minter
  for:
  - evidence-2
- id: minter-contract-code
  code: '0x157a89674c9177a0152f05c094dddbc2492478a6'
  is: contract
  bytes: 843
  says: that minter is a contract with real code
  for:
  - evidence-2
- id: supply
  call: '0xe661493a2f94cca7f0a7c0566290f9c12e69bd52'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: the supply is 1,000 tokens of 18 decimals
  for:
  - evidence-2
- id: owner
  call: '0xe661493a2f94cca7f0a7c0566290f9c12e69bd52'
  fn: owner()(address)
  is: '0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4'
  says: the owner
  for:
  - action
- id: owner-code
  code: '0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-nonce
  nonce: '0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4'
  is: 140
  says: the owner has sent 140 transactions
  for:
  - action
- id: setminter-owner
  call: '0xe661493a2f94cca7f0a7c0566290f9c12e69bd52'
  data: '0xcf456ae7000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x830bfab6ddab79f4ae6e845a2b30a28bc5b8cda4'
  is: 0x
  says: the owner can add a minter with setMinter
  for:
  - action
- id: setminter-other
  call: '0xe661493a2f94cca7f0a7c0566290f9c12e69bd52'
  data: '0xcf456ae7000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x30cd7471'
  says: anyone else calling setMinter is refused
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e661493a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-126, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Minter-list token EIP-1967 proxy (added for implementation 0x2769ba68, unverified): bridgeIn mints
    on an ECDSA signature from any listed minter (no ERC-1271 path); a minter can do the same mint by calling mint
    directly (same list, same internal mint, same recipient and amount). Moved from rotate-signer to signed-shortcut-lost
    (PQ-19, INFORMATIONAL, re-rated from LOW). The refuter agreed with no objections; it could not check whether
    anything off chain reads bridgeIn''s instruction-id record. Evidence level set to executed (the override call),
    as for 0xa3e52fe6.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode and override calls back each claim: bridgeIn ECDSA vs minter list, no 1271, direct mint by the same minters, owner-only setMinter. PQ-19 INFORMATIONAL fits."
  claims: "b4be0f59484e08cee43bf9fdf1b5fd0ede6a7c0fc37d0b641924d64582e9877b"
related: []
---

## What happens

This upgradeable token mints a bridged amount when anyone submits an ECDSA signature from an address on its minter list. A minter whose account takes real code stops counting there; an EIP-7702 delegation keeps working. Minters can still mint by a direct call.

## Evidence

- [bridgeIn](https://etherscan.io/address/0x2769ba68c5cf8cafa43decc2ff6e4a2cfe5cfa70#code) mints only when the signature recovers an address on the minter list; the code has no ERC-1271 check.
- [The token](https://etherscan.io/address/0xe661493a2f94cca7f0a7c0566290f9c12e69bd52#readProxyContract) lists two minters, one a key that has sent nothing and one already a contract, and has a supply of 1,000.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified implementation. bridgeIn((uint256 id, uint256 amount, address to, uint8 v, bytes32 r, bytes32 s)) refuses a zero amount and an id already fulfilled (mapping at slot 0x105), hashes an EIP-712 struct (type hash 0x39f7c775..., fields id, to, amount) under DOMAIN_SEPARATOR, calls ecrecover through the precompile with all gas, and requires the recovered address to be flagged in the minter mapping (slot 0x34); otherwise it reverts 0x8baa579f. It then marks the id fulfilled and mints amount to `to`. A state-override call that flags key 1 as minter makes key 1's signature pass at the block; without the flag the same call reverts. multiBridgeIn does the same for a list. mint(address,uint256) lets any minter mint directly. setMinter(address,bool) is owner-only (revert 0x30cd7471 otherwise); the owner is an EOA with 140 transactions. upgradeTo is owner-only too (UUPS).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for minters with code: the isValidSignature(bytes32,bytes) selector is absent from the implementation, and the recovered address is only looked up in the minter mapping.
- Ruled out: a path closed today: the minter 0xff73f6b0 is flagged and is an account without code, and the override call shows no pause or other guard stops a minter's signature at the block; the second minter 0x157a8967 already has real code and cannot sign here, but it mints by direct call.
- Ruled out: a rotate-signer notice: setMinter lets the live owner replace a minter, but the minter itself keeps the same act through mint by a direct call, so the signed path is a shortcut.
- Ruled out: a fixed gas amount: the recovery STATICCALL is given all remaining gas (GAS opcode before it).
- Ruled out: the 65-byte ERC-1271 rule from the 2026-12-13 lessons does not apply: there is no ERC-1271 call to pass a signature to.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
