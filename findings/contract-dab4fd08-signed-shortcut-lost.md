---
id: contract-dab4fd08-signed-shortcut-lost
format: 2
title: SHORT token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdab4fd087ab58194790718e65b3d07ddd618abc0'
  code: bytecode
  code_url: https://etherscan.io/address/0xdab4fd087ab58194790718e65b3d07ddd618abc0#code
  copies: 1
  admin: '0x02a8e7aec3938c8e56db525ef8b5ecbeff1bbf3a'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 111
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: no-1271
  bytecode: '0xdab4fd087ab58194790718e65b3d07ddd618abc0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdab4fd087ab58194790718e65b3d07ddd618abc0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xdab4fd087ab58194790718e65b3d07ddd618abc0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xdab4fd087ab58194790718e65b3d07ddd618abc0'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0xdab4fd087ab58194790718e65b3d07ddd618abc0'
  has: 60208060808960015afa90853d51036112b957
  says: permit calls the ecrecover precompile with all remaining gas and jumps to the revert when the returned address
    differs from the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0xdab4fd087ab58194790718e65b3d07ddd618abc0'
  has: ddafbaef
  says: the code holds the InvalidPermit error that permit reverts with when the recovered address is not the holder
  for:
  - evidence-1
  - justification
  - what
- id: symbol
  call: '0xdab4fd087ab58194790718e65b3d07ddd618abc0'
  fn: symbol()(string)
  is: SHORT
  says: the token's symbol is SHORT
  for:
  - what
- id: supply
  call: '0xdab4fd087ab58194790718e65b3d07ddd618abc0'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: lib-no-recover
  bytecode: '0x25766d91f9971970733fdde816ef2cf420befb62'
  has: 60015afa
  absent: true
  says: the library this code delegate-calls makes no all-gas call to the ecrecover precompile
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dab4fd08, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0xdab4fd08 is an unverified token (name() returns Short) whose permit
    calls the ecrecover precompile with all gas and reverts InvalidPermit unless the result is the holder; nothing
    asks the holder''s account through ERC-1271 and the library it delegate-calls checks no signature. A holder
    whose account takes real code loses permit while a direct approve still works: PQ-19, INFORMATIONAL, liveness.
    Bytecode evidence only, so it stays a candidate; whose is left empty. The refuter agreed with no objections.
    No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover staticcall(gas,1) result is compared to owner and jumps to 0x12b9 (InvalidPermit revert); no 1271 selector; approve succeeds without signature (eth_call true)"
  claims: "90ed576d8ecf45d32be39cd2ddf2182b1ca33c9b97dfb70007912c9db5db3b06"
- who: "skylenet:T-01a2620f-4d64-73ce-a407-8278e81861d8, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's all-gas recovery must equal the owner or it reverts InvalidPermit (recover, match), no ERC-1271 selector exists (no-1271, no-1271-legacy), and a direct approve is present (approve-fn)"
  claims: "90ed576d8ecf45d32be39cd2ddf2182b1ca33c9b97dfb70007912c9db5db3b06"
related: []
---

## What happens

The SHORT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xdab4fd087ab58194790718e65b3d07ddd618abc0#code) recovers the signer with ECDSA and reverts unless it equals the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xdab4fd087ab58194790718e65b3d07ddd618abc0#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified. Its permit (selector d505accf) follows the Solady ERC20 layout: it builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (staticcall(gas, 1, ...)), compares the returned word with the owner argument and jumps to the InvalidPermit revert (0xddafbaef) when they differ, then stores the allowance and bumps the nonce. Under EIP-8151 the precompile returns nothing for an account with real code, so the comparison fails and permit reverts; an EIP-7702 delegated account still recovers. approve (selector 095ea7b3) sets the caller's own allowance without any signature, so the same act stays open by a direct call. The only recovery in the code is this one; the library it delegate-calls (0x25766d91f9971970733fdde816ef2cf420befb62, tick and funding math) shows no all-gas call to the precompile of the same shape.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the call passes all remaining gas (GAS opcode before STATICCALL), so the higher price breaks nothing by itself.
- Ruled out: a second signed function: the code holds one call to the precompile, inside permit; the delegate-called library at 0x25766d91f9971970733fdde816ef2cf420befb62 shows no call to it of the same shape.
- Ruled out: an unused address: totalSupply() is 1,000,000 tokens and the address was called 111 times in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
