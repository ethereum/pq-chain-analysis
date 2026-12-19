---
id: nxv-993957af-sender-gas-limits
format: 2
title: NXV wallet transfers relayed with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: Real transfers revert at their senders' own gas limits under the change; the wallet forwards all
  gas to the recovery.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x993957af78b3ce0efc0d019d92992a76e489a8dd'
  name: NXV
  code: verified
  code_url: https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code
  proxy_of: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  copies: 1
value:
  usd: 33
  basis: held
activity: {}
impact: liveness
action: Have the senders that relay this wallet's transactions re-estimate their gas limits under EIP-8151 before
  the fork.
evidence_level: executed
checks:
- id: tx1
  tx: '0x287d982e3b39dead4f0b72c5a1e69d6440a96d478bf42c3c68a4c7ecd2734435'
  to: '0x993957af78b3ce0efc0d019d92992a76e489a8dd'
  ok: true
  says: the USDC transfer of block 26,438,947 is sent directly to this wallet and succeeded
  for:
  - action
  - evidence-1
  - what
- id: tx2
  tx: '0x9064be3bf16940c905ec6ca353cdb112d358779da1473b72ecf688638f7d34c9'
  to: '0x993957af78b3ce0efc0d019d92992a76e489a8dd'
  ok: true
  says: the USDT transfer of block 26,345,797 is sent directly to this wallet and succeeded
  for:
  - action
  - evidence-2
  - what
- id: r1-today
  replay: '0x287d982e3b39dead4f0b72c5a1e69d6440a96d478bf42c3c68a4c7ecd2734435'
  run: today
  ok: true
  says: it passes as sent today on the fork engine
  for:
  - evidence-1
  - justification
  - what
- id: r1-8151
  replay: '0x287d982e3b39dead4f0b72c5a1e69d6440a96d478bf42c3c68a4c7ecd2734435'
  run: eip8151
  ok: false
  says: it reverts under EIP-8151 alone as sent
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r1-deleg
  replay: '0x287d982e3b39dead4f0b72c5a1e69d6440a96d478bf42c3c68a4c7ecd2734435'
  run: eip8151_signer_delegated
  ok: false
  says: 'it reverts the same way with a delegation at the signer: the price, not code at the signer'
  for:
  - evidence-1
  - what
- id: r2-today
  replay: '0x9064be3bf16940c905ec6ca353cdb112d358779da1473b72ecf688638f7d34c9'
  run: today
  ok: true
  says: the second transfer passes as sent today
  for:
  - evidence-2
  - justification
  - what
- id: r2-8151
  replay: '0x9064be3bf16940c905ec6ca353cdb112d358779da1473b72ecf688638f7d34c9'
  run: eip8151
  ok: false
  says: it reverts under EIP-8151 alone as sent
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slot0
  storage: '0x993957af78b3ce0efc0d019d92992a76e489a8dd'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000003f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  says: this wallet runs singleton 0x3f99...14da
  for:
  - notes
- id: delegate
  source: '0x993957af78b3ce0efc0d019d92992a76e489a8dd'
  file: NXVProxy.sol
  line: 42
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates with all gas
  for:
  - evidence-3
  - justification
- id: ecdsa
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  line: 169
  has: currentOwner = ecrecover(txHash, v, r, s);
  says: each signature is recovered with the Solidity builtin, given all remaining gas
  for:
  - evidence-3
  - justification
  - what
- id: owner-check
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  lines:
  - 167
  - 171
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "error-sig");
  says: threshold-many recovered signers must each be a stored owner
  for:
  - evidence-3
  - what
- id: exec-gas
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  line: 126
  has: success = execute(to, value, data, operation, (gasleft() - 2500));
  says: the inner call gets the remaining gas less 2,500, no fixed amount
  for:
  - evidence-3
  - justification
- id: threshold
  call: '0x993957af78b3ce0efc0d019d92992a76e489a8dd'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owner signatures are required
  for:
  - what
- id: signer-owner
  call: '0x993957af78b3ce0efc0d019d92992a76e489a8dd'
  fn: isOwner(address)(bool)
  args:
  - '0x48e8e592c573da3d26d7a56b4967e020832e551f'
  is: 'true'
  says: the replays' signer is an owner of this wallet
  for:
  - notes
- id: signer-eoa
  code: '0x48e8e592c573da3d26d7a56b4967e020832e551f'
  is: empty
  says: that signer has no code at the block
  for:
  - notes
