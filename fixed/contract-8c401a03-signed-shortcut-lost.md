---
id: contract-8c401a03-signed-shortcut-lost
format: 2
title: Owner of this smart account loses signed operations if it takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c401a037f083f769334b7c841d9c417d71db263'
  code: bytecode
  code_url: https://etherscan.io/address/0x8c401a037f083f769334b7c841d9c417d71db263#code
  proxy_of: '0x134ede251322ac66ceaf97dddc0031b2f59f5b88'
  copies: 1089
  family: 55094f8d1564c69bb4037111d7751418
  upgradeable: 'yes'
  admin: '0xddd6c26449617db919519cd6b39a16f28a855231'
value:
  usd: 15062
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call execute directly, or upgrade to logic with another owner, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: owner
  call: '0x8c401a037f083f769334b7c841d9c417d71db263'
  fn: owner()(address)
  is: '0xddd6c26449617db919519cd6b39a16f28a855231'
  says: the account's stored owner
  for:
  - justification
  - what
- id: owner-code
  code: '0xddd6c26449617db919519cd6b39a16f28a855231'
  is: empty
  says: the owner has no code at the block
  for:
  - justification
- id: owner-nonce
  nonce: '0xddd6c26449617db919519cd6b39a16f28a855231'
  is: 5835
  says: 'the owner key is live: it has sent 5,835 transactions'
  for:
  - notes
- id: entrypoint
  call: '0x8c401a037f083f769334b7c841d9c417d71db263'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account trusts EntryPoint v0.6
  for:
  - what
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x8c401a037f083f769334b7c841d9c417d71db263'
  - '0'
  is: '0'
  says: the entry point has run no user operation for this account
  for:
  - evidence-3
- id: impl
  storage: '0x8c401a037f083f769334b7c841d9c417d71db263'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000134ede251322ac66ceaf97dddc0031b2f59f5b88'
  says: the proxy runs the implementation 0x134e...5b88
  for:
  - notes
- id: ecdsa-str
  bytecode: '0x134ede251322ac66ceaf97dddc0031b2f59f5b88'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the implementation holds the ECDSA library''s "ECDSA: invalid signature" error'
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x134ede251322ac66ceaf97dddc0031b2f59f5b88'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x134ede251322ac66ceaf97dddc0031b2f59f5b88'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: execute-str
  bytecode: '0x134ede251322ac66ceaf97dddc0031b2f59f5b88'
  has: 6163636f756e743a206e6f74204f776e6572206f7220456e747279506f696e74
  says: the implementation holds the revert text of execute's caller check
  for:
  - evidence-2
- id: exec-owner
  call: '0x8c401a037f083f769334b7c841d9c417d71db263'
  data: '0xb61d27f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xddd6c26449617db919519cd6b39a16f28a855231'
  is: 0x
  says: the owner can call execute directly and it succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x8c401a037f083f769334b7c841d9c417d71db263'
  data: '0xb61d27f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upgrade-owner
  call: '0x8c401a037f083f769334b7c841d9c417d71db263'
  data: '0x3659cfe6000000000000000000000000134ede251322ac66ceaf97dddc0031b2f59f5b88'
  from: '0xddd6c26449617db919519cd6b39a16f28a855231'
  is: 0x
  says: the owner can call upgradeTo directly and it succeeds
  for:
  - action
- id: upgrade-other
  call: '0x8c401a037f083f769334b7c841d9c417d71db263'
  data: '0x3659cfe6000000000000000000000000134ede251322ac66ceaf97dddc0031b2f59f5b88'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the account
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8c401a037f083f769334b7c841d9c417d71db263'
  is: '15077298606'
  says: the account holds 15,077.30 USDT
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers; direct calls
    are unaffected
  for:
  - action
  - justification
  - what
- id: validate-sel
  bytecode: '0x134ede251322ac66ceaf97dddc0031b2f59f5b88'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8c401a03, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC-4337 v0.6 SimpleAccount copy (unverified, bytecode): ECDSA only, no ERC-1271, no owner setter,
    initialize locked; the live owner (0xddd6..., 5,835 txs) can call execute and upgradeTo directly, so it is signed-shortcut-lost
    (PQ-19): moved. Holds about 15,077 USDT; whose not established (owner may run about 1,091 deposit accounts).
    Candidate. INFORMATIONAL. Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 v0.6 SimpleAccount copy (unverified, bytecode): ECDSA only, no ERC-1271, no owner setter, initialize locked; the live owner (0xddd6..., 5,835 txs) can call execute and upgradeTo directly, ..."
  claims: "6a892c5fd9ff399b71cfb9f59cc6a896f36fc2d284eb2a78b16787a5accd21d8"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "2ecd9d6d9e5ae4a2b553e6525e684a5b8f97cd430e02248963829b57789463c5"
related: []
---

## What happens

This account runs entry-point user operations only when its stored owner signs them with ECDSA; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [implementation](https://etherscan.io/address/0x134ede251322ac66ceaf97dddc0031b2f59f5b88#code) checks ECDSA signatures and holds no ERC-1271 selector, so an owner with code is never asked to answer.
- [execute](https://etherscan.io/address/0x8c401a037f083f769334b7c841d9c417d71db263#code) accepts a direct call from the owner on chain; another address cannot call it.
- The [account](https://etherscan.io/address/0x8c401a037f083f769334b7c841d9c417d71db263#code) holds about 15,077 USDT and has never run a signed user operation.

## Reviewer notes

### Mechanism

The address is a 232-byte ERC-1967 proxy of an unverified implementation (0x134e...5b88) whose strings and selectors match the eth-infinitism SimpleAccount for EntryPoint v0.6 (0x5ff1...2789): "account: not Owner or EntryPoint", "account: not from EntryPoint", "only owner", the ECDSA library's errors. validateUserOp (0x3a871cdd) accepts only the entry point as caller and recovers the owner from the eth-signed user operation hash with ECDSA; there is no ERC-1271 call. The owner is stored once by initialize (slot 0, after the initializer bytes) and has no setter. execute (0xb61d27f6) and executeBatch accept the entry point or the owner as caller: on chain, execute from the owner succeeds and from another address reverts. upgradeTo is gated by "only owner" (owner or the account itself): on chain, the owner can call it and another address cannot. So the owner keeps every act by direct calls, including replacing the logic with one that names another owner. The owner is an account with no code and 5,835 transactions. At the block the entry point's nonce for this account is 0: the signed path is open but has never been used.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,089 addresses run this code.
- Ruled out: signer-upgrade-only (a stored key only an upgrade can replace, the row's claim): the owner key itself can call execute and upgradeTo directly, both confirmed on chain at the block, so the signed path is a lost shortcut beside a direct one, not the only way in.
- Ruled out: an ERC-1271 route for an owner with code: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b is in the implementation's runtime code.
- Ruled out: an own-key reading (account logic that trusts its own address): the recovered address is compared with a separately stored owner, which is an account without code.
- Ruled out: something breaking with nobody migrating: the dossier lists no replays for this code family, and the account has never run a user operation (entry point nonce 0); no fixed gas amount for the recovery was flagged by the scan.
- Ruled out: other copies: the study counts 1,091 addresses running this code and names this one the family's richest (about 15,062 USD); the registry holds no list of the other addresses, so none could be named or read here. Each copy is its own account with its own stored owner.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
