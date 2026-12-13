---
id: contract-f30a8723-signed-shortcut-lost
format: 2
title: Owner-signed whitelist mints fail for an owner account with real code
status: candidate
severity: INFORMATIONAL
justification: 'Dormant: the owner has real code and all tokens are minted; a live key can take ownership back and
  reopen it.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  code: bytecode
  code_url: https://etherscan.io/address/0xf30a8723373195c4ce403bdc88f138949a8c5f98#code
  copies: 1
  upgradeable: 'no'
  admin: '0x41829ffdb1c0272ffc6d07fcac247c6bf8b39b83'
value:
  usd: 180
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Admit minters with allowlistAddresses, not signatures, if ownership goes back to a key whose account may
  take real code.
evidence_level: bytecode
checks:
- id: sel-wl
  selector: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  fn: mintWhitelistTo(address,uint256,bytes32,bytes)
  says: the code has the signed whitelist mint
  for:
  - evidence-1
  - what
- id: wl-owner-compare
  bytecode: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  has: 5b611448611077565b73ffffffffffffffffffffffffffffffffffffffff1661146884846124d2565b73ffffffffffffffffffffffffffffffffffffffff16146114be57
  says: the whitelist mint compares owner() (0x1077) with the recovered signer (0x24d2) and reverts unless they
    are equal
  for:
  - evidence-1
  - what
- id: owner-slot
  bytecode: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  has: 5b6000600360009054
  says: owner() reads the address in storage slot 3
  for:
  - evidence-1
  - what
- id: recover-gas
  bytecode: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  has: 5afa
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - what
- id: owner
  call: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  fn: owner()(address)
  is: '0x41829ffdb1c0272ffc6d07fcac247c6bf8b39b83'
  says: the owner at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x41829ffdb1c0272ffc6d07fcac247c6bf8b39b83'
  is: contract
  says: the owner holds real contract code, so no ECDSA signature recovers it
  for:
  - evidence-2
  - justification
  - what
- id: owner-admin
  storage: '0x41829ffdb1c0272ffc6d07fcac247c6bf8b39b83'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xb0687d8f9bbf12790ebb36678f7728d4984d70a6'
  says: the owner is an EIP-1967 proxy whose admin is 0xb0687d8f
  for:
  - evidence-2
- id: pa-owner
  call: '0xb0687d8f9bbf12790ebb36678f7728d4984d70a6'
  fn: owner()(address)
  is: '0x2be267fd0ad005fb0c64c6249524bb9750bc02af'
  says: the proxy admin is owned by 0x2be267fd
  for:
  - notes
- id: pa-owner-eoa
  code: '0x2be267fd0ad005fb0c64c6249524bb9750bc02af'
  is: empty
  says: the proxy admin's owner is an account without code
  for:
  - notes
- id: pa-upgrade
  selector: '0xb0687d8f9bbf12790ebb36678f7728d4984d70a6'
  fn: upgrade(address,address)
  says: the proxy admin can upgrade the owner proxy
  for:
  - notes
- id: minted
  call: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  fn: getNumberOfMintedTokens()(uint256)
  is: 2500
  says: 2,500 tokens are minted
  for:
  - justification
  - what
- id: max-supply
  storage: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  slot: '0x6'
  is: 2500
  says: the supply cap in slot 6 is 2,500
  for:
  - what
- id: cap
  bytecode: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  has: 5b600654611e4a600461232e565b10
  says: every mint requires the minted count (slot 4) to be below the cap (slot 6)
  for:
  - justification
  - what
- id: flags
  storage: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  slot: '0x9'
  is: 0
  says: 'slot 9 is zero: the contract is not paused and the allowlist flag is off'
  for:
  - notes
- id: mintto-allowlist
  bytecode: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  has: 5b6000600960009054906101000a900460ff161580610d495750600a600033
  says: mintTo requires an allowlisted caller (slot 0x0a) only while the allowlist flag (slot 9, byte 0) is set,
    with no signature
  for:
  - action
- id: allowlist-onlyowner
  bytecode: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  has: 5b6115836119f6565b73ffffffffffffffffffffffffffffffffffffffff166115a1611077565b73ffffffffffffffffffffffffffffffffffffffff1614
  says: allowlistAddresses (0x157b) requires the caller to be owner()
  for:
  - action
- id: transfer-onlyowner
  selector: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  fn: transferOwnership(address)
  says: the code has transferOwnership, which replaces the owner
  for:
  - action
- id: no-1271
  bytecode: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: setmax-onlyowner
  bytecode: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  has: 5b6000610f6c6119f6565b73ffffffffffffffffffffffffffffffffffffffff16610f8a611077565b73ffffffffffffffffffffffffffffffffffffffff1614610fe057
  says: setMaxSupply (0x6f8b44b0, body 0x0f62) requires msg.sender == owner() and then stores the new cap in slot
    6
  for:
  - justification
  - what
- id: oimpl-no-allowlist
  selector: '0x454853dcd2fc5e81ae10a5708016a6412546c013'
  fn: allowlistAddresses(address[])
  absent: true
  says: the owner contract's code never builds a call to allowlistAddresses
  for:
  - notes
- id: oimpl-onlyowner
  bytecode: '0x454853dcd2fc5e81ae10a5708016a6412546c013'
  has: 5b610b1a611921565b73ffffffffffffffffffffffffffffffffffffffff16610b386113c4565b73ffffffffffffffffffffffffffffffffffffffff1614610b8e57
  says: the owner contract's function at 0x0b12 (selector 0x29872f7f) requires msg.sender == its owner()
  for:
  - justification
  - what
