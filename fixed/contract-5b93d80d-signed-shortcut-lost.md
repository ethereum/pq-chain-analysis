---
id: contract-5b93d80d-signed-shortcut-lost
format: 2
title: Trading contract's signed 1inch orders fail if its key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code; it can still trade by direct call, only
  signed orders stop.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b93d80da1a359340d1f339fb574bdc56763f995'
  code: bytecode
  code_url: https://etherscan.io/address/0x5b93d80da1a359340d1f339fb574bdc56763f995#code
  copies: 3
  family: 9f802c7af84b806513fb9ae69bf0838a
value:
  usd: 28
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the signing key's account takes real code, make maker orders from a contract with a new key, or trade
  by direct call.
evidence_level: bytecode
checks:
- id: disp
  bytecode: '0x5b93d80da1a359340d1f339fb574bdc56763f995'
  has: 600080358060e01c633b50d42181146101fb5763fa461e338114610223576323a69e7581146102c05763c89e4361811461035d57631944799f81146103bb5763adf38ba1811461051757631626ba7e81146105f557
  says: the dispatcher routes seven selectors, isValidSignature (0x1626ba7e) among them, and no proxy fallback
  for:
  - evidence-1
  - what
- id: rec65
  bytecode: '0x5b93d80da1a359340d1f339fb574bdc56763f995'
  has: 82825260208660808460015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b218651141561068c57630b135d3f60e11b8252602082f3
  says: a 65-byte signature goes to ecrecover with all gas and returns the ERC-1271 value only if it recovers the
    constant key
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: rec64
  bytecode: '0x5b93d80da1a359340d1f339fb574bdc56763f995'
  has: 83835260208760808560015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b218751141561071e57630b135d3f60e11b8352602083f3
  says: a 64-byte signature takes the same path against the same constant key
  for:
  - evidence-1
  - justification
  - what
- id: no-legacy
  selector: '0x5b93d80da1a359340d1f339fb574bdc56763f995'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 function
  for:
  - evidence-1
- id: junk-sig
  call: '0x5b93d80da1a359340d1f339fb574bdc56763f995'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000011b'
  is: '0x00000000'
  says: a signature that does not recover the key is refused
  for:
  - evidence-1
- id: deleg
  bytecode: '0x5b93d80da1a359340d1f339fb574bdc56763f995'
  has: 5b61037c3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114610734565b60171936018060188537838482868660401c6001600160a01b03165af4
  says: 0xc89e4361 requires the caller to be the same key and then delegate-calls code named in the calldata with
    all gas
  for:
  - action
  - evidence-3
  - whose
- id: deleg-other
  call: '0x5b93d80da1a359340d1f339fb574bdc56763f995'
  data: '0xc89e4361'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: another caller cannot use 0xc89e4361
  for:
  - evidence-3
- id: signer-code
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signing key holds an EIP-7702 delegation, not real code
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  min: 16957
  says: the signing key has sent transactions
  for:
  - evidence-3
- id: tx
  tx: '0x6a712c7a7d3c69aa9f529a1a19f040fc6bf2c17a947ad08cb8b0ef47483945e0'
  to: '0xad3b67bca8935cb510c8d18bd45f0b94f54a968f'
  ok: true
  says: the transaction that filled the order succeeded
  for:
  - evidence-2
- id: fill-log
  logs: '0x1111111254eeb25477b68fb85ed929f73a960582'
  topic: '0xb9ed0243fdf00f0545c63a0af8850c090d86bb46682baec4bf3c496814fe4f02'
  topics:
  - '0x0000000000000000000000005b93d80da1a359340d1f339fb574bdc56763f995'
  from: 20125385
  to: 20125385
  min: 1
  says: 1inch's router emitted OrderFilled with this contract as the maker
  for:
  - evidence-2
  - what
- id: aave-allow
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: allowance(address,address)(uint256)
  args:
  - '0x5b93d80da1a359340d1f339fb574bdc56763f995'
  - '0x1111111254eeb25477b68fb85ed929f73a960582'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the contract still lets 1inch's router spend its AAVE
  for:
  - notes
- id: aave-allow-v6
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: allowance(address,address)(uint256)
  args:
  - '0x5b93d80da1a359340d1f339fb574bdc56763f995'
  - '0x111111125421ca6dc452d289314280a0f8842a65'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the contract still lets 1inch's newer router spend its AAVE
  for:
  - notes
- id: disp05
  bytecode: '0x5b93d80da1a359340d1f339fb574bdc56763f995'
  has: 8160f81c6002811461007d57600381146100c057600481146100e8576005811461014c57
  says: calls not matching a selector are routed by their first byte; 0x05 goes to 0x14c
  for:
  - evidence-3
  - what
- id: op05
  bytecode: '0x5b93d80da1a359340d1f339fb574bdc56763f995'
  has: 5b6101553361076456
  says: the 0x05 path first checks the caller against the operator list
  for:
  - action
  - evidence-3
  - justification
  - what
