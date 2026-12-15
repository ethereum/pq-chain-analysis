---
id: contract-6afd47ae-rotate-signer-before-migrating
format: 2
title: Loot box verifier key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Whitelist opens fail once the verifier's account has real code; the owner can replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  code: bytecode
  code_url: https://etherscan.io/address/0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d#code
  proxy_of: '0x387824ccc4832f98669b32a2afada7e334193abd'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcb036ca37abd4047ec653a6ae404cd108e05878d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the verifier with setVerifier before the verifier key's account moves to real code.
evidence_level: bytecode
checks:
- id: verifier
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  fn: verifier()(address)
  args: []
  is: '0xE5B5447ee50e79dF4B6b80E08B0969abF280F923'
  says: the proxy's stored verifier key at the block
  for:
  - what
- id: verifier-slot
  storage: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000160'
  is: '0x000000000000000000000000e5b5447ee50e79df4b6b80e08b0969abf280f923'
  says: the verifier is kept in storage slot 0x160
  for:
  - evidence-1
- id: verifier-eoa
  code: '0xe5b5447ee50e79df4b6b80e08b0969abf280f923'
  is: empty
  says: the verifier's account has no code at the block
  for:
  - notes
- id: verifier-nonce
  nonce: '0xe5b5447ee50e79df4b6b80e08b0969abf280f923'
  is: 0
  says: the verifier key has never sent a transaction; it signs off chain
  for:
  - notes
- id: sig-test
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  fn: verifyMessage(uint256,address,uint256,uint256,uint256,bytes)(bool)
  args:
  - 1
  - '0x1111111111111111111111111111111111111111'
  - 2
  - 3
  - 4
  - '0x1b3582145c2fa1f1dacfbeeb9cb5e650940b22e73ca9d1dac6887739561dfdc27e08a63aa1b588897152e8465ab92cd911132e21d39a1140573c8c6016c3d0c41c'
  override:
    '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000160': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: with a test key stored as verifier, its personal_sign ECDSA signature over encodeData passes verifyMessage
  for:
  - evidence-1
  - justification
  - what
- id: sig-real
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  fn: verifyMessage(uint256,address,uint256,uint256,uint256,bytes)(bool)
  args:
  - 1
  - '0x1111111111111111111111111111111111111111'
  - 2
  - 3
  - 4
  - '0x1b3582145c2fa1f1dacfbeeb9cb5e650940b22e73ca9d1dac6887739561dfdc27e08a63aa1b588897152e8465ab92cd911132e21d39a1140573c8c6016c3d0c41c'
  is: false
  says: 'the same signature fails against the real verifier: the recovered address is compared with slot 0x160'
  for:
  - evidence-1
  - what
- id: no-1271
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  fn: verifyMessage(uint256,address,uint256,uint256,uint256,bytes)(bool)
  args:
  - 1
  - '0x1111111111111111111111111111111111111111'
  - 2
  - 3
  - 4
  - '0x1b3582145c2fa1f1dacfbeeb9cb5e650940b22e73ca9d1dac6887739561dfdc27e08a63aa1b588897152e8465ab92cd911132e21d39a1140573c8c6016c3d0c41c'
  override:
    '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000160': '0x0000000000000000000000002222222222222222222222222222222222222222'
    '0x2222222222222222222222222222222222222222':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: false
  says: 'a verifier with code that answers ERC-1271 yes to everything is not asked: the check is ECDSA only'
  for:
  - justification
  - what
- id: whitelist
  bytecode: '0x387824ccc4832f98669b32a2afada7e334193abd'
  has: 4c6f6f74426f78236f70656e3a2055736572206e6f7420696e2077686974654c
  says: 'open reverts ''LootBox#open: User not in whiteList'' when verifyMessage fails, for whitelist boxes'
  for:
  - evidence-1
  - what
- id: setter-nonowner
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: setVerifier is restricted to the owner
  for:
  - action
  - evidence-2
  - justification
- id: setter-owner
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xee323b39a8ccf2aa3625cffa296b47d3ef57b7f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner can call setVerifier at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  fn: owner()(address)
  args: []
  is: '0xEe323B39A8cCf2Aa3625cFFA296b47D3EF57b7f3'
  says: the proxy's owner at the block
  for:
  - evidence-2
- id: owner-eoa
  code: '0xee323b39a8ccf2aa3625cffa296b47d3ef57b7f3'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0xee323b39a8ccf2aa3625cffa296b47d3ef57b7f3'
  min: 209
  says: 'the owner key has sent 209 transactions: it is live'
  for:
  - action
- id: admin-owner
  call: '0xcb036ca37abd4047ec653a6ae404cd108e05878d'
  fn: owner()(address)
  args: []
  is: '0xEe323B39A8cCf2Aa3625cFFA296b47D3EF57b7f3'
  says: the same key owns the proxy admin, so it can also upgrade the code
  for:
  - notes
