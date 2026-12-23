---
id: contract-d99c8ae7-signed-shortcut-lost
format: 2
title: Hashflow pool LP permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: The permit shortcut stops for holders whose accounts take real code; the direct approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd99c8ae7081f1ea036a9992e32276613e24b1f7d'
  code: bytecode
  code_url: https://etherscan.io/address/0xd99c8ae7081f1ea036a9992e32276613e24b1f7d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Use a direct approve instead of permit before moving an LP holder account to real code.
evidence_level: bytecode
checks:
- id: permitok
  call: '0xd99c8ae7081f1ea036a9992e32276613e24b1f7d'
  data: '0x9fd5a6cf000000000000000000000000787de28cc48dcd7ff4904e3f5e1da53439a7ca57000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b49d20000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041f3ab55d772fb16395e3560f1822170e9e322a587df37b5868f1fd8e7fa2581976de5ea2260ec79ae6c2564d4c3a129660b5b54a37131e123cbe30e267c4c5be21b'
  from: '0x000000000000000000000000000000000000dEaD'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: permit succeeds when the signature recovers the holder argument, called from an address that is not the
    holder
  for:
  - evidence-1
  - what
- id: permitbad
  call: '0xd99c8ae7081f1ea036a9992e32276613e24b1f7d'
  data: '0x9fd5a6cf000000000000000000000000bc9c48963792e8a181b706656e5b978088ea0fb4000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041ae451fe974345a448e94d822872539d5e4c97abd78c60cce833addc74f4d9e1228dbe6aeec1462bc3287f2109b97a2399b150a662ec9b3c97cb35b9bb6fbf44b1b'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'HashflowERC20: Signature is invalid'
  says: a well-formed signature that does not recover the holder argument reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0xd99c8ae7081f1ea036a9992e32276613e24b1f7d'
  fn: approve(address,uint256)
  says: the direct approval path exists beside permit
  for:
  - action
  - justification
  - what
