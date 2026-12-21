---
id: contract-1ee2ff89-signed-shortcut-lost
format: 2
title: Blade LP holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code, and a direct approve does the same;
  no LP tokens exist.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  name: "BladeApproximateExchange"
  code: verified
  code_url: https://etherscan.io/address/0x1ee2ff898b0780267c332eec21cea15b1355fc36#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa372e7f8ba1f0377667c8c52fea2bc3e271a0e68'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to approve directly, not by permit, once their accounts take real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c0fcd518e7eadd5f1c5d6b17966bad5a6b6134f67b2f9385126585e720e6a41a40089b56a27564ff539c436024f93a7988640c662f74a9c2ce9ef938d285776ab'
  is: 0x
  says: a permit signed by the owner's own key approves the spender
  for:
  - action
  - what
  - whose
- id: permit-bad
  call: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  data: '0xd505accf000000000000000000000000a372e7f8ba1f0377667c8c52fea2bc3e271a0e68000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c0fcd518e7eadd5f1c5d6b17966bad5a6b6134f67b2f9385126585e720e6a41a40089b56a27564ff539c436024f93a7988640c662f74a9c2ce9ef938d285776ab'
  reverts_with: '0x4b800e460000000000000000000000006dcaefdae4de2b9824f99423a5d0ae0ac7d3b0ea000000000000000000000000a372e7f8ba1f0377667c8c52fea2bc3e271a0e68'
  says: permit reverts with ERC2612InvalidSigner when the recovered address is not the named owner
  for:
  - evidence-1
  - justification
  - what
- id: err-sel
  bytecode: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  has: 4b800e46
  says: the code holds the ERC2612InvalidSigner error
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  fn: approve(address,uint256)
  says: a direct approve exists beside permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: owner-delegated
  code: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: delegation
  says: the owner whose permit succeeds holds an EIP-7702 delegation
  for:
  - action
- id: supply
  call: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  is: '0'
  says: the pool holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1ee2ff89, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL: a migration notice, since permit fails only if a holder migrates
    and a direct approve stays open; refuter agreed'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit reverts ERC2612InvalidSigner unless recovered==named owner (permit-ok, permit-bad), 1626ba7e absent, approve 0x095ea7b3 beside it: PQ-19 as defined"
  claims: "4d87908ef32aae300b627c784874d84b7e8cb755b37b1be405a47db53016736e"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the live permit by a delegated owner, the ERC2612InvalidSigner revert naming both addresses, the absent ERC-1271 selector and the direct approve are checked"
  claims: "bfb7c8cd0b272ae4abf7c2c4e6e7e3b4e7e70c1527173ee493de54ff3bc26989"
related: []
---

## What happens

This Blade pool's LP token takes an ECDSA permit and approves the spender only when the recovered address is the owner named in the call. A holder whose account takes real code loses permit; a direct approve still works. No LP tokens exist and the pool holds no ETH at the block.

## Evidence

- [permit](https://etherscan.io/address/0x1ee2ff898b0780267c332eec21cea15b1355fc36#code) reverts with ERC2612InvalidSigner unless the recovered address is the owner; approve sits beside it.

## Reviewer notes

### Mechanism

The code was read from bytecode. Its selectors match the verified BladeApproximateExchange at 0x989e8f54 (OpenZeppelin 5 ERC20Permit for the LP token). permit (0xd505accf) builds the EIP-2612 struct hash with the standard Permit typehash, which the bytecode holds, recovers it with ECDSA and reverts with ERC2612InvalidSigner (0x4b800e46) unless the recovered address equals owner. A permit signed by a test key for its own address succeeds in an eth_call at the block; the same signature with another owner reverts with ERC2612InvalidSigner naming the recovered and the named address. approve (0x095ea7b3) gives the same allowance by a direct call. There is no ERC-1271 call, so under EIP-8151 a holder whose account has real code cannot permit, but can approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a separate issue on this address: swaps and deposits need a quote from the fixed DESIGNATED_SIGNER (0x08938a61, no code at the block); that is its own row, not folded here.
- Ruled out: the test signer 0xf39f... holds an EIP-7702 delegation at the block and its permit still succeeds today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
