---
id: contract-b5be1639-7702-own-key-only
format: 2
title: Account's token-bridging logic stops if the account takes it as real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the account keeps its EIP-7702 delegation; breaks only if its holder gives it real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5be1639c33d255cb2aadf96d23d7b8ce3fc3bad'
  code: bytecode
  code_url: https://etherscan.io/address/0xb5be1639c33d255cb2aadf96d23d7b8ce3fc3bad#code
  copies: 523
  family: '0xedee5b84364394b05f5aa6cb0bace0bb21d640ab784dff98bd533ae6ad561295'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic that accepts another key, before giving this account
  real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xb5be1639c33d255cb2aadf96d23d7b8ce3fc3bad'
  is: delegation
  target: '0x74abd7dc7017f6ee00302f3cd2653096befd86bf'
  says: the account holds an EIP-7702 delegation to the logic
  for:
  - action
  - justification
  - what
  - whose
- id: self
  bytecode: '0x74abd7dc7017f6ee00302f3cd2653096befd86bf'
  has: 5b3061024b61024486610305565b85856104e1565b6001600160a01b03161461027257604051638baa579f
  says: the recovered signer is compared with ADDRESS, the account itself, and a mismatch reverts with InvalidSignature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecall
  bytecode: '0x74abd7dc7017f6ee00302f3cd2653096befd86bf'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 1 with all remaining gas
  for:
  - what
- id: caller
  bytecode: '0x74abd7dc7017f6ee00302f3cd2653096befd86bf'
  has: 336100a960208501856107df565b6001600160a01b031614155b
  says: the struct's first address must be the caller
  for:
  - what
- id: pay
  bytecode: '0x74abd7dc7017f6ee00302f3cd2653096befd86bf'
  has: 6102bd6001600160a01b037f0000000000000000000000000e63b9c287e32a05e6b9ab8ee8df88a2760225a91633604087013561058656
  says: after the check it pays the signed amount of the PIEVERSE token to the caller
  for:
  - what
- id: xfer
  bytecode: '0x74abd7dc7017f6ee00302f3cd2653096befd86bf'
  has: 63a9059cbb
  says: the payment is an ERC-20 transfer
  for:
  - what
- id: no-1271
  bytecode: '0x74abd7dc7017f6ee00302f3cd2653096befd86bf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x74abd7dc7017f6ee00302f3cd2653096befd86bf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0xb5be1639c33d255cb2aadf96d23d7b8ce3fc3bad'
  fn: nextNonce()(uint256)
  args: []
  is: '1'
  says: the account has used the signed path once
  for:
  - evidence-2
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb5be1639c33d255cb2aadf96d23d7b8ce3fc3bad'
  is: '0'
  says: the account holds no ETH
  for:
  - what
- id: pie
  call: '0x0e63b9c287e32a05e6b9ab8ee8df88a2760225a9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5be1639c33d255cb2aadf96d23d7b8ce3fc3bad'
  is: '0'
  says: the account holds no PIEVERSE
  for:
  - what
- id: tx
  tx: '0xe677740103412ca55cb4f85c6d2f128bf937be07846d443d04ad1d5c88e6873b'
  to: '0x80299764a72f284b311a30f962af8deafe1b8a19'
  ok: true
  says: the batch bridge transaction succeeded
  for:
  - evidence-2
- id: moved
  logs: '0x0e63b9c287e32a05e6b9ab8ee8df88a2760225a9'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000b5be1639c33d255cb2aadf96d23d7b8ce3fc3bad'
  - '0x00000000000000000000000080299764a72f284b311a30f962af8deafe1b8a19'
  from: 26368893
  to: 26368893
  count: 1
  says: in that block the account sent PIEVERSE to the batch bridge once
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5be1639, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account delegating to unverified code 0x74abd7dc that pays the account''s PIEVERSE to the
    caller only on the account''s own ECDSA signature, no ERC-1271; INFORMATIONAL PQ-20, candidate on bytecode;
    holds nothing at the block. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the delegate compares the recovered signer with ADDRESS, has no ERC-1271 selector, and pays PIEVERSE to the caller; the account holds a 7702 delegation and has used the path"
  claims: "0091f772060ddc573d186452e3a14b2bd1c401785bec216bf9eb2d70887a9e4c"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: the bridge logic requires recovery to equal ADDRESS before transferring PIEVERSE, no ERC-1271 selector, one use shown by nonce and Transfer log; no other finding filed."
  claims: "a83e785c2a0f775cee3c6a641a95d6ae80403b378043d5071a7509f7610c037a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 523, the accounts on the delegate at block 26,590,000, each read on the node and in its list. Judgment unchanged."
  claims: "d942223bc3c6b10bcd1a96af58dd997244d448fcebb9639603b8c9fb36fe3e8f"
related: []
---

## What happens

This account's EIP-7702 logic sends its PIEVERSE tokens to the caller named in a message the account signs with its own key. If the account takes this logic as real code, its signatures stop counting; the delegation keeps working. It holds no ETH or PIEVERSE now.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x74abd7dc7017f6ee00302f3cd2653096befd86bf#code) compares the recovered signer with the account's own address and has no ERC-1271 call.
- [A batch bridge transaction](https://etherscan.io/tx/0xe677740103412ca55cb4f85c6d2f128bf937be07846d443d04ad1d5c88e6873b) moved this account's PIEVERSE through the signed path.

## Reviewer notes

### Mechanism

The address holds an EIP-7702 delegation to unverified code at 0x74abd7dc. Its function 0x03f063fb takes a struct and a signature. It requires the struct's first address to be the caller (revert 0x81debfe2), checks the other fields, a deadline and the stored nonce (nextNonce), builds an EIP-712 digest, and recovers the signer with an OpenZeppelin-style ECDSA routine (65-byte signatures only, STATICCALL to precompile 1 with all remaining gas). It requires the recovered address to equal ADDRESS, the account itself (revert InvalidSignature 0x8baa579f at offset 0x25d), increments the nonce, and calls transfer on the PIEVERSE token (0x0e63b9c2, an immutable) to the caller for the signed amount. The only other entries are nextNonce and a receive with empty calldata. In transaction 0xe6777401 a sponsor installed the delegation for three accounts and the batch bridge 0x80299764 pulled each account's PIEVERSE, this one about 197.7 tokens, then sent them cross-chain. nextNonce is 1 at the block: the path was used once here.

### Checks

- Header facts: this address alone, at block 26,438,999; 523 accounts delegate to this code at block 26,590,000.
- Ruled out: an ERC-1271 or code-size path: neither isValidSignature selector is in the delegate's bytecode, and the signature routine accepts only 65-byte ECDSA signatures.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS (offset 0x70c), so nothing breaks under EIP-8151 alone; the family's two replays (0xb4b95d02, 0xcdf2032c, other accounts) succeed under eip8151.
- Ruled out: unused address: this account installed the delegation and used the path in transaction 0xe6777401; nextNonce is 1.
- Ruled out: a second path that moves tokens: the delegate has only 0x03f063fb, nextNonce and an empty-calldata receive.
- Ruled out: other copies: 238 other accounts delegate to the same code; each has its own state and is not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 239 -> 523, every account on the delegate at block 26,590,000 (#3670).
