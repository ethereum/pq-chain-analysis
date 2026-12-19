---
id: contract-0c0988e8-signed-shortcut-lost
format: 2
title: Operator signatures stop counting once the operator account takes real code
status: candidate
severity: INFORMATIONAL
justification: The operator can still execute directly; the owner can add or remove operators.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  code: bytecode
  code_url: https://etherscan.io/address/0x0c0988e882ceffff0f8da4a645759265d2ca51a5#code
  proxy_of: '0xcb7c223957da7ff75d65b502acf6be4a74c3193a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x157875c30f83729ce9c1e7a1568ec00250237862'
value:
  usd: 1995
  whose: operator
  basis: held
activity:
  txs_90d: 642
impact: liveness
action: Add a backup operator key that stays an EOA or EIP-7702 delegated before this operator moves to real code.
evidence_level: bytecode
checks:
- id: sel-1271
  selector: '0xcb7c223957da7ff75d65b502acf6be4a74c3193a'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation has an ERC-1271 isValidSignature
  for:
  - what
- id: ecrecover
  bytecode: '0xcb7c223957da7ff75d65b502acf6be4a74c3193a'
  has: 018790526080810186905260019060a0016020604051602081039080840390855afa1580
  says: a staticcall to precompile 0x01 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: sig-check
  bytecode: '0xcb7c223957da7ff75d65b502acf6be4a74c3193a'
  has: 5f61163a610811565b6001600160a01b0316826001600160a01b0316148061167057506001600160a01b0382165f9081526020819052604090205460ff165b9291505056
  says: the recovered address is accepted when it equals the owner or is set in the operator mapping at slot 0
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0xcb7c223957da7ff75d65b502acf6be4a74c3193a'
  has: 0b135d3f60e1
  says: the ERC-1271 magic value 0x1626ba7e is returned on a match
  for:
  - evidence-1
  - what
- id: owner
  call: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  fn: owner()(address)
  is: '0x157875C30F83729Ce9c1E7A1568ec00250237862'
  says: the owner at the block
  for:
  - whose
- id: owner-code
  code: '0x157875c30f83729ce9c1e7a1568ec00250237862'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: operator-on
  call: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  data: '0xa2610d930000000000000000000000005c3593481cba011737e36ded62f1797c9f6afce1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x5c3593... is a listed operator
  for:
  - whose
- id: operator-code
  code: '0x5c3593481cba011737e36ded62f1797c9f6afce1'
  is: delegation
  says: the operator holds an EIP-7702 delegation, which still recovers
  for:
  - notes
- id: operator-exec
  call: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  from: '0x5c3593481cBa011737E36DeD62F1797C9f6AfCE1'
  data: '0xb61d27f6000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a082310000000000000000000000000c0988e882ceffff0f8da4a645759265d2ca51a500000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000055cc32661370077'
  says: the operator can make an arbitrary call through execute directly
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: owner-no-exec
  call: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  from: '0x157875C30F83729Ce9c1E7A1568ec00250237862'
  data: '0xb61d27f6000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a082310000000000000000000000000c0988e882ceffff0f8da4a645759265d2ca51a500000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf51ed710000000000000000000000000157875c30f83729ce9c1e7a1568ec00250237862'
  says: execute refuses the owner, who is not an operator
  for:
  - notes
- id: setter-owner
  call: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  from: '0x157875C30F83729Ce9c1E7A1568ec00250237862'
  data: '0xe4fb7ae7000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the owner can set operators
  for:
  - action
  - justification
- id: setter-other
  call: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  data: '0xe4fb7ae7000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000000'
  says: anyone else is refused by the operator setter
  for:
  - justification
- id: recent-tx
  tx: '0xd3ad07788ca5d946507e096a2f507c4203b632c980613ea5104b26925d6de32a'
  to: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  ok: true
  says: a direct execute call to this contract succeeded at block 26,438,763
  for:
  - evidence-2
  - what
- id: rf-owner-nonce
  nonce: '0x157875c30f83729ce9c1e7a1568ec00250237862'
  min: 100
  says: the owner is a live key with its own transactions
  for:
  - whose
- id: rf-owner-noexec
  call: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  from: '0x157875C30F83729Ce9c1E7A1568ec00250237862'
  data: '0xb61d27f6000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a082310000000000000000000000000c0988e882ceffff0f8da4a645759265d2ca51a500000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf51ed710000000000000000000000000157875c30f83729ce9c1e7a1568ec00250237862'
  says: execute refuses the owner, who is not an operator
  for:
  - notes
