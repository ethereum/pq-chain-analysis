---
id: contract-756eb087-7702-own-key-only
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
  address: '0x756eb08750c740c1c6d70c01dd11a2b2bbb9766b'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x5d5f27872742a38745e9563f3b02f34982887d7a#code
  proxy_of: null
  copies: 6
  family: '0x989ec417b73fdc2dab921034a4aad6f9058f38cbecc877dea468527fbb40d468'
  upgradeable: null
  admin: null
value:
  usd: 45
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
  code: '0x756eb08750c740c1c6d70c01dd11a2b2bbb9766b'
  is: delegation
  target: '0x5d5f27872742a38745e9563f3b02f34982887d7a'
  says: the account's code is an EIP-7702 delegation to 0x5d5f2787
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x756eb08750c740c1c6d70c01dd11a2b2bbb9766b'
  is: 12
  says: the account's nonce is 12
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x756eb08750c740c1c6d70c01dd11a2b2bbb9766b'
  is: '31924867029957708'
  says: the account holds 0.0319 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x756eb08750c740c1c6d70c01dd11a2b2bbb9766b'
  data: '0x1626ba7e5ddb70a87713ae9f3ab25d2a8492a44940a80799909f586a013dea5b988b62c500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c038aa8ffe9e53e94f36860131de8a20c5a8bb67b8b6c2097b014a4c2bb3f35018916c14e55339efbdef0f27bc9007fecceada1938e1261f6858fdc6d90393b61c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x756eb08750c740c1c6d70c01dd11a2b2bbb9766b'
  data: '0x1626ba7e5ddb70a87713ae9f3ab25d2a8492a44940a80799909f586a013dea5b988b62c500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cd2cf07e182d85784aab1b7b9d44b4aebd13c4cd252cad49cd228ebc70b2b6bc78b648e44c2f2c2b3557af8b1ac2fcdada69b78dedeed7a8111e0e041ad742031b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x86ca3b8cb08327f06d82af06ef33345429b7c1e8a3391d7e26d860df435c2a2f'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x5d5f27872742a38745e9563f3b02f34982887d7a'
  has: 60019060a0016020604051602081039080840390855afa15801561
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
- id: self-gate
  bytecode: '0x5d5f27872742a38745e9563f3b02f34982887d7a'
  has: '33301461072e57'
  says: 'the value-moving functions compare the caller with the account itself'
  for:
  - notes
- id: relay-sender
  bytecode: '0x5d5f27872742a38745e9563f3b02f34982887d7a'
  has: '336001600160a01b03841614611b6857'
  says: 'the relay function accepts only the relayer its request names'
  for:
  - notes
- id: relay-sig
  bytecode: '0x5d5f27872742a38745e9563f3b02f34982887d7a'
  has: '6001600160a01b0381163014945050'
  says: 'the relay signature must recover to the account''s own address'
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
  note: "tools/verify_card.py, another model, from --prepare: value functions self-gated; relay needs named relayer and a signature recovering to the account (relay-sig); node confirmed"
  claims: "1169991e8f82a59a7b284787ac97223866217315a17ec099d595723967ffc702"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account](https://etherscan.io/address/0x756eb08750c740c1c6d70c01dd11a2b2bbb9766b)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x86ca3b8cb08327f06d82af06ef33345429b7c1e8a3391d7e26d860df435c2a2f) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x5d5f27872742a38745e9563f3b02f34982887d7a#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x756eb08750c740c1c6d70c01dd11a2b2bbb9766b) delegates to this code, has nonce 12 and holds 0.0319 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x5d5f27872742a38745e9563f3b02f34982887d7a (unverified). Eight state-changing functions (0x32b334ce, 0x46f78df8, 0x844ef3c4, 0xaede9f7a, 0xaf388cdf, 0xb40cc12d, 0xc526dd43, 0xf8f882c9) run only when the account calls itself; the relay function (0xfc0eba29) runs before its deadline, only for the relayer its request names, with a signature that recovers to the account and an unused nonce, then has the account call itself and pay the relayer a capped fee; isValidSignature recovers the signer; the rest are views and token-receiver hooks. No entry point accepts another key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 5 new accounts delegating to 0x5d5f27872742a38745e9563f3b02f34982887d7a; type-4 authorizations since 2026-10-20 show 7 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x86ca3b8cb08327f06d82af06ef33345429b7c1e8a3391d7e26d860df435c2a2f: the hash keccak256(0x05 || rlp([1, delegate, 10])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Second reading (#722): every selector of the delegate read from its bytecode; the only path not called by the account itself is the relay, which needs the account's own signature.
- In use: the account holds ETH at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 19 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): the only entry point another address can use is the relay, which needs the account's own signature; the rest answer only the account.
- 2026-12-24: copies 5 -> 6, every account on the delegate at block 26,590,000 (#3670); 1 left out, in another delegate's list.
