---
id: mockusdc-e9327a32-signed-shortcut-lost
format: 2
title: Mock USDC permit stops working when a holder's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves their account to real code, and approve still works then.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9327a32476a86f96eabe123ca321a4b8d21c66e'
  name: MockUSDC
  code: bytecode
  code_url: https://etherscan.io/address/0xe9327a32476a86f96eabe123ca321a4b8d21c66e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops working for accounts that take real code, and that a direct approve still
  works.
evidence_level: executed
checks:
- id: code
  code: '0xe9327a32476a86f96eabe123ca321a4b8d21c66e'
  is: contract
  bytes: 4998
  says: the address holds 4,998 bytes of runtime code, not a proxy or an EIP-7702 delegation
  for:
  - notes
- id: permit-sel
  selector: '0xe9327a32476a86f96eabe123ca321a4b8d21c66e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches the EIP-2612 permit selector
  for:
  - what
- id: approve-sel
  selector: '0xe9327a32476a86f96eabe123ca321a4b8d21c66e'
  fn: approve(address,uint256)
  says: the code dispatches approve, the direct path for the same act
  for:
  - what
- id: erc1271-final
  bytecode: '0xe9327a32476a86f96eabe123ca321a4b8d21c66e'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector appears nowhere in the runtime code
  for:
  - evidence-1
  - what
- id: erc1271-legacy
  bytecode: '0xe9327a32476a86f96eabe123ca321a4b8d21c66e'
  has: '0x20c13b0b'
  absent: true
  says: the legacy ERC-1271 overload selector appears nowhere in the runtime code
  for:
  - evidence-1
  - what
- id: erc1271-call-final
  call: '0xe9327a32476a86f96eabe123ca321a4b8d21c66e'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1122334455667788990011223344556677889900112233445566778899001122'
  - '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: 'calling the final ERC-1271 check on the token reverts: it cannot answer for a smart wallet'
  for:
  - evidence-1
- id: erc1271-call-legacy
  call: '0xe9327a32476a86f96eabe123ca321a4b8d21c66e'
  fn: isValidSignature(bytes,bytes)(bytes4)
  args:
  - '0x1122334455667788990011223344556677889900112233445566778899001122'
  - '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: calling the legacy ERC-1271 overload on the token reverts the same way
  for:
  - evidence-1
- id: permit-ok
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: aggregate3((address,bool,bytes)[])((bool,bytes)[])
  args:
  - - - '0xe9327a32476a86f96eabe123ca321a4b8d21c66e'
      - false
      - '0xd505accf000000000000000000000000759fd6ee2a7b460bceb9ebb9813862fb863ad82d00000000000000000000000000000000000000000000000000000000000d1e07000000000000000000000000000000000000000000000000112210f47de981150000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001b1bcf66096a66c83cee8ba09bd1c0fc75b15b73cf8e05e75693b8757d8f42988e5f591b3e62dd9748ce3c208fd21892cee14af0bbc7a32108e7b2de19e045d906'
    - - '0xe9327a32476a86f96eabe123ca321a4b8d21c66e'
      - false
      - '0xdd62ed3e000000000000000000000000759fd6ee2a7b460bceb9ebb9813862fb863ad82d00000000000000000000000000000000000000000000000000000000000d1e07'
  is:
  - - true
    - 0x
  - - true
    - '0x000000000000000000000000000000000000000000000000112210f47de98115'
  says: a simulated permit with a fresh signature succeeds and the named owner's allowance reads back the signed
    value
  for:
  - evidence-2
  - what
- id: permit-mismatch
  call: '0xe9327a32476a86f96eabe123ca321a4b8d21c66e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000aaaaa'
  - '0x00000000000000000000000000000000000d1e07'
  - 1234567890123456789
  - 1099511627776
  - 27
  - '0x1bcf66096a66c83cee8ba09bd1c0fc75b15b73cf8e05e75693b8757d8f42988e'
  - '0x5f591b3e62dd9748ce3c208fd21892cee14af0bbc7a32108e7b2de19e045d906'
  reverts_with: '0x4b800e46'
  says: 'the same signature reverts with ERC2612InvalidSigner when the permit names a different owner: only the
    named owner''s own signature works'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: aggregate3((address,bool,bytes)[])((bool,bytes)[])
  args:
  - - - '0xe9327a32476a86f96eabe123ca321a4b8d21c66e'
      - false
      - '0x095ea7b300000000000000000000000000000000000000000000000000000000000d1e07000000000000000000000000000000000000000000000000112210f47de98115'
    - - '0xe9327a32476a86f96eabe123ca321a4b8d21c66e'
      - false
      - '0xdd62ed3e000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000000d1e07'
  is:
  - - true
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - - true
    - '0x000000000000000000000000000000000000000000000000112210f47de98115'
  says: a simulated approve with no signature sets the caller's allowance to the same value
  for:
  - action
  - evidence-3
  - justification
  - what
