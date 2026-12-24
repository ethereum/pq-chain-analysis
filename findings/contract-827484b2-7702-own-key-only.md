---
id: contract-827484b2-7702-own-key-only
format: 2
title: Account logic that accepts only its own key fails once it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes real code; its holder can keep the delegation or add a validator
  first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x827484b2eb18843c8c9fe72cedeb5b7155134b6d'
  code: decompiled
  code_url: code/0xef1c61b48dbf8c218aa8da3948cc2bad0face1fa52eb67ab4fc61e66376c4cf6.sol
  copies: 26
  family: '0x5c5a56071823a0f04ccf82fc7d29474877dbb839e014f9613e352957f4407d22'
value:
  usd: 12366
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Tell the holder to keep the EIP-7702 delegation, or add a validator module with another key (installModule),
  before taking real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x827484b2eb18843c8c9fe72cedeb5b7155134b6d'
  is: delegation
  target: '0xb365d1c574f18a84d4c49c2bdb48d0da299624c6'
  says: the account's code is an EIP-7702 delegation to the wallet logic at 0xb365...24c6
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x827484b2eb18843c8c9fe72cedeb5b7155134b6d'
  is: 8
  says: 'the account has a nonce of 8: it is an EOA in use'
  for:
  - notes
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x827484b2eb18843c8c9fe72cedeb5b7155134b6d'
  is: '6843305619728534434'
  says: the account holds 6.84 ETH
  for:
  - evidence-3
  - what
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x827484b2eb18843c8c9fe72cedeb5b7155134b6d'
  is: '10000000'
  says: the account holds 10 USDT
  for:
  - evidence-3
- id: selfcmp
  bytecode: '0xb365d1c574f18a84d4c49c2bdb48d0da299624c6'
  has: 306001600160a01b03831614
  says: the logic compares a recovered address with its own address (ADDRESS, 160-bit mask, EQ)
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0xb365d1c574f18a84d4c49c2bdb48d0da299624c6'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic calls the ecrecover precompile (address 1) forwarding all gas (GAS before STATICCALL)
  for:
  - evidence-1
  - justification
  - what
- id: entry
  bytecode: '0xb365d1c574f18a84d4c49c2bdb48d0da299624c6'
  has: 734337084d9e255ff0702461cf8895ce9e3b5ff108
  says: the logic holds the EntryPoint address 0x4337...f108 as a constant caller gate
  for:
  - what
- id: selvuo
  selector: '0xb365d1c574f18a84d4c49c2bdb48d0da299624c6'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the logic has validateUserOp
  for:
  - what
- id: selinstall
  selector: '0xb365d1c574f18a84d4c49c2bdb48d0da299624c6'
  fn: installModule(uint256,address,bytes)
  says: the logic has installModule
  for:
  - action
- id: supports
  call: '0x827484b2eb18843c8c9fe72cedeb5b7155134b6d'
  fn: supportsModule(uint256)(bool)
  args:
  - 1
  is: true
  says: the account supports validator modules (type 1)
  for:
  - action
- id: valslot
  storage: '0x827484b2eb18843c8c9fe72cedeb5b7155134b6d'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the account's validator list is empty (slot 0 holds the list length)
  for:
  - action
  - justification
  - what
- id: usedtx
  tx: '0x8e6a3941f2b0fdd5d04f27d572546c165615af509a7d4d42493291310d39d912'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: the EntryPoint transaction of block 25,981,879 succeeded
  for:
  - evidence-2