- id: rf-set-owner
  call: '0x0c0988e882ceffff0f8da4a645759265d2ca51a5'
  from: '0x157875C30F83729Ce9c1E7A1568ec00250237862'
  data: '0xe4fb7ae7000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the owner can set operators (itself included)
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c0988e8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $1,995 is in a proxy a separate live owner (0x1578…) controls; call it the contract''s
    funds under the owner''s control, not the operator''s own (the card was edited after this answer)'
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EIP-1967 proxy to an unverified implementation: isValidSignature accepts an ECDSA signer equal to
    the owner or a listed operator, no ERC-1271 call; the owner (live key) sets operators and can be replaced (Ownable2Step).
    The operator (EIP-7702 delegated) also calls execute directly with an arbitrary call (it did at block 26,438,763).
    Moved signer-upgrade-only LOW -> signed-shortcut-lost INFORMATIONAL PQ-19 (the key holder keeps a direct call
    for the same act). Holds about $1,995. Candidate on bytecode evidence. Reader correction from the refuter: whose
    stays operator in AGENTS'' sense (the team running it: the owner and its operators), now backed by the owner''s
    setter and nonce checks, and the notes say the funds are under the owner''s control.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sig-check/magic: isValidSignature accepts owner or operator via ecrecover only; operator-exec shows the operator keeps direct execute; owner sets operators"
  claims: "71e65b4baebc924c159d41650f5cc5d54dba3cfcb17dfa32e89ab1e1d7802566"
related: []
---

## What happens

The contract answers ERC-1271 signature checks by recovering an ECDSA signer and accepting it if it is the owner or a listed operator. Once that account has real code, its signatures stop counting; an EIP-7702 delegation keeps working. The operator can still act by direct calls through execute.

## Evidence

- [Bytecode](https://etherscan.io/address/0xcb7c223957da7ff75d65b502acf6be4a74c3193a#code): isValidSignature recovers with ecrecover and accepts the owner or an operator only.
- [Operator call](https://etherscan.io/tx/0xd3ad07788ca5d946507e096a2f507c4203b632c980613ea5104b26925d6de32a): the operator calls execute directly, at block 26,438,763.

## Reviewer notes

### Mechanism

Proxy (EIP-1967) to unverified implementation 0xcb7c2239. isValidSignature (0x1626ba7e) calls tryRecover at 0x15ea (65-byte signature, s at most half the curve order, ecrecover precompile 0x01 with all gas at 0x2712), then the predicate at 0x1632: recovered == owner (slot 0x9016d0..., OZ Ownable2Step) OR operators[recovered] (mapping at slot 0). On a match it returns 0x1626ba7e (built as 0x0b135d3f << 1), else 0xffffffff. No code-size branch and no ERC-1271 call for a signer with code. Operators are set by e4fb7ae7(address[],bool[]), owner-only (reverts 0x118cdaa7 for others); the owner can be replaced with transferOwnership/acceptOwnership. execute (0xb61d27f6) does an arbitrary call when tx.origin is an operator and msg.sender is an allowed caller; operator 0x5c3593... (EIP-7702 delegated, allowed caller) calls it directly, as the latest traced transactions do. The owner 0x157875... (EOA, nonce 113) is not an operator, so execute reverts 0xf51ed710 for it. PUSH20 constants: 0xcb7c2239... (its own address, UUPS guard), 0x8f73b65b... and 0xbbbbbbbbbb9cc5e9... (callers allowed into callback functions 0x13a1a562 and via 0x1676), 0x6c247b1f... and 0x01b0bd30... (not on the signature path). The only keys the signature path compares with are the owner and the operator mapping. Whose: the funds sit in the proxy, which its owner 0x1578… (a live key) upgrades and whose operators it sets; operator in whose means the team that runs it (the owner and its operators), not users.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the old row): the operator set is not fixed; the owner replaces operators with e4fb7ae7 (setter-owner, setter-other), and the owner is replaceable through Ownable2Step.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the predicate at 0x1632 compares the recovered address with the owner and the operator mapping only (sig-check).
- Ruled out: fixed gas: the ecrecover staticcall forwards all gas (GAS before STATICCALL, ecrecover).
- Ruled out: the owner signing: the owner's own signature also counts and the owner has no direct execute (owner-no-exec); it can add itself as an operator first. Which orders the owner signs is not shown.
- Ruled out: copies: the code family has one other address, which holds nothing per the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
