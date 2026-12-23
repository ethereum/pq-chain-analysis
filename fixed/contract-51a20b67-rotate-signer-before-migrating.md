---
id: contract-51a20b67-rotate-signer-before-migrating
format: 2
title: Signed call stops working if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51a20b67704dbb720125c9a2fcd261e85f3db599'
  code: bytecode
  code_url: https://etherscan.io/address/0x51a20b67704dbb720125c9a2fcd261e85f3db599#code
  proxy_of: '0x9ae3bed051bb75e7670c24ee2cbb94a08a19fbbc'
  copies: 4
  family: c026897feb77c715f984c27a4c619bc8
  upgradeable: 'yes'
  admin: '0xaec51a9a5ef162805aa928e13f32794a160ab4d6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: entry
  bytecode: '0x9ae3bed051bb75e7670c24ee2cbb94a08a19fbbc'
  has: 63c284d50e146106c857
  says: the dispatcher sends calls with selector 0xc284d50e to one function
  for:
  - what
- id: jump
  bytecode: '0x9ae3bed051bb75e7670c24ee2cbb94a08a19fbbc'
  has: 5b61148756
  says: that selector's entry jumps into the body that checks the caller, the signature and the stored signer
  for:
  - what
- id: caller
  bytecode: '0x9ae3bed051bb75e7670c24ee2cbb94a08a19fbbc'
  has: 60fb546001600160a01b031633146114e157
  says: the body continues only when the caller equals the address stored in slot 0xfb (the foundation wallet),
    otherwise it reverts
  for:
  - evidence-3
  - what
- id: deadline
  bytecode: '0x9ae3bed051bb75e7670c24ee2cbb94a08a19fbbc'
  has: 5b8442111561152757
  says: the body reverts when the block time is past an argument (a deadline)
  for:
  - notes
- id: recover
  bytecode: '0x9ae3bed051bb75e7670c24ee2cbb94a08a19fbbc'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 0x01 (ecrecover) with a 128-byte input and 32 bytes of output
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x9ae3bed051bb75e7670c24ee2cbb94a08a19fbbc'
  has: 610107549091506001600160a01b038083169116146115fa57
  says: the recovered address is compared with the address stored in slot 0x107; the body continues only on a match
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x9ae3bed051bb75e7670c24ee2cbb94a08a19fbbc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector constant, so a signer with real code is not asked another way
  for:
  - what
- id: no1271legacy
  selector: '0x9ae3bed051bb75e7670c24ee2cbb94a08a19fbbc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy two-bytes form
  for:
  - what
- id: setfn
  selector: '0x9ae3bed051bb75e7670c24ee2cbb94a08a19fbbc'
  fn: updateSignerAddress(address)
  says: the code has a function updateSignerAddress(address)
  for:
  - evidence-2
  - justification
  - what
- id: setguard
  bytecode: '0x9ae3bed051bb75e7670c24ee2cbb94a08a19fbbc'
  has: 5b6111156126b756
  says: updateSignerAddress first calls the shared owner check
  for:
  - what
- id: ownerchk
  bytecode: '0x9ae3bed051bb75e7670c24ee2cbb94a08a19fbbc'
  has: 5b6033546001600160a01b0316331461110b57
  says: that check requires the caller to equal the address in slot 51, the owner
  for:
  - evidence-2
  - justification
  - what
- id: setwrite
  bytecode: '0x9ae3bed051bb75e7670c24ee2cbb94a08a19fbbc'
  has: 61010780546001600160a01b0319166001600160a01b038316908117909155
  says: then it writes the new address into slot 0x107, the stored signer
  for:
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x51a20b67704dbb720125c9a2fcd261e85f3db599'
  fn: signerAddress()(address)
  is: '0x74Df36C2a1e8E6B32C97914a563715f4234ebED4'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signerslot
  storage: '0x51a20b67704dbb720125c9a2fcd261e85f3db599'
  slot: 263
  is: '0x00000000000000000000000074df36c2a1e8e6b32c97914a563715f4234ebed4'
  says: slot 0x107 of the proxy holds that signer
  for:
  - evidence-1
- id: signercode
  code: '0x74df36c2a1e8e6b32c97914a563715f4234ebed4'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0x74df36c2a1e8e6b32c97914a563715f4234ebed4'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - notes
- id: owner
  call: '0x51a20b67704dbb720125c9a2fcd261e85f3db599'
  fn: owner()(address)
  is: '0xB5478B94296854aF7Ba54Da1A9EFEaed08f1B2cf'
  says: the owner at the block
  for:
  - justification
  - what
- id: ownerslot
  storage: '0x51a20b67704dbb720125c9a2fcd261e85f3db599'
  slot: 51
  is: '0x000000000000000000000000b5478b94296854af7ba54da1a9efeaed08f1b2cf'
  says: slot 51 of the proxy, which the owner check reads, holds that owner
  for:
  - evidence-2
- id: ownercode
  code: '0xb5478b94296854af7ba54da1a9efeaed08f1b2cf'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0xb5478b94296854af7ba54da1a9efeaed08f1b2cf'
  min: 1
  says: the owner's account has sent a transaction
  for:
  - evidence-2
  - what
