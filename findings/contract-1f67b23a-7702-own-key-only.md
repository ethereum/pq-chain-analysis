---
id: contract-1f67b23a-7702-own-key-only
format: 2
title: Leverage-helper account can no longer act if it moves to real code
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
  address: '0x1f67b23a493d761e00d88b9f7a6184bab80cc03e'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x1f67b23a493d761e00d88b9f7a6184bab80cc03e#code
  proxy_of: null
  copies: 1
  family: '0xc76f4eb318fa7a5f8faf2a8a01ad386e26850fba33951e55303cd5cd21ffed26'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: its code hash equals the confirmed twin's at the block (checks hash, twinhash), so the twin's reading holds: the recovery is compared with ADDRESS, actions need CALLER == ADDRESS, callbacks need a fixed protocol caller and the account's own transient value; delegation, nonce and holdings re-read at 26664000"
  claims: "5a43f7505c6239a97347c6d74318842e01aca45874f1ac4a9262691b1de300cb"
related:
- contract-255fbd77-7702-own-key-only
checks:
- id: own
  bytecode: '0xa079431437d831d88d89aa9639456324decc4a38'
  has: 6001600160a01b03163014905081611ca156
  says: the code compares an address with ADDRESS (the account)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  selector: '0xa079431437d831d88d89aa9639456324decc4a38'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the selector of isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xa079431437d831d88d89aa9639456324decc4a38'
  has: 82805260015afa15611770
  says: the code makes a STATICCALL to the ecrecover precompile 0x01
  for:
  - evidence-1
- id: self
  bytecode: '0xa079431437d831d88d89aa9639456324decc4a38'
  has: 6107f83033146120d356
  says: the code compares ADDRESS with CALLER before an action
  for:
  - action
  - evidence-2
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
- id: deleg
  code: '0x1f67b23a493d761e00d88b9f7a6184bab80cc03e'
  is: delegation
  target: '0xa079431437d831d88d89aa9639456324decc4a38'
  says: the account's code is an EIP-7702 delegation to 0xa079…4a38
  for:
  - what
  - justification
  - action
  - evidence-3
- id: dcode
  code: '0xa079431437d831d88d89aa9639456324decc4a38'
  is: contract
  bytes: 12829
  says: the delegate holds 12,829 bytes of runtime code
  for:
  - notes
- id: hash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args:
  - '0xa079431437d831d88d89aa9639456324decc4a38'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0x122bb3436228f43a82413a7b8c60b4a2c968b76ee2a6b078181606e993a1ffb5'
  says: keccak256 of the delegate's runtime code, read by EXTCODEHASH in a probe that the call places at an unused address
  for:
  - notes
  - what
- id: twinhash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args:
  - '0xe632ebbe86e3b46876e85de0547bdf08e460ec9d'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0x122bb3436228f43a82413a7b8c60b4a2c968b76ee2a6b078181606e993a1ffb5'
  says: the same probe gives the same hash for the delegate of the related card, so both run the same code
  for:
  - notes
  - what
- id: flash
  selector: '0xa079431437d831d88d89aa9639456324decc4a38'
  fn: onMorphoFlashLoan(uint256,bytes)
  says: the code has Morpho's flash-loan callback, the entry a leverage helper uses
  for:
  - what
- id: nonce
  nonce: '0x1f67b23a493d761e00d88b9f7a6184bab80cc03e'
  is: 4
  says: the account's transaction nonce is 4
  for:
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1f67b23a493d761e00d88b9f7a6184bab80cc03e'
  is: 3974750157000
  says: the account holds 0.00000397 ETH
  for:
  - evidence-3
---

## What happens

This account runs an unverified leverage helper through an EIP-7702 delegation, which keeps working. Its actions run only when the account calls itself, and its ERC-1271 check accepts only the account's key. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0xa079431437d831d88d89aa9639456324decc4a38#code) answers isValidSignature only when the recovered signer equals the account's own address.
- The [same code](https://etherscan.io/address/0xa079431437d831d88d89aa9639456324decc4a38#code) runs its actions only when the caller is the account itself.
- The [account](https://etherscan.io/address/0x1f67b23a493d761e00d88b9f7a6184bab80cc03e) delegates to this logic, has nonce 4 and holds 0.00000397 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to unverified logic. Its isValidSignature function calls ecrecover through the 0x01 precompile and compares the result with ADDRESS, and its actions require msg.sender == ADDRESS. The code is the twin delegate's byte for byte, so the twin's reading holds at the same pcs: the recovery at 0x301a is compared with ADDRESS at 0x1cdf, the action entries compare CALLER with ADDRESS at 0x7f1, 0x9e2, 0x160e and 0x17c5, and the flash-loan and swap callbacks need a fixed protocol caller and a transient value the account wrote in its own action. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code it can no longer act.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0xa079431437d831d88d89aa9639456324decc4a38; the delegate's runtime code is 12,829 bytes and its hash equals that of the carded twin delegate 0xe632ebbe86e3b46876e85de0547bdf08e460ec9d (checks dcode, hash, twinhash). The account holds 0.00000397 ETH and has nonce 4.
- The code reading is the carded twin's (contract-255fbd77-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (contract-255fbd77-7702-own-key-only).
- 2026-12-19: confirmed on #3786 by a reader who is not the finder: the delegate's code hash equals the twin delegate's at the block, so the twin card's reading applies; the account's delegation, nonce and holdings were re-read.
