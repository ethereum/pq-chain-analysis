---
id: contract-a243d7d2-signer-upgrade-only
format: 2
title: Five order keys fixed in code need an upgrade before any takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a key's account takes real code; the live owner can upgrade the proxy to new keys
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa243d7d2e2e7984511331dbbf2cf3acfe7dccc96'
  code: decompiled
  code_url: code/0xc4f047738e97cac0b9552254797d67fc726f3c41f161074e12429aa784a34ffc.sol
  proxy_of: '0xa9c07157c6bf557e86f291d26aba568d27996af4'
  copies: 2
  family: 265a4eaf986ce4529c299981a5742c37
  upgradeable: 'yes'
  admin: '0x88faf3c165f4f98f9d308b29dbe9d3560eae138a'
value:
  usd: 378
  basis: held
activity:
  txs_90d: 6351
impact: liveness
action: From the owner account, upgrade the proxy via its ProxyAdmin to code with new order keys before any key's
  account takes real code.
evidence_level: bytecode
checks:
- id: slot
  storage: '0xa243d7d2e2e7984511331dbbf2cf3acfe7dccc96'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a9c07157c6bf557e86f291d26aba568d27996af4'
  says: the address is a proxy to 0xa9c07157...6af4
  for:
  - action
- id: ivs
  bytecode: '0xa9c07157c6bf557e86f291d26aba568d27996af4'
  has: 600435611f80565b90929192611fba565b61178a565b156114595760206040517f1626ba7e
  says: isValidSignature recovers the hash and signature, runs the five-key check 0x178a and returns 0x1626ba7e,
    with no CALLER or ORIGIN in between
  for:
  - evidence-1
  - justification
  - what
- id: sig-set
  bytecode: '0xa9c07157c6bf557e86f291d26aba568d27996af4'
  has: 5b7f0000000000000000000000009f318458ae4973a8eb189c482b0447a2d6ae649273ffffffffffffffffffffffffffffffffffffffff168114
  says: the key check compares its input with the fixed keys
  for:
  - evidence-1
  - what
- id: set-1
  bytecode: '0xa9c07157c6bf557e86f291d26aba568d27996af4'
  has: 7f0000000000000000000000009f318458ae4973a8eb189c482b0447a2d6ae649273ffffffffffffffffffffffffffffffffffffffff16
  says: key 0x9f318458...6492 is fixed in the key check
  for:
  - evidence-1
  - justification
  - what
- id: set-2
  bytecode: '0xa9c07157c6bf557e86f291d26aba568d27996af4'
  has: 7f000000000000000000000000862304f5d061828b8bbfa293a686ae57a9e7597b73ffffffffffffffffffffffffffffffffffffffff16
  says: key 0x862304f5...597b is fixed in the key check
  for:
  - what
- id: set-3
  bytecode: '0xa9c07157c6bf557e86f291d26aba568d27996af4'
  has: 7f000000000000000000000000ebc0bce785039c599ae0c052bb318c8987ae343473ffffffffffffffffffffffffffffffffffffffff16
  says: key 0xebc0bce7...3434 is fixed in the key check
  for:
  - what
- id: set-4
  bytecode: '0xa9c07157c6bf557e86f291d26aba568d27996af4'
  has: 7f000000000000000000000000d4459b3ff15762cb051b76da7f9b9cd07a4700c073ffffffffffffffffffffffffffffffffffffffff16
  says: key 0xd4459b3f...00c0 is fixed in the key check
  for:
  - what
- id: set-5
  bytecode: '0xa9c07157c6bf557e86f291d26aba568d27996af4'
  has: 73ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000001535788c45ec6e805a9b256b905299f5d60fdeca1614
  says: key 0x1535788c...deca is fixed in the key check
  for:
  - evidence-1
  - what
- id: k-code-1
  code: '0x9f318458ae4973a8eb189c482b0447a2d6ae6492'
  is: empty
  says: key 0x9f318458...6492 has no code today
  for:
  - justification
- id: k-code-2
  code: '0x862304f5d061828b8bbfa293a686ae57a9e7597b'
  is: empty
  says: key 0x862304f5...597b has no code today
  for:
  - notes
- id: router1271
  bytecode: '0x111111125421ca6dc452d289314280a0f8842a65'
  has: 1626ba7e
  says: the 1inch router asks a contract maker's isValidSignature
  for:
  - what
- id: allow
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0xa243d7d2e2e7984511331dbbf2cf3acfe7dccc96'
  - '0x111111125421ca6dc452d289314280a0f8842a65'
  is: '115792089237316195423570985008687907853269984665640564039457583964186551965344'
  says: the router may pull practically unlimited USDC from this contract, so a fill that passes isValidSignature
    moves its USDC
  for:
  - what
- id: caller-set
  bytecode: '0xa9c07157c6bf557e86f291d26aba568d27996af4'
  has: 3361178a565b15
  says: the trading functions run the same key check on the caller
  for:
  - evidence-2
- id: fill-eoa
  bytecode: '0xa9c07157c6bf557e86f291d26aba568d27996af4'
  has: 7ff497df75
  says: the trading functions call the router's fillOrderArgs, taking another maker's order
  for:
  - evidence-2
- id: fill-contract
  bytecode: '0xa9c07157c6bf557e86f291d26aba568d27996af4'
  has: 7f56a75868
  says: they also call fillContractOrderArgs, taking a contract maker's order
  for:
  - evidence-2
- id: direct-tx
  tx: '0x548258939a65e4bb2a717797a55d23e6ac2598f1339e4871ca3906c05f05ba75'
  to: '0xa243d7d2e2e7984511331dbbf2cf3acfe7dccc96'
  ok: true
  says: a key traded through the contract by a direct call in block 26,438,847
  for:
  - evidence-2
