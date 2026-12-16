---
id: contract-82a57d5f-signed-shortcut-lost
format: 2
title: proUSD token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only signed approvals break, and only for a holder that moves to real code; approve() still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82a57d5f9c20a595395f33324a812c5d6a4c29cb'
  code: bytecode
  code_url: https://etherscan.io/address/0x82a57d5f9c20a595395f33324a812c5d6a4c29cb#code
  proxy_of: '0x55c95014c083f03bf5728efb39d0672eb45c1a98'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; approve() and EIP-7702 delegations keep
  working.
evidence_level: bytecode
checks:
- id: name
  call: '0x82a57d5f9c20a595395f33324a812c5d6a4c29cb'
  fn: name()(string)
  is: Promis USD
  says: the token at this proxy calls itself Promis USD
  for:
  - what
- id: symbol
  call: '0x82a57d5f9c20a595395f33324a812c5d6a4c29cb'
  fn: symbol()(string)
  is: proUSD
  says: the token's symbol is proUSD
  for:
  - what
- id: supply
  call: '0x82a57d5f9c20a595395f33324a812c5d6a4c29cb'
  fn: totalSupply()(uint256)
  is: '4158433988316600000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: impl
  storage: '0x82a57d5f9c20a595395f33324a812c5d6a4c29cb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x55c95014c083f03bf5728efb39d0672eb45c1a98'
  says: the proxy's EIP-1967 slot names the implementation 0x55c95014
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x55c95014c083f03bf5728efb39d0672eb45c1a98'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the EIP-2612 permit function
  for:
  - action
  - what
- id: approve-fn
  selector: '0x55c95014c083f03bf5728efb39d0672eb45c1a98'
  fn: approve(address,uint256)
  says: a holder can approve a spender by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrec
  bytecode: '0x55c95014c083f03bf5728efb39d0672eb45c1a98'
  has: 820192909252606081018790526080810186905260019060a0016020604051602081039080840390855afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x55c95014c083f03bf5728efb39d0672eb45c1a98'
  has: 1461105f576040517f4b800e46
  says: permit compares the recovered address with the owner and reverts with ERC2612InvalidSigner when they differ
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x55c95014c083f03bf5728efb39d0672eb45c1a98'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x55c95014c083f03bf5728efb39d0672eb45c1a98'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: permit-ok
  call: '0x82a57d5f9c20a595395f33324a812c5d6a4c29cb'
  data: '0xd505accf0000000000000000000000005699fcf8c53aabf66e5ec92ed5869d68f55f7398000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cbeb5762501943eecf6fdefa2c53705166c6fdd1ffcb2b37355e25c4e05eed2511fbc23c5f688ea23684144d0c42fb8cd023359f6162907426a9f8755034893d3'
  is: ''
  says: 'a permit signed by a throwaway key for its own address succeeds at the block: nothing else guards the signed
    path'
  for:
  - what
- id: permit-bad
  call: '0x82a57d5f9c20a595395f33324a812c5d6a4c29cb'
  data: '0xd505accf0000000000000000000000005699fcf8c53aabf66e5ec92ed5869d68f55f7398000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e9000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cbeb5762501943eecf6fdefa2c53705166c6fdd1ffcb2b37355e25c4e05eed2511fbc23c5f688ea23684144d0c42fb8cd023359f6162907426a9f8755034893d3'
  reverts_with: '0x4b800e46'
  says: 'the same signature with a changed value reverts ERC2612InvalidSigner: the recovered address must be the
    holder'
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-82a57d5f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: Promis USD (proUSD) proxy, unverified implementation 0x55c95014: permit ECDSA-only (ERC2612InvalidSigner),
    approve open; candidate on bytecode evidence. PQ-19 INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: contract-82a57d5f-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "83a87daf7f9c2253a2e12afd2fef166ae1736d21500d51856ce40de62cf9b218"
related: []
---

## What happens

Promis USD lets a holder approve a spender by calling approve() or by a permit, an ECDSA signature checked against the holder named in the call. A fresh signed permit goes through at this block. A holder whose account takes real code loses permit and keeps approve().

## Evidence

- The [token's code](https://etherscan.io/address/0x55c95014c083f03bf5728efb39d0672eb45c1a98#code), run by this proxy, is not verified; its permit recovers the signer with ECDSA and reverts unless it is the named holder.
- The [same code](https://etherscan.io/address/0x55c95014c083f03bf5728efb39d0672eb45c1a98#code) has approve() and no ERC-1271 call, so a holder with real code is never asked.

## Reviewer notes

### Mechanism

The proxy delegates to implementation 0x55c95014 (EIP-1967 slot), unverified, read from its runtime bytecode. permit (0xd505accf, entry 0x0440) rejects call value, decodes its arguments and jumps to 0x0eeb: it reverts with ERC2612ExpiredSignature (0x62791302) when block.timestamp > deadline, hashes the EIP-2612 Permit struct with the holder's nonce, builds the EIP-712 digest (0x1953), and recovers the signer (0x199b, OZ tryRecover: STATICCALL to precompile 0x01 with all remaining gas at 0x1eba). At 0x1016 it compares the recovered address with the owner argument and reverts with ERC2612InvalidSigner (0x4b800e46) on mismatch, then sets the allowance. approve (0x095ea7b3) sets the allowance for msg.sender directly. A permit signed by a fresh key succeeds in an eth_call at the block; the same call with a changed value reverts ERC2612InvalidSigner, and with a past deadline reverts ERC2612ExpiredSignature. No pause, role or list check stops the signed path at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the only ecrecover call (0x1eba) passes GAS, all remaining gas.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the implementation's code.
- Ruled out: a pause or other guard on permit: a permit signed by a fresh key succeeds in an eth_call at block 26,438,999.
- Ruled out: the implementation itself: it is a separate row, removed as not in use (initializers disabled); this proxy is the address in use, with a supply of 4,158,433.9883166 proUSD.
- Ruled out: mint and burn: they check that the caller is the stored minter, not a signature, and do not touch permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
