---
id: contract-758cae05-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims break only if the signer's account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  code: bytecode
  code_url: https://etherscan.io/address/0x758cae053c9384e667e8fd902b59afe4a6443f7e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x77c0533b1ec14c528206ca131d9aa4131cf23c67'
value:
  usd: 236
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: claimentry
  bytecode: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  has: 8063d3fbc61b146102c957
  says: selector 0xd3fbc61b jumps to the entry at 0x02c9
  for:
  - evidence-1
  - what
- id: claimbody
  bytecode: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  has: 5b3480156102d557600080fd5b506100e76102e43660046112d4565b61084556
  says: the entry at 0x02c9 rejects ETH, decodes (uint256, uint256, string) and jumps to the claim routine at 0x0845
  for:
  - evidence-1
  - what
- id: signerset
  bytecode: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  has: 5b6001546001600160a01b031661088d5760405162461bcd60e51b815260206004820152600d60248201526c24b73b30b634b229b4b3b732b960991b60448201526064016103aa56
  says: the claim reverts 'InvalidSigner' when the signer in slot 1 is zero
  for:
  - what
- id: recover
  bytecode: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  has: 5b600081516041036110bc57602082810151604080850151606080870151835160008082529681018086528a9052951a928501839052840183905260808401819052919260019060a0016020604051602081039080840390855afa
  says: a 65-byte signature is split into r, s, v and passed to the ecrecover precompile (address 1) with all remaining
    gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  has: 5b6001546001600160a01b039081169116146109795760405162461bcd60e51b81526020600482015260166024820152753932bbb0b9321d1034b73b30b634b21039b4b3b732b960511b
  says: 'the recovered address must equal the signer in slot 1, else the claim reverts ''reward: invalid signer'''
  for:
  - evidence-1
  - justification
  - what
- id: nolegacy1271
  bytecode: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 selector in the code
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  slot: 1
  is: '0x723266cfcb9d327b82688dd26bf106d7cf99e4ba'
  says: the stored signer
  for:
  - justification
  - what
- id: signercode
  code: '0x723266cfcb9d327b82688dd26bf106d7cf99e4ba'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
- id: setentry
  bytecode: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  has: 80636c19e7831461016757
  says: selector 0x6c19e783, setSigner(address), jumps to the entry at 0x0167
  for:
  - action
  - evidence-3
  - what
- id: setbody
  bytecode: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  has: 5b34801561017357600080fd5b506100e76101823660046111f0565b6104a056
  says: the entry at 0x0167 decodes an address and jumps to the routine at 0x04a0
  for:
  - action
  - evidence-3
  - what
- id: setter
  bytecode: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  has: 5b60005460408051808201909152600681526530313830303160d01b6020820152906001600160a01b031633146104e95760405162461bcd60e51b81526004016103aa919061124a565b50600180546001600160a01b0319166001600160a01b039290921691909117905556
  says: the routine at 0x04a0 requires the caller to be the owner in slot 0 and writes the new signer to slot 1
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setsel
  selector: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  fn: setSigner(address)
  says: setSigner is in the dispatcher
  for:
  - evidence-3
- id: owner
  call: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  fn: owner()(address)
  is: '0x77c0533b1ec14c528206ca131d9aa4131cf23c67'
  says: the owner who can set the signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0x77c0533b1ec14c528206ca131d9aa4131cf23c67'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
- id: ownernonce
  nonce: '0x77c0533b1ec14c528206ca131d9aa4131cf23c67'
  min: 17
  says: the owner has sent transactions, so its key is in use
  for:
  - evidence-3
  - justification
- id: takeout
  bytecode: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  has: 5b60005460408051808201909152600681526530313830303160d01b6020820152906001600160a01b031633146108305760405162461bcd60e51b81526004016103aa919061124a565b506107e26001600160a01b0384168383610cfc56
  says: takeOutErrorTransfer is owner-only and transfers any token out
  for:
  - notes
