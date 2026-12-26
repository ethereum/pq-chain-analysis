---
id: contract-13fd38ef-7702-own-key-only
format: 2
title: Account's signatures stop counting if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account moves to real code; as an EIP-7702 delegation its signatures still count.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13fd38efb69fa96e8f0d4a95f7ea46effe7e72da'
  code: decompiled
  code_url: code/0x253b010d07bc3736784e605ed0b05f34f18cb7b9bee7c3cd9efff3c81d898a37.sol
  copies: 1
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the ETH out and switch to logic with another key, before this account
  takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x13fd38efb69fa96e8f0d4a95f7ea46effe7e72da'
  is: delegation
  target: '0x246723c81166c4597adaa1bcee76856428f67922'
  says: the account's code is an EIP-7702 delegation to 0x246723c8
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x13fd38efb69fa96e8f0d4a95f7ea46effe7e72da'
  is: 3
  says: the account is an EOA that has sent three transactions or authorisations
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x13fd38efb69fa96e8f0d4a95f7ea46effe7e72da'
  is: 2500077290396544
  says: the account holds about 0.0025 ETH
  for:
  - evidence-3
  - what
- id: own1271
  bytecode: '0x246723c81166c4597adaa1bcee76856428f67922'
  has: 5b6001600160a01b0316301490
  says: isValidSignature compares the recovered address with ADDRESS
  for:
  - action
  - evidence-1
  - what
- id: magic
  bytecode: '0x246723c81166c4597adaa1bcee76856428f67922'
  has: 630b135d3f60e11b
  says: on a match isValidSignature returns the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: ec
  bytecode: '0x246723c81166c4597adaa1bcee76856428f67922'
  has: 60015afa
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
- id: junk
  call: '0x13fd38efb69fa96e8f0d4a95f7ea46effe7e72da'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the ERC-1271 check refuses a signature not from the account's key
  for:
  - evidence-1
  - what
- id: selfonly
  bytecode: '0x246723c81166c4597adaa1bcee76856428f67922'
  has: 303314611e0a565b
  says: the main functions compare CALLER with ADDRESS before running
  for:
  - evidence-2
  - what
- id: selfstr
  bytecode: '0x246723c81166c4597adaa1bcee76856428f67922'
  has: 73656c66206f6e6c79
  says: the revert reason when the caller is not the account is "self only"
  for:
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
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-13fd38ef, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 account whose unverified delegate approves ERC-1271 signatures only when they recover
    to the account itself and runs its main functions only for self-calls; nothing breaks while delegated, and with
    this code as real code its 0.0025 ETH would be stuck: migration notice, INFORMATIONAL (PQ-20, funds-locked per
    the PQ-20 ruling), down from the study''s LOW. Bytecode evidence, a candidate; the refuter agreed. Reader: no
    correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation, ERC-1271 self-compare and refusal, self-only guard and 0.0025 ETH all re-read on the node; callbacks gated to the account's own flows; header facts match the re-read (decompiled, no name)."
  claims: "133507d879294405e0773786b349b01dc7c188ed26e1d8246dce5530837e6231"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate answers ERC-1271 with success only when ECDSA recovers the account itself; another key's signature gets 0xffffffff. All 11 checks re-ran ok on the node at block 26,438,999."
  claims: "dfef6198da6062f8264d0dbeeb9a0da09e1dc7e42e38c0337b1bc9a0bbbc2097"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "a62e5aa91a96e79672bfb0ee511e932f117f2a497df193da7bed96fcc75ae112"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which still works. Its ERC-1271 check approves only signatures that recover to the account itself, and its main functions run only when it calls itself. As real code it would sign nothing and send nothing, so its ETH would be stuck.

## Evidence

- [The delegate](https://etherscan.io/address/0x246723c81166c4597adaa1bcee76856428f67922#code) answers ERC-1271 with success only when ECDSA recovers the account itself; another key's signature gets 0xffffffff.
- [The delegate](https://etherscan.io/address/0x246723c81166c4597adaa1bcee76856428f67922#code) runs its four main functions only when the caller is the account itself, else reverts with "self only".
- [The account](https://etherscan.io/address/0x13fd38efb69fa96e8f0d4a95f7ea46effe7e72da) delegates to this code, has nonce 3 and holds about 0.0025 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 3) whose code is the EIP-7702 indicator to unverified 0x246723c81166c4597adaa1bcee76856428f67922 (12,860 bytes, no SLOAD or SSTORE, no DELEGATECALL). The dispatcher knows ten selectors; empty calldata is accepted (ETH receipt) and other short calldata reverts. isValidSignature(bytes32,bytes) (0x1626ba7e) splits a 65-byte signature, runs an OpenZeppelin-style tryRecover (low-s check, ecrecover precompile with all gas) and returns 0x1626ba7e only when there is no error and the recovered address equals ADDRESS, else 0xffffffff. Four functions (0x018ad97d, 0x61d6aed7, 0x6ce60f6d, 0xf1b310fc) require CALLER == ADDRESS ("self only") and a transient reentrancy flag, then read balances and run calls. The rest are callbacks gated to Morpho, Spark (initiator must be the account), Balancer V3 Vault and the Uniswap V4 PoolManager, and a swap callback that checks the caller against a hash the account stored in transient storage, so every fund movement starts with the account calling itself. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, so ERC-1271 approvals by its key would fail, and EIP-3607 would stop it sending the transactions its self-only functions need.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: a stored key or second signer: the delegate's runtime code has no SLOAD or SSTORE, so the only key compared is the account's own address.
- Ruled out: a signature path that moves funds: none; funds move only through the self-only functions and callbacks the account itself starts ("only Morpho", "only Spark, self-initiated" strings and the transient-hash check).
- Ruled out: a failure under EIP-8151 alone: the dossier lists no replays, no fixed gas for the recovery (the precompile gets all gas), and a delegation still recovers.
- Ruled out: the old rating LOW: a change that needs the account to move to real code first is a migration notice, INFORMATIONAL.
- Ruled out: the copy in the family: another account delegated to the same logic is its own account; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
