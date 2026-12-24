---
id: contract-ff7a212e-7702-own-key-only
format: 2
title: Account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xff7a212e2bedb42ef4350341136ce9f10e25eba8'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x78608e7a956fe1ca4af4a31138fd67779b08f9b5#code
  proxy_of: null
  copies: 22
  family: '0x8810d4261d66978ae3df873ec259489dec1eef464b84ecd28ff79bee5ef6373c'
  upgradeable: null
  admin: '0xff7a212e2bedb42ef4350341136ce9f10e25eba8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0xff7a212e2bedb42ef4350341136ce9f10e25eba8'
  is: delegation
  target: '0x78608e7a956fe1ca4af4a31138fd67779b08f9b5'
  says: the account's code is an EIP-7702 delegation to 0x78608e7a
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xff7a212e2bedb42ef4350341136ce9f10e25eba8'
  is: 31
  says: the account's nonce is 31
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xff7a212e2bedb42ef4350341136ce9f10e25eba8'
  is: '11304886018'
  says: the account holds 0.00000001 ETH
  for:
  - evidence-3
- id: own1271
  call: '0xff7a212e2bedb42ef4350341136ce9f10e25eba8'
  data: '0x1626ba7ece7e61102ec8a276ed6488f1aaff97f334d340d98145fd9fc29c19c107e00ba4000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000414114a6a03fbb8e781450b110cc9153dbee6702ba6099c4ce1a20b6bb1ec951c919a8ddf5cce21b162440e3399d48a325f450c5c97ad7babe1b53fbe42fe9dc7a1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0xff7a212e2bedb42ef4350341136ce9f10e25eba8'
  data: '0x1626ba7ece7e61102ec8a276ed6488f1aaff97f334d340d98145fd9fc29c19c107e00ba4000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000418592380e849e0deab6c6bd87003ce8fbe00e65099020d74959d08132facf7f1728ac2e8785671f42528aacd4ad561bdb0dff6874b1c7c7ff5f3bc46b253b4a961b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x889d53437cc0f9fcc401a76125793d0517498fa8d1c8e0d64e36db2aabb3d886'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x78608e7a956fe1ca4af4a31138fd67779b08f9b5'
  has: 8201520152565b838052039060015afa15612953
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
  - notes
- id: owner
  call: '0xff7a212e2bedb42ef4350341136ce9f10e25eba8'
  fn: owner()(address)
  is: '0xff7a212e2bedb42ef4350341136ce9f10e25eba8'
  says: the account's owner is the account itself
  for:
  - notes
- id: guard
  call: '0xff7a212e2bedb42ef4350341136ce9f10e25eba8'
  fn: guard()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the account has no guard set
  for:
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
- id: router
  call: '0xff7a212e2bedb42ef4350341136ce9f10e25eba8'
  fn: ccipRouter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no CCIP router is configured, so every ccipReceive call refuses the router check
  for:
  - notes
- id: ccipgate
  call: '0xff7a212e2bedb42ef4350341136ce9f10e25eba8'
  fn: setTrustedCCIPSender(uint64,address)()
  args:
  - 1
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x8e4a23d6'
  says: only the owner, which is the account itself, may set a trusted CCIP sender or the router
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
  note: "tools/verify_card.py, another model, from --prepare: own1271/other1271 accept only the account's key; owner is the account itself, guard unset; bal 11304886018 wei matches 0.00000001 ETH, funds-locked fits PQ-20"
  claims: "9818e5b249e898f52d00dd7921a6e5871ed005f6fc4b7621735f5f6b0443a2af"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (11 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "1c519719bd97685517bd76431eabee1f0cd3d58f5b8bec2766dfed5fea828ddf"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account](https://etherscan.io/address/0xff7a212e2bedb42ef4350341136ce9f10e25eba8)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x889d53437cc0f9fcc401a76125793d0517498fa8d1c8e0d64e36db2aabb3d886) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x78608e7a956fe1ca4af4a31138fd67779b08f9b5#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0xff7a212e2bedb42ef4350341136ce9f10e25eba8) delegates to this code, has nonce 31 and holds 0.00000001 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x78608e7a956fe1ca4af4a31138fd67779b08f9b5 (unverified). From the decompiled code: the account keeps an owner, a guard and a CCIP sender in its own storage; owner-only functions (transferOwnership, setGuard, setTrustedCCIPSender, the sweeps) answer the owner, the account itself or EntryPoint 0.7. This account's owner is itself and its guard is unset. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 119 new accounts delegating to 0x78608e7a956fe1ca4af4a31138fd67779b08f9b5; type-4 authorizations since 2026-10-20 show 136 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x889d53437cc0f9fcc401a76125793d0517498fa8d1c8e0d64e36db2aabb3d886: the hash keccak256(0x05 || rlp([1, delegate, 30])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- The owner and guard are read on the account at the block (checks owner, guard).
- Ruled out: the CCIP receive path. The account's CCIP router is unset (router), so ccipReceive refuses every message on the router check before it reaches the trusted-sender check; and only the account's own key (owner, which equals the account) could ever set a router or a trusted sender (ccipgate).
- Not affected: a stranger's call to every owner-only function (setGuard, setCCIPRouter, setTrustedCCIPSender, the sweeps, transferOwnership) is refused the same way (ccipgate).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 7 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): the CCIP path cannot run (no router set), and only the account's own key could ever enable it.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 119 -> 22, every account on the delegate at block 26,438,999 (#3670), and this one, which joined later.
