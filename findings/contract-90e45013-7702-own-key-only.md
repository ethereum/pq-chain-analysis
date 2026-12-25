---
id: contract-90e45013-7702-own-key-only
format: 2
title: Wallet logic accepts only this account's own key; real code would lock it
status: confirmed
severity: INFORMATIONAL
justification: Works while delegated; as real code, the account's own signature and its self-call stop, locking
  what it holds.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x90e45013ecc0716a865ecaefaadc6c07ccf72071'
  code: bytecode
  code_url: https://etherscan.io/address/0x90e45013ecc0716a865ecaefaadc6c07ccf72071#code
  copies: 2
  family: '0x536b8025f71785fbe0356bf3a8c44a58c01d23a8fa9d443d755813501ecb7269'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before giving this account real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x90e45013ecc0716a865ecaefaadc6c07ccf72071'
  is: delegation
  target: '0xf432ad0ec1b1531d88252075e543c194f50404e8'
  says: the account is an EIP-7702 delegated account running the logic at 0xf432ad0e
  for:
  - action
  - justification
  - what
  - whose
- id: cmp
  bytecode: '0xf432ad0ec1b1531d88252075e543c194f50404e8'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the signature validator compares the recovered address with ADDRESS, the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: execseq
  bytecode: '0xf432ad0ec1b1531d88252075e543c194f50404e8'
  has: 9050610523818686868661080f565b61052d898961086b56
  says: executeWithSignature validates the signature (0x080f) and then executes the calls (0x086b)
  for:
  - what
- id: invalid
  bytecode: '0xf432ad0ec1b1531d88252075e543c194f50404e8'
  has: 80610862576040517f8baa579f
  says: a signature that does not match reverts with InvalidSignature()
  for:
  - notes
- id: len65
  bytecode: '0xf432ad0ec1b1531d88252075e543c194f50404e8'
  has: 5f805f604184510361111b57
  says: the recovery accepts only 65-byte ECDSA signatures
  for:
  - evidence-1
- id: selsig
  selector: '0xf432ad0ec1b1531d88252075e543c194f50404e8'
  fn: executeWithSignature((address,uint256,bytes)[],bytes)
  says: the logic has the relayed executeWithSignature function
  for:
  - evidence-2
- id: no1271
  call: '0x90e45013ecc0716a865ecaefaadc6c07ccf72071'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  reverts: true
  says: the account answers no ERC-1271 query
  for:
  - action
  - what
- id: selfonly
  bytecode: '0xf432ad0ec1b1531d88252075e543c194f50404e8'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614610731576040517fa575ba1c
  says: executeFromSelf runs calls only when the caller is the account itself
  for:
  - justification
  - what
- id: selfcall
  call: '0x90e45013ecc0716a865ecaefaadc6c07ccf72071'
  fn: executeFromSelf((address,uint256,bytes)[])()
  args:
  - []
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xa575ba1c'
  says: another caller is refused by executeFromSelf
  for:
  - justification
  - what
- id: usedtx
  tx: '0x947720a1ce2774321a46b82f31c53fda99b2416dd062fa360b2c567cd06a03a5'
  to: '0x90e45013ecc0716a865ecaefaadc6c07ccf72071'
  ok: true
  says: a relayer's executeWithSignature transaction to this account succeeded at block 22,715,670
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x90e45013ecc0716a865ecaefaadc6c07ccf72071'
  is: 1000000
  says: the account holds 1 USDT
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x90e45013ecc0716a865ecaefaadc6c07ccf72071'
  is: 1264310517116
  says: the account holds 0.0000013 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-90e45013, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegated to unverified logic 0xf432ad0e: relayed executeWithSignature runs
    only when the signature recovers to the account itself, no ERC-1271; executeFromSelf needs the account as caller.
    As real code its 1 USDT would lock. LOW to INFORMATIONAL notice (PQ-20), candidate (bytecode). Refuter agrees;
    verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the delegated logic compares the recovered address with the account itself, no ERC-1271 (cmp, no1271); execute is self-only (selfonly, selfcall); a relayed batch ran (usedtx)"
  claims: "968e6e0e42d7f78851564fccf6357879c0166202caced02b9bfa83cfe2b7b16d"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegated logic compares the recovered address with the account's own address. All 12 checks re-ran ok on the node at block 26,438,999."
  claims: "7f3570933e0569a4eddadeb6495e997ac00c79a7d297d54a2e316f4829e3f676"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "83fae7e134029dcfd861a6ad1c9f7474e1236997d20621dca9b613151ca90e24"
related: []
---

## What happens

This account's delegated logic runs a relayed batch only when its signature recovers to the account itself, with no ERC-1271 path. An EIP-7702 delegation keeps working; as real code, its signatures stop counting and it cannot call itself, so its holdings lock.

## Evidence

- [The delegated logic](https://etherscan.io/address/0xf432ad0ec1b1531d88252075e543c194f50404e8#code) compares the recovered address with the account's own address.
- [A relayed transaction](https://etherscan.io/tx/0x947720a1ce2774321a46b82f31c53fda99b2416dd062fa360b2c567cd06a03a5) ran a USDT batch for this account on its own signature.

## Reviewer notes

### Mechanism

The account holds an EIP-7702 delegation to unverified logic (no source on Sourcify or Blockscout at review). executeWithSignature(calls, signature) gets the account's per-account storage contract, takes a nonce from it, builds the typed hash, recovers the signer with a 65-byte ECDSA recovery of OpenZeppelin's tryRecover shape (the library version is not readable from bytecode), requires the recovered address to equal ADDRESS (else InvalidSignature, 0x8baa579f) and then runs the calls. No other guard (pause, expiry, owner) is on this path, and the delegation is in place at the block, so the path is live. The only other way to run calls is executeFromSelf, which requires CALLER == ADDRESS: the holder's own transaction to itself. There is no stored key and no isValidSignature function (a call reverts), although supportsInterface lists 0x1626ba7e. If the account takes this logic as real code, the precompile returns nothing for it and the account cannot send transactions, so both paths close and its USDT and ETH stay locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: A direct call doing the same act (the PQ-19 test): executeFromSelf exists but only the account itself can call it, which real code at the account rules out, so this is the account-own-key notice, not a signed shortcut.
- Ruled out: An ERC-1271 or code-first branch: none; the recovered address is compared with ADDRESS only, and isValidSignature reverts on the account.
- Ruled out: A fixed gas amount to the precompile: the recovery's STATICCALL forwards GAS.
- Ruled out: Other copies: the study counts 3 addresses running this logic; this card covers this account's own state only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
