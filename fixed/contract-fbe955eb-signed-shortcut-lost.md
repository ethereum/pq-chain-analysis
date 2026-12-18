---
id: contract-fbe955eb-signed-shortcut-lost
format: 2
title: KPER holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Only the signed path stops for a holder with real code; approve and delegate by direct call stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbe955eb046b40be3addc25c391b0a49f3103648'
  code: bytecode
  code_url: https://etherscan.io/address/0xfbe955eb046b40be3addc25c391b0a49f3103648#code
  copies: 5
  family: 75290183cb90159a24153062bcb7c488
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve and delegate directly, not permit or delegateBySig, once your account moves to real code.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0xfbe955eb046b40be3addc25c391b0a49f3103648'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: sel-dbs
  selector: '0xfbe955eb046b40be3addc25c391b0a49f3103648'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: permit-sig
  bytecode: '0xfbe955eb046b40be3addc25c391b0a49f3103648'
  has: 7065726d69743a207369676e6174757265
  says: 'permit reverts with ''permit: signature'' when the recovery returns no address'
  for:
  - evidence-1
  - what
- id: dbs-sig
  bytecode: '0xfbe955eb046b40be3addc25c391b0a49f3103648'
  has: 64656c656761746542795369673a20736967
  says: 'delegateBySig reverts with ''delegateBySig: sig'' when the recovery returns no address'
  for:
  - justification
  - what
- id: permit-owner
  call: '0xfbe955eb046b40be3addc25c391b0a49f3103648'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x000000000000000000000000000000000000beef'
  - 1
  - 99999999999
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'permit: unauthorized'
  says: a signature that recovers an address other than the named owner is refused
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xfbe955eb046b40be3addc25c391b0a49f3103648'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a holder approves directly from its own address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  call: '0xfbe955eb046b40be3addc25c391b0a49f3103648'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a holder delegates directly from its own address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xfbe955eb046b40be3addc25c391b0a49f3103648'
  fn: totalSupply()(uint256)
  is: 0
  says: nobody holds KPER at the block
  for:
  - evidence-3
  - what
- id: gov
  call: '0xfbe955eb046b40be3addc25c391b0a49f3103648'
  fn: governance()(address)
  is: '0x01186bdc8ba140f524a369423c9e33dea720af33'
  says: the governance address
  for:
  - what
- id: gov-eoa
  nonce: '0x01186bdc8ba140f524a369423c9e33dea720af33'
  is: 45
  says: governance is an account that has sent 45 transactions
  for:
  - what
- id: mint-gov
  call: '0xfbe955eb046b40be3addc25c391b0a49f3103648'
  data: '0xa0712d680000000000000000000000000000000000000000000000000000000000000001'
  from: '0x01186bdc8ba140f524a369423c9e33dea720af33'
  is: 0x
  says: governance can mint
  for:
  - evidence-3
  - what
- id: mint-other
  call: '0xfbe955eb046b40be3addc25c391b0a49f3103648'
  data: '0xa0712d680000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'mint: !gov'
  says: any other caller cannot mint
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fbe955eb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KPER (unverified): permit and delegateBySig accept only the holder''s ECDSA signature; direct approve
    and delegate stay open; INFORMATIONAL PQ-19, candidate on bytecode. Zero supply, live governance can mint. Refuter
    agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit refuses a signature recovering another address (permit-owner call); approve and delegate succeed from the holder directly; governance can still mint"
  claims: "bc98791279a7269b7172f5d34b5722268971379c5f7772d2bba89c68147a69ea"
related: []
---

## What happens

This KPER token lets a holder approve a spender or delegate votes by an ECDSA signature, or by calling approve or delegate itself. A holder whose account takes real code loses only the signed path; an EIP-7702 delegation keeps working. Its supply is zero; governance can still mint.

## Evidence

- [permit](https://etherscan.io/address/0xfbe955eb046b40be3addc25c391b0a49f3103648#code) recovers the signer with ECDSA and reverts with "permit: unauthorized" unless it is the owner named.
- [approve and delegate](https://etherscan.io/address/0xfbe955eb046b40be3addc25c391b0a49f3103648#code) succeed when called from the holder's own address, with no signature.
- [The token](https://etherscan.io/address/0xfbe955eb046b40be3addc25c391b0a49f3103648#code) has a total supply of zero, and only its governance address can mint.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. permit (0xd505accf) hashes PERMIT_TYPEHASH 0x5fae9ec5... with the domain separator, calls the ecrecover precompile with all gas (offset 0x4789), reverts 'permit: signature' on a zero result, then 'permit: unauthorized' unless the recovered address equals the owner argument, then 'permit: expired', and sets the allowance. delegateBySig (0xc3cda520) hashes DELEGATION_TYPEHASH 0x1ac861a6..., recovers at offset 0x42f0, reverts 'delegateBySig: sig' on zero, checks and bumps the signer's nonce ('delegateBySig: nonce') and delegates the signer's votes. Under EIP-8151 a signer with real code recovers nothing, so both revert at the first check. approve and delegate act for msg.sender with no signature. The code matches the Keep3rV1 token layout; totalSupply is 0 at the block, and mint(uint256) reverts 'mint: !gov' for any caller but governance (an account with no code and nonce 45), which succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither permit nor delegateBySig calls the signer; the only external calls near them are the precompile STATICCALLs.
- Ruled out: a fixed gas amount for the recovery: both STATICCALLs pass GAS, all remaining gas.
- Ruled out: a path closed for good: the supply is zero but governance, an account with no code that has sent transactions, can mint (mint_gov).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
