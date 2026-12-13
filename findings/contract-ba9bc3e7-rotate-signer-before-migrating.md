---
id: contract-ba9bc3e7-rotate-signer-before-migrating
format: 2
title: Deposit whitelist stops admitting users if its signer account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a'
  code: bytecode
  code_url: https://etherscan.io/address/0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a#code
  proxy_of: '0x316aee73586554143cdd3ea48e169611b497dfc3'
  copies: 4
  family: 3fbc7d14ceaa09e18146e5e343d5991a
  upgradeable: 'yes'
  admin: '0x686103772635b9930529b4525685b1b2898c392d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Replace the signer key with setSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a'
  fn: signer()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the stored signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a'
  fn: owner()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0x686103772635b9930529b4525685b1b2898c392d'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - what
- id: wl
  call: '0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a'
  fn: whitelistEnabled()(bool)
  is: true
  says: the whitelist is on at the block
  for:
  - what
- id: gate
  call: '0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a'
  data: '0xbd6df6b100000000000000000000000000000000000000000000000000000000000f424000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x584a7938'
  says: a deposit of 1 USDC by an unregistered account reverts NotWhitelisted()
  for:
  - what
  - whose
- id: sim-ok
  call: '0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a'
  data: '0x028d5d9c6f4b73041f267168eee47c5682539ea5bfd3eb2acde5651378248b4071b2ebd92de88b70efee52cf0c136f103644ad50b7610ff39a51c81aace7fbf8f430f13c000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000410cd74a3d0d643814b2793e2ebeb7667002f15457faab95cfbd1883d7891c0a0f3fd081b50373ac36e5d688bb76d84bd23616e3f57fdad771982dcd0092575ae31c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with slot 6 set to a test key, its ECDSA signature over caller, code, chain id, this address and nonce registers
    the caller
  for:
  - evidence-1
  - justification
  - what
- id: sim-bad
  call: '0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a'
  data: '0x028d5d9c6f4b73041f267168eee47c5682539ea5bfd3eb2acde5651378248b4071b2ebd92de88b70efee52cf0c136f103644ad50b7610ff39a51c81aace7fbf8f430f13c000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000410cd74a3d0d643814b2793e2ebeb7667002f15457faab95cfbd1883d7891c0a0f3fd081b50373ac36e5d688bb76d84bd23616e3f57fdad771982dcd0092575ae31c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: 'the same signature against the stored signer reverts InvalidSignature(): the recovered key is compared
    with slot 6'
  for:
  - evidence-1
  - justification
  - what
- id: len
  call: '0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a'
  data: '0x028d5d9c6f4b73041f267168eee47c5682539ea5bfd3eb2acde5651378248b4071b2ebd92de88b70efee52cf0c136f103644ad50b7610ff39a51c81aace7fbf8f430f13c00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000002222222222222222222222222222222222222222'
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  reverts_with: '0xfce698f7'
  says: 'a signer with code that answers ERC-1271 is never asked: a 96-byte signature reverts ECDSAInvalidSignatureLength'
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x316aee73586554143cdd3ea48e169611b497dfc3'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x316aee73586554143cdd3ea48e169611b497dfc3'
  has: 60a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: setsigner-sel
  selector: '0x316aee73586554143cdd3ea48e169611b497dfc3'
  fn: setSigner(address)
  says: the implementation has setSigner(address)
  for:
  - action
- id: setsigner-owner
  call: '0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a'
  fn: setSigner(address)()
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  is: []
  says: the owner can replace the signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-other
  call: '0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a'
  fn: setSigner(address)()
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: anyone else gets OwnableUnauthorizedAccount
  for:
  - what
- id: wl-off
  call: '0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a'
  fn: setWhitelistEnabled(bool)()
  args:
  - false
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  is: []
  says: the owner can turn the whitelist off
  for:
  - evidence-2
  - what
- id: reg-tx
  tx: '0x044b8832da0709611bbbcc610d9dd30aa4b56a8058e563ef2d1ac92c29ba654e'
  to: '0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a'
  ok: true
  says: a user (0x8071…3bfa) registered with a signed code
  for:
  - whose
- id: deposit-tx
  tx: '0x2e7ec451645ff9ae53dee199feeabe5c06bb6812691c58420a259512c7435af0'
  to: '0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a'
  ok: true
  says: the same user deposited 1,057.75 USDC through it
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba9bc3e7, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified deposit proxy: while the whitelist is on, deposits need a live registration that recovers
    a 65-byte ECDSA signature against one stored signer (the owner''s account, no code), with no ERC-1271 path;
    the owner can replace it with setSigner or turn the whitelist off. Candidate INFORMATIONAL PQ-17 from bytecode,
    live. whose users: USDC passes through to the converter and vault. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sim-ok/sim-bad/len show registration recovers a 65-byte ECDSA sig compared with signer() (owner, no code), live at the block; setsigner-owner and wl-off show the owner can rotate first"
  claims: "d8e278ae244220e05c827a2c808c268ca0a6696ee3fbdf542621f2ea4aefdb20"
related: []
---

## What happens

With the whitelist on, as now, only accounts registered with a code signed by one stored ECDSA key can deposit USDC here. That key is the owner's account; registration is live. If it moves to real code unrotated, nobody new can register until the owner calls setSigner or turns the whitelist off.

## Evidence

- [Registration](https://etherscan.io/address/0xba9bc3e7a9bdab2bf52e152779e5186d8ed8416a#code) recovers a 65-byte ECDSA signature over caller, code, chain and contract and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0x686103772635b9930529b4525685b1b2898c392d) is also the signer, an account without code; it can call setSigner and turn the whitelist off.

## Reviewer notes

### Mechanism

The proxy runs unverified UUPS code (implementation 0x316a…dfc3). Selector 0x028d5d9c(code, nonce, signature) rejects a caller already registered, a used code and a used nonce, hashes abi.encode(msg.sender, code, chainid, address(this), nonce) with no prefix, recovers it with OpenZeppelin's ECDSA (65 bytes only, precompile called with all gas) and compares the result with slot 6 (signer()), reverting InvalidSignature otherwise; it then stores the caller's code in mapping slot 8. The deposit function 0xbd6df6b1(amount, receiver, minOut) reverts NotWhitelisted when whitelistEnabled is true and the caller has no code in that mapping; nothing else writes it. setSigner (0x6c19e783) and setWhitelistEnabled (0x052d9e7e) are onlyOwner. Owner and signer are the same account, which has no code and nonce 1,070, so it can still call setSigner directly after moving to code.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent, and with the signer given code that returns the magic value a 96-byte signature reverts ECDSAInvalidSignatureLength.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL with all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: the family's replay (0xc8eb…985e) calls the copy 0x8162…4914, not this address, so it is not cited; its signer is the same account.
- Ruled out: holdings: not stated; USDC and USDb pass through to the converter and the vault in each deposit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
