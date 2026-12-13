---
id: contract-29c80000-rotate-signer-before-migrating
format: 2
title: Signed calls stop if the swap signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the swap signer's account takes real code; the admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29c800000000d7609273629046451a089a8bb1af'
  code: bytecode
  code_url: https://etherscan.io/address/0x29c800000000d7609273629046451a089a8bb1af#code
  proxy_of: '0x9a61082446078b84cbb5711ab9b56c86c433f678'
  copies: 2
  family: 5bbb6295ecb1f7f10cacad372f1609bb
  upgradeable: 'yes'
  admin: '0x36c54110936d18ecb11ddd1aaad73e1488888800'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Replace the swap signer with setSwapSigner before moving that signer's account to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x9a61082446078b84cbb5711ab9b56c86c433f678'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x9a61082446078b84cbb5711ab9b56c86c433f678'
  has: 606f549091506001600160a01b03808316911614613bb55760405162461bcd60e51b81526020600482015260076024820152664241445f534947
  says: the recovered address must equal the swap signer in slot 0x6f, else the call reverts with BAD_SIG
  for:
  - evidence-1
  - justification
  - what
- id: signer0
  bytecode: '0x9a61082446078b84cbb5711ab9b56c86c433f678'
  has: 606f546001600160a01b03166139365760405162461bcd60e51b815260206004820152600760248201526605349474e4552360cc1b
  says: the signed function reverts with SIGNER0 while slot 0x6f is zero
  for:
  - what
- id: setter
  bytecode: '0x9a61082446078b84cbb5711ab9b56c86c433f678'
  has: 6065546001600160a01b031633146131555760405162461bcd60e51b8152600401610862906156e0565b606f8054
  says: the setter requires the caller to be the admin in slot 0x65, then writes the swap signer in slot 0x6f
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: setsel
  selector: '0x9a61082446078b84cbb5711ab9b56c86c433f678'
  fn: setSwapSigner(address)
  says: the implementation has setSwapSigner
  for:
  - action
  - evidence-2
- id: unset
  call: '0x29c800000000d7609273629046451a089a8bb1af'
  fn: swapSigner()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no swap signer is set at the block
  for:
  - evidence-2
  - what
- id: slot
  storage: '0x29c800000000d7609273629046451a089a8bb1af'
  slot: '0x6f'
  is: 0
  says: the swap signer slot is zero at the block
  for:
  - what
- id: admin
  call: '0x29c800000000d7609273629046451a089a8bb1af'
  fn: adminContract()(address)
  args: []
  is: '0x36c54110936d18ecb11ddd1aaad73e1488888800'
  says: the admin is the contract 0x36c5...8800
  for:
  - action
  - admin
  - justification
  - what
- id: adminslot
  storage: '0x29c800000000d7609273629046451a089a8bb1af'
  slot: '0x65'
  is: '0x00000000000000000000000036c54110936d18ecb11ddd1aaad73e1488888800'
  says: slot 0x65, which the setter compares with the caller, holds the admin
  for:
  - admin
- id: admincode
  code: '0x36c54110936d18ecb11ddd1aaad73e1488888800'
  is: contract
  says: the admin is a contract
  for:
  - notes
- id: admintx
  tx: '0x3cb0329a4fa83c09434b7816df3003e1d3316bbf3cec15de6d5ab8b7d3e48911'
  to: '0x36c54110936d18ecb11ddd1aaad73e1488888800'
  ok: true
  says: the admin contract executed a call shortly before the block, forwarding a setting to this proxy
  for:
  - notes
- id: no1271
  bytecode: '0x9a61082446078b84cbb5711ab9b56c86c433f678'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-29c80000, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy over unverified code: one function accepts a call only when ECDSA recovers the stored swap
    signer (no ERC-1271 or code-size branch); the signer is unset at the block, so it is dormant, and the live admin
    contract 0x36c54110 (rows of its own in reader-77''s lane) can set one with setSwapSigner. PQ-17 migration notice,
    INFORMATIONAL (was LOW), bytecode evidence, so a candidate. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; one stored key a live party replaces, a PQ-17 INFORMATIONAL notice"
  claims: "a8f9dc3d6cf49957e86becb634eb462951d6495a55dd7e2223ff2ca2ba7c89bd"
related: []
---

## What happens

One function of this contract needs an authorization signed with ECDSA by its stored swap signer. No swap signer is set at this block, so that function refuses every call; the admin can set one. Once set, a signer whose account moves to real code stops counting; an EIP-7702 delegation still works.

## Evidence

- The [code](https://etherscan.io/address/0x9a61082446078b84cbb5711ab9b56c86c433f678#code) recovers the signer with ecrecover and reverts with BAD_SIG unless it equals the stored swap signer.
- [swapSigner](https://etherscan.io/address/0x29c800000000d7609273629046451a089a8bb1af#readProxyContract) returns the zero address; setSwapSigner lets the admin replace it.

## Reviewer notes

### Mechanism

Unverified implementation 0x9a61...f678 behind an EIP-1967 proxy, read from its disassembly. The function with selector 0x181ad218 reaches an internal check at 0x38f4: it reverts with SIGNER0 when storage slot 0x6f (swapSigner) is zero, checks a nonce in slot 0x70 and a deadline, builds an EIP-712 digest (chain id, this address), recovers the 65-byte signature through OpenZeppelin's tryRecover (staticcall to precompile 1 with all gas at 0x51c8; a zero result is an error) and at 0x3b6c requires the recovered address to equal slot 0x6f, else BAD_SIG. setSwapSigner (0x80ca29f4) requires CALLER == slot 0x65 (adminContract, ONLY_ADM) and writes slot 0x6f. At block 26,438,999 slot 0x6f is zero, so the signed function is dormant; slot 0x65 holds 0x36c5...8800, an EIP-1167 clone whose forwarder (0x45af1990) relays admin calls to this proxy: three successful transactions at blocks 26,438,410 to 26,438,429 forwarded router settings (0x1062a9a2) here, so the admin is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e is absent from the implementation's code.
- Ruled out: a fixed gas amount: the recovery staticcall passes GAS, all remaining gas.
- Ruled out: a closed path: the signer is unset, but the live admin can set one with setSwapSigner, so the card states the dormancy instead of removing it.
- Ruled out: a second recovery: the code has one call to the precompile, reached only through the 65-byte recover routine used by this check.
- Ruled out: holdings: the scaffold reads no ETH or priced tokens; unpriced token balances were not read, so the card makes no claim about what the contract holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
