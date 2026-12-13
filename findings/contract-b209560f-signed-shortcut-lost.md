---
id: contract-b209560f-signed-shortcut-lost
format: 2
title: Signed orders stop for an allowed account that takes real code
status: candidate
severity: INFORMATIONAL
justification: The signed entry takes only the sender's own signature; an account with real code loses it, the unsigned
  entry stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  code: bytecode
  code_url: https://etherscan.io/address/0xb209560f9158761a1fbf9fe7a2d16e699b09058d#code
  copies: 2
  family: 43976ccb717d6457db58557f495badd5
value:
  usd: 0
  basis: held
activity:
  txs_90d: 53
impact: liveness
action: Keep a signer without real code for the signed order entry, or use the unsigned entry, before that account
  takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  is: contract
  bytes: 24413
  says: the address runs its own code, not a proxy or a delegation
  for:
  - notes
- id: weth
  bytecode: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  has: 73c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2
  says: the code carries WETH's address as a constant
  for:
  - what
- id: pools
  selector: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  fn: getReserves()
  says: the code calls a token pair's getReserves, a pool it prices trades from
  for:
  - what
- id: slot0
  selector: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  fn: slot0()
  says: the code calls a concentrated pool's slot0, another pool it prices trades from
  for:
  - what
- id: move
  selector: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  fn: transfer(address,uint256)
  says: the code calls a token's transfer, so it moves tokens itself
  for:
  - what
- id: ec
  bytecode: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  has: 6001848285856040516000815260200160405260405161154e9493929190615983565b6020604051602081039080840390855afa
  says: the code pushes the precompile address 0x01, gives it all gas and staticcalls it, for the signature recovery
  for:
  - evidence-1
  - justification
  - what
