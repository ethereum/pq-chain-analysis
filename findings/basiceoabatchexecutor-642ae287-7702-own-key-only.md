---
id: basiceoabatchexecutor-642ae287-7702-own-key-only
format: 2
title: BasicEOABatchExecutor account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x642ae2871cf7a9313aea3730ac08739d6cef4b5b'
  name: BasicEOABatchExecutor
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xbebef5a7a243fbd3d6a20afaa76e270d14ea82c0#code
  proxy_of: null
  copies: 1
  family: '0x1cfd272b13479cbecb137b592a2c96906a53de3b057c7f1d4c08a8e3f19f7fbc'
  upgradeable: null
  admin: null
value:
  usd: 78
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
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
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature accepts only a recovery equal to address(this) (BasicEOABatchExecutor.sol:23); execute needs msg.sender == address(this) and reverts with opData (ERC7821.sol:126-131)"
  claims: "da31e930e63222a6895c16e5ff08062a383cddb81346bea2cdde08d99a5dbd05"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delegate has no verified source of its own; its code hashes to the same value as the verified contract the lines are read at. The issue, rating and other claims hold."
  claims: "45c67e7377f0725334fce4981f688c6770393dde1bfdd5e7b008998552027a34"
related:
- basiceoabatchexecutor-447a09bf-7702-own-key-only
checks:
- id: name
  source: "0x00000000bebedb7c30ee418158e26e31a5a8f3e2"
  file: BasicEOABatchExecutor.sol
  has: contract BasicEOABatchExecutor is ERC7821 {
  says: the contract with the same code as the delegate is verified as BasicEOABatchExecutor
  for:
  - name
  - what
  line: 9
- id: self
  source: "0x00000000bebedb7c30ee418158e26e31a5a8f3e2"
  file: lib/solady/src/accounts/ERC7821.sol
  has: require(msg.sender == address(this));
  says: a batch with no opData runs only when the account calls itself
  for:
  - evidence-2
  - what
  line: 127
- id: own
  source: "0x00000000bebedb7c30ee418158e26e31a5a8f3e2"
  file: BasicEOABatchExecutor.sol
  has: bool success = ECDSA.recoverCalldata(hash, signature) == address(this);
  says: its ERC-1271 answer is yes only for a signature by the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 23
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
- id: deleg
  code: '0x642ae2871cf7a9313aea3730ac08739d6cef4b5b'
  is: delegation
  target: '0xbebef5a7a243fbd3d6a20afaa76e270d14ea82c0'
  says: the account's code is an EIP-7702 delegation to the verified BasicEOABatchExecutor logic
  for:
  - what
  - justification
  - action
  - evidence-3
  - whose
- id: dcode
  code: '0xbebef5a7a243fbd3d6a20afaa76e270d14ea82c0'
  is: contract
  bytes: 1043
  says: the delegate holds 1,043 bytes of runtime code
  for:
  - notes
- id: hash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args:
  - '0xbebef5a7a243fbd3d6a20afaa76e270d14ea82c0'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0x6f6cc9f86564faeab6e6cc908b2a1558607e9dbe064b5d69b8841eaf9e1b868f'
  says: keccak256 of the delegate's runtime code, read by EXTCODEHASH in a probe that the call places at an unused address
  for:
  - notes
  - what
- id: twinhash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args:
  - '0x00000000bebedb7c30ee418158e26e31a5a8f3e2'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0x6f6cc9f86564faeab6e6cc908b2a1558607e9dbe064b5d69b8841eaf9e1b868f'
  says: the same probe gives the same hash for the delegate of the related card, so both run the same code
  for:
  - notes
  - what
- id: nonce
  nonce: '0x642ae2871cf7a9313aea3730ac08739d6cef4b5b'
  is: 6
  says: "the account's transaction nonce is 6: its own key sends its transactions, so what it holds is its holder's"
  for:
  - whose
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x642ae2871cf7a9313aea3730ac08739d6cef4b5b'
  is: 17785350082742547
  says: the account holds 0.0178 ETH
  for:
  - evidence-3
- id: tok-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x642ae2871cf7a9313aea3730ac08739d6cef4b5b'
  is: 50000000
  says: the account holds 50 USDT
  for:
  - evidence-3
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000bebef5a7a243fbd3d6a20afaa76e270d14ea82c0"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x6f6cc9f86564faeab6e6cc908b2a1558607e9dbe064b5d69b8841eaf9e1b868f"
  says: "the delegate's code hashes to this"
  for: [action, evidence-1, evidence-2, justification, name, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000000000000bebedb7c30ee418158e26e31a5a8f3e2"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x6f6cc9f86564faeab6e6cc908b2a1558607e9dbe064b5d69b8841eaf9e1b868f"
  says: "so does the code of the contract the source lines are read at"
  for: [action, evidence-1, evidence-2, justification, name, what]
---

## What happens

This account runs BasicEOABatchExecutor through an EIP-7702 delegation, which keeps working. It answers ERC-1271 only for its own key, and runs a batch only when it calls itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [logic](https://etherscan.io/address/0x00000000bebedb7c30ee418158e26e31a5a8f3e2#code) answers ERC-1271 requests only for signatures that recover the account itself.
- Its [batch execute](https://etherscan.io/address/0x00000000bebedb7c30ee418158e26e31a5a8f3e2#code) runs only when the account calls itself; no owner or stored key exists.
- The [account](https://etherscan.io/address/0x642ae2871cf7a9313aea3730ac08739d6cef4b5b) delegates to this logic, has nonce 6 and holds 0.0178 ETH and 50 USDT.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to BasicEOABatchExecutor. isValidSignature recovers the signer with ECDSA and answers the ERC-1271 magic value only when it equals address(this); execute(calls) with no opData requires msg.sender == address(this). The logic keeps no stored key or owner. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code neither path can run.

### Checks

- Etherscan shows source for the delegate 0xbebef5a7a243fbd3d6a20afaa76e270d14ea82c0 only as a Similar Match of 0x00000000bebedb7c30ee418158e26e31a5a8f3e2, which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- At block 26,664,000: the account's code is an EIP-7702 delegation to 0xbebef5a7a243fbd3d6a20afaa76e270d14ea82c0; the delegate's runtime code is 1,043 bytes and its hash equals that of the carded twin delegate 0x00000000bebedb7c30ee418158e26e31a5a8f3e2 (checks dcode, hash, twinhash). The account holds 0.0178 ETH and 50 USDT and has nonce 6.
- The code reading is the carded twin's (basiceoabatchexecutor-447a09bf-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (basiceoabatchexecutor-447a09bf-7702-own-key-only).
- 2026-12-20: confirmed on #3735 by a reader who is not the finder: the delegate's code hash equals the twin delegate's at the block, so the twin card's reading applies; the account's delegation, nonce and holdings were re-read.
- 2026-12-27: code facts corrected (#5760): the delegate has no verified source of its own on Ethereum. Nothing else changes.
