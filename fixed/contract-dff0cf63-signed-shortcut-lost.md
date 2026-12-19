---
id: contract-dff0cf63-signed-shortcut-lost
format: 2
title: TEST token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdff0cf63ed792ee255cbf396027a95d28057ebc0'
  code: bytecode
  code_url: https://etherscan.io/address/0xdff0cf63ed792ee255cbf396027a95d28057ebc0#code
  copies: 2
  family: c1cd82b598df515e7f92fa192f97a44b
  admin: '0x02a8e7aec3938c8e56db525ef8b5ecbeff1bbf3a'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Approve spenders with a direct approve call once your account takes real code; an EIP-7702 delegation keeps
  permit.
evidence_level: bytecode
checks:
- id: name
  call: '0xdff0cf63ed792ee255cbf396027a95d28057ebc0'
  fn: symbol()(string)
  is: TEST
  says: the token's symbol is TEST
  for:
  - what
- id: permit-sel
  selector: '0xdff0cf63ed792ee255cbf396027a95d28057ebc0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches the EIP-2612 permit function
  for:
  - what
- id: permit-typehash
  bytecode: '0xdff0cf63ed792ee255cbf396027a95d28057ebc0'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - what
- id: permit-ecdsa
  bytecode: '0xdff0cf63ed792ee255cbf396027a95d28057ebc0'
  has: 60208060808960015afa90853d51036112b957
  says: permit calls the ecrecover precompile with all remaining gas and jumps to a revert unless the recovered
    address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0xdff0cf63ed792ee255cbf396027a95d28057ebc0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x02a8e7aec3938c8e56db525ef8b5ecbeff1bbf3a'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  says: a permit whose signature does not recover to the owner reverts with the invalid-permit error
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xdff0cf63ed792ee255cbf396027a95d28057ebc0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xdff0cf63ed792ee255cbf396027a95d28057ebc0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: approve-direct
  call: '0xdff0cf63ed792ee255cbf396027a95d28057ebc0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: true
  says: approve succeeds when called directly by an account with real code (the pool manager)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pool-manager
  call: '0xdff0cf63ed792ee255cbf396027a95d28057ebc0'
  fn: poolManager()(address)
  is: '0x000000000004444c5dc75cb358380d2e3de08a90'
  says: the token names this pool manager
  for:
  - what
- id: supply
  call: '0xdff0cf63ed792ee255cbf396027a95d28057ebc0'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the total supply is 1,000,000 TEST
  for:
  - what
- id: bal-pm
  call: '0xdff0cf63ed792ee255cbf396027a95d28057ebc0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: '999999999999999999999198'
  says: the pool manager holds all but 802 units of the supply
  for:
  - what
- id: bal-self
  call: '0xdff0cf63ed792ee255cbf396027a95d28057ebc0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdff0cf63ed792ee255cbf396027a95d28057ebc0'
  is: '802'
  says: the token contract holds the remaining 802 units
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dff0cf63, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified TEST token: permit accepts only an ecrecover match on the owner, no ERC-1271; approve
    stays direct (works from an account with code). PQ-19, INFORMATIONAL (re-rated from LOW), candidate on bytecode.
    Refuter agreed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit staticcalls ecrecover with GAS and jumps to revert unless mload(returndatasize)==owner (permit-ecdsa bytes, bad sig reverts 0xddafbaef); approve from code account returns true; no 1271"
  claims: "64a8d4a6af422f550522d7085edd980887763551bda6ada23dfce8b0dc8f1006"
related: []
---

## What happens

This TEST token lets a holder approve a spender with an ECDSA-signed permit, or by calling approve itself. At this block its pool manager and the token itself hold the whole supply. A holder whose account takes real code loses permit and keeps approve.

## Evidence

- [permit](https://etherscan.io/address/0xdff0cf63ed792ee255cbf396027a95d28057ebc0#code) recovers the signer with ecrecover and reverts unless it is the owner; it asks no contract signer.
- [approve](https://etherscan.io/address/0xdff0cf63ed792ee255cbf396027a95d28057ebc0#code) sets the caller's allowance with no signature, also for a caller with real code.

## Reviewer notes

### Mechanism

Unverified code (24,484 bytes) with ERC-20, EIP-2612 permit, owner handover and Uniswap v4 hook selectors. permit (0xd505accf) builds the EIP-712 digest with the Permit typehash 0x6e71edae..., stores v, r, s and calls the ecrecover precompile (address 1) with all remaining gas (PUSH1 1, GAS, STATICCALL). It compares the returned address with the owner argument (SUB, JUMPI) and on a mismatch reverts with 0xddafbaef; on a match it bumps the nonce, writes the allowance and logs Approval. A call with a bad signature reverts with 0xddafbaef at the block. No ERC-1271 call follows. approve (0x095ea7b3) sets the allowance of msg.sender; an eth_call from the pool manager, an account with real code, returns true.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: the precompile call takes all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating; the dossier lists no replays.
- Ruled out: a closed path: anyone can still obtain TEST through its pool and sign a permit; nothing in the read state disables permit.
- Ruled out: a second recovery: the code has one call to address 1 (PUSH1 1, GAS, STATICCALL), the one in permit, as the scanner's count of one also says.
- Ruled out: the one other address running this code (family of two) is a separate row; this card covers 0xdff0cf63 alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