- id: token-name
  call: '0xe9327a32476a86f96eabe123ca321a4b8d21c66e'
  fn: name()(string)
  is: Mock USDC
  says: the token's on-chain name, which the card's name states in identifier form
  for:
  - name
- id: supply
  call: '0xe9327a32476a86f96eabe123ca321a4b8d21c66e'
  fn: totalSupply()(uint256)
  is: 758982290398337834021920799494122801771349986679
  says: the token's supply is outstanding, so holders exist for whom the permit path is the gasless route
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e9327a32, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — token whose on-chain name() is ''MockUSDC'' (4,998-byte code, its
    keccak matches the dossier''s code_hash): permit''s only external call is the ecrecover-precompile staticcall,
    no ERC-1271 selector (both 1626ba7e and 20c13b0b absent, and both executed ERC-1271 attempts revert), so a holder
    whose account takes real code loses the signed path while a signature-free approve keeps working; executed at
    block 26438999 a permit grants the named owner''s allowance and a wrong-owner permit reverts with ERC2612InvalidSigner;
    mint and burn revert for outside callers and the ETH balance is 0; confirmed INFORMATIONAL PQ-19 migration notice,
    value 0. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: the token's only external call is the ecrecover-precompile staticcall in permit, both ERC-1271 selectors absent and both executed ERC-1271 attempts revert, a signature-free approve keeps working, and the executed wrong-owner permit reverts with ERC2612InvalidSigner; unverified code is bytecode evidence, confirmed by the refuter's disassembly as a second check."
  claims: "73e6c5d0acb3d7495ce675d5b116acd1983a59ab956fc46d523f9d7f25379584"
related: []
---

## What happens

This token grants a spending allowance by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code (an EIP-7702 delegation still recovers) loses permit; approve still works, so nothing is locked. Permit is live at the block.

## Evidence

- The [code](https://etherscan.io/address/0xe9327a32476a86f96eabe123ca321a4b8d21c66e#code) has no way to ask a smart wallet whether it accepts a signature: both standard entry points are absent, and calling each on the token reverts.
- A simulated permit at the [token](https://etherscan.io/address/0xe9327a32476a86f96eabe123ca321a4b8d21c66e#code) succeeds and the allowance it names reads back; naming a different owner reverts.
- A simulated direct approve at the [token](https://etherscan.io/address/0xe9327a32476a86f96eabe123ca321a4b8d21c66e#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The runtime code is a 4,998-byte ERC-20 with EIP-2612 permit and an EIP-5267 domain; it dispatches fifteen selectors and makes exactly one external call, the recovery precompile. permit(owner, spender, value, deadline, v, r, s) checks the deadline, marks the owner's permit nonce used, hashes the EIP-712 permit struct with the stored domain separator and recovers the signature with the precompile; it reverts with ERC2612InvalidSigner unless the recovered address equals the owner argument, then sets allowance[owner][spender] = value. approve(spender, value) sets allowance[msg.sender][spender] with no signature and no gate. Under EIP-8151 the precompile returns nothing for an account that holds real code (an EIP-7702 delegation still recovers), so permit reverts for such a holder while approve keeps working: the signed act stays open to the holder as a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 fallback for smart wallets: the selectors 0x1626ba7e and 0x20c13b0b appear nowhere in the 4,998-byte runtime code, and calling each on the token reverts
- Ruled out: a fixed-gas recovery: the code passes all remaining gas to the precompile, so the higher recovery cost does not break permit by itself
- Ruled out: a paused or gated path: the simulated permit succeeds at the block, approve takes no gate, and mint and burn revert for an outside caller
- Ruled out: another signature path: the code makes exactly one external call (the recovery precompile) and dispatches fifteen selectors, none of them a second signature check

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
