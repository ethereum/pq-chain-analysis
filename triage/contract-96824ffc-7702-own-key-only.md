---
id: contract-96824ffc-7702-own-key-only
format: 2
title: Signed-fee account's funds lock if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x96824ffc3bde053f4e18562613ec4ef5484cef4a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x96824ffc3bde053f4e18562613ec4ef5484cef4a#code
  proxy_of:
  copies: 2
  family: '0x39eed8165d80df5132c6129a554d8e59d20cd71ca4c19cb9aa52586df60d407a'
  upgradeable:
  admin:
value:
  usd: 24
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x96824ffc3bde053f4e18562613ec4ef5484cef4a'
  is: delegation
  target: '0x501823a0e3b3af7d643adf0f4d68b6b8fd184384'
  says: the account's code is an EIP-7702 delegation to the logic at 0x501823a0
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x96824ffc3bde053f4e18562613ec4ef5484cef4a'
  is: 37
  says: 'the account''s transaction nonce is 37: an EOA key holder has signed for it'
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x96824ffc3bde053f4e18562613ec4ef5484cef4a'
  is: '7413505420505961'
  says: the account holds 0.00741 ETH
  for:
  - evidence-2
- id: entry
  bytecode: '0x501823a0e3b3af7d643adf0f4d68b6b8fd184384'
  has: 806332683b16146100c657
  says: the bytes DUP1 PUSH4 0x32683b16 EQ PUSH2 0x00c6 JUMPI, the dispatch of the logic's entry 0x32683b16
  for:
  - evidence-1
  - what
- id: from
  bytecode: '0x501823a0e3b3af7d643adf0f4d68b6b8fd184384'
  has: 5b306001600160a01b0390911603610a6757
  says: ADDRESS, an address mask, SUB and JUMPI, which branch when a value differs from the address the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x501823a0e3b3af7d643adf0f4d68b6b8fd184384'
  has: 60015afa156106a6575f516001600160a01b031680156106b157
  says: PUSH1 0x01 GAS STATICCALL, a call to the ecrecover precompile with all gas, then a branch on a zero result
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x501823a0e3b3af7d643adf0f4d68b6b8fd184384'
  has: 6103f6610be6565b160361071057
  says: AND SUB PUSH2 0x0710 JUMPI after the routine at 0x0be6, which branch when two addresses differ
  for:
  - action
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. A relayer takes a token fee from it only with a signature recovering the account itself, plus a quote signer's. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [logic's code](https://etherscan.io/address/0x501823a0e3b3af7d643adf0f4d68b6b8fd184384#code) runs a signed order only when it names the account itself and its signature recovers it.
- The [account](https://etherscan.io/address/0x96824ffc3bde053f4e18562613ec4ef5484cef4a) delegates to this logic, has nonce 37 and holds 0.00741 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x501823a0e3b3af7d643adf0f4d68b6b8fd184384. Its entry 0x32683b16 (no public name) checks the immutable policy contract 0x4678234d0628e549d6babc13e03bf2a2731bc0cd (paused, token allow-list), requires the order's first address field (calldata 0x04) to equal ADDRESS (pc 0x1ce-0x1df, revert GAS_FROM_NOT_ACCOUNT), the chain id and a deadline, and an unused nonce. It recovers the user signature with ecrecover (pc 0x3d0) and requires it to equal that field (pc 0x3f6-0x3fc, revert GAS_BAD_USER_SIG); a second ecrecover (pc 0x4bb) must equal policy.quoteSigner() (revert GAS_BAD_QUOTE_SIG), a co-signature that cannot authorise alone. It then marks the nonce used and transfers a token fee with the code's only CALL (transfer, pc 0xe5f). Other entries are views (0x0505c8c9, 0x5d00bb12 isNonceUsed, 0xe3d33cb6). No stored signer, owner or module authorises. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x501823a0e3b3af7d643adf0f4d68b6b8fd184384)
- the delegate 0x501823a0e3b3af7d643adf0f4d68b6b8fd184384 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x96824ffc3bde053f4e18562613ec4ef5484cef4a: not verified
- Sourcify/Blockscout/Routescan for 0x501823a0e3b3af7d643adf0f4d68b6b8fd184384: not verified
- value at block 26,650,000: 0.01 ETH + 2 priced tokens = $24
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Bytecode read (disassembly of the runtime code at the block): four dispatched selectors; two ecrecover STATICCALLs (pc 0x3d0, 0x4bb); the order field compared with ADDRESS (pc 0x1cf-0x1db) and with the first recovered address (pc 0x3f7-0x3f8). Each checked byte sequence occurs once in the code.
- Ruled out: another key, owner or module: the only SSTOREs are the nonce mapping and a reentrancy slot; the quote signer is read from the immutable policy and only co-signs.
- Ruled out: a fixed gas amount: both ecrecover calls forward GAS.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The signed path also needs the policy's quote signer, its pause flag and its token allow-list; whether the policy's operator can change these was not read.
- Whether 0xe3d33cb6 is only a view was read from its argument and return shape, not traced in full.
