---
id: contract-226f7b84-signed-shortcut-lost
format: 2
title: UNN holders whose accounts take real code lose signed permit and vote delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x226f7b842e0f0120b7e194d05432b3fd14773a9d'
  label: 'Union Protocol: UNN Token'
  code: bytecode
  code_url: https://etherscan.io/address/0x226f7b842e0f0120b7e194d05432b3fd14773a9d#code
  copies: 1
value:
  usd: 13163
  basis: held
activity:
  txs_90d: 964
impact: liveness
action: Tell holders that permit and delegateVoteBySignature stop once their account takes real code; approve and
  delegateVote keep working.
evidence_level: bytecode
checks:
- id: no-1271
  bytecode: '0x226f7b842e0f0120b7e194d05432b3fd14773a9d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x226f7b842e0f0120b7e194d05432b3fd14773a9d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - justification
  - what
- id: permit-fn
  selector: '0x226f7b842e0f0120b7e194d05432b3fd14773a9d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - what
- id: dvs-fn
  selector: '0x226f7b842e0f0120b7e194d05432b3fd14773a9d'
  fn: delegateVoteBySignature(address,address,uint256,uint8,bytes32,bytes32)
  says: the code has a signed vote delegation
  for:
  - action
  - what
- id: approve-fn
  selector: '0x226f7b842e0f0120b7e194d05432b3fd14773a9d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: delegate-fn
  selector: '0x226f7b842e0f0120b7e194d05432b3fd14773a9d'
  fn: delegateVote(address)
  says: the code has a direct vote delegation
  for:
  - what
- id: permit-mismatch
  call: '0x226f7b842e0f0120b7e194d05432b3fd14773a9d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000AA'
  - '0x00000000000000000000000000000000000000BB'
  - 1
  - '57896044618658097711785492504343953926634992332820282019728792003956564819968'
  - 28
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc4462'
  - '0x6aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da'
  reverts_with: 'UPGT_ERROR: sign does not match user'
  says: permit with a valid signature by another key reverts on the comparison with the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: dvs-mismatch
  call: '0x226f7b842e0f0120b7e194d05432b3fd14773a9d'
  fn: delegateVoteBySignature(address,address,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000AA'
  - '0x00000000000000000000000000000000000000BB'
  - '57896044618658097711785492504343953926634992332820282019728792003956564819968'
  - 28
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc4462'
  - '0x6aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da'
  reverts_with: 'UPGT_ERROR: sign does not match user'
  says: the signed vote delegation reverts the same way for the same signature
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x226f7b842e0f0120b7e194d05432b3fd14773a9d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000BB'
  - 1
  from: '0x00000000000000000000000000000000000000AA'
  is: true
  says: approve succeeds for a caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  call: '0x226f7b842e0f0120b7e194d05432b3fd14773a9d'
  fn: delegateVote(address)(bool)
  args:
  - '0x00000000000000000000000000000000000000BB'
  from: '0x00000000000000000000000000000000000000AA'
  is: true
  says: delegateVote succeeds for a caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x226f7b842e0f0120b7e194d05432b3fd14773a9d'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: roletest
  call: '0x226f7b842e0f0120b7e194d05432b3fd14773a9d'
  data: '0xd45167d01111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000001ce7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da'
  reverts_with: 'UPGT_ERROR: ROLE_TEST Required'
  says: the third recovery site is a role-gated helper that reverts for a caller without the role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-226f7b84, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UNN token (unverified, bytecode): permit and delegateVoteBySignature revert unless the recovered
    address equals the holder, one ecrecover with all gas, no ERC-1271 selector; approve and delegateVote by direct
    call stay open; in use (964 calls in 90 days, full supply, not a proxy); whose unestablished; candidate INFORMATIONAL
    PQ-19; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks ok: permit/delegateVoteBySignature revert on signer mismatch with no 1271; approve/delegateVote direct calls succeed"
  claims: "83e6c597fd938f316e3ec8b341492b22e1ae30be16b3ae8fe48594bb833fe901"
related: []
---

## What happens

UNN lets a holder set an allowance or a vote delegate by signature or by a direct call. A signature counts only if it recovers to the holder; the holder's account is never asked. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [permit and delegateVoteBySignature](https://etherscan.io/address/0x226f7b842e0f0120b7e194d05432b3fd14773a9d#code) revert with "sign does not match user" when a valid signature recovers to another address.
- [approve and delegateVote](https://etherscan.io/address/0x226f7b842e0f0120b7e194d05432b3fd14773a9d#code) succeed when the holder calls them itself, with no signature.

## Reviewer notes

### Mechanism

The code is unverified; read from its bytecode. One internal ECDSA routine (OpenZeppelin-style: rejects high s and bad v, then STATICCALLs the precompile at address 1 with all remaining gas) is reached from three places. permit(owner,spender,value,deadline,v,r,s) and delegateVoteBySignature(user,delegatee,deadline,v,r,s) each check deadline against the block time, hash a typed struct with a per-account nonce, recover the signer and require it to equal the owner or user argument (revert 'UPGT_ERROR: sign does not match user'), require it non-zero, then set the allowance or the vote delegate. The third site is a role-gated test helper (selector d45167d0) that only returns the recovered address. Neither signed path asks the holder's account: neither ERC-1271 selector is in the code, and the only STATICCALL in the code is the recovery. Under EIP-8151 the precompile returns nothing for an account with real code, so its signatures are refused; its direct approve and delegateVote still work.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector (1626ba7e, 20c13b0b) is in the code and the code has one STATICCALL, the recovery.
- Ruled out: a fixed gas amount: the recovery receives all remaining gas (GAS opcode before STATICCALL), so no gas fault.
- Ruled out: an unused copy: totalSupply() is 1,000,000,000 tokens at this address and 964 transactions called it in the 90 days to the block.
- Ruled out: another signed function: the role-gated helper d45167d0 reverts for a caller without the role ('ROLE_TEST Required') and changes nothing; the code is not a proxy (EIP-1967 slots are empty).
- Ruled out: a decompiler: none was used; the reading is of the disassembled runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