- id: usdc-out
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000a243d7d2e2e7984511331dbbf2cf3acfe7dccc96'
  from: 26437000
  to: 26438999
  count: 13
  says: 13 USDC transfers left this contract in the 2,000 blocks before the block, each in a key-sent transaction
    to this contract
  for:
  - what
- id: owner
  call: '0xa243d7d2e2e7984511331dbbf2cf3acfe7dccc96'
  fn: owner()(address)
  is: '0xef2dfe6cb055fa0de1bd903db2b8b2cedbda6550'
  says: the owner is 0xef2dfe6c...6550
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0xef2dfe6cb055fa0de1bd903db2b8b2cedbda6550'
  is: empty
  says: the owner is a plain account
  for:
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0xef2dfe6cb055fa0de1bd903db2b8b2cedbda6550'
  min: 198
  says: 'the owner has sent 198 transactions: a live key'
  for:
  - justification
- id: withdraw
  selector: '0xa9c07157c6bf557e86f291d26aba568d27996af4'
  fn: withdraw(address,address,uint256)
  says: the code has the owner's token withdrawal
  for:
  - evidence-2
- id: admin-owner
  call: '0x88faf3c165f4f98f9d308b29dbe9d3560eae138a'
  fn: owner()(address)
  is: '0xef2dfe6cb055fa0de1bd903db2b8b2cedbda6550'
  says: the proxy admin is owned by the contract's owner
  for:
  - action
  - evidence-3
  - justification
- id: upgrade-ok
  call: '0x88faf3c165f4f98f9d308b29dbe9d3560eae138a'
  data: '0x9623609d000000000000000000000000a243d7d2e2e7984511331dbbf2cf3acfe7dccc96000000000000000000000000a9c07157c6bf557e86f291d26aba568d27996af400000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xef2dfe6cb055fa0de1bd903db2b8b2cedbda6550'
  is: 0x
  says: the owner can call upgradeAndCall on the proxy at the block, so the keys can be replaced by an upgrade
  for:
  - action
  - evidence-3
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a243d7d2-1b, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 1inch trading proxy (re-filed as signer-upgrade-only): isValidSignature accepts any
    hash signed by one of five keys fixed in the implementation, letting outside takers fill this contract''s own
    maker orders via the 1inch router; the keys'' direct calls only take others'' orders, so not the automation
    ruling (a removal drafted under it was not backed); no outside fill found in the sampled window; owner can upgrade
    via ProxyAdmin. LOW -> INFORMATIONAL PQ-17, liveness, candidate. Refuter agreed with no objection.'
related: []
---

## What happens

Takers fill this contract's own orders through the 1inch router when ECDSA recovers one of five keys fixed in its code. A key whose account takes real code is refused; an EIP-7702 delegation keeps working. No such fill by an outside taker was found in the 2,000 blocks before the block.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xa9c07157c6bf557e86f291d26aba568d27996af4#code) returns 0x1626ba7e when the recovered signer is one of five keys in the bytecode, with no caller check.
- [A key trades directly](https://etherscan.io/tx/0x548258939a65e4bb2a717797a55d23e6ac2598f1339e4871ca3906c05f05ba75) only as taker of others' orders; that path and the owner's withdrawals need no signature.
- [ProxyAdmin](https://etherscan.io/address/0x88faf3c165f4f98f9d308b29dbe9d3560eae138a) is owned by the contract's owner, a plain account; its upgradeAndCall succeeds from that account at the block.

## Reviewer notes

### Mechanism

0xa243d7d2...cc96 is a transparent proxy (ProxyAdmin 0x88faf3c1...138a, owned by 0xef2dfe6c...6550) to unverified code 0xa9c07157...6af4. isValidSignature (0x1626ba7e) runs ECDSA recover on the hash and signature (0x1f80, 0x1fba), passes the result to the key check at 0x178a, which compares it with five immutables (0x9f318458...6492, 0x862304f5...597b, 0xebc0bce7...3434, 0xd4459b3f...00c0, 0x1535788c...deca), and returns the magic on a match, else reverts 0x8baa579f; it reads no CALLER or ORIGIN. The 1inch router 0x1111...2a65 asks a contract maker's isValidSignature and pulls the maker's tokens (USDC allowance practically unlimited). The keys' own direct calls (0xda64f0f7, 0xf7ba87d9 and others) run CALLER through the same check and only take other makers' orders (fillOrderArgs 0xf497df75, fillContractOrderArgs 0x56a75868); takerInteraction checks tx.origin. Owner-only: withdraw 0xd9caed12, withdrawEth, unwrapWeth. The keys change only by an upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the earlier removal under the automation ruling: the keys' direct calls only take other makers' orders; offering this contract's own tokens to an outside taker needs isValidSignature, so the signature gates someone else's act.
- Ruled out: an outside maker fill in the window: all 13 USDC Transfers out of this contract in blocks 26,437,000-26,438,999 are in 13 transactions sent to this contract by key 0x9f318458...6492 or 0x862304f5...597b (0xda64f0f7, one 0xf7ba87d9), read one by one; no fill of this contract's own order by another taker was found. Older history needs traces or a wider log read.
- Ruled out: keys already with code: the five keys and the owner have no code at the block; keys 0xebc0bce7...3434, 0xd4459b3f...00c0 and 0x1535788c...deca have nonce 0 (presumed live).
- Ruled out: the old note's EIP-7702 reading: the address holds a 1,088-byte proxy, not an account's delegation.
- Ruled out: a family copy: the family's other address is this proxy's implementation, not used on its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