- id: oimpl-transfer-token
  bytecode: '0x454853dcd2fc5e81ae10a5708016a6412546c013'
  has: 5b60ce60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1663f2fde38b
  says: that function calls transferOwnership on the address stored in slot 0xce
  for:
  - what
- id: oimpl-target
  storage: '0x41829ffdb1c0272ffc6d07fcac247c6bf8b39b83'
  slot: '0xce'
  is: '0xf30a8723373195c4ce403bdc88f138949a8c5f98'
  says: slot 0xce of the owner contract holds this token
  for:
  - what
- id: owner-owner
  call: '0x41829ffdb1c0272ffc6d07fcac247c6bf8b39b83'
  fn: owner()(address)
  is: '0x2be267fd0ad005fb0c64c6249524bb9750bc02af'
  says: the owner contract is owned by 0x2be267fd
  for:
  - justification
  - what
- id: owner-owner-eoa
  code: '0x2be267fd0ad005fb0c64c6249524bb9750bc02af'
  is: empty
  says: 0x2be267fd is a key without code, presumed live
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f30a8723, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/justification: the owner contract 0x41829ffd (impl 0x454853dc) cannot call allowlistAddresses;
    the card should say minters can be admitted only after the owner contract''s owner, EOA 0x2be267fd, takes token
    ownership back via 0x29872f7f; justification: dormancy is lifted by one call of live EOA 0x2be267fd (owner-only
    0x29872f7f on the owner contract calls transferOwnership on this token), not by an upgrade; the card should
    name this reopening condition, and that the cap has an owner-only s (the card was edited after this answer)'
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified NFT token read from bytecode: the whitelist mint recovers a signature with ECDSA and
    requires it to equal owner(), with no ERC-1271 path; allowlistAddresses, owner-only, admits minters directly.
    Dormant at the block: the owner is a proxy contract with real code (so no signature passes) and all 2,500 tokens
    are minted. The author moved it to signed-shortcut-lost (PQ-19, INFORMATIONAL, was LOW) because the owner admits
    minters directly, and left open whether the path can reopen. Refuter objections, resolved by me with its checks:
    (1) the owner contract has no call to allowlistAddresses, so it cannot admit minters today; corrected what-3.
    (2) the path is not closed for good: the live key 0x2be267fd owns the owner contract, whose owner-only function
    0x29872f7f transfers this token''s ownership back, and setMaxSupply is owner-only here, so one call reopens
    it with no upgrade; the justification now says so and the question is removed. A dormant path a live key can
    reopen stays a notice. Candidate on bytecode evidence. Refuter''s answer kept as refute-before-edit.json.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: wl-owner-compare ties the whitelist mint to owner(); owner-code, minted/cap and owner-owner-eoa show a dormant path a live key can reopen beside owner-only allowlistAddresses"
  claims: "c5b537b9534239bae3240b3394b92be4f9661fe2a10c4c6dd37886af17d8ad4a"
related: []
---

## What happens

This token's whitelist mint accepts a signature only if it recovers the contract's owner. Its owner is a contract with real code, so no signature passes; all 2,500 tokens are minted. A live key that owns that contract can take this token back in one call and raise the cap, reopening the mint.

## Evidence

- The [contract's code](https://etherscan.io/address/0xf30a8723373195c4ce403bdc88f138949a8c5f98#code) recovers the whitelist signer with ECDSA and requires it to equal owner().
- The [owner](https://etherscan.io/address/0x41829ffdb1c0272ffc6d07fcac247c6bf8b39b83#code) is an upgradeable proxy contract, not a key that can sign.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. mintWhitelistTo(address,uint256,bytes32,bytes) (entry 0x13ee) requires msg.value >= price * amount, then compares owner() (slot 3) with the address recovered from the caller's hash under the eth_sign prefix (0x24d2, OpenZeppelin ECDSA, forwarding all gas to the precompile), requires the signature unused (mapping at slot 0x0b), and mints through the shared internal mint (0x1d5e), which requires not paused (slot 9, byte 1), one mint per address (slot 0x0d), minted count (slot 4) below the cap (slot 6) and amount at most slot 7. mintTo (0x0ce2) reaches the same internal mint with no signature, requiring an allowlisted caller only while the allowlist flag (slot 9, byte 0) is set; allowlistAddresses, setAllowList, setMaxSupply and transferOwnership are owner-only. At the block the owner is 0x41829ffd..., a transparent upgradeable proxy (real code), so no ECDSA signature can recover it; the minted count equals the cap (2,500); slot 9 is zero (not paused, allowlist off). The owner proxy's admin is a ProxyAdmin owned by 0x2be267fd..., an account without code, which can upgrade the owner proxy; new code there could call transferOwnership or setMaxSupply here, so the path is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the recovered address is compared with owner() directly, and the code has no isValidSignature selector (0x1626ba7e).
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards GAS (bytes 5afa after GAS), so EIP-8151 breaks nothing by itself here; the dossier lists no replays.
- Ruled out: the old root issue (rotate the signer before migrating): the owner can admit minters by a direct owner-only call (allowlistAddresses) and mintTo needs no signature while the allowlist is off, so the signed path is a shortcut beside a direct one.
- Ruled out: a live signed mint today: the owner has real code and the minted count equals the cap; reopening needs the owner proxy's admin to upgrade it.
- Ruled out: admitting minters directly today: the owner contract's code has no call to allowlistAddresses, so only after ownership returns to a key can minters be admitted directly (allowlistAddresses is owner-only).
- Ruled out: closed for good: the live key 0x2be267fd owns the owner contract, whose owner-only function 0x29872f7f calls transferOwnership on this token, and setMaxSupply is owner-only here, so one call reopens the path; no upgrade is needed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
