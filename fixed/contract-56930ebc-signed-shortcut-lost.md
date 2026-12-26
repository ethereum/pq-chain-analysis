---
id: contract-56930ebc-signed-shortcut-lost
format: 2
title: Wallet owner moving to real code loses signed user operations
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56930ebcc87cff84dccacf2121f79b7746a23e74'
  code: bytecode
  code_url: https://etherscan.io/address/0x56930ebcc87cff84dccacf2121f79b7746a23e74#code
  proxy_of: '0xd920690dbce161953383d5e34e298481ed069607'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call the account directly once the owner takes real code, or send its signed operations from a wallet that vouches.
evidence_level: bytecode
checks:
- id: proxy
  storage: '0x56930ebcc87cff84dccacf2121f79b7746a23e74'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d920690dbce161953383d5e34e298481ed069607'
  says: the wallet is a proxy to the multi-owner account code
  for:
  - notes
- id: init
  storage: '0x56930ebcc87cff84dccacf2121f79b7746a23e74'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet's initializer has run
  for:
  - notes
- id: ecdsa-str
  bytecode: '0xd920690dbce161953383d5e34e298481ed069607'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the account code carries the ECDSA library's revert strings
  for:
  - notes
- id: owner
  call: '0x56930ebcc87cff84dccacf2121f79b7746a23e74'
  fn: owners(address)(bool)
  args:
  - '0x5af04330e7b70a3f6f315653b5df2948d8092fe4'
  is: true
  says: the key that signed the wallet's user operation is an owner at the block
  for:
  - what
  - whose
- id: ownercode
  code: '0x5af04330e7b70a3f6f315653b5df2948d8092fe4'
  is: empty
  says: the owner is a plain key with no code
  for:
  - notes
- id: ownernonce
  nonce: '0x5af04330e7b70a3f6f315653b5df2948d8092fe4'
  is: 0
  says: the owner key has never sent a transaction itself
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x56930ebcc87cff84dccacf2121f79b7746a23e74'
  is: 657194476564857
  says: the wallet holds 0.00066 ETH
  for:
  - what
  - whose
- id: tx
  tx: '0x8cf9855ec94d27ad0404716da676f85cda7d55e900f0a6534306440bc8cee853'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: the owner's signed user operation deployed the wallet through the entry point
  for:
  - evidence-1
- id: accept
  call: '0x56930ebcc87cff84dccacf2121f79b7746a23e74'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060bdeeaa99a2c45018caaf28c5016642492cd6ac0edc6028aed98bc427523d2f6c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056930ebcc87cff84dccacf2121f79b7746a23e740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000019bb8000000000000000000000000000000000000000000000000000000000004480c000000000000000000000000000000000000000000000000000000000000b76000000000000000000000000000000000000000000000000000000005c24891c7000000000000000000000000000000000000000000000000000000005d21dba000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000000000000000000000000000000000000000000058340aa93cbc2167f90c14fe1f01b5028452ac23e2f14ddffc0000000000000000000000005af04330e7b70a3f6f315653b5df2948d8092fe40000000000000000000000005af04330e7b70a3f6f315653b5df2948d8092fe400000000000000000000000000000000000000000000000000000000000000000000000000000084b61d27f6000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe8400000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041187231eb4a8dbc622ed0d8f06afdcbca1002f0386ab17ac90688883c961dd0597327aeecba07d7b477b5e1ce5c89a2417df56d7d857c1b052de8262e17a97d381b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: validateUserOp accepts the owner's real ECDSA signature over its user operation hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reject
  call: '0x56930ebcc87cff84dccacf2121f79b7746a23e74'
  data: '0x3a871cdd00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056930ebcc87cff84dccacf2121f79b7746a23e740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000019bb8000000000000000000000000000000000000000000000000000000000004480c000000000000000000000000000000000000000000000000000000000000b76000000000000000000000000000000000000000000000000000000005c24891c7000000000000000000000000000000000000000000000000000000005d21dba000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000000000000000000000000000000000000000000058340aa93cbc2167f90c14fe1f01b5028452ac23e2f14ddffc0000000000000000000000005af04330e7b70a3f6f315653b5df2948d8092fe40000000000000000000000005af04330e7b70a3f6f315653b5df2948d8092fe400000000000000000000000000000000000000000000000000000000000000000000000000000084b61d27f6000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe8400000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041187231eb4a8dbc622ed0d8f06afdcbca1002f0386ab17ac90688883c961dd0597327aeecba07d7b477b5e1ce5c89a2417df56d7d857c1b052de8262e17a97d381b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same signature over another hash fails validation
  for:
  - evidence-1
  - what
- id: isvalid
  call: '0x56930ebcc87cff84dccacf2121f79b7746a23e74'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xbdeeaa99a2c45018caaf28c5016642492cd6ac0edc6028aed98bc427523d2f6c'
  - '0x187231eb4a8dbc622ed0d8f06afdcbca1002f0386ab17ac90688883c961dd0597327aeecba07d7b477b5e1ce5c89a2417df56d7d857c1b052de8262e17a97d381b'
  is: '0x1626ba7e'
  says: ERC-1271 answers valid for the owner's ECDSA signature
  for:
  - what