- id: wl
  bytecode: '0x5b93d80da1a359340d1f339fb574bdc56763f995'
  has: 5b73d267fda7ecbe322e64bf807de06e8e2284b72da98114730ff82acd0cd11bff58729e7dc9cdcdbe1fcf7a7482141773c47eff2d0b444001dfc2121aaf9b6d6db76af010821473c252ceec3ad24c47657638c323d96249a9f1b42a8314171773ad67d3a4fe6040ccb8ae703a443202ec6b9e4a0f821473d66570edcdade24edda902b28f2172e9ef8395dd83141772d2f4eb459bd4f7b175fd0cec578229bfa3bde7831430841473ad7149152a65e6ec97add7b1b1f917dcafcf9b21851417171717151561084d57
  says: the operator list is constant and includes the signing key
  for:
  - action
  - evidence-3
  - justification
  - what
- id: v6call
  bytecode: '0x5b93d80da1a359340d1f339fb574bdc56763f995'
  has: 5b50858682888973111111125421ca6dc452d289314280a0f8842a655af1
  says: the 0x05 path then calls 1inch router v6 with the caller's data and all gas
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5b93d80d-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified 1inch maker contract used on its own (OrderFilled as maker): its ERC-1271 answer accepts
    a 64- or 65-byte ECDSA signature only from one key fixed in its code (all gas); the key (EIP-7702 delegated)
    keeps direct calls: 0xc89e4361 runs code it names and operator path 0x05 calls 1inch router v6, both caller-checked.
    Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19), a candidate on bytecode evidence.
    The first refuter showed the key keeps direct paths (PQ-17 to PQ-19), the action needed no fund move, and evidence-3
    overstated; the author applied all three (answer kept as refute-before-edit.json) and a second refuter agrees.
    Copies: proxy 0xd42b0ecf runs this code (listed on the task).'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers only the PUSH20 key (rec65, rec64); 0xc89e4361 and the 0x05 path keep direct calls for that key (deleg, op05, wl, v6call); fill-log shows maker use"
  claims: "296261352c0e0ddba73c8f1f7a8c96376e4f08878444bb10cf8237f3b3a72a17"
related: []
---

## What happens

This trading contract approves its 1inch limit orders through ERC-1271 only if ECDSA recovers one key fixed in its code. If that key's account takes real code, signed orders fail; the key can still trade by direct call. An EIP-7702 delegation, which it holds now, keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x5b93d80da1a359340d1f339fb574bdc56763f995#code) recovers the signature with ECDSA and answers valid only for one key fixed in the code.
- [A 1inch fill](https://etherscan.io/tx/0x6a712c7a7d3c69aa9f529a1a19f040fc6bf2c17a947ad08cb8b0ef47483945e0) took an order this contract made as maker.
- [The signing key](https://etherscan.io/address/0xad7149152a65e6ec97add7b1b1f917dcafcf9b21) holds an EIP-7702 delegation, not real code; by direct call it can trade on 1inch and run code it names.

## Reviewer notes

### Mechanism

Unverified bytecode, not a proxy. The dispatcher (0x00-0x55) routes 0x1626ba7e, isValidSignature(bytes32,bytes), to 0x5f5. A 65-byte signature (0x613) or a 64-byte compact one (0x692) is checked for low s, then sent to the ecrecover precompile (address 1) by STATICCALL with all remaining gas (0x65f, 0x6f1); if the result equals the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 (PUSH20) it returns 0x1626ba7e, otherwise 0. The key is a constant in the code, so no function or storage write replaces it. 1inch's limit order router asks this function when this contract is an order's maker; the cited fill emitted OrderFilled with this address as maker. Under EIP-8151 a key whose account has real code recovers nothing, so new orders signed by it fail. Function 0xc89e4361 (0x35d) requires CALLER == the same key and DELEGATECALLs an address taken from calldata with all gas: a direct call that still works from an account with real code, so the holdings stay movable. Calls whose first byte is 0x05 (dispatch at 0x55, handler 0x14c) require the caller to be in a constant operator list that includes the same key (0x764), optionally approve, then CALL 1inch router v6 with the caller's data (0x1ce): the key can still trade directly. Other listed operators reach fixed code only through callbacks; only the key runs code it names. The contract still allows both 1inch routers to spend its AAVE.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a key with code: isValidSignature compares only the ecrecover result with the constant; the legacy selector 0x20c13b0b is not in the code.
- Ruled out: a fixed gas amount: both recovery STATICCALLs pass GAS (all remaining gas), so the change breaks nothing by itself.
- Ruled out: unused implementation: this address is a 1inch maker in its own right (OrderFilled with maker = this address), so it is in use on its own, beside the proxies.
- Ruled out: funds locked: the key can still move the holdings through 0xc89e4361 by a direct call, which EIP-8151 does not affect; a call from another address reverts.
- Ruled out: a closed path: allowances to both 1inch routers are still the maximum for AAVE, so orders can still fill; the dossier's lead shows no calls in the 90 days to the block, which logs within the gateway's range cannot confirm.
- Ruled out: the old root issue signer-upgrade-only, and fixed-signer: the upgrade path (upgradeDelegator) is only in the proxies 0xd42b0ecf8a9f8ba9db7b0c989d73cf0bd5f83b66 and 0x98f8798cd6bff22c27018a5d7ce489dd8fbdc279, their own rows; here the key is a constant, but it keeps acting by direct call (0x05 path to 1inch v6, 0xc89e4361), which check only the caller, so only the signed-order shortcut is lost.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
