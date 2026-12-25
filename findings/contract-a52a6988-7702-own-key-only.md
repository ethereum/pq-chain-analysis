---
id: contract-a52a6988-7702-own-key-only
format: 2
title: Batch-signing account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xa52a698816033ef172506f27ee04f5817fcb2f0f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa52a698816033ef172506f27ee04f5817fcb2f0f#code
  proxy_of:
  copies: 25
  family: '0x9f3a04b27a560cfe7d3b2185cd587c3cb399045eb4692a590c31a4166de06154'
  upgradeable:
  admin:
value:
  usd: 143
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xa52a698816033ef172506f27ee04f5817fcb2f0f'
  is: delegation
  target: '0xec3cf3d8d6320fadffcd11a6df0ffd6c6b591414'
  says: the account's code is an EIP-7702 delegation to an unverified batch executor
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xa52a698816033ef172506f27ee04f5817fcb2f0f'
  is: 3
  says: 'the account''s transaction nonce is 3: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa52a698816033ef172506f27ee04f5817fcb2f0f'
  is: '99714714939973852'
  says: the account holds 0.0997 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0xec3cf3d8d6320fadffcd11a6df0ffd6c6b591414'
  has: '3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461058b576040517f8baa579f'
  says: 'the code compares ADDRESS (the account) with another address and, when they differ, prepares the error 0x8baa579f'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel
  selector: '0xec3cf3d8d6320fadffcd11a6df0ffd6c6b591414'
  fn: execute((address,uint256,bytes)[],bytes)
  says: 'the code has the selector of execute(calls, signature)'
  for:
  - evidence-2
  - what
- id: ecrecover
  bytecode: '0xec3cf3d8d6320fadffcd11a6df0ffd6c6b591414'
  has: '6020600160805f60015afa'
  says: 'the code makes a STATICCALL to the ecrecover precompile 0x01'
  for:
  - evidence-2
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
- id: tracker
  source: '0xbefc1cf958230c4ccfd05d213139773e43564474'
  file: Tracker.sol
  lines:
  - 7
  - 9
  has: nonce = nonces[msg.sender]++;
  says: the tracker's useNonce only increments the caller's own nonce counter and authorises nothing
  for:
  - notes
- id: trk-read
  bytecode: '0xec3cf3d8d6320fadffcd11a6df0ffd6c6b591414'
  has: '73befc1cf958230c4ccfd05d213139773e4356447473ffffffffffffffffffffffffffffffffffffffff16637ecebe00'
  says: execute reads the nonce from tracker 0xbefc1cf958230c4ccfd05d213139773e43564474 through nonces(address) (selector 0x7ecebe00)
  for:
  - notes
- id: trk-use
  bytecode: '0xec3cf3d8d6320fadffcd11a6df0ffd6c6b591414'
  has: '73befc1cf958230c4ccfd05d213139773e4356447473ffffffffffffffffffffffffffffffffffffffff166369615a4c'
  says: execute then calls the tracker's useNonce() (selector 0x69615a4c) to advance the nonce
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-ef70-759a-9b5e-e504d578ee1a, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the bytecode compares the recovered signer with ADDRESS (pc 0x555) and the tracker's verified source only counts nonces; the ETH balance matches the block"
  claims: "b7806254a96247a3f25d84ffbeb1f890a0358ad8ec24e82d3124aeea63633d92"
related: []
---

## What happens

This account runs an unverified batch executor through an EIP-7702 delegation, which keeps working. Anyone may submit a batch, but it runs only when the signature recovers the account itself. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0xec3cf3d8d6320fadffcd11a6df0ffd6c6b591414#code) compares the recovered signer with the account's own address before a batch runs.
- Its signed entry [execute(calls, signature)](https://etherscan.io/address/0xec3cf3d8d6320fadffcd11a6df0ffd6c6b591414#code) recovers the signer with the ecrecover precompile.
- The [account](https://etherscan.io/address/0xa52a698816033ef172506f27ee04f5817fcb2f0f) delegates to this logic, has nonce 3 and holds 0.0997 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xec3cf3d8d6320fadffcd11a6df0ffd6c6b591414 (bytecode only). Read from a disassembly: execute(calls, signature) (0x6171d1c9) recovers the signer with the ecrecover precompile (STATICCALL at pc 0x748) and requires it to equal ADDRESS (EQ at pc 0x555, else error 0x8baa579f) before the batch runs. The batch nonce lives in the external nonce contract 0xbefc1cf958230c4ccfd05d213139773e43564474 (verified Tracker.sol), which only counts nonces: execute reads nonces(address) (0x7ecebe00) and calls useNonce() (0x69615a4c), and the tracker cannot authorise. Entry 0x58624894 is a relay that reads nonces(account) and calls account.execute(calls, signature) on other accounts, paying block.coinbase; it adds no signer. No stored key or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so what it holds locks. 25 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xec3cf3d8d6320fadffcd11a6df0ffd6c6b591414)
- the delegate 0xec3cf3d8d6320fadffcd11a6df0ffd6c6b591414 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xa52a698816033ef172506f27ee04f5817fcb2f0f: not verified
- Sourcify/Blockscout/Routescan for 0xec3cf3d8d6320fadffcd11a6df0ffd6c6b591414: not verified
- value at block 26,650,000: 0.10 ETH + 0 priced tokens = $143
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key, owner or module: the only ecrecover result is compared with ADDRESS, and the code has no other signer path.
- Ruled out: the tracker 0xbefc1cf958230c4ccfd05d213139773e43564474: its verified Tracker.sol holds only a nonce mapping and useNonce(), which increments the caller's own counter; the delegate reads nonces(address) and calls useNonce() on it.
- Copies: 25 accounts delegate to 0xec3cf3d8d6320fadffcd11a6df0ffd6c6b591414 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; the tracker 0xbefc1cf958230c4ccfd05d213139773e43564474 read: verified Tracker.sol holds only a nonce mapping and useNonce(), which increments the caller's own counter, so it cannot authorise.
- 2026-12-24: copies 25 -> 25 (#3670).
