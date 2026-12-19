---
id: contract-671df9ed-rotate-signer-before-migrating
format: 2
title: Signed call checks its signature against one stored signer account
status: candidate
severity: INFORMATIONAL
justification: The signed call compares the recovered signer with one stored account.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x671df9ed06982b5c572bed6fa8d11d4fd532ef2f'
  code: bytecode
  code_url: https://etherscan.io/address/0x671df9ed06982b5c572bed6fa8d11d4fd532ef2f#code
  copies: 2
  family: 97e81932320b5f3ddf8f448233a4de3f
  upgradeable: 'no'
  admin: '0x5aacaa8ec6ac85681d6fa9b97fabaece6b4de533'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
evidence_level: bytecode
checks:
- id: entry
  says: the code dispatches selector 0xf3daabf8 to a handler
  bytecode: '0x671df9ed06982b5c572bed6fa8d11d4fd532ef2f'
  has: 63f3daabf81461037757
  for:
  - what
- id: cmp
  says: the handler reads slot 2, recovers a signer, requires the two to be equal and otherwise reverts with error
    0x8baa579f
  bytecode: '0x671df9ed06982b5c572bed6fa8d11d4fd532ef2f'
  has: 6002546001600160a01b031661134c828585611618565b6001600160a01b03161461137357604051638baa579f60e01b
  for:
  - evidence-1
  - justification
  - what
- id: slot2
  says: slot 2 holds the account 0xb9c060fae32112777b04f452964803643cdcf56e
  storage: '0x671df9ed06982b5c572bed6fa8d11d4fd532ef2f'
  slot: '0x2'
  is: '0x000000000000000000000000b9c060fae32112777b04f452964803643cdcf56e'
  for:
  - what
- id: signer-code
  says: that account has no code
  code: '0xb9c060fae32112777b04f452964803643cdcf56e'
  is: empty
  for:
  - what
- id: signer-nonce
  says: that account has sent no transaction
  nonce: '0xb9c060fae32112777b04f452964803643cdcf56e'
  is: 0
  for:
  - what
- id: base
  says: a call with a signature by a key that is not the stored account reverts with 0x8baa579f
  call: '0x671df9ed06982b5c572bed6fa8d11d4fd532ef2f'
  data: '0xf3daabf8881a063c2ebe4262cbca3023c6f40f37c3ce35469f8e652590bbdf40d810a778000000000000000000000000918cc3c7fbdfdfb0f616f244b4f1bc9e6fc120a3000000000000000000000000160c7630ddc846d140e839470ec17d1ed9d78d1f000000000000000000000000000000000000000000000000000000000007a7f600000000000000000000000000000000000000000000000000000000000006d60000000000000000000000005aacaa8ec6ac85681d6fa9b97fabaece6b4de53300000000000000000000000000000000000000000000000000000000ffffffff29e7f23dcdf7a27a100ab697a1b6ff8b48539c69fb1eabcf526ba4395a86aa1d000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000417be301066fef9cc8801b750d50d4888bcfd957855e4cf9460bde438a636af9af46e2434af18ee089ac24d3548b8bf8cdde859dbca88aa0cb8c8d615d39bba9c71b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f94bb7855d5371c1a01c4c37415838129d089d70717a34012f1786a833e88aa14cf6c2c73c2c2590895378a97b042679d2b4898ad7b4f75a187d9d29c4cb7d301c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x918cC3C7FbdfDfb0f616F244B4f1bC9E6Fc120A3'
  reverts_with: '0x8baa579f'
  for:
  - what
