---
id: contract-92eae220-signed-shortcut-lost
format: 2
title: Signed token sweeps stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; the owner's direct sweep still moves the same
  tokens.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  code: bytecode
  code_url: https://etherscan.io/address/0x92eae22065474e8d357273ccc0f8569f3dadd1d1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe09ad398e1deee1f18fec1255c58d3dff57068a3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use the direct sweep for holders whose accounts take real code, or deploy a version that asks them through
  ERC-1271.
evidence_level: bytecode
checks:
- id: sel-signed
  selector: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  fn: signedTransfer(address,address,uint256,uint256,bytes)
  says: the code dispatches signedTransfer(address,address,uint256,uint256,bytes)
  for:
  - evidence-1
- id: typehash
  bytecode: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  has: 7f47804ea9adff3d0a0d0ad27e49afe66399225756f1d3c331b1a4225c3ba3b4ce
  says: the code pushes keccak256 of TransferAuth(address token,address from,uint256 amount,uint256 nonce,uint256
    deadline)
  for:
  - evidence-1
- id: gate-signed
  bytecode: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  has: 5b600080546001600160a01b031633146105fe5760405162461bcd60e51b81526004016105f5906125d9565b60405180910390fd5b6001600160a01b03871660009081526002602052604090205460ff1661063657
  says: signedTransfer first requires the caller to be the owner in slot 0 ('Not owner') and the token to be marked
    in the mapping at slot 2
  for:
  - what
- id: expiry
  bytecode: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  has: 5b8342111561067a5760405162461bcd60e51b815260206004820152601160248201527014da59db985d1d5c9948195e1c1a5c9959607a1b
  says: signedTransfer reverts 'Signature expired' when the block time is past the deadline argument
  for:
  - notes
- id: len65
  bytecode: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  has: 6041841461185b5760405162461bcd60e51b815260206004820152601860248201527f496e76616c6964207369676e6174757265206c656e6774680000000000000000
  says: the recovery accepts only a 65-byte signature ('Invalid signature length')
  for:
  - evidence-1
- id: recover
  bytecode: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code staticcalls the ecrecover precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  has: 5b6001600160a01b038616600090815260036020526040812054906106a3898989858a8a8a611743565b9050876001600160a01b0316816001600160a01b0316146106f75760405162461bcd60e51b815260206004820152600e60248201526d24b73b30b634b21039b4b3b732b96091
  says: reads the holder's nonce (slot 3), recovers the signer, reverts 'Invalid signer' unless it is the holder
    named in the call
  for:
  - evidence-1
  - justification
  - what
- id: pay-signed
  bytecode: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  has: 5b600154610791908c908c906001600160a01b031685611bc456
  says: signedTransfer then calls the transfer routine with the destination read from slot 1
  for:
  - what
- id: xferfrom
  bytecode: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  has: 6323b872dd60e01b179052915160009283918291891690611c2a90859061274f565b6000604051808303816000865af1
  says: the transfer routine calls the token's transferFrom(address,address,uint256)
  for:
  - evidence-2
  - what
- id: direct
  bytecode: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  has: 5b600080546001600160a01b031633146108ea5760405162461bcd60e51b81526004016105f5906125d9565b6001600160a01b03841660009081526002602052604090205460ff166109225760405162461bcd60e51b81526004016105f5906125fc565b8160000361093757610934848461193d565b91505b81600003610947575060006109e8565b6000610954858530611a81565b9050828110156109765760405162461bcd60e51b81526004016105f590612652565b60015461099090869086906001600160a01b031686611bc456
  says: selector 0x37114492 checks owner and token, then runs the same transfer to the slot-1 destination with no
    recovery
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271-shifted
  bytecode: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector shifted left one bit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  fn: owner()(address)
  is: '0xe09ad398e1deee1f18fec1255c58d3dff57068a3'
  says: the owner, the only caller the signed transfer accepts, is this account
  for:
  - what