- id: last-id
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  fn: lastId()(uint256)
  args: []
  is: '10'
  says: ten loot boxes have been created
  for:
  - what
- id: box-1
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  data: '0xc4f773ff00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'LootBox#open: LOOTBOX_CANCELLED'
  says: loot box 1 is cancelled at the block
  for:
  - what
- id: box-2
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  data: '0xc4f773ff00000000000000000000000000000000000000000000000000000000000000020000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'LootBox#open: LOOTBOX_CANCELLED'
  says: loot box 2 is cancelled at the block
  for:
  - what
- id: box-3
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  data: '0xc4f773ff00000000000000000000000000000000000000000000000000000000000000030000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'LootBox#open: LOOTBOX_CANCELLED'
  says: loot box 3 is cancelled at the block
  for:
  - what
- id: box-4
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  data: '0xc4f773ff00000000000000000000000000000000000000000000000000000000000000040000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'LootBox#open: NOT_IN_DURATION'
  says: loot box 4 is outside its opening window at the block
  for:
  - what
- id: box-5
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  data: '0xc4f773ff00000000000000000000000000000000000000000000000000000000000000050000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'LootBox#open: LOOTBOX_CANCELLED'
  says: loot box 5 is cancelled at the block
  for:
  - what
- id: box-6
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  data: '0xc4f773ff00000000000000000000000000000000000000000000000000000000000000060000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'LootBox#open: NOT_IN_DURATION'
  says: loot box 6 is outside its opening window at the block
  for:
  - what
- id: box-7
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  data: '0xc4f773ff00000000000000000000000000000000000000000000000000000000000000070000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'LootBox#open: NOT_IN_DURATION'
  says: loot box 7 is outside its opening window at the block
  for:
  - what
- id: box-8
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  data: '0xc4f773ff00000000000000000000000000000000000000000000000000000000000000080000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'LootBox#open: NOT_IN_DURATION'
  says: loot box 8 is outside its opening window at the block
  for:
  - what
- id: box-9
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  data: '0xc4f773ff00000000000000000000000000000000000000000000000000000000000000090000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'LootBox#open: NOT_IN_DURATION'
  says: loot box 9 is outside its opening window at the block
  for:
  - what
- id: box-10
  call: '0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d'
  data: '0xc4f773ff000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'LootBox#open: NOT_IN_DURATION'
  says: loot box 10 is outside its opening window at the block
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
- who: r-6afd47ae, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Loot box proxy (runs 0x387824cc, unverified; bytecode evidence, so a candidate): whitelist boxes
    open only with an ecrecover signature from the stored verifier, with no ERC-1271 path. The live owner (209 transactions)
    can replace it with setVerifier. All ten boxes are cancelled or past their window, but the owner can create
    new ones, so the path is dormant, not closed. A migration notice, INFORMATIONAL. The refuter agreed, with no
    objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Checks sig-test, sig-real and no-1271 show an ECDSA-only check against slot 0x160; setVerifier is owner-only and callable by the live owner; all ten boxes ended 2023-02-10..16 (ceabd298), paused() is false."
  claims: "b7b67ad5ed18d51b123f3472f0423a3dd8e600229467afb404a1557f70aa33f4"
related: []
---

## What happens

This loot box contract opens whitelist boxes only with an ECDSA signature from one stored verifier key; it never asks a signer with code through ERC-1271. If that key's account takes real code, those opens fail; an EIP-7702 delegation keeps working. All ten boxes are cancelled or past their window.

## Evidence

- [The code](https://etherscan.io/address/0x387824ccc4832f98669b32a2afada7e334193abd#code) checks the open signature against the stored verifier and reverts 'User not in whiteList' otherwise.
- [The proxy](https://etherscan.io/address/0x6afd47ae2e3d30cd9bb3c4d17fc1204bd0f7923d#readProxyContract) has its owner able to replace the verifier with setVerifier.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0x387824cc. open() (selector 0xc4f773ff) branches on the loot box's kind; for the whitelist kind it calls the internal verifyMessage (0x0b06), which hashes encodeData(id, user, amount, ...), wraps it as an Ethereum signed message, recovers it with OpenZeppelin ECDSA (no ERC-1271 branch) and compares the result with storage slot 0x160, the verifier. A false result reverts 'LootBox#open: User not in whiteList'. setVerifier (0x5437988d) is onlyOwner; the owner is a live account without code that also owns the proxy admin. The verifier key 0xe5b5447e has no code and nonce 0. At the block all ten loot boxes are cancelled or outside their window (Feb 2023).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: with a stub verifier that answers yes to every isValidSignature, verifyMessage still returns false, and neither ERC-1271 selector is in the code
- Ruled out: a rated issue: the recovery uses OpenZeppelin ECDSA with all gas forwarded (no fixed gas amount), and a whitelist signature is checked once at open, so nobody holds it to act on later
- Ruled out: path closed for good: new loot box settings can still be created (an eth_call of createLootBoxSettings with a fresh key id succeeds), so the signed path can reopen

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