- id: origin
  bytecode: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  has: 9050326001600160a01b0382161461069057
  says: the recovered address is masked and compared with ORIGIN (the transaction's sender), the jump skipping the
    E sig revert
  for:
  - evidence-1
  - justification
  - what
- id: e-sig
  call: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  data: '0xdc9bd5100000000000000000000000000000000000000000000000000000000000000011000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xb209560f9158761a1fbf9fe7a2d16e699b09058d':
      stateDiff:
        '0x6a9609baa168169acaea398c4407efea4be641bb08e21e88806d9836fd9333cc': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: E sig
  says: a call to the signed entry whose signature does not recover to the sender reverts E sig
  for:
  - action
  - evidence-1
  - justification
  - what
- id: empty-ok
  call: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  data: '0xdc9bd5100000000000000000000000000000000000000000000000000000000000000011000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  from: '0x0000000000000000000000000000000000000000'
  override:
    '0xb209560f9158761a1fbf9fe7a2d16e699b09058d':
      stateDiff:
        '0xac33ff75c19e70fe83507db0d683fd3465c996598dc972688b7ace676c89077b': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001936d57'
  says: 'the same call and signature with the empty address as sender passes: the empty recovery equals the sender'
  for:
  - what
- id: direct
  call: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  data: '0xfde6db1d00000000000000000000001bf78f88abbac600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000033000f3688000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000005b0c1d8839ef3a989b33b6b63d3aa96cb7ec1420000000000000000000000007a250d5630b4cf539739df2c5dacb4c659f2488d000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000097000f41c3000000000000000000000000000000e8d4a5100000006400000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004444c5dc75cb358380d2e3de08a90000000000000000000000000419d0d8bdd9af5e606ae2232ed285aff190e711b0000000000000000000000000000000000000000000000000000000000000069000f41dc000000000000000000000000000000e8d4a510000000640000010000000000000000000000000000c7bbec68d12a0d1830360f8ec58fa599ba1b0e9b000000000000000000000000e592427a0aece92de3edee1f18e0157c05861564000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
  from: '0xeb51a1fccacef609df55bd4bad3f155a53572688'
  is: 0x
  says: the unsigned entry runs this route with no signature in its calldata
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowed
  storage: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  slot: '0xb5a4c1933ba7e27e6eedc3ac71cc7942486952c20276eafb426c24103310182f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the account that sent the recent calls is in the contract's allowed set at the block
  for:
  - action
  - what
- id: engine-signed
  bytecode: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  has: 6102c5818761080056
  says: the signed entry jumps to the internal routine at 0x800 with the route it built
  for:
  - notes
- id: engine-direct
  bytecode: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  has: 6113f1848661080056
  says: the unsigned entry jumps to the same internal routine at 0x800
  for:
  - notes
- id: tx-direct
  tx: '0x40f561376cb435bd634f77d5a333cf10ea95ffb26a53848b95e594d1533702c8'
  to: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  ok: true
  says: a real transaction ran the unsigned entry and succeeded
  for:
  - evidence-2
  - what
- id: sel1271
  selector: '0xb209560f9158761a1fbf9fe7a2d16e699b09058d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check for a signer with code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b209560f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified code read from runtime bytecode: the signed entry (selector 0xdc9bd510) requires allowed[tx.origin],
    a deadline and a signature that recovers to tx.origin, while the unsigned entry (0xfde6db1d) runs the same route
    with no signature, so an allowed account that takes real code loses only the signed entry. The entry is live
    at the block for the constructor''s allowed set (the runtime code has no SSTORE, so no setter can change it)
    and no pause, window or cap guards it. Read under EIP-8141, where an account with real code sends its own frame
    transaction and is tx.origin, its signature recovers nothing and the signed entry reverts while the unsigned
    one still runs. The refuter re-read the gate, the recovery comparison, the unsigned twin and the allowed set
    and agreed with no objection. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified runtime code compares the recovery with tx.origin and the unsigned entry runs the same route, so an allowed account with real code loses only the signed entry; the allowed set has no setter."
  claims: "f4bbd90a59e871375f8247ca5b8a1a1eca57f7a1d2226ba23e4398e62dbaaf9e"
related: []
---

## What happens

The contract trades tokens in pools for the accounts it allows. Its signed entry, live for them, recovers a signature and takes it only from the transaction's sender; its unsigned entry needs none. An allowed account that takes real code loses the signed entry, not the unsigned one.

## Evidence

- [The contract](https://etherscan.io/address/0xb209560f9158761a1fbf9fe7a2d16e699b09058d#code) recovers the order's signature with the precompile and reverts E sig unless it recovers to the transaction's sender.
- [This transaction](https://etherscan.io/tx/0x40f561376cb435bd634f77d5a333cf10ea95ffb26a53848b95e594d1533702c8) ran a route through the unsigned entry, which asks for no signature.

## Reviewer notes

### Mechanism

The dispatcher sends selector dc9bd510 to code 0x258: it first requires allowed[tx.origin] (mapping at slot 2, check function 0x61f, message e:u1) and block.timestamp < the deadline the caller passes, then calls 0x657 with the order's values. 0x1457 builds keccak256(abi.encode(address, uint8, uint256)) and staticcalls the precompile at 0x01 with all gas (0x155f); 0x666 then requires the returned address to equal ORIGIN, tx.origin, and otherwise reverts E sig. There is no ERC-1271 branch and no other recovery in the code. Selector fde6db1d reaches code 0x5c4 and 0x13c6, requires the same allowed[tx.origin] and asks for no signature; both entries build a route and jump to the internal routine at 0x800, whose result 0x10f1 runs. The signed entry is live at the block for the accounts the constructor put in allowed (slot 2): the runtime code has no SSTORE, so no function can add or remove one, and no pause, window or cap guards the entry. An account with real code cannot be a transaction's sender under EIP-3607; read under EIP-8141, where it sends its own frame transaction, its signature recovers nothing and the signed entry reverts E sig while the unsigned entry still runs.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the code and the only recovery is the bare STATICCALL to 0x01.
- Ruled out: a stored key compared with the recovery: the only comparison is with ORIGIN; slots 0 and 1 are read by the msg.sender checks of the other entries, not by the recovery.
- Ruled out: a fixed gas amount on the recovery: every CALL and STATICCALL in the code forwards all gas, so the higher price of a recovery does not fail it.
- Ruled out: the tx.origin gate on its own: it is not filed alone; the signature check is what refuses an account with real code.
- Ruled out: an account with real code being unable to send a transaction at all: read under EIP-8141 it sends its own frame transaction and is tx.origin, so the signature check is what refuses it.
- Ruled out: a second signed path: the code holds one ecrecover call site, reached only from the signed entry.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
