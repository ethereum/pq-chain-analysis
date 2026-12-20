---
id: contract-4f2f11cb-7702-own-key-only
format: 2
title: Account can no longer sweep its funds if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x4f2f11cb34bb43dfe29e44959058cd71c0277730'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x4f2f11cb34bb43dfe29e44959058cd71c0277730#code
  proxy_of: null
  copies: 4
  family: '0x1330dc431a3354b197a62af111b51e090e65cc94cd720050b2b492dc15233c0e'
  upgradeable: null
  admin: null
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move funds out and switch to logic with another key, before giving this
  account real code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the only signed selector 0x332bc961 requires the recovery to equal ADDRESS (selfcheck); the dispatcher has three selectors; balances read at the block; code hash equals the twin card's delegate"
  claims: "1b266c7c2b8d7769e089294d34002303c6480e0082e949d31383b8cb5e87d8e2"
related:
- contract-08a26b6f-7702-own-key-only
checks:
- id: dispatch
  bytecode: '0x5cd268a3622d4fc8ce792cc480b401ec97a540ac'
  has: 5f3560e01c8063332bc96114610041578063affed0e014610062578063f698da2514610088575f5ffd
  says: the dispatcher knows only selectors 0x332bc961, 0xaffed0e0 and 0xf698da25 and reverts otherwise
  for:
  - action
  - what
- id: recover
  bytecode: '0x5cd268a3622d4fc8ce792cc480b401ec97a540ac'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: selfcheck
  bytecode: '0x5cd268a3622d4fc8ce792cc480b401ec97a540ac'
  has: 6001600160a01b0381161580159061031057506001600160a01b03811630145b6103485760405162461bcd60e51b81526020600482015260096024820152683737ba1037bbb732b960b91b
  says: the recovered address must be nonzero and equal to the account's own address, else it reverts with "not
    owner"
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ethbranch
  bytecode: '0x5cd268a3622d4fc8ce792cc480b401ec97a540ac'
  has: 0160a01b038d166103ff578a5f036103615747
  says: with token zero it sends ETH, the whole balance when the amount is zero; otherwise it goes to the token
    transfer branch
  for:
  - what
  - evidence-2
- id: receive
  bytecode: '0x5cd268a3622d4fc8ce792cc480b401ec97a540ac'
  has: 5b3661003d57005b5f5ffd
  says: a call with empty calldata succeeds, so the account accepts ETH
  for:
  - what
- id: deleg
  code: '0x4f2f11cb34bb43dfe29e44959058cd71c0277730'
  is: delegation
  target: '0x5cd268a3622d4fc8ce792cc480b401ec97a540ac'
  says: the account's code is an EIP-7702 delegation to 0x5cd2…40ac
  for:
  - what
  - justification
  - action
  - evidence-3
  - whose
- id: dcode
  code: '0x5cd268a3622d4fc8ce792cc480b401ec97a540ac'
  is: contract
  bytes: 2130
  says: the delegate holds 2,130 bytes of runtime code
  for:
  - notes
- id: hash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args:
  - '0x5cd268a3622d4fc8ce792cc480b401ec97a540ac'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0x6357eae43126c3d80bf2fb7cc4030397e57acfc625033e90e2d4b1bc171df9b1'
  says: keccak256 of the delegate's runtime code, read by EXTCODEHASH in a probe that the call places at an unused address
  for:
  - notes
  - what
- id: twinhash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args:
  - '0xd51da1eb05a41b3d391178240256702c8c3e9693'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0x6357eae43126c3d80bf2fb7cc4030397e57acfc625033e90e2d4b1bc171df9b1'
  says: the same probe gives the same hash for the delegate of the related card, so both run the same code
  for:
  - notes
  - what
- id: nonce
  nonce: '0x4f2f11cb34bb43dfe29e44959058cd71c0277730'
  is: 2
  says: "the account's transaction nonce is 2: its own key sends its transactions, so what it holds is its holder's"
  for:
  - whose
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4f2f11cb34bb43dfe29e44959058cd71c0277730'
  is: 0
  says: the account holds no ETH
  for:
  - evidence-3
- id: tok-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f2f11cb34bb43dfe29e44959058cd71c0277730'
  is: 750000
  says: the account holds 0.75 USDT
  for:
  - evidence-3
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
---

## What happens

This account's EIP-7702 logic has one signed function, which sends its ETH or a token to a recipient the signature names when the account's own key signs. If the account takes this logic as real code, its signatures stop counting and what it then receives is stuck.

## Evidence

- The [delegate code](https://etherscan.io/address/0x5cd268a3622d4fc8ce792cc480b401ec97a540ac#code) recovers the signer and reverts with "not owner" unless it is the account itself.
- The [logic](https://etherscan.io/address/0x5cd268a3622d4fc8ce792cc480b401ec97a540ac#code) sends the account's ETH, or a token by its transfer, from that signed function.
- The [account](https://etherscan.io/address/0x4f2f11cb34bb43dfe29e44959058cd71c0277730) delegates to this logic, has nonce 2 and holds no ETH and 0.75 USDT.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to unverified logic with three functions. Its signed path recovers the signer through the 0x01 precompile, requires it to be nonzero and equal to ADDRESS (else reverts 'not owner'), and sends the account's ETH or a token to the recipient and amount the signature names. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the signed function cannot run.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0x5cd268a3622d4fc8ce792cc480b401ec97a540ac; the delegate's runtime code is 2,130 bytes and its hash equals that of the carded twin delegate 0xd51da1eb05a41b3d391178240256702c8c3e9693 (checks dcode, hash, twinhash). The account holds no ETH and 0.75 USDT and has nonce 2.
- The code reading is the carded twin's (contract-08a26b6f-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (contract-08a26b6f-7702-own-key-only).
- 2026-12-20: confirmed on #3735 by a reader who is not the finder: the delegate's code hash equals the twin delegate's at the block, so the twin card's reading applies; the account's delegation, nonce and holdings were re-read.
