---
id: contract-c5c74648-7702-own-key-only
format: 2
title: Account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xc5c7464862c35feba1664f3d1cf29c020a06efd9'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x04fb6c8ec1e64736904bef083a7d4aca704d3d89#code
  proxy_of: null
  copies: 10
  family: '0xba9225fdb45d0a7ea8285a861cdf0320b48d9c214e30043dd958bc861b53c936'
  upgradeable: null
  admin: null
value:
  usd: 19
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0xc5c7464862c35feba1664f3d1cf29c020a06efd9'
  is: delegation
  target: '0x04fb6c8ec1e64736904bef083a7d4aca704d3d89'
  says: the account's code is an EIP-7702 delegation to 0x04fb6c8e
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xc5c7464862c35feba1664f3d1cf29c020a06efd9'
  is: 2
  says: the account's nonce is 2
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc5c7464862c35feba1664f3d1cf29c020a06efd9'
  is: '4988978096630392'
  says: the account holds 0.005 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc5c7464862c35feba1664f3d1cf29c020a06efd9'
  is: '11741500'
  says: the account holds 11.74 USDT
  for:
  - evidence-3
- id: own1271
  call: '0xc5c7464862c35feba1664f3d1cf29c020a06efd9'
  data: '0x1626ba7e0b5d0c3f53327b1f0fab4ebfd423e86bd5ab8ef2c9e002bea245e0342c4959c00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004161ab99070651df248856710e67e3b8e946a78e14f8bc4ab21b28ac80c700723b698fab52dc6cc06811449ff06145a5ef05c4cb4aae1fd95fdb600c46c6077e311c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0xc5c7464862c35feba1664f3d1cf29c020a06efd9'
  data: '0x1626ba7e0b5d0c3f53327b1f0fab4ebfd423e86bd5ab8ef2c9e002bea245e0342c4959c000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041886140ede4c8c843bd95a49758eee000777ed42e2cdcbe7b221b011b601e17f31f4be1c1f7c80f43188dfb6babfcd0ce3917201936353485d2175c30433ef13c1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0xeb7f2471cb5b0028c2eb77887f3a4841ec5dab3c83d4f3925dcf648152030731'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x04fb6c8ec1e64736904bef083a7d4aca704d3d89'
  has: 6001888888886040515f815260200160405260405161148e94939291906122d5565b6020604051602081039080840390855afa15801561
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: stranger-self
  call: '0xc5c7464862c35feba1664f3d1cf29c020a06efd9'
  data: '0x893aa9f600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x9d26379f'
  says: 'executeFromSelf called by any other address is refused'
  for:
  - notes
- id: router-gate
  bytecode: '0x04fb6c8ec1e64736904bef083a7d4aca704d3d89'
  has: '3373ffffffffffffffffffffffffffffffffffffffff161461051957'
  says: 'the sponsored call compares the caller with the router its policy registry names'
  for:
  - notes
- id: sig-self
  bytecode: '0x04fb6c8ec1e64736904bef083a7d4aca704d3d89'
  has: '610de7818888306107e2565b610e1d57'
  says: 'the sponsored call checks the request''s signature against the account''s own address'
  for:
  - notes
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeFromSelf self-only; sponsored call needs router and the account's own signature (router-gate, sig-self); node confirmed"
  claims: "75d1169e03a2ec238d8f8614a2d5d0c4029dd09cd960147a04cfc6e5e829b181"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account](https://etherscan.io/address/0xc5c7464862c35feba1664f3d1cf29c020a06efd9)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0xeb7f2471cb5b0028c2eb77887f3a4841ec5dab3c83d4f3925dcf648152030731) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x04fb6c8ec1e64736904bef083a7d4aca704d3d89#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0xc5c7464862c35feba1664f3d1cf29c020a06efd9) delegates to this code, has nonce 2 and holds 0.005 ETH and 11.74 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x04fb6c8ec1e64736904bef083a7d4aca704d3d89 (unverified; it names itself Sponsored7702Account). Its entry points: executeFromSelf (0x893aa9f6) runs only when the account calls itself; the sponsored call (0xdaa2d813) runs only when the caller is the router its immutable policy registry 0x03cea096 names, for a request that names this account, carries its next nonce and whose signature recovers to the account; 0x3fac136c checks such a request without executing it; isValidSignature recovers the signer; the rest are views and an empty receive. The router submits but cannot sign: no entry point accepts another key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 4 new accounts delegating to 0x04fb6c8ec1e64736904bef083a7d4aca704d3d89; type-4 authorizations since 2026-10-20 show 8 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0xeb7f2471cb5b0028c2eb77887f3a4841ec5dab3c83d4f3925dcf648152030731: the hash keccak256(0x05 || rlp([1, delegate, 1])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Second reading (#722): every selector of the delegate read from its bytecode; a call to executeFromSelf from another address reverts.
- In use: the account holds ETH at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 67 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): the sponsored call needs the account's own signature as well as the registry's router, and every other entry point answers only the account.
- 2026-12-24: copies 4 -> 10, every account on the delegate at block 26,590,000 (#3670).
