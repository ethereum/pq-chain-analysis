---
id: contract-3bc0714b-signer-key
format: 2
title: "BXH bridge takes deposits one fixed ECDSA key has signed"
status: candidate
severity: LOW
justification: "A forged signature only admits the sender's own deposit; the owner moves held funds without it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3bc0714b334d21ad089127e700051f5b98a176a5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3bc0714b334d21ad089127e700051f5b98a176a5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbe7cc12cbda6fa3948c619ccfd95ce52c3655d3a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Check a post-quantum signature in the next version of this contract."
evidence_level: bytecode
checks:
- id: "rec"
  bytecode: "0x3bc0714b334d21ad089127e700051f5b98a176a5"
  has: "7f0000000000000000000000006132485fc632217019d3fec697f96f5ca54bd86073ffffffffffffffffffffffffffffffffffffffff1660018286868660405160008152602001604052604051610bb494939291906121e6565b6020604051602081039080840390855afa158015610bd6573d6000803e3d6000fd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff1614"
  says: "the code calls the ecrecover precompile (address 1) with all gas and compares the result with the signer address pushed as a constant"
  for:
  - evidence-1
  - what
- id: "lock-rev"
  call: "0x3bc0714b334d21ad089127e700051f5b98a176a5"
  fn: "lock(address,uint256,address,uint256,uint256,uint8,bytes32,bytes32)()"
  args: ["0x0000000000000000000000000000000000000000", "1", "0xBe7Cc12cBdA6FA3948c619cCfD95ce52c3655d3a", "1", "1", "27", "0x1111111111111111111111111111111111111111111111111111111111111111", "0x2222222222222222222222222222222222222222222222222222222222222222"]
  from: "0xBe7Cc12cBdA6FA3948c619cCfD95ce52c3655d3a"
  reverts_with: "BXHBridge: Invalid signer"
  says: "lock with a signature that does not recover the signer reverts, even from the owner"
  for:
  - evidence-1
  - what
- id: "signer"
  call: "0x3bc0714b334d21ad089127e700051f5b98a176a5"
  fn: "cSigner()(address)"
  is: "0x6132485fC632217019d3FEC697F96f5CA54bD860"
  says: "the signer is 0x6132…d860"
  for:
  - what
- id: "pull"
  bytecode: "0x3bc0714b334d21ad089127e700051f5b98a176a5"
  has: "5b610d4f8933308961162f565b"
  says: "after the checks, lock pulls tokens from the caller (CALLER) to the bridge (ADDRESS)"
  for:
  - what
- id: "owner"
  call: "0x3bc0714b334d21ad089127e700051f5b98a176a5"
  fn: "owner()(address)"
  is: "0xBe7Cc12cBdA6FA3948c619cCfD95ce52c3655d3a"
  says: "the owner"
  for:
  - justification
  - action
- id: "owner-exit"
  call: "0x3bc0714b334d21ad089127e700051f5b98a176a5"
  data: "0x4c19af35000000000000000000000000be7cc12cbda6fa3948c619ccfd95ce52c3655d3a0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xBe7Cc12cBdA6FA3948c619cCfD95ce52c3655d3a"
  is: "0x"
  says: "withdrawEmergencyNative succeeds for the owner with no signature"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-3bc0714b-fixed-signer
---

## What happens

This bridge takes a user's tokens only when one key, fixed in its code, has signed the deposit with ECDSA. A quantum attacker who derives that key can only approve its own deposits. The signature releases nothing.

## Evidence

- The [runtime code](https://etherscan.io/address/0x3bc0714b334d21ad089127e700051f5b98a176a5#code) holds the signer as a constant and compares it with the ecrecover result; a wrong signature reverts lock.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. lock(token, amount, address, uint256, uint256, v, r, s) hashes LOCK_CALL_HASH_TYPE, the caller and five arguments, wraps it as an Ethereum signed message, and calls the ecrecover precompile with all remaining gas (GAS before STATICCALL at 0xbc4). pay(token, to, amount) is governor-only and capped per token by maxPays, which the owner sets; withdrawEmergency and withdrawEmergencyNative are owner-only. None of these take a signature. The contract has no DELEGATECALL and no setter for the signer, so the key is fixed for this deployment. Rated LOW (exposure rubric): the signature only admits the sender's own deposit.

### Checks

- eth_getCode at block 26,700,000: 10,985 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xbe7cc12cbda6fa3948c619ccfd95ce52c3655d3a
- Sourcify and Etherscan for 0x3bc0714b334d21ad089127e700051f5b98a176a5: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
