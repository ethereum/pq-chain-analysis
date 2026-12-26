---
id: hidemeburnerexecutor-32b4fc9f-7702-own-key-only
format: 2
title: Account can no longer act if it takes its executor logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the delegation avoids it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32b4fc9f10431edf7b84317eff438020907c3173'
  name: HideMeBurnerExecutor
  code: bytecode
  code_url: https://etherscan.io/address/0x32b4fc9f10431edf7b84317eff438020907c3173#code
  copies: 7
  family: '0x5e20cadc3c623c4869b8b87ed60b8e302b7c70608fe687d7a402201071c48fbd'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move the account to logic that accepts another key, before giving it real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x32b4fc9f10431edf7b84317eff438020907c3173'
  is: delegation
  target: '0x75910b8a7ebdef54e71e45c13b59dbd4d73fe24d'
  says: the account's code is an EIP-7702 delegation to the executor logic
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x32b4fc9f10431edf7b84317eff438020907c3173'
  is: 1
  says: the account is an EOA with a nonce of 1
  for:
  - evidence-2
  - whose
- id: name
  call: '0x32b4fc9f10431edf7b84317eff438020907c3173'
  fn: NAME()(string)
  is: HideMeBurnerExecutor
  says: the logic names itself HideMeBurnerExecutor
  for:
  - name
  - what
- id: execnonce
  call: '0x32b4fc9f10431edf7b84317eff438020907c3173'
  fn: execNonce()(uint256)
  is: '1'
  says: the account's signed-execute counter is 1
  for:
  - evidence-2
- id: noncechk
  bytecode: '0x75910b8a7ebdef54e71e45c13b59dbd4d73fe24d'
  has: 5b5f548314610181575f
  says: execute requires the nonce argument to equal the counter in storage slot 0
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x32b4fc9f10431edf7b84317eff438020907c3173'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-2
- id: self
  bytecode: '0x75910b8a7ebdef54e71e45c13b59dbd4d73fe24d'
  has: 6001600160a01b03811630146101f8576040516282b42960e81b
  says: the recovered address is compared with ADDRESS (the account itself), and execute reverts Unauthorized()
    otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x75910b8a7ebdef54e71e45c13b59dbd4d73fe24d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: sel1271
  selector: '0x75910b8a7ebdef54e71e45c13b59dbd4d73fe24d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 function
  for:
  - what
- id: sel4337
  selector: '0x75910b8a7ebdef54e71e45c13b59dbd4d73fe24d'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 validateUserOp
  for:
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-32b4fc9f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 account delegated to HideMeBurnerExecutor (unverified, 0x7591…e24d), whose execute
    runs calls only when the signature recovers to the account''s own address; nothing breaks while delegated, and
    with this logic as real code the account could no longer act: migration notice, INFORMATIONAL (PQ-20), impact
    liveness (it holds no ETH or priced tokens), down from the study''s LOW. Bytecode evidence, a candidate; the
    refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows a 7702 delegation to 0x7591...e24d; self and ecrec bytecode checks show recovery compared with ADDRESS, reverting Unauthorized; no 1271 or 4337 selector"
  claims: "382d0c1b623d9f59736822db5ab459fd8fa846bc390d780a3879c095af56b3de"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: execute reverts Unauthorized unless recovery equals ADDRESS, no ERC-1271 or validateUserOp selector, one signed batch run (execNonce 1); no other finding filed."
  claims: "046ffa87f295066660acb5ac2f2f11cd0f4a1843e75b4c263556eb65274b3e1b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 7, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "887cd045fa44b9e6eebfb13bff5a0251858751d3624a53fb42c6e8a4a27352c7"
related: []
---

## What happens

This account runs a burner executor logic through an EIP-7702 delegation, which keeps working. The logic runs a batch of calls only on a signature that recovers to the account's own address. As real code it could not sign for itself, and EIP-3607 stops it sending.

## Evidence

- [The logic's bytecode](https://etherscan.io/address/0x75910b8a7ebdef54e71e45c13b59dbd4d73fe24d#code) recovers the signer with ecrecover and reverts unless it is the account's own address.
- [The account](https://etherscan.io/address/0x32b4fc9f10431edf7b84317eff438020907c3173) delegates to this logic, has run one signed batch, and holds no ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator to 0x75910b8a...e24d (2,910 bytes, unverified, read from its disassembly). Selector 0x143ca9b0 is execute((address,uint256,bytes)[],uint256,bytes). It requires the nonce argument to equal storage slot 0 (execNonce, selector 0xd5f42320), builds an EIP-712 digest under the domain name HideMeBurnerExecutor version 1 with chainid and address(this), recovers it with the OpenZeppelin ECDSA library (STATICCALL to precompile 1 with all gas, after the low-s check), and reverts Unauthorized() (0x82b42900) unless the recovered address equals ADDRESS. It then writes nonce+1 to slot 0 and calls each target with its value and data, forwarding all gas. The only other entry points are NAME(), VERSION(), execNonce(), a digest view (0x4185ba74) and a receive path for empty calldata. execNonce is 1 at the block. As a delegation the account's own key keeps recovering under EIP-8151. If the account took this logic as real code, its own key would recover nothing, execute would revert Unauthorized, and EIP-3607 would stop the account sending transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 accounts delegate to this code.
- Ruled out: erc1271: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the logic; the only STATICCALL is the one to the ecrecover precompile.
- Ruled out: direct-path: the disassembly has no CALLER or ORIGIN opcode, so no function runs calls for a caller without a signature; there is no validateUserOp (0x19822f7c absent), so no EntryPoint path.
- Ruled out: breaks-by-itself: the recovery forwards all gas (GAS STATICCALL), and a delegated account still recovers under EIP-8151, so nothing fails with nobody migrating.
- Ruled out: unused-implementation: this row is the delegating account (nonce 1, execNonce 1), not the logic 0x75910b8a...e24d, which is its own row if it has one.
- Ruled out: value: the account holds no ETH and no priced tokens at the block; unpriced tokens were not read, so impact is liveness, not funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 8 -> 7, every account on the delegate at block 26,438,999 (#3670).