- id: own
  says: the same call, with slot 2 overridden to that key's account, no longer reverts with 0x8baa579f but with
    0xef11ca7b
  call: '0x671df9ed06982b5c572bed6fa8d11d4fd532ef2f'
  data: '0xf3daabf8881a063c2ebe4262cbca3023c6f40f37c3ce35469f8e652590bbdf40d810a778000000000000000000000000918cc3c7fbdfdfb0f616f244b4f1bc9e6fc120a3000000000000000000000000160c7630ddc846d140e839470ec17d1ed9d78d1f000000000000000000000000000000000000000000000000000000000007a7f600000000000000000000000000000000000000000000000000000000000006d60000000000000000000000005aacaa8ec6ac85681d6fa9b97fabaece6b4de53300000000000000000000000000000000000000000000000000000000ffffffff29e7f23dcdf7a27a100ab697a1b6ff8b48539c69fb1eabcf526ba4395a86aa1d000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000417be301066fef9cc8801b750d50d4888bcfd957855e4cf9460bde438a636af9af46e2434af18ee089ac24d3548b8bf8cdde859dbca88aa0cb8c8d615d39bba9c71b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f94bb7855d5371c1a01c4c37415838129d089d70717a34012f1786a833e88aa14cf6c2c73c2c2590895378a97b042679d2b4898ad7b4f75a187d9d29c4cb7d301c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x918cC3C7FbdfDfb0f616F244B4f1bC9E6Fc120A3'
  override:
    '0x671df9ed06982b5c572bed6fa8d11d4fd532ef2f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000add2ea84484fecd7a488395aa9a6a886a11eb29f'
  reverts_with: '0xef11ca7b'
  for:
  - justification
  - what
- id: other
  says: under the same override, a signature by a third key still reverts with 0x8baa579f
  call: '0x671df9ed06982b5c572bed6fa8d11d4fd532ef2f'
  data: '0xf3daabf8881a063c2ebe4262cbca3023c6f40f37c3ce35469f8e652590bbdf40d810a778000000000000000000000000918cc3c7fbdfdfb0f616f244b4f1bc9e6fc120a3000000000000000000000000160c7630ddc846d140e839470ec17d1ed9d78d1f000000000000000000000000000000000000000000000000000000000007a7f600000000000000000000000000000000000000000000000000000000000006d60000000000000000000000005aacaa8ec6ac85681d6fa9b97fabaece6b4de53300000000000000000000000000000000000000000000000000000000ffffffff29e7f23dcdf7a27a100ab697a1b6ff8b48539c69fb1eabcf526ba4395a86aa1d000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000419bce20d7d549eda079bb0c231db4bdb03b54e94ead6acee4fa67b0e015ff50f110547b3a6a971a4c0384df6213abdb6ab2be943b93d700fe15e355c85da9652c1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f94bb7855d5371c1a01c4c37415838129d089d70717a34012f1786a833e88aa14cf6c2c73c2c2590895378a97b042679d2b4898ad7b4f75a187d9d29c4cb7d301c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x918cC3C7FbdfDfb0f616F244B4f1bC9E6Fc120A3'
  override:
    '0x671df9ed06982b5c572bed6fa8d11d4fd532ef2f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000add2ea84484fecd7a488395aa9a6a886a11eb29f'
  reverts_with: '0x8baa579f'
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
- who: r-0x671df9ed, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording (minor): ''a signature error'' names error 0x8baa579f, which no check names; note: the code
    also holds an ERC-1271 call site for a calldata-named signer; the card does not claim its absence, and cmp2
    shows the slot-2 comparison is direct'
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed call compares the recovered signer with one stored account. (candidate);
    the refuter was agree, with these remarks the reader accepted as wording or stated limits: wording (minor):
    ''a signature error'' names error 0x8baa579f, which no check names; note: the code also holds an ERC-1271 call
    site for a calldata-named signer; the card does not claim its absence, and cmp2 shows the slot-2 comparison
    is direct.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp bytecode plus the base/own/other differential (slot 2 overridden, then the signature changed) show selector 0xf3daabf8 reverts 0x8baa579f unless the recovered signer is the slot-2 account."
  claims: "2cab6d0d29c3e2ac3d8ffdc6e4bf08d21455e02ae79001aecca257d581115693"
related: []
---

## What happens

A call with selector 0xf3daabf8 reverts with a signature error unless the recovered signer is the account in storage slot 2. That account reads no code and no sent transaction.

## Evidence

- [Code](https://etherscan.io/address/0x671df9ed06982b5c572bed6fa8d11d4fd532ef2f#code) compares the recovered signer with slot 2.

## Reviewer notes

### Mechanism

entry shows the dispatch; cmp the slot-2 read, the recovery and the comparison with revert 0x8baa579f; base/own/other change one variable each (slot 2, then the signature); slot2, signer-code and signer-nonce read the stored account.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: who can replace slot 2 is not shown by any check here (see questions).

### Questions

- The setter (selector 0x058a628f) reverts for the stored admin and for a stranger with different errors; its guard is not read.
- After the signature check the call reverts with 0xef11ca7b; what that later guard is, is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