- id: direct-exec
  call: '0x56930ebcc87cff84dccacf2121f79b7746a23e74'
  data: '0xb61d27f60000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5af04330e7b70a3f6f315653b5df2948d8092fe4'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stranger-exec
  call: '0x56930ebcc87cff84dccacf2121f79b7746a23e74'
  data: '0xb61d27f60000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: not Owner or EntryPoint
  says: execute refuses callers other than an owner or the entry point
  for:
  - evidence-2
- id: grant
  call: '0x56930ebcc87cff84dccacf2121f79b7746a23e74'
  data: '0xacfd82f20000000000000000000000001111111111111111111111111111111111111111'
  from: '0x5af04330e7b70a3f6f315653b5df2948d8092fe4'
  is: 0x
  says: the owner can grant a new owner key directly
  for:
  - evidence-2
  - justification
  - what
- id: grant-stranger
  call: '0x56930ebcc87cff84dccacf2121f79b7746a23e74'
  data: '0xacfd82f20000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: only owner
  says: grantOwnership refuses non-owners
  for:
  - evidence-2
- id: upgrade
  call: '0x56930ebcc87cff84dccacf2121f79b7746a23e74'
  data: '0x3659cfe6000000000000000000000000d920690dbce161953383d5e34e298481ed069607'
  from: '0x5af04330e7b70a3f6f315653b5df2948d8092fe4'
  is: 0x
  says: the owner can upgrade the wallet directly
  for:
  - notes
- id: upgrade-stranger
  call: '0x56930ebcc87cff84dccacf2121f79b7746a23e74'
  data: '0x3659cfe6000000000000000000000000d920690dbce161953383d5e34e298481ed069607'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: only owner
  says: upgradeTo refuses non-owners
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x56930ebcc87cff84dccacf2121f79b7746a23e74'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "the account trusts EntryPoint v0.6"
  for: [what]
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
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r11-56930ebc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''for one owner key'' is not backed. owners is a mapping that grantOwnership extends,
    and 4 user operations ran unread. The card should say ''for its owner key 0x5af0...'' or ''an owner key'', or
    prove that it is the only one. (the card was edited after this answer)'
- who: reader-11, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Multi-owner ERC-4337 account proxy of 0xd920 (unverified), in use: user operations and isValidSignature
    check owners by ECDSA only, no ERC-1271 fallback; owner 0x5af0 keeps direct execute, grantOwnership and upgradeTo.
    Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL from HIGH; bytecode, candidate. The refuter''s one point
    (name the checked key, not ''one owner'') is fixed.'
- who: "reader-11"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode validateUserOp accepts the real hash, rejects another; isValidSignature ECDSA only; owner's direct execute, grantOwnership, upgradeTo succeed"
  claims: "718e212aed9ecab28730f05e1a9f0993de373a3f7c2580da5cdd5c5e28510180"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "83f47857b47ea159a0392a3b3760d05aac5b69f1727dfef9737b838adba91470"
related: []
---

## What happens

This smart wallet holds 0.00066 ETH. Its owner key acts through ECDSA-signed user operations and signatures, or by calling the wallet directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [A user operation](https://etherscan.io/tx/0x8cf9855ec94d27ad0404716da676f85cda7d55e900f0a6534306440bc8cee853) signed by the owner key deployed and used this wallet; the wallet still accepts that signature.
- [The wallet](https://etherscan.io/address/0x56930ebcc87cff84dccacf2121f79b7746a23e74#code) lets an owner call execute and grantOwnership directly and refuses other callers.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy to unverified code at 0xd920690dbce161953383d5e34e298481ed069607, a multi-owner ERC-4337 account for entry point v0.6. It was deployed and initialized in July 2024 by a user operation that named the owner 0x5af04330e7b70a3f6f315653b5df2948d8092fe4, and staked 0.001 ETH with Lido. validateUserOp, called by the entry point, recovers the signer of the user operation hash with ECDSA and returns 0 when the recovered address is an owner, 1 otherwise: re-running that user operation returns 0, the same signature over another hash returns 1. isValidSignature recovers the same way. execute accepts the entry point or an owner as caller; grantOwnership and upgradeTo accept an owner. The owner is a plain key with no code that has never sent a transaction itself. Under EIP-8151 an owner whose account takes real code no longer recovers, so its user operations and ERC-1271 signatures fail, while it can still call execute, grant a new owner key or upgrade directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only: a function replaces the key; grantOwnership succeeds for the owner as caller and reverts with 'only owner' for others.
- Ruled out: fixed-gas-recovery: every STATICCALL in the implementation forwards GAS, read from the disassembly; same code as the filed card on 0x8bcaefbe....
- Ruled out: not in use: the proxy is initialized (slot 1 = 1), points at the implementation, holds 0.00066 ETH and 1 wei of stETH, and has a live owner key; the implementation itself was settled as not in use on its own.
- Ruled out: an ERC-1271 path for an owner with code: the implementation's disassembly has four STATICCALLs, all forwarding GAS, one to the ecrecover precompile and one a balanceOf read (selector 0x70a08231), the other two not decoded; 0x1626ba7e appears only as the dispatcher entry and the value isValidSignature returns, never as a call to an owner.
- Ruled out: other owners granted later: only event logs show it; the deploying owner is still an owner at the block, and the account nonce at the entry point was not read.
- Ruled out: copies: 0x8bcaefbe... (filed card) and 0xa49f3247... (another row of this lane) run the same implementation.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