- id: sender1-not-owner
  call: '0x993957af78b3ce0efc0d019d92992a76e489a8dd'
  fn: isOwner(address)(bool)
  args:
  - '0x76d12b0263ce5e9f577cc2ba48cfa2232e37b0dc'
  is: 'false'
  says: 'the sender of 0x287d...4435 is not an owner: it only submits the signed transaction and sets its gas limit'
  for:
  - action
  - what
- id: sender2-not-owner
  call: '0x993957af78b3ce0efc0d019d92992a76e489a8dd'
  fn: isOwner(address)(bool)
  args:
  - '0x34a91c8e974aaca009b06d01f46951a2ef796ef4'
  is: 'false'
  says: the sender of 0x9064...34c9 is not an owner either
  for:
  - action
  - what
- id: no-1271
  bytecode: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  has: 1626ba7e
  absent: true
  says: the singleton has no ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-993957af, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review: the NXV wallet (singleton 0x3f99...14da) that the family''s failing replays
    actually call. Two real transfers from it (0x287d...4435 USDC, 0x9064...34c9 USDT), relayed by non-owner senders
    with two EOA owners'' signatures, succeed today and revert under EIP-8151 at their senders'' gas limits (103,257
    and 104,229; the EIP-8151 runs used 102,155 and 103,112 before failing); no other step checks a signature and
    the wallet''s code fixes no gas. LOW PQ-18; action for the senders who set the limits. Stays a candidate: the
    dossier has no eip8151_more_gas run, so no extra-gas figure is given. Reader''s step: copied the study''s two
    replay records for these transactions from the NXV family scan (dossier of sender-gas-limits|0xd19d...a482)
    into this added row''s dossier so the author could cite them. Refuter agreed with no objection.'
related: []
---

## What happens

This NXV wallet runs a transaction only when two of its owners sign it with ECDSA; senders that are not owners submit these transactions and set their gas limits. Under EIP-8151 each recovery costs more, and two real token transfers that succeed today revert at the gas limits their senders gave.

## Evidence

- A [real USDC transfer](https://etherscan.io/tx/0x287d982e3b39dead4f0b72c5a1e69d6440a96d478bf42c3c68a4c7ecd2734435) from this wallet succeeds today and reverts under EIP-8151 as sent.
- A [real USDT transfer](https://etherscan.io/tx/0x9064be3bf16940c905ec6ca353cdb112d358779da1473b72ecf688638f7d34c9) from this wallet succeeds today and reverts under EIP-8151 as sent.
- [execTransaction](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) recovers each owner signature with ecrecover and fixes no gas amount for it.

## Reviewer notes

### Mechanism

This address is an NXV proxy; its fallback delegatecalls the singleton 0x3f99...14da (slot 0) with gas() (NXVProxy.sol line 42). execTransaction (NXV.sol 105-132) hashes the transaction, checks the nonce is unused, and checkNSignatures (157-174) recovers threshold-many signatures with Solidity's ecrecover, which forwards all remaining gas, requiring each to be a stored owner in ascending order. It then runs the call with gasleft() minus 2,500 (line 126). The threshold is 2. Under EIP-8151 each recovery costs up to 3,100 gas more. Transaction 0x287d...4435 (block 26,438,947, a USDC transfer sent by 0x76d1...b0dc, not an owner) used 96,697 gas today on the fork engine and reverts under EIP-8151 after 102,155; the same with a delegation at the signer. Transaction 0x9064...34c9 (block 26,345,797, a USDT transfer sent by 0x34a9...6ef4, not an owner) used 97,658 today and reverts under EIP-8151 after 103,112. The signers are EOAs with no code at the block, so the failure is the price, not code at a signer. No replay with more gas exists, so that a higher gas limit fixes it rests on the code forwarding all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the proxy delegates with gas(), ecrecover is the Solidity builtin given all remaining gas, and the inner call gets gasleft() minus 2,500.
- Ruled out: code at a signer: the replays' signer 0x48e8...551f has no code at the block, and the delegated-signer run fails like the plain EIP-8151 run.
- Ruled out: a bundled step failing instead: both transactions call this wallet's execTransaction directly, and the inner step is a plain token transfer that checks no signature.
- Ruled out: the owners' own migration notice on this wallet (its owners are ECDSA keys with no ERC-1271 path) is a separate row and is not folded here.
- Ruled out: NXV wallet 0xd19d...a482 of the same family: these replays call this address, not it.

### Questions

- No replay of these transactions with more gas (eip8151_more_gas) exists; that a higher gas limit makes them pass rests on the code forwarding all gas, and how much more gas they need is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
