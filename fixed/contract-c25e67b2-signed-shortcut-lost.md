---
id: contract-c25e67b2-signed-shortcut-lost
format: 2
title: ERC-4337 account loses signed user operations if its owner takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc25e67b226ea235a589a0fe159511e9090b241fc'
  code: bytecode
  code_url: https://etherscan.io/address/0xc25e67b226ea235a589a0fe159511e9090b241fc#code
  proxy_of: '0x6a9d5e41a227f0b52072568ced39a703d8c893d6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9d3d07de2eab9f6d04853a617070893e60b3da9a'
value:
  usd: 3
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before the owner account takes real code, plan to call execute directly from it, or upgrade the account
  to a new key.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xc25e67b226ea235a589a0fe159511e9090b241fc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006a9d5e41a227f0b52072568ced39a703d8c893d6'
  says: the proxy runs the account code at 0x6a9d5e41
  for:
  - notes
- id: owner
  call: '0xc25e67b226ea235a589a0fe159511e9090b241fc'
  fn: owner()(address)
  is: '0x9d3d07de2eab9f6d04853a617070893e60b3da9a'
  says: the account's one stored owner
  for:
  - evidence-1
  - what
  - whose
- id: owner-code
  code: '0x9d3d07de2eab9f6d04853a617070893e60b3da9a'
  is: empty
  says: the owner is a plain address with no code today
  for:
  - what
- id: owner-nonce
  nonce: '0x9d3d07de2eab9f6d04853a617070893e60b3da9a'
  is: 0
  says: the owner has never sent a transaction itself
  for:
  - notes
- id: entrypoint
  call: '0xc25e67b226ea235a589a0fe159511e9090b241fc'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the account trusts ERC-4337 EntryPoint v0.6
  for:
  - what
- id: validate
  call: '0xc25e67b226ea235a589a0fe159511e9090b241fc'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c25e67b226ea235a589a0fe159511e9090b241fc0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417a74165fa3417ce8bcbf5e37198bc716d10a62bdff3a362e3ee621894cced81319a4190af9718ede6726a4c7e7dc78749c0b014d99e6e0e8042a0748c575c30e1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'validateUserOp, called by the EntryPoint with a valid signature of a key that is not the owner, returns
    1: failed'
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  call: '0xc25e67b226ea235a589a0fe159511e9090b241fc'
  data: '0x1626ba7eabababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041997c61aa10e2330c076d6ba7abca1e71703a8f039291db103a62e085c9b2cf0d3f7e31ec9028229acc83093fbb722fa700fd6e4ea15d584df1bf384eb0051e0d1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: isValidSignature returns failure for a valid ECDSA signature of a key that is not the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-err
  call: '0xc25e67b226ea235a589a0fe159511e9090b241fc'
  data: '0x1626ba7eabababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: 'a 65-byte signature that recovers no address reverts with ECDSAInvalidSignature: the check is an ECDSA
    recovery'
  for:
  - what
- id: exec-owner
  call: '0xc25e67b226ea235a589a0fe159511e9090b241fc'
  from: '0x9d3d07de2eab9f6d04853a617070893e60b3da9a'
  data: '0xb61d27f60000000000000000000000009d3d07de2eab9f6d04853a617070893e60b3da9a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the owner can call execute directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0xc25e67b226ea235a589a0fe159511e9090b241fc'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xb61d27f60000000000000000000000009d3d07de2eab9f6d04853a617070893e60b3da9a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not Owner or EntryPoint
  says: any other caller of execute is refused
  for:
  - evidence-2
  - justification
  - what
- id: batch-owner
  call: '0xc25e67b226ea235a589a0fe159511e9090b241fc'
  from: '0x9d3d07de2eab9f6d04853a617070893e60b3da9a'
  data: '0x47e1da2a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000009d3d07de2eab9f6d04853a617070893e60b3da9a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the owner can call executeBatch directly, with no signature
  for:
  - evidence-2
- id: upgrade-owner
  call: '0xc25e67b226ea235a589a0fe159511e9090b241fc'
  from: '0x9d3d07de2eab9f6d04853a617070893e60b3da9a'
  data: '0x4f1ef2860000000000000000000000006a9d5e41a227f0b52072568ced39a703d8c893d600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
- id: upgrade-other
  call: '0xc25e67b226ea235a589a0fe159511e9090b241fc'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x4f1ef2860000000000000000000000006a9d5e41a227f0b52072568ced39a703d8c893d600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not Owner or EntryPoint
  says: another caller cannot upgrade the account
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc25e67b226ea235a589a0fe159511e9090b241fc'
  is: '1634765299780562'
  says: the account holds 0.0016 ETH
  for:
  - evidence-3
  - whose
