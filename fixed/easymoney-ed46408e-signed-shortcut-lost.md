---
id: easymoney-ed46408e-signed-shortcut-lost
format: 2
title: Easymoney holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its own account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  name: Easymoney
  code: bytecode
  code_url: https://etherscan.io/address/0xed46408e8f904ff2b132a9bae3aec5f009165cc6#code
  copies: 4
  family: c90a27bea803fb34a36a61a213fb830a
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by direct call once a holder account takes real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: executed
checks:
- id: code-main
  code: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  is: contract
  bytes: 6296
  says: the runtime code at this address is the 6,296-byte contract the card reads
  for:
  - notes
- id: permit-fn
  selector: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: typehash
  bytecode: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the EIP-2612 Permit typehash is in the runtime code, so the recovery belongs to the permit digest
  for:
  - evidence-1
- id: staticcall-bytes
  bytecode: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: 'permit''s recovery call: the precompile address (1) is pushed and the gas operand is the GAS opcode, not
    a fixed amount'
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  has: '0x20c13b0b'
  absent: true
  says: 'the legacy isValidSignature selector is absent too: no smart-wallet signature path'
  for:
  - notes
- id: name-call
  call: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  fn: name()(string)
  is: Easymoney
  says: the token's name is Easymoney
  for:
  - name
- id: symbol-call
  call: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  fn: symbol()(string)
  is: MTK
  says: the token's symbol is MTK
  for:
  - notes
- id: supply
  call: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  fn: totalSupply()(uint256)
  is: '420220420000000000000000000'
  says: 420,220,420 whole tokens are outstanding at this address
  for:
  - whose
- id: self-balance
  call: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  is: '0'
  says: the contract itself holds none of its own supply; the outstanding tokens sit with their holders
  for:
  - whose
- id: pause-state
  call: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  fn: paused()(bool)
  is: false
  says: 'the token is not paused at the block: both paths are open'
  for:
  - notes
- id: ds
  call: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x410ddcb92e765515ab5aad082b7fbda0c1a22a07979f7c0d0c46799f0cea1760'
  says: the domain separator the permit digest is built from
  for:
  - notes
- id: nonce-slot
  storage: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  slot: '0x65c2cb4d500537c60815a22af620f04f686118cf620c55a7fc4c72a316fee062'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the probe holder's permit nonce is 0, the value the signed digest in the calls below binds
  for:
  - notes
- id: permit-ok
  call: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  data: '0xd505accf0000000000000000000000004a2a504efb34b7f07db37a12d183a5fcca3f246c00000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000de0b6b3a7640000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c36b753ab3e898e269001340c92f5da99256da726dc5bac1914e8fee2688b35df74161e66dbf1348bbb8bddb236ae91fc93a47f85602452421113534c8805081a'
  from: '0x4a2a504efb34b7f07db37a12d183a5fcca3f246c'
  is: ''
  says: a permit whose signature recovers to the owner named in the call succeeds, submitted by that holder
  for:
  - justification
  - what
- id: permit-write
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000ed46408e8f904ff2b132a9bae3aec5f009165cc60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e4d505accf0000000000000000000000004a2a504efb34b7f07db37a12d183a5fcca3f246c00000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000de0b6b3a7640000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c36b753ab3e898e269001340c92f5da99256da726dc5bac1914e8fee2688b35df74161e66dbf1348bbb8bddb236ae91fc93a47f85602452421113534c8805081a00000000000000000000000000000000000000000000000000000000000000000000000000000000ed46408e8f904ff2b132a9bae3aec5f009165cc6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044dd62ed3e0000000000000000000000004a2a504efb34b7f07db37a12d183a5fcca3f246c000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: 'one read-only call permits and then reads the allowance back: the signature wrote the named owner''s allowance'
  for:
  - evidence-1
  - what
- id: permit-mismatch
  call: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000432100000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000de0b6b3a7640000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bc81a6fe090bc1c7a62e65fcff85c12c155414083f21165f9431021bb6e1438896f540d8db93f8058b2c166523c03cd245b5631b31480489057d94cbbcf909cd1'
  from: '0x4a2a504efb34b7f07db37a12d183a5fcca3f246c'
  reverts_with: '0x4b800e460000000000000000000000004a2a504efb34b7f07db37a12d183a5fcca3f246c0000000000000000000000000000000000000000000000000000000000004321'
  says: the same signature with another address as owner reverts, carrying the recovered signer first and the named
    owner second
  for:
  - evidence-1
  - what
- id: precompile-zero
  call: '0x0000000000000000000000000000000000000001'
  data: '0x4d5002e082d7e5e8622d21c983ecac47cf1ee84243250c15601f64ac54919485000000000000000000000000000000000000000000000000000000000000001c36b753ab3e898e269001340c92f5da99256da726dc5bac1914e8fee2688b35de74161e66dbf1348bbb8bddb236ae91fc93a47f85602452421113534c8805081a'
  is: 0x
  says: 'the recovery precompile returns nothing for a signature it does not verify: the empty output the comparison
    then reads'
  for:
  - evidence-3
  - what