- id: oplog
  logs: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0x5b379c8193fe3ee1d9f44068ba76498c5f8db8aa4cdcbc04c6a0b96ada881dc7'
  - '0x000000000000000000000000827484b2eb18843c8c9fe72cedeb5b7155134b6d'
  from: 25981879
  to: 25981879
  count: 1
  says: in that bundle the EntryPoint ran a user operation of this account
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-827484b2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked, not liveness (patterns.md PQ-20): the account holds 6.84 ETH
    and 10 USDT (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account (nonce 8, 6.84 ETH and 10 USDT) delegating to unverified wallet logic (bytecode):
    signed paths accept only a signature recovering to the account itself, and no validator module is installed.
    The refuter objected that impact liveness contradicts patterns.md PQ-20 (funds-locked when the account holds
    value, owner 2026-12-07): I set funds-locked and put the executor module''s reach (not established) in the open
    questions, so the card stays a candidate. INFORMATIONAL PQ-20.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: 7702 delegate recovers and compares to ADDRESS, validator list empty, EntryPoint op in block 25981879, balances match."
  claims: "0a5d24859d4b1a73c82047b8a39b1a2a9ab28a76b76bc6e61a6d1186dcf0bd55"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading: whose set to users (an EOA in use, nonce 8, holding its own ETH and USDT); the own-key compare and empty validator list hold; the executor module's reach stays open. All 14 checks re-ran ok on the node at block 26,438,999."
  claims: "e942e1f8cf64213fc62a3daa3af509a7d0d420c5e7d35a8be7df74b462643866"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 26, the accounts on the delegate at block 26,590,000, each read on the node and in its list. Judgment unchanged."
  claims: "285b7c07d14f11941aeac1feb44167b4af62aac77623e9ab6015b6b155def451"
related: []
---

## What happens

This account runs wallet logic through an EIP-7702 delegation, which keeps working. The logic accepts only a signature recovering to the account itself; no validator module is installed. As real code it could not approve its own user operations, and EIP-3607 stops it sending: its ETH would lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0xb365d1c574f18a84d4c49c2bdb48d0da299624c6#code) recovers a signature with ECDSA and compares the result with its own address.
- In block 25,981,879 the [EntryPoint ran a user operation](https://etherscan.io/tx/0x8e6a3941f2b0fdd5d04f27d572546c165615af509a7d4d42493291310d39d912) for this account.
- The [account](https://etherscan.io/address/0x827484b2eb18843c8c9fe72cedeb5b7155134b6d) holds 6.84 ETH and 10 USDT.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 8) whose code is the EIP-7702 indicator to 0xb365...24c6, an unverified ERC-7579-style account (selectors for validateUserOp 0x19822f7c, ERC-1271 0x1626ba7e, installModule 0x9517e29f). Read from its bytecode: validateUserOp is callable only by the EntryPoint 0x4337...f108; it looks for a validator module named by the nonce and, when none is installed, recovers the signature (OpenZeppelin-style tryRecover, ecrecover precompile with all gas forwarded) and accepts only when the result equals ADDRESS. isValidSignature does the same fallback. The account's validator list (storage slot 0) is empty. Under EIP-8151 ecrecover returns nothing for an account with real code, so the comparison can never match; an EIP-7702 delegation still recovers. Judged from the bytecode and a decompiler's reading; the code is not verified. Impact follows patterns.md PQ-20: funds-locked when the account holds value (6.84 ETH and 10 USDT at the block), as the refuter objected to liveness.

### Checks

- Header facts: this address alone, at block 26,438,999; 26 accounts delegate to this code at block 26,590,000.
- Ruled out: ERC-1271 or a second signer path: a validator module would be asked first, but the validator list is empty (slot 0 = 0; layout read from the bytecode helper that reads list slot 0 for validators and slot 2 for executors); the fallback compares only with ADDRESS.
- Ruled out: Fixed gas (PQ-14): the recovery call is preceded by GAS, so it forwards all gas; nothing here fails under EIP-8151 with nobody migrating.
- Ruled out: Direct path: execute and installModule need the EntryPoint as caller. An executor module (0xe5e1...adaf, unverified) is installed on this account; what it can make the account do is not established here (see questions).
- Ruled out: Other copies: 24 more addresses run this delegate; this card is this address only.

### Questions

- What can the installed executor module 0xe5e199448836acc513e4fedf4241a580a403adaf (unverified) make this account do? Not established; the card claims only what the logic's own signature check shows.

### History

- 2026-12-18: whose answered: the account is an EOA in use (nonce 8) holding its own ETH and USDT, so whose is users; the executor module's reach stays open.
- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 25 -> 26, every account on the delegate at block 26,590,000 (#3670).
