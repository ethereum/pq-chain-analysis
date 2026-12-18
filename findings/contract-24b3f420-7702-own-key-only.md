---
id: contract-24b3f420-7702-own-key-only
format: 2
title: Account's funds lock if it takes IthacaAccount logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-12-17
block: 26650000
contract:
  address: '0x24b3f420a3662b89819a5b03dbb56ccd9acda35a'
  name: null
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xaeefb95c15330aefa29ef71a432e9f9cf9b3bd0c#code
  proxy_of: null
  copies: 11
  family: '0x8215cf701b868eafa83cc5808479a9f229f861601257caab696483a08c0c34a9'
  upgradeable: null
  admin: null
value:
  usd: 2
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: source
sources:
- study: eip-8151-impact
  who: skylenet:T-01a287aa-6942-7241-a001-c92f756d59b4 (DeepSeek)
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a287aa-6942-7241-a001-c92f756d59b4, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at the block: the account delegates to 0xaeefb95c; the implementation line 515 returns true only when the signature recovers address(this); own/other at a test account accept the account's own key and refuse another; the account holds 0.00147 ETH; as real code its key recovers nothing and it cannot send, so its funds lock. Candidate with no open question."
  claims: "ddbdf4294cb3b28fd5ec780b105c33320346ed9367770507ec98a983c5216fdf"
related: []
checks:
- id: own
  call: '0xd2431ca38735c2fd438e2caa23f094191d89675b'
  fn: unwrapAndValidateSignature(bytes32,bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe4156345e894b3a2497fcc9cd7f3df81fb3df05e6988295acdff25f99ee760486f25b7c0ad6006a13bcfa2bb24c6fcaec2f1847e4527a0349de92e4aeca8d9b41b'
  is: 'true'
  override:
    '0xd2431ca38735c2fd438e2caa23f094191d89675b':
      code: '0xef0100aeefb95c15330aefa29ef71a432e9f9cf9b3bd0c'
  says: a throwaway account given the delegation accepts its own key's signature
  for:
  - evidence-2
  - justification
  - what
  - action
- id: other
  call: '0xd2431ca38735c2fd438e2caa23f094191d89675b'
  fn: unwrapAndValidateSignature(bytes32,bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xd6aed48f318b60a2324162c61e7952de2b169deb1f75e8aaf4654eeeb500e2cd7e0eccc4513ca73402a70c8fb107c35b410576c544c41412a52bae243140fbdc1b'
  is: 'false'
  override:
    '0xd2431ca38735c2fd438e2caa23f094191d89675b':
      code: '0xef0100aeefb95c15330aefa29ef71a432e9f9cf9b3bd0c'
  says: the same call with another key's signature is refused
  for:
  - evidence-2
  - justification
  - what
- id: src
  source: '0x63b976ed1428d2f26bc64cdf12643a86ca0f8c00'
  file: src/IthacaAccount.sol
  line: 515
  has: return (ECDSA.recoverCalldata(digest, signature) == address(this), 0);
  says: a 64 or 65 byte signature is valid when it recovers to address(this)
  for:
  - evidence-1
  - what
  - justification
  - action
- id: logiccode
  code: '0xaeefb95c15330aefa29ef71a432e9f9cf9b3bd0c'
  is: contract
  says: the address holds the logic's contract code
  for:
  - notes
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
- id: deleg
  code: '0x24b3f420a3662b89819a5b03dbb56ccd9acda35a'
  is: delegation
  target: '0xaeefb95c15330aefa29ef71a432e9f9cf9b3bd0c'
  says: the account's code is an EIP-7702 delegation to the logic at 0xaeef…bd0c
  for:
  - what
  - justification
  - action
  - evidence-3
  - name
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x24b3f420a3662b89819a5b03dbb56ccd9acda35a'
  is: '1468152525475141'
  says: the account holds 0.00147 ETH
  for:
  - evidence-3
- id: nonce
  nonce: '0x24b3f420a3662b89819a5b03dbb56ccd9acda35a'
  is: 1
  says: the account has a nonce of 1
  for:
  - notes
---
## What happens

This account delegates to IthacaAccount logic through EIP-7702, which keeps working. IthacaAccount accepts a signature only when it recovers to the account itself. If the account takes this logic as real code, its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [IthacaAccount logic](https://etherscan.io/address/0x63b976ed1428d2f26bc64cdf12643a86ca0f8c00#code) accepts a 65-byte signature only when it recovers to the account itself.
- Placed at a test account, its [unwrapAndValidateSignature](https://etherscan.io/address/0xaeefb95c15330aefa29ef71a432e9f9cf9b3bd0c#code) accepts the account's own key and refuses another key's signature.
- The [account](https://etherscan.io/address/0x24b3f420a3662b89819a5b03dbb56ccd9acda35a) delegates to this logic and holds 0.00147 ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 delegation to 0xaeefb95c15330aefa29ef71a432e9f9cf9b3bd0c, the IthacaAccount proxy (verified implementation 0x63b976ed1428d2f26bc64cdf12643a86ca0f8c00). Its unwrapAndValidateSignature returns true only when a 64- or 65-byte signature recovers address(this) (IthacaAccount.sol line 515); the call checks own and other differ only in the signing key. As a delegation address(this) is the account and ecrecover still returns it under EIP-8151; an account that took this logic as real code would get nothing back from ecrecover and EIP-3607 stops it sending, so its funds lock.

### Checks

Header facts read at block 26,650,000 by tools/new_finding.py: the account's code is a 23-byte delegation to this logic; value $2 (0.00147 ETH and no priced tokens); nonce 1. The logic's source check and call checks were re-run at the block. The study's delegate scan lists 11 accounts delegated to this logic at the block; this card is the one holding the most and the other 10 are its copies. Ruled out: another key path (own and other differ only in the signing key); a fixed gas amount (ECDSA.recover from Solidity).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: re-filed on this delegating account from the delegate-logic card (task #3490); scaffolded at block 26,650,000.