- id: precompile-near
  call: '0x0000000000000000000000000000000000000001'
  data: '0x4d5002e082d7e5e8622d21c983ecac47cf1ee84243250c15601f64ac54919485000000000000000000000000000000000000000000000000000000000000001c36b753ab3e898e269001340c92f5da99256da726dc5bac1914e8fee2688b35dd74161e66dbf1348bbb8bddb236ae91fc93a47f85602452421113534c8805081a'
  is: '0x0000000000000000000000008b88b537f0fa4dce17580ccc94307906481cc64c'
  says: 'one bit of the same r flipped recovers a different address: the empty return is the precompile''s no-verification
    output'
  for:
  - evidence-3
- id: eip-ref
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change: the recovery returns nothing when the recovered account holds real code, and a delegation still
    recovers'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-direct
  call: '0xed46408e8f904ff2b132a9bae3aec5f009165cc6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - 1000
  from: '0x4a2a504efb34b7f07db37a12d183a5fcca3f246c'
  is: true
  says: 'approve called by the holder returns true: the same act stays open with no signature'
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ed46408e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — permit recovers the signer through the precompile and compares it
    with the owner argument (a matching permit writes the owner''s allowance, read back through Multicall3; a mismatch
    reverts ERC2612InvalidSigner naming the recovered address then the owner), so a holder whose account takes real
    code loses permit while approve writes the same allowance with no signature; the recovery''s gas operand is
    the GAS opcode (no fixed gas), and neither ERC-1271 selector is in the code. The refuter re-ran the executed
    checks and the pinned EIP-8151 text and raised no objections.'
- who: "reader-102"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block, and the core ones are executed, not just read: a permit with a matching signature writes the owner's allowance (read back through Multicall3), a mismatch reverts ERC2612InvalidSigner carrying the recovered address then the named owner, the raw precompile call with a flipped r returns empty while a neighbouring flip recovers a wrong signer, approve writes the caller's own allowance with no signature, and neither ERC-1271 selector is in the code. The gas operand is the GAS opcode, so no fixed-gas issue. A holder loses only the signed path by moving its own account to code and keeps approve: PQ-19 migration notice, INFORMATIONAL, nothing locked."
  claims: "e6bd852395ebc85329eb23bc86ffcd51a92a600816d544d484bce922f40b6249"
related: []
---

## What happens

A holder sets a spender's allowance on this token through a signed permit or a direct approve call. A holder whose account takes real code loses permit: the recovery comes back empty, so it no longer matches the owner the call names, and permit reverts; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xed46408e8f904ff2b132a9bae3aec5f009165cc6#code) recovers the signer, reverts with the recovered and the named owner when they differ, and writes the allowance on a match.
- [approve](https://etherscan.io/address/0xed46408e8f904ff2b132a9bae3aec5f009165cc6#code) sets the caller's own allowance with no signature — the direct way to do the same act.
- [The change](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) makes the recovery return nothing for an account with real code.

## Reviewer notes

### Mechanism

The dispatcher routes 31 selectors: the ERC-20 set, AccessControl role calls, pause/unpause, the flash-loan trio, DOMAIN_SEPARATOR, nonces, eip712Domain, permit (selector 0xd505accf) and approve (0x095ea7b3). permit builds the EIP-2612 digest from the Permit typehash held in the code (0x6e71edae...), the owner's nonce (mapping at storage slot 6, 0 for the probe address) and the cached domain separator 0x410ddcb9..., then makes the runtime's only static call: the recovery precompile at 0x01, with the GAS opcode as the gas operand (bytes 4518-4540), so the recovery gets whatever gas remains. The recovered address is compared with the owner argument: when they differ the call reverts ERC2612InvalidSigner carrying the recovered address first and the named owner second, seen in a read-only call with a signature of another key; on a match the named owner's allowance for the spender is written, read back in the same call. approve writes the caller's own allowance with no signature and no recovery. At the block the token is not paused, 420,220,420 whole tokens are outstanding and the contract itself holds none; the registry's 90-day read shows no transaction calling this address while the study's table holds one in its window. Three more addresses run the same code.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 or other smart-wallet signature path: neither isValidSignature selector is in the code (no-1271, no-1271-legacy); its only static call is the recovery call.
- Ruled out: A fixed gas amount on the recovery, which would fail for everyone on activation day: the recovery's gas operand is the GAS opcode (staticcall-bytes), so the call gets whatever gas remains.
- Ruled out: A stored or fixed signer: the recovered address is compared with the owner argument of the same call; the mismatch call's revert data carries the recovered signer first and the named owner second (permit-mismatch).
- Ruled out: A signature another party holds that the contract checks later: permit recovers and spends the signature in the same call that writes the allowance (permit-write).
- Ruled out: A real transaction that fails on its sender's gas limit: the study's replay record holds no transaction of this code family, and none is claimed here.
- Ruled out: A closed or dead path: the token is not paused at the block (pause-state) and both calls execute there (permit-write, approve-direct).
- Ruled out: The same permit's exposure to a forged key is another pattern's subject and is not part of this notice.
- Ruled out: Other copies: three more addresses run the same code; this card reads this address alone, and its header facts are its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
