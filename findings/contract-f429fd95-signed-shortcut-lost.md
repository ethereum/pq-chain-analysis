---
id: contract-f429fd95-signed-shortcut-lost
format: 2
title: CORE token holders whose accounts take real code lose permit and delegateBySig
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path; approve and delegate still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf429fd95a3aec9ee255b96fc1afae90be66a3959'
  code: bytecode
  code_url: https://etherscan.io/address/0xf429fd95a3aec9ee255b96fc1afae90be66a3959#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Call approve and delegate directly, not permit or delegateBySig, once a holder's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xf429fd95a3aec9ee255b96fc1afae90be66a3959'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf429fd95a3aec9ee255b96fc1afae90be66a3959'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0xf429fd95a3aec9ee255b96fc1afae90be66a3959'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has EIP-2612 permit
  for:
  - evidence-1
  - what
- id: delegatebysig-sel
  selector: '0xf429fd95a3aec9ee255b96fc1afae90be66a3959'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has delegateBySig
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xf429fd95a3aec9ee255b96fc1afae90be66a3959'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b0767c2545a90f72fa5111c7de88cd16ef7ec81effe1b142b80f3df85fcaa1c1600db350a533a949cda887919913d9ec4535a40d0a5a35884f018c8d15ff59ffc'
  is: 0x
  says: a permit signed with the holder's own key (test key of 0xf39f...2266) is accepted
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: permit-wrong-signer
  call: '0xf429fd95a3aec9ee255b96fc1afae90be66a3959'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bb3659beb8625d4bd0cb95b2c0e5bd29f9f991621877db224f74d89d1a74d1ab273c8b5042f28c7f38630966b07d0ad3baf5d5f850f307eb4e85c89a8315aa5bc'
  reverts_with: '0x4b800e46'
  says: 'the same permit signed by another key reverts with ERC2612InvalidSigner: the recovered address must be
    the holder'
  for:
  - evidence-2
  - whose
- id: delegatebysig-ok
  call: '0xf429fd95a3aec9ee255b96fc1afae90be66a3959'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bff1927cd3b86a2472b5b2cc6e0c559ada0ceba1e97b7bf11b914ca901c7abe2966e7f41a7eb165de57b6f92ec3ad35b4ab3f4c0e1511b06dfdc0eeabee45ec9e'
  is: 0x
  says: a delegateBySig signed with a test key is accepted and delegates that signer's votes
  for:
  - what
- id: approve-direct
  call: '0xf429fd95a3aec9ee255b96fc1afae90be66a3959'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: a holder can approve by a direct call without a signature
  for:
  - action
  - justification
  - what
- id: delegate-direct
  call: '0xf429fd95a3aec9ee255b96fc1afae90be66a3959'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: a holder can delegate votes by a direct call without a signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f429fd95, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL, PQ-19 candidate on bytecode: CORE token permit/delegateBySig lost to a
    migrated holder, direct approve and delegate remain; owner zero; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executed permit: holder passes, other key reverts ERC2612InvalidSigner; one ecrecover, no ERC-1271 selector; checks pass"
  claims: "fc482e8917e5e83ddd112e490fbf8ce45eecfb7ae901bfe49f56bc3c9a78c30a"
- who: "skylenet:T-01a2645f-2eb8-7158-bd60-437e93290338, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/delegateBySig probes pass and a wrong signer reverts ERC2612InvalidSigner; neither 1626ba7e nor 0b135d3f in code; supply 1e9 at 18 dp; owner zero"
  claims: "fc482e8917e5e83ddd112e490fbf8ce45eecfb7ae901bfe49f56bc3c9a78c30a"
- who: "skylenet:T-01a26608-2e5f-7085-9286-4aa73d0398a9, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig probes pass and a wrong signer reverts ERC2612InvalidSigner; no 1626ba7e, 20c13b0b or OZ 5.6 0b135d3f in the 9,684 bytes; approve and delegate stay open"
  claims: "fc482e8917e5e83ddd112e490fbf8ce45eecfb7ae901bfe49f56bc3c9a78c30a"
related: []
---

## What happens

The CORE token lets a holder approve a spender with a permit signature and delegate votes with delegateBySig, both checked with ECDSA. A holder whose account takes real code can no longer sign either; an EIP-7702 delegation keeps working. Direct approve and delegate stay open.

## Evidence

- The [contract's code](https://etherscan.io/address/0xf429fd95a3aec9ee255b96fc1afae90be66a3959#code) has permit and delegateBySig and one call to the ecrecover precompile, with no ERC-1271 check.
- A permit signed by a key other than the holder reverts with ERC2612InvalidSigner on the [token](https://etherscan.io/address/0xf429fd95a3aec9ee255b96fc1afae90be66a3959).

## Reviewer notes

### Mechanism

Unverified token (name() returns core, symbol CORE, 1e9 supply, owner() renounced to zero). permit (0xd505accf) builds the EIP-2612 digest with the standard Permit typehash and the domain separator, recovers the signer through the only STATICCALL in the code (PUSH1 0x01, GAS, STATICCALL: all gas forwarded to precompile 1) and reverts with ERC2612InvalidSigner(recovered, owner) when the two differ. delegateBySig (0xc3cda520) uses the standard Delegation typehash and delegates the votes of whoever signed. A read-only eth_call at the block with a permit signed by the owner's own key returns success; the same permit signed by another key reverts with ERC2612InvalidSigner; a delegateBySig signed by a test key succeeds. approve and delegate called by the holder succeed without a signature. Under EIP-8151 a holder whose account has real code recovers nothing, so both signed paths fail for it; the direct calls stay.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the code has one STATICCALL (to the ecrecover precompile), and neither 0x1626ba7e nor its shifted form 0x0b135d3f appears; the only CALL forwards a 0x44-byte call (the token rescue).
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: an upgrade or proxy: owner() is zero and the tool reads the address as not upgradeable; the notice needs no team action.
- Ruled out: a signature held by another party and checked later: permit and delegateBySig act at once for the signer, so it is not a re-checked signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
