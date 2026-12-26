---
id: contract-2762ff89-7702-own-key-only
format: 2
title: Account's own-key signatures stop counting if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks while it stays a delegation; at real code its own signatures stop passing, and it
  holds USDT.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2762ff898bd0e2388c0b154e032efa9118ed298b'
  code: verified
  code_url: https://etherscan.io/address/0x3f5e1e40769bc9194d9cd4f480f1e613ed3478bc#code
  copies: 5
  family: '0xf1ba337f0b2bdab5aaf204c4abaf6e729059950bf967e049c32f920d559cde90'
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the account's USDT out before moving it to real code, or keep the EIP-7702 delegation.
evidence_level: source
checks:
- id: deleg
  code: '0x2762ff898bd0e2388c0b154e032efa9118ed298b'
  is: delegation
  bytes: 23
  target: '0x3f5e1e40769bc9194d9cd4f480f1e613ed3478bc'
  says: the account's code is an EIP-7702 delegation to the Simple7702Account contract
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: name-src
  source: '0x3f5e1e40769bc9194d9cd4f480f1e613ed3478bc'
  file: forge-lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 16
  has: contract Simple7702Account is
  says: the delegate contract is named Simple7702Account
  for:
  - what
- id: recover
  source: '0x3f5e1e40769bc9194d9cd4f480f1e613ed3478bc'
  file: forge-lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 45
  has: ECDSA.recover(hash, signature) == address(this)
  says: a signature passes only when the recovered address is the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x3f5e1e40769bc9194d9cd4f480f1e613ed3478bc'
  file: forge-lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  lines:
  - 48
  - 51
  has: msg.sender == address(this) ||
  says: the call route accepts the account itself or the entry point
  for:
  - notes
- id: usdt-sym
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: the token's symbol is USDT
  for:
  - what
- id: usdt-dec
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint8)
  is: 6
  says: the token has 6 decimals
  for:
  - what
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2762ff898bd0e2388c0b154e032efa9118ed298b'
  is: 4000000
  says: the account holds 4 USDT
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: diff-own
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xabababababababababababababababababababababababababababababababab'
  - '0x5b8478db7aca5ce61cb05a96ae1a82f63d3cf68e74012dfe74f8379aee6f2e1e0fa6b21ba8c6d03e4877ccb11f3abfdbbe033d9594eb8c2b4055807ee1964b1d1b'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef01003f5e1e40769bc9194d9cd4f480f1e613ed3478bc'
  is: '0x1626ba7e'
  says: a throwaway key's account delegated to the contract accepts that key's own signature
  for:
  - justification
  - what
- id: diff-other
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xabababababababababababababababababababababababababababababababab'
  - '0x4914b8597861af031d71076096d005030c92d651b3295add8a2e94cb70c8b69418072cb5e3c695d1a0f58ac4d760c76dc45746e04e284f5544d0a72b72871d791b'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef01003f5e1e40769bc9194d9cd4f480f1e613ed3478bc'
  is: '0xffffffff'
  says: the same account refuses a signature by another key
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2762ff89, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 delegation to Simple7702Account: a signature is accepted only when the recovered address
    is the account itself; the account holds 4 USDT so the impact is funds-locked if the holder moves it to real
    code unprepared. PQ-20, INFORMATIONAL (was LOW). The differential checks use a throwaway key''s account because
    this account''s key is unknown; other copies and other tokens held were not read. No reader corrections; refuter
    agreed, no objections.'
- who: "reader-50"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source line 45 (_checkSignature) compares ECDSA.recover to address(this); deleg shows a 23-byte delegation to it; usdt-bal reads 4 USDT; diff-own/diff-other show own-key only."
  claims: "72f206d04602ee94db75185ee819c7147bc68b5e3b5d564e661a5f7b471e86df"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 5, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "5c82a2c5676822d3fdff49f7499a6011a6ad92e5d8eed7bf3e0916edc7f7fcec"
related: []
---

## What happens

This account is an EIP-7702 delegation to Simple7702Account, which accepts a signature only when the recovered address is the account itself. It holds 4 USDT. A holder whose account takes real code stops passing this check; an EIP-7702 delegation keeps working.

## Evidence

- [Simple7702Account](https://etherscan.io/address/0x3f5e1e40769bc9194d9cd4f480f1e613ed3478bc#code) accepts a signature only when ECDSA.recover returns the account's own address.
- [The account](https://etherscan.io/address/0x2762ff898bd0e2388c0b154e032efa9118ed298b) is a delegation to that contract and holds 4 USDT.

## Reviewer notes

### Mechanism

recover (Simple7702Account.sol line 45) compares the recovered address with address(this); name-src shows the contract. deleg shows the account runs that code by delegation. diff-own and diff-other show a delegated account accepts its own key and refuses another key.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 accounts delegate to this code.
- Ruled out: a stored key or an ERC-1271 path for signers with code: recover shows the only comparison is with address(this).
- Ruled out: this card covers this address alone; its other copies were not read.
- Ruled out: exec shows the call route also accepts the account itself or the entry point; whether real code could originate that call was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 14 -> 5, every account on the delegate at block 26,438,999 (#3670).