- id: takeoutsel
  selector: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  fn: takeOutErrorTransfer(address,address,uint256)
  says: takeOutErrorTransfer is in the dispatcher
  for:
  - notes
- id: token1
  call: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  data: '0x7bb26ab70000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
  says: reward 1 pays in USDT
  for:
  - evidence-2
- id: claimtx
  tx: '0x862e261c068e1924c58f7a9f930dda296ca4604618d7d318517f66c005910d34'
  to: '0x758cae053c9384e667e8fd902b59afe4a6443f7e'
  ok: true
  says: a claim sent to this contract succeeded
  for:
  - evidence-2
  - what
- id: paid
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000758cae053c9384e667e8fd902b59afe4a6443f7e'
  from: 19472242
  to: 19472242
  has: 0x000000000000000000000000e62bcf78a4b157b10969720a44d6438c7ad99f5c 0x000000000000000000000000000000000000000000000000000000001db06720
  says: in that claim's block this contract sent 498.1 USDT (498,100,000 units) to the claimant
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-758cae05, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A reward pool (unverified): claim 0xd3fbc61b pays only if one ECDSA signature recovers the signer
    in slot 1 (0x7232…e4ba, no code); the owner, a live account without code, can replace it with setSigner. Re-rated
    from LOW to INFORMATIONAL PQ-17 on the same root issue: claims stop only if the signer''s account takes real
    code. A test claim passes every other guard; the owner can take all funds out at any time, so whose stays unset.
    The refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the claim routine reverts unless ecrecover equals slot 1 (bytecode checks recover, compare), owner-only setSigner rewrites it, the owner is a live codeless EOA, and receipt 0x862e\u20260d34 paid 498.1 USDT"
  claims: "597a5f78433d838cd82f947c67c0634deb227ca7636b3a7293b220437b2992a4"
related: []
---

## What happens

Users claim rewards from this contract with a signature from one stored signer key, checked with ECDSA. If that key's account moves to real code, claims stop paying until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x758cae053c9384e667e8fd902b59afe4a6443f7e#code) recovers a 65-byte signature and reverts unless it comes from the stored signer.
- [A claim](https://etherscan.io/tx/0x862e261c068e1924c58f7a9f930dda296ca4604618d7d318517f66c005910d34) on this contract paid out 498.1 USDT.
- The [owner](https://etherscan.io/address/0x77c0533b1ec14c528206ca131d9aa4131cf23c67), an account without code, can replace the signer with setSigner.

## Reviewer notes

### Mechanism

Function 0xd3fbc61b(uint256 amount, uint256 id, string signature) requires a nonzero signer in slot 1 (else 'InvalidSigner'), syncs the caller's claimed total from the earlier contract in slot 4 on first use, and returns without effect unless amount exceeds the claimed total. It hashes abi.encode(caller, id, amount, slot 3), decodes the hex-string signature, recovers it with ecrecover (all gas forwarded; a length other than 65 gives zero) and reverts 'reward: invalid signer' unless the result equals slot 1. It then stores amount as claimed and pays the difference in ETH when the reward's token is address 1, else in that token (reward 1 is USDT). setSigner (0x6c19e783) writes slot 1 and is owner-only; the owner (slot 0) is an EOA with 17 transactions. The owner can also take out ETH (TakeOutETH) and any token (takeOutErrorTransfer).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode, and the only comparison of the recovered address is with slot 1.
- Ruled out: a fixed gas amount on the recovery: the call to the precompile forwards GAS, so the change breaks nothing by itself; no replays are listed for this code.
- Ruled out: a signature others rely on (a voucher whose holder loses if the signer migrates): the owner can already replace the signer and take out every token and the ETH without migrating, so migrating adds nothing.
- Ruled out: a key already unset or with code: the signer 0x723266cfcb9d327b82688dd26bf106d7cf99e4ba is set, has no code and has sent no transaction, so it is presumed live; it is the one address the dossier's 218 recoveries returned.
- Ruled out: unused implementation: the address is called directly (a real claim succeeded) and has no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
