---
id: contract-fe831483-signed-shortcut-lost
format: 2
title: Bot's signature check stops accepting its key if that key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed approvals stop if the key moves to real code; the key keeps direct control, and nothing is
  held.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe831483e3fd7c68117efa2f164373150ec407fb'
  code: bytecode
  code_url: https://etherscan.io/address/0xfe831483e3fd7c68117efa2f164373150ec407fb#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving the signing key to real code, make approvals on chain through the key's direct call, or deploy
  a new contract.
evidence_level: bytecode
checks:
- id: sel1271
  selector: '0xfe831483e3fd7c68117efa2f164373150ec407fb'
  fn: isValidSignature(bytes32,bytes)
  says: the code dispatches ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0xfe831483e3fd7c68117efa2f164373150ec407fb'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21815114610186578152f35b50630b135d3f60e11b8152f3
  says: the code calls the ecrecover precompile (address 1) with all gas and compares the result with the constant
    key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0xfe831483e3fd7c68117efa2f164373150ec407fb'
  has: 630b135d3f60e11b8152f3
  says: on a match it returns the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: seldc
  bytecode: '0xfe831483e3fd7c68117efa2f164373150ec407fb'
  has: 63c89e4361
  says: the code dispatches selector 0xc89e4361
  for:
  - evidence-2
  - what
- id: dcall
  bytecode: '0xfe831483e3fd7c68117efa2f164373150ec407fb'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b211461037e565b81601719360191826018833760401c6001600160a01b03165af4
  says: that function requires the caller to be the constant key and delegate-calls the address given in calldata
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: allow
  bytecode: '0xfe831483e3fd7c68117efa2f164373150ec407fb'
  has: 73d267fda7ecbe322e64bf807de06e8e2284b72da98114730ff82acd0cd11bff58729e7dc9cdcdbe1fcf7a74821417
  says: the trading entry points check the caller against a fixed allowlist of operator addresses
  for:
  - whose
- id: key
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the key's account holds an EIP-7702 delegation, not real code
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfe831483e3fd7c68117efa2f164373150ec407fb'
  is: '0'
  says: the contract holds no ETH
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-fe831483, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified trading contract whose ERC-1271 isValidSignature accepts only an ECDSA signature from
    the constant key 0xad71..9b21. Moved from signer-upgrade-only to signed-shortcut-lost (PQ-19), INFORMATIONAL
    from MEDIUM: the key cannot be replaced, but breaks only if it moves to real code, and the key keeps 0xc89e4361,
    a delegatecall only it may make. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature compares the recovery with the constant 0xad71..9b21; 0xc89e4361 is a key-only delegatecall, the direct path PQ-19 names"
  claims: "4188d5687ac119324f89f56a8d1444fbdc35898684da67ba58b04566a6e6d75d"
related: []
---

## What happens

This trading contract answers other protocols' signature checks with ECDSA and accepts only one key written into its code. If that key's account takes real code, the check fails; an EIP-7702 delegation, which the key has today, keeps working. The key can still act directly through the contract.

## Evidence

- [Bytecode](https://etherscan.io/address/0xfe831483e3fd7c68117efa2f164373150ec407fb#code): isValidSignature recovers the signer with ECDSA and succeeds only for one constant address.
- [Bytecode](https://etherscan.io/address/0xfe831483e3fd7c68117efa2f164373150ec407fb#code): a function open only to that address delegate-calls any code it names.
- [The key](https://etherscan.io/address/0xad7149152a65e6ec97add7b1b1f917dcafcf9b21) holds an EIP-7702 delegation, not real code.

## Reviewer notes

### Mechanism

Unverified bytecode, read by disassembly. Selector 0x1626ba7e (isValidSignature) at 0xf2: for a 65-byte or 64-byte (compact) signature it calls the ecrecover precompile with all remaining gas (STATICCALL at 0x165), compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 (0x167-0x17e) and returns 0x1626ba7e only on a match; there is no ERC-1271 or code-size branch. Selector 0xc89e4361 (0x2ed) requires CALLER == the same constant (0x2f4-0x30e, revert at 0x385 otherwise) and DELEGATECALLs the address in calldata bytes 4-24 with the rest of the calldata (0x30f-0x339). The swap entry points (0x3b50d421, the fallback with first byte 2 or 3, the Uniswap V3 callback, 0x1944799f) check CALLER or ORIGIN against a fixed allowlist at 0x453 that includes the same constant. The key is a constant, so no function replaces it; the contract has no proxy slot. Under EIP-8151 the key's signature stops counting once its account holds real code; the key can still call 0xc89e4361 and do on chain what a signature would authorise.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery forwards all gas (GAS before STATICCALL at 0x164), so nothing breaks at activation.
- Ruled out: a stored or replaceable key: the compared address is a PUSH20 constant in the code, and the row's old claim of an upgrade-only key does not hold; the key holder keeps a direct path, so this is a lost signed shortcut, not a fixed signer that locks anything.
- Ruled out: key already closed: the key holds an EIP-7702 delegation, not real code, and has sent 16,957 transactions, so it is live.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