- id: fwslot
  storage: '0x51a20b67704dbb720125c9a2fcd261e85f3db599'
  slot: 251
  is: '0x000000000000000000000000721a6bb101f61707acdbcb5f837fe45d60803d60'
  says: the foundation wallet stored in slot 0xfb at the block
  for:
  - evidence-3
- id: fwnonce
  nonce: '0x721a6bb101f61707acdbcb5f837fe45d60803d60'
  is: 0
  says: the foundation wallet has sent no transaction at the block
  for:
  - evidence-3
- id: fwset
  bytecode: '0x9ae3bed051bb75e7670c24ee2cbb94a08a19fbbc'
  has: 5b611b7d6126b7565b611b8681611c4c56
  says: a function checks the owner, then the address is not zero, and (further on) stores a new address in slot
    0xfb
  for:
  - notes
- id: held
  call: '0x4e7a1eae9ce9d68d1af9750d110bce176c99de37'
  fn: balanceOf(address)(uint256)
  args:
  - '0x51a20b67704dbb720125c9a2fcd261e85f3db599'
  is: 189873461661095516989
  says: the proxy holds 189.87 vvLido-WETH
  for:
  - notes
- id: supply
  call: '0x4e7a1eae9ce9d68d1af9750d110bce176c99de37'
  fn: totalSupply()(uint256)
  is: 189876726884729941026
  says: that token's total supply is 189.88
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-51a20b67, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty although the live owner can call updateSignerAddress to rotate the key; the
    card should say so; what happens / whose money: the card never says the function withdraws vault shares, and
    shows $0 while the proxy holds 189.87 of 189.88 vvLido-WETH (unpriced); it should state the stake and whose
    it is'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signed call stops working if its signer''s account takes real code. One function, callable by the
    foundation wallet, needs an ECDSA signature from a stored signer address. If the signer''s account takes real
    code, that call reverts; an EIP-7702 delegation keeps working. The owner can replace the signer. INFORMATIONAL
    PQ-17 (candidate), kept from the old entry. Refuter disagree, objections kept as the reader''s notes, none a
    failing part: action: left empty although the live owner can call updateSignerAddress to rotate the key; the
    card should say so; what happens / whose money: the card never says the function withdraws vault shares, and
    shows $0 while the proxy holds 189.87 of 189.88 vvLido-WETH (unpriced); it should state the stake and whose
    it is.'
related: []
---

## What happens

One function, callable by the foundation wallet, needs an ECDSA signature from a stored signer address. If the signer's account takes real code, that call reverts; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [Implementation bytecode](https://etherscan.io/address/0x9ae3bed051bb75e7670c24ee2cbb94a08a19fbbc#code) (unverified) recovers one signature and compares it with the signer stored in one slot.
- [Owner](https://etherscan.io/address/0xb5478b94296854af7ba54da1a9efeaed08f1b2cf), a plain account that has sent a transaction, can call updateSignerAddress.
- [Foundation wallet](https://etherscan.io/address/0x721a6bb101f61707acdbcb5f837fe45d60803d60), the caller the function allows, has sent no transaction yet.

## Reviewer notes

### Mechanism

Judged from unverified bytecode (no decompiled source). The dispatcher sends selector 0xc284d50e to a body that: reverts unless the caller is the address in slot 0xfb (the foundation wallet); reverts after a deadline argument; hashes its arguments together with the caller; recovers the signer of that hash from a 65-byte signature with ecrecover (the library's recover, which reverts on a zero result); requires the recovered address to equal slot 0x107; checks and stores a per-caller counter; then calls the token stored in slot 0xff and ends with an event. updateSignerAddress(address) (0x8fa2a9f0) is owner-only (slot 51) and overwrites slot 0x107. Another owner-only function replaces the foundation wallet in slot 0xfb. I found one ecrecover call site in the code. Under EIP-8151 a signer account with real code recovers nothing, so the call reverts until the owner sets a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and the only call to address 0x01 is the one above.
- Ruled out: Unused implementation: this row is the proxy (EIP-1967 slot names the implementation); it holds its own state (signer, owner, foundation wallet set) and received a call in the 90 days before the block (tx 0x5376daff8201061300652dbdda93adb302b1990f3385bdbad6698063f18c200e, block 25,878,644, a type-4 transaction to another contract whose log list includes this proxy). That call did not use the signed function (different event); the signed function has not been run by the foundation wallet, which has nonce 0.
- Ruled out: Key unset or already real code: the signer is set and has no code; its holder is not shown.
- Ruled out: Path closed for good: the owner is a live plain account (nonce 1) and can set both the signer and the foundation wallet, so the path can be reopened.
- Ruled out: Direct call without a signature: I did not read the other functions; not established.
- Ruled out: Rated notice beside it: none found; no replay in the dossier, and the code gives all gas to the precompile call (GAS opcode, no fixed amount).
- Ruled out: Copies: three other addresses run the same implementation code (the study's data); their state is not read here.

### Questions

- Who holds the signer key 0x74Df36C2a1e8E6B32C97914a563715f4234ebED4? Not shown by the chain, so no action is proposed.
- Whose money moves through the signed function? The proxy holds 189.87 vvLido-WETH, nearly all of that token's supply, which the scaffold does not price (it reports $0); unverified code does not show whether the signed function releases it.
- Whether the foundation wallet is the only caller that matters, and whether the signed function was ever used: only logs or traces show this.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