- id: deposit
  call: '0xc25e67b226ea235a589a0fe159511e9090b241fc'
  fn: getDeposit()(uint256)
  is: '1683441416442504'
  says: the account's deposit at the EntryPoint is 0.0017 ETH
  for:
  - evidence-3
- id: used
  call: '0xc25e67b226ea235a589a0fe159511e9090b241fc'
  fn: getNonce()(uint256)
  is: '1'
  says: the EntryPoint has run one user operation for this account
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c25e67b2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating to PQ-19 (signed shortcut lost), INFORMATIONAL, as the
    author found. 0xc25e67b2 is the ERC-4337 account proxy in use over unverified implementation 0x6a9d5e41 (added
    as a row in this lane): it accepts user operations and ERC-1271 signatures only by plain ECDSA against the owner
    in slot 0 (0x9d3d07de, no code), with all gas forwarded; the owner can still call execute, executeBatch, withdraw
    its EntryPoint deposit and upgradeToAndCall directly, and there is no owner setter, so an owner whose account
    takes real code loses only the signed path. It holds 0.0016 ETH plus 0.0017 ETH at the EntryPoint. Bytecode
    evidence only, so it stays a candidate. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validate and erc1271 calls fail for a non-owner key, ecdsa-err shows ECDSA recovery, and exec-owner/upgrade-owner show the owner keeps every act by direct call"
  claims: "e84e3d0704c8c3c3eb1bb31a82ff9fb34019566bb4bf07ad4cc18b5ef2c9bdb4"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "1687d290206c24827e1e3bbab3f7370c9535108c8fc1e5641f32e295be2210e9"
related: []
---

## What happens

This ERC-4337 account accepts a user operation when ECDSA recovers its stored owner; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [account](https://etherscan.io/address/0xc25e67b226ea235a589a0fe159511e9090b241fc#code) rejects a user operation and an ERC-1271 check signed by a key that is not its owner.
- [execute](https://etherscan.io/address/0x6a9d5e41a227f0b52072568ced39a703d8c893d6#code) runs on a direct call from the owner and reverts for any other caller.
- The [account](https://etherscan.io/address/0xc25e67b226ea235a589a0fe159511e9090b241fc) holds 0.0016 ETH, and 0.0017 ETH more as its deposit at the EntryPoint.

## Reviewer notes

### Mechanism

The address is an ERC1967Proxy whose implementation slot names 0x6a9d5e41 (unverified; its dispatch table matches an eth-infinitism style SimpleAccount for EntryPoint v0.6 0x5ff137d4, with OpenZeppelin v5 ECDSA errors and UUPS upgrade). validateUserOp, callable by the EntryPoint, recovers the signer of the user operation hash with ECDSA and returns 1 (validation failed) unless it is the stored owner 0x9d3d07de; a call from the EntryPoint with a signature of another key returns 1. isValidSignature (ERC-1271) does the same and returns 0xffffffff for another key; a 65-byte signature that recovers nothing reverts with ECDSAInvalidSignature. Neither asks the owner through ERC-1271. execute, executeBatch and upgradeToAndCall accept the EntryPoint or a direct call from the owner (calls from the owner return, calls from 0xdead revert with 'not Owner or EntryPoint'). So an owner whose account takes real code loses user operations and ERC-1271 signatures, but keeps every act by calling the account directly, including an upgrade to code with another key. The owner is a plain address with nonce 0, so it has only signed user operations; the EntryPoint nonce of the account is 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a wallet locked by its stored key (rotate-signer-before-migrating): execute, executeBatch and upgradeToAndCall succeed on a direct call from the owner, so the act stays open by a direct call; this is a lost signed shortcut.
- Ruled out: an ERC-1271 path for an owner with code: validateUserOp and isValidSignature return failure for a signature of another key and revert ECDSAInvalidSignature for one that recovers nothing; no call to the owner was seen.
- Ruled out: an unset owner or an owner with code: owner() is 0x9d3d07de, which has no code at the block.
- Ruled out: an unused address: the EntryPoint nonce of the account is 1 and it holds ETH and an EntryPoint deposit.
- Ruled out: a break with nobody migrating: each of the three STATICCALLs in the implementation's bytecode passes GAS (all remaining gas), so no fixed amount reaches the precompile; the dossier lists no replays for this address.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
