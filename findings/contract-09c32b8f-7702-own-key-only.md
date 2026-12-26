---
id: contract-09c32b8f-7702-own-key-only
format: 2
title: Account's own signatures stop counting if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09c32b8fc0a94a1eed424499a42180e29667beee'
  code: decompiled
  code_url: code/0x6320de26ca4b3b978b1181791ca02b86e88ecc709969764032dc1468155c61b7.sol
  copies: 14
  family: '0xa4ad29405ee5530270510e52b148d3e0528ed2b0d3cba5a5d4e19f445ecce15c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x09c32b8fc0a94a1eed424499a42180e29667beee'
  is: delegation
  target: '0x9577f05d10d2052c75d115e3a0a8f9dc0cbb7a7b'
  says: the account's code is an EIP-7702 delegation to 0x9577f05d
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09c32b8fc0a94a1eed424499a42180e29667beee'
  is: '17400'
  says: the account holds 0.0174 USDC
  for:
  - evidence-3
  - whose
- id: reg
  call: '0x09c32b8fc0a94a1eed424499a42180e29667beee'
  fn: REPUTATION_REGISTRY()(address)
  is: '0x8004BAa17C55a88189AE136b182e5fdA19dE9b63'
  says: the account logic names 0x8004baa1 as its reputation registry
  for:
  - what
- id: ecrec
  bytecode: '0x9577f05d10d2052c75d115e3a0a8f9dc0cbb7a7b'
  has: 60015afa
  says: the logic calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ownrelay
  bytecode: '0x9577f05d10d2052c75d115e3a0a8f9dc0cbb7a7b'
  has: 5b30911603610861
  says: the relayed path compares the recovered address with the account's own address and reverts otherwise
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: own1271
  bytecode: '0x9577f05d10d2052c75d115e3a0a8f9dc0cbb7a7b'
  has: 6001600160a01b031630
  says: the signature check compares the recovered address with the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: callreg
  bytecode: '0x9577f05d10d2052c75d115e3a0a8f9dc0cbb7a7b'
  has: 7f0000000000000000000000008004baa17c55a88189ae136b182e5fda19de9b635af1
  says: the logic calls the constant registry address
  for:
  - what
- id: callreg2
  bytecode: '0x9577f05d10d2052c75d115e3a0a8f9dc0cbb7a7b'
  has: 7f0000000000000000000000008004baa17c55a88189ae136b182e5fda19de9b63905a92
  says: the third call site also targets the constant registry address
  for:
  - what
- id: tx
  tx: '0x025742295d2d778a40805a7df7348081902acbc3788398074b9ba4ddffc2f856'
  to: '0x09c32b8fc0a94a1eed424499a42180e29667beee'
  ok: true
  says: a relayer's call to the account's signed function succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09c32b8f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 account delegated to unverified logic (0x9577f05d) that accepts only signatures recovering
    to the account itself, for relayed posts to the reputation registry (0x8004baa1) and for ERC-1271 checks; nothing
    breaks while the account keeps its delegation: migration notice, INFORMATIONAL (PQ-20), down from the study''s
    LOW; impact funds-locked under the PQ-20 ruling (it holds 0.0174 USDC and the logic has no transfer function).
    Bytecode evidence, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the recovered signer with ADDRESS (ownrelay, own1271); all three CALLs target the registry; the cited tx calls 0x802b2246 and the registry logs an event."
  claims: "fcc1a292faea838acf962a7f01989eeecb979af9ace6c1c940f2b547a2199083"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Decompiled code confirms: only registry-posting, 1271 and nonce-cancel functions, all self-key guarded; no transfer path; USDC balance matches; no duplicate."
  claims: "2d36e799a43c04c57c1bfae6ed80c87eeeb798753276e2db2c130e3368e03567"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (9 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "d15855bf10f11ef92d9bd7d135f81bcd91da3785d10eeef73e3ef6f3d3c290b2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 14, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "344dc39038c785793ec11610b12753e3092c4cab47d6ff313fe9249885cfb02e"
related: []
---

## What happens

This account delegates to logic that lets a relayer post its feedback to a reputation registry, and answers signature checks, only for its own signatures. If the account takes this logic as real code, those signatures stop counting and the logic has nothing that moves its tokens.

## Evidence

- The [account logic's bytecode](https://etherscan.io/address/0x9577f05d10d2052c75d115e3a0a8f9dc0cbb7a7b#code) recovers the signer and compares it with the account's own address.
- A [relayed transaction](https://etherscan.io/tx/0x025742295d2d778a40805a7df7348081902acbc3788398074b9ba4ddffc2f856) posted feedback signed by this account to the registry.
- The [account](https://etherscan.io/address/0x09c32b8fc0a94a1eed424499a42180e29667beee) is an EIP-7702 delegation and holds 0.0174 USDC.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0x9577f05d (unverified, 5,857 bytes). Its signed functions (selectors 0x802b2246, 0x2e5d7922, 0x99fc57f4) build an EIP-712 digest, recover the signer with the ecrecover precompile (PUSH1 1, GAS, STATICCALL: all gas forwarded, no fixed amount), require the recovered address to equal ADDRESS (bytecode at 0x0812 and 0x1477), mark a nonce used, and call the constant REPUTATION_REGISTRY 0x8004baa1 (the only CALL target in the code, three sites). isValidSignature (0x1626ba7e) returns the ERC-1271 magic value only when the signature recovers to ADDRESS (0x1181). The only other state change is cancelNonce, guarded by CALLER == ADDRESS. There is no execute or transfer function: the logic never moves the account's assets. Under EIP-8151 the delegation still recovers, so nothing breaks today. An account whose real code is this logic would recover nothing for its own key: relayed feedback and ERC-1271 answers stop, and with no transfer function and no way to send transactions the USDC it holds stays.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 accounts delegate to this code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (bytecode 60015afa).
- Ruled out: a stored key or ERC-1271 path beside the account's own key: the recovered address is compared only with ADDRESS; no SLOAD of a signer feeds the comparison.
- Ruled out: a direct call that does the same: the only CALLER check is cancelNonce (CALLER == ADDRESS), which only marks a nonce used and calls nothing.
- Ruled out: 14 other addresses run this logic (dossier family); each is its own account and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 15 -> 14, every account on the delegate at block 26,438,999 (#3670).
