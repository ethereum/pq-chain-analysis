---
id: contract-88578b0c-signed-shortcut-lost
format: 2
title: LUCK holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses permit; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88578b0cf089330f9ce284bd529059473df4c18e'
  code: bytecode
  code_url: https://etherscan.io/address/0x88578b0cf089330f9ce284bd529059473df4c18e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x01123d3ddf1310760ec722257baa20cc249f3ef8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, once a holder's account takes real code.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x88578b0cf089330f9ce284bd529059473df4c18e'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cf07d14bb3739341520a3d714f90b846fe002c05b4a71f82fcd4175fc9e2cb574477a3821b703dd5a71cdf94739b579ad16e8951667168976c20bb520f3a3e4cf'
  is: 0x
  says: 'a permit key 1 signed for its own address (approve 0xdead for 1000, nonce 0) goes through at the block:
    the signed path is live'
  for:
  - justification
  - what
- id: bad-signer
  call: '0x88578b0cf089330f9ce284bd529059473df4c18e'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cf07d14bb3739341520a3d714f90b846fe002c05b4a71f82fcd4175fc9e2cb574477a3821b703dd5a71cdf94739b579ad16e8951667168976c20bb520f3a3e4cf'
  reverts_with: '0x4b800e46'
  says: 'the same signature for another owner reverts with ERC2612InvalidSigner: the recovered address must equal
    the owner named in the call'
  for:
  - what
- id: approve-ok
  call: '0x88578b0cf089330f9ce284bd529059473df4c18e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a holder can approve a spender by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: typehash
  bytecode: '0x88578b0cf089330f9ce284bd529059473df4c18e'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - evidence-1
- id: permit-sel
  selector: '0x88578b0cf089330f9ce284bd529059473df4c18e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
- id: no-1271
  selector: '0x88578b0cf089330f9ce284bd529059473df4c18e'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x88578b0cf089330f9ce284bd529059473df4c18e'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: no-pause
  selector: '0x88578b0cf089330f9ce284bd529059473df4c18e'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0x88578b0cf089330f9ce284bd529059473df4c18e'
  fn: paused()(bool)
  absent: true
  says: the code has no paused flag getter
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-88578b0c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified LUCK (Luckereum Launchpad) token, judged from bytecode: EIP-2612 permit checks only ECDSA
    (one staticcall to address 1, no ERC-1271 selector); a holder whose account takes real code loses permit and
    keeps approve. INFORMATIONAL PQ-19 candidate; live (no pause; a fresh permit passes in an eth_call at the block).
    Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok passes a fresh permit at the block (live, no pause/paused), approve-ok shows the direct twin, no 1626ba7e/20c13b0b in code; symbol() reads LUCK"
  claims: "de60902409e21d9a0f3d061945375b0e996a68eb38f8067ad53cdf29bf747b79"
related: []
---

## What happens

The LUCK token lets a holder approve a spender by calling approve or by signing a permit, checked with ECDSA only and never asking the holder's account. Permit is live at the block, with no pause. A holder whose account takes real code loses it and keeps approve; an EIP-7702 delegation keeps permit.

## Evidence

- The token's [code](https://etherscan.io/address/0x88578b0cf089330f9ce284bd529059473df4c18e#code) has the EIP-2612 permit and approve, and no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code, judged from the bytecode and a decompilation. permit (0xd505accf) checks the deadline, builds the EIP-2612 digest (Permit typehash, DOMAIN_SEPARATOR for Luckereum Launchpad version 1, chain 1), recovers the signer with one staticcall to the ecrecover precompile forwarding all gas, and reverts with ERC2612InvalidSigner(recovered, owner) unless the recovered address equals owner; then it bumps the nonce and sets the allowance. approve (0x095ea7b3) sets the caller's allowance with no signature. Neither function reads a pause or trading flag.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor the legacy 0x20c13b0b is in the bytecode.
- Ruled out: a closed or dormant permit: a permit freshly signed by a throwaway key for itself passes eth_call at the block, and a wrong owner reverts with ERC2612InvalidSigner.
- Ruled out: a pause: pause() and paused() are absent; the owner's functions (passOwnership, the infoURI setter) do not touch allowances.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: no dossier replay exists for this code family, so no executed EIP-8151 run backs the card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