- id: ecrecover
  bytecode: '0xd99c8ae7081f1ea036a9992e32276613e24b1f7d'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the recovery is a plain precompile ecrecover whose failure reverts ''ECDSA: invalid signature'''
  for:
  - evidence-2
  - what
- id: erc1271sel
  bytecode: '0xd99c8ae7081f1ea036a9992e32276613e24b1f7d'
  has: 631626ba7e
  absent: true
  says: the final ERC-1271 signature selector (as a PUSH4 immediate) is absent from the runtime code
  for:
  - evidence-2
  - what
- id: erc1271oz
  bytecode: '0xd99c8ae7081f1ea036a9992e32276613e24b1f7d'
  has: 630b135d3f6001e11b
  absent: true
  says: the OpenZeppelin 5.6 shifted encoding of the ERC-1271 selector is absent from the runtime code
  for:
  - evidence-2
  - what
- id: gasforward
  bytecode: '0xd99c8ae7081f1ea036a9992e32276613e24b1f7d'
  has: 855afa
  says: the recovery's call site forwards all remaining gas instead of a fixed amount
  for:
  - notes
- id: copycode
  bytecode: '0xd99c8ae7081f1ea036a9992e32276613e24b1f7d'
  has: 48617368666c6f77506f6f6c3a20496e76616c6964207369676e6572
  says: the runtime code carries the same signer-checking logic as the first deployment's card
  for:
  - notes
- id: signer
  call: '0xd99c8ae7081f1ea036a9992e32276613e24b1f7d'
  fn: getSigner()(address)
  args: []
  is: '0x000000000000000000000000bc9c48963792e8a181b706656e5b978088ea0fb4'
  says: the stored signer, the same address as the first deployment's card
  for:
  - notes
- id: signercode
  code: '0xbc9c48963792e8a181b706656e5b978088ea0fb4'
  is: empty
  says: the stored signer's account holds no code at the block
  for:
  - notes
- id: poolname
  call: '0xd99c8ae7081f1ea036a9992e32276613e24b1f7d'
  fn: getPoolName()(string)
  args: []
  is: LedgerPrime Hashflow Pool
  says: the pool's own name, as the chain returns it
  for:
  - what
- id: supply
  call: '0xd99c8ae7081f1ea036a9992e32276613e24b1f7d'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: the LP token has no supply at the block
  for:
  - notes
- id: factorylist
  call: '0xa8fc93211412bf078ffee7b74787660c69b56358'
  data: '0x5c39f4670000000000000000000000006a04941de896e4215eeb8e6eb1b72ad2904d2402'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d99c8ae7081f1ea036a9992e32276613e24b1f7d'
  says: the factory lists this pool under its operations account
  for:
  - notes
- id: withdrawguard
  call: '0xd99c8ae7081f1ea036a9992e32276613e24b1f7d'
  fn: withdraw(address,uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'HashflowPool: Account not authorized to perform this operation'
  says: moving the pool's balances needs the admin or the operations account, so the dust is the operator's
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d99c8ae7, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hashflow pool''s second deployment, which is also the pool''s LP token: approvals are taken by
    a permit signature beside a direct approve, and the permit compares the recovered address with the holder argument
    (no ERC-1271 selector in the 15,674-byte runtime code, no code-size branch on the recovery path; the refuter
    verified the mechanism in the bytecode). INFORMATIONAL PQ-19 notice, not LOW: a holder whose account takes real
    code loses the signed path while approve remains. Dormant and unexposed: the LP supply is 0 at the block and
    the dossier records no use, which the card states; the stored-signer issue this code shares with the first deployment
    is that card''s separate issue (named in ruled_out). Bytecode evidence and the open question about the permit
    type hash''s string keep it a candidate. Refuter agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: permit recovers from any caller and compares with the holder argument, the recovery is a plain precompile call with both ERC-1271 encodings absent, and approve keeps the direct path open"
  claims: "748becdfd67730550f80b2afc586ea5d25c97eaf55947b0b13784a91812bfb8c"
related: []
---

## What happens

The LedgerPrime Hashflow Pool's LP token takes approvals by permit or by a direct approve. Permit compares the recovered address with the holder argument and refuses other signatures. When a holder's account takes real code, the recovery returns nothing and permit refuses them; approve remains.

## Evidence

- Permit takes a signature recovering the holder argument from any caller and refuses others with 'HashflowERC20: Signature is invalid'. See the [pool's code](https://etherscan.io/address/0xd99c8ae7081f1ea036a9992e32276613e24b1f7d#code).
- The recovery is a plain precompile call and both ERC-1271 selector encodings are absent, so holders whose accounts take real code keep no signature path. See the [pool's code](https://etherscan.io/address/0xd99c8ae7081f1ea036a9992e32276613e24b1f7d#code).

## Reviewer notes

### Mechanism

This address is the second deployment of the same Hashflow pool code as the filed first pool (hashflow0): its runtime code is byte-identical (15,674 bytes), the factory lists it under its own operations account, and it is its own LP token. permit(holder, spender, value, deadline, signature) requires deadline at or after the block timestamp, increments the holder's nonce, hashes keccak256(abi.encodePacked(typehash 0xca7be1bea31422b640595f9665aedd1ab7f7a73a3517f544bbc1fc4b406130ba, holder, spender, value, nonce, deadline)), wraps it as keccak256(0x1901 || domain separator || struct hash) with the separator stored in slot 7, and recovers with a call to the precompile that forwards all remaining gas. It reverts 'HashflowERC20: Signature is invalid' unless the recovered address equals the holder argument. A call with a signature over that digest succeeded from a caller other than the holder; the same call shape with a mismatching signature reverts. Under EIP-8151 the recovery of an account holding real code returns nothing, so permit refuses that holder, while approve(address,uint256) stays open. At the block the LP token's supply is 0 and the pool holds about 0.0029 ETH of dust; the stored signer (0xbc9c48963792e8a181b706656e5b978088ea0fb4) holds no code and is the first card's issue, not this one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a holder with code: both encodings of the selector are absent from the runtime code.
- Ruled out: A fixed gas amount for the recovery: the recovery's call site forwards all remaining gas.
- Ruled out: A re-checked signature: permit is verified inside the transaction that sets the allowance, so the signer cannot void anything already relied on.
- Ruled out: The pool's router-run signed operations on a stored signer exist in this code too; that is the first deployment card's issue, not this one.
- Ruled out: No holder is locked out today: the LP token's supply is 0 at the block, so the card describes the live path, not a loss.
- Ruled out: The direct approve path is not affected: it needs no signature.

### Questions

- Whether any transaction ever called this pool's permit, deposit, or signed operations is not established: the dossier's tables hold no use records for this address and logs were not read.
- The permit type hash in the code (0xca7be1bea31422b640595f9665aedd1ab7f7a73a3517f544bbc1fc4b406130ba) matches no standard EIP-2612 string; the exact struct text is not established (the field layout is established by the executed calls).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