- id: owner-code
  code: '0xe09ad398e1deee1f18fec1255c58d3dff57068a3'
  is: empty
  says: the owner is a plain key account
  for:
  - what
- id: owner-nonce
  nonce: '0xe09ad398e1deee1f18fec1255c58d3dff57068a3'
  min: 1
  says: the owner's key has sent transactions
  for:
  - what
- id: dest
  call: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  fn: destination()(address)
  is: '0x3f69532b603c5c9b01a75af8976c4c6445c6a1a1'
  says: the destination the tokens go to is set
  for:
  - what
- id: used
  logs: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  topic: '0x4f98110103b3987d17a3e0f72b846f419417bd727d52af284fa79cf4d7c42116'
  from: 24049539
  to: 24050538
  min: 1
  says: the event the signed paths emit after a matched signature and transfer was logged here, for USDT
  has: dac17f958d2ee523a2206206994597c13d831ec7
  for:
  - evidence-3
  - what
- id: supported
  call: '0x92eae22065474e8d357273ccc0f8569f3dadd1d1'
  fn: supportedTokens(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: USDT, the token of the logged signed transfer, is still supported at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-92eae220, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate, bytecode): Signed token sweeps stop for
    holders whose accounts take real code; the owner''s direct sweep does the same transfer; live (owner key, destination
    set, token supported). The refuter agreed; the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show signedTransfer recovers only the holder (no ERC-1271) and selector 0x37114492 does the same owner sweep unsigned; owner, destination and USDT support read live at the block."
  claims: "b107156e10c038066b25063f940b514ca9dcf5203d6a4fc3f669ea66cbe5eb51"
related: []
---

## What happens

The owner moves holders' approved tokens to a set destination, by the holder's ECDSA signature or a direct sweep. A holder whose account takes real code can no longer sign; an EIP-7702 delegation still can. The signed path is live: the owner key is in use, a destination is set and USDT is listed.

## Evidence

- The [signed transfer](https://etherscan.io/address/0x92eae22065474e8d357273ccc0f8569f3dadd1d1#code) recovers a 65-byte ECDSA signature and reverts unless it is the holder's; it has no ERC-1271 check.
- A [direct sweep](https://etherscan.io/address/0x92eae22065474e8d357273ccc0f8569f3dadd1d1#code) lets the owner move the same approved tokens to the destination without any signature.
- A [signed transfer](https://etherscan.io/address/0x92eae22065474e8d357273ccc0f8569f3dadd1d1#events) of USDT was logged at this address in block 24,049,539.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. signedTransfer(token, from, amount, deadline, sig), selector 0x08b5944a: requires the caller to be the owner (slot 0) and the token to be supported (mapping at slot 2), then the deadline not past. It hashes TransferAuth(address token,address from,uint256 amount,uint256 nonce,uint256 deadline) with the per-holder nonce (mapping at slot 3) under a constant EIP-712 domain separator, requires a 65-byte signature, calls the ecrecover precompile with all gas, reverts on a zero result and reverts 'Invalid signer' unless the result equals from. It then bumps the nonce, takes the whole balance when amount is 0, checks the allowance, and calls token.transferFrom(from, destination, amount), destination being slot 1. A batch version (selector 0x655175ff) verifies each item through a self-call and skips 'Wrong signer' items. The function at selector 0x37114492 takes (token, from, amount) and does the same transfer after the same owner and token checks, with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with real code: the code has neither 0x1626ba7e nor its shifted form 0x2c4d74fc, and the recovery result is compared with the holder directly.
- Ruled out: A fixed gas amount for the precompile: the call passes GAS (all remaining gas).
- Ruled out: A stored signer key (rotate-signer): the recovered address is compared with the holder named in the call, not with a stored key.
- Ruled out: An own-signature-only exit: the signed act sends the holder's tokens to the owner's destination, and the owner's direct sweep does the same without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
