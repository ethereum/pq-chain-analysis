---
id: fhe-49e0751f-signed-shortcut-lost
format: 2
title: FHE token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only gasless approval stops for a holder that moves to real code; approve by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49e0751fa6557a89379cada92250712aa529dad2'
  name: FHE
  code: bytecode
  code_url: https://etherscan.io/address/0x49e0751fa6557a89379cada92250712aa529dad2#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders who use permit to approve by a direct call, or to vouch from their wallet, once their accounts
  take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x49e0751fa6557a89379cada92250712aa529dad2'
  fn: name()(string)
  is: FHE
  says: the token's name on chain is FHE
  for:
  - name
- id: permit-sel
  selector: '0x49e0751fa6557a89379cada92250712aa529dad2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - what
- id: permit-ok
  call: '0x49e0751fa6557a89379cada92250712aa529dad2'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c0faf5a8a3f4e2f20dbb3869c5df609d7366e44c7af1dfb7fff42f968179b497369fc8e7df2619f964786250e0139a40d1160555038aa467da7013ccd94b427bd'
  is: 0x
  says: a permit signed with ECDSA by the holder's own key is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x49e0751fa6557a89379cada92250712aa529dad2'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c0faf5a8a3f4e2f20dbb3869c5df609d7366e44c7af1dfb7fff42f968179b497369fc8e7df2619f964786250e0139a40d1160555038aa467da7013ccd94b427bd'
  reverts_with: '0x4b800e46'
  says: when the recovered address is not the holder, permit reverts with ERC2612InvalidSigner(recovered, owner)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x49e0751fa6557a89379cada92250712aa529dad2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder with code through ERC-1271
  for:
  - evidence-2
  - what
- id: approve
  call: '0x49e0751fa6557a89379cada92250712aa529dad2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: true
  says: a holder sets the same allowance by calling approve itself
  for:
  - action
  - evidence-2
  - justification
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
- who: r-49e0751f, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FHE token (unverified bytecode, 1e27 supply; the token of the CCIP lock-release pool 0x13e20d13,
    whose own signer issue is that pool''s triage entry and out of scope here). permit recovers the holder''s ECDSA
    signature and reverts with ERC2612InvalidSigner on a mismatch; a test-key permit is accepted at the block, so
    the path is live; no ERC-1271 path; approve from the holder sets the same allowance. LOW -> INFORMATIONAL PQ-19,
    impact liveness, no unfixed: the spender who sends a permit gains the allowance and can have the holder''s wallet
    vouch first, so the amended text covers it and the card is on its way to fixed/. Under the 12-25 and 12-26 rulings
    nothing of someone else''s is locked or lost, so the CRITICAL and HIGH rows do not apply. The refuter agreed;
    no correction.'
- who: "reader-60"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok and permit-bad show permit live and checked against the holder at the block; isValidSignature is absent and approve from the holder returns true"
  claims: "7792da75d030cb87fb25c779142d4d69ce0bedd0c5c9226e752d08799f8b3266"
related: []
---

## What happens

The FHE token lets a holder grant an allowance with a signed permit, which it checks by recovering the signer with ECDSA and comparing it with the holder. A holder whose account takes real code loses the signed permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- In the [token's code](https://etherscan.io/address/0x49e0751fa6557a89379cada92250712aa529dad2#code), a permit signed by the holder's key passes, and one that does not match reverts with ERC2612InvalidSigner.
- The [token's code](https://etherscan.io/address/0x49e0751fa6557a89379cada92250712aa529dad2#code) has no ERC-1271 call for holders with code, and approve works from the holder's own address.

## Reviewer notes

### Mechanism

Unverified bytecode with the selectors of an ERC-20 with ERC-2612 permit and EIP-712 domain (name FHE, version 1), plus getCCIPAdmin and transferCCIPAdmin. permit(owner, spender, value, deadline, v, r, s) recovers the signer of the EIP-712 Permit digest and reverts with ERC2612InvalidSigner(recovered, owner) when it differs from owner. A call with a permit signed by a test key for its own address returns without error at the block; the same signature with another value reverts with ERC2612InvalidSigner. approve(spender, value) sent by the holder returns true. Under EIP-8151 the recovery returns nothing for a holder with real code, so permit reverts for that holder; the allowance stays reachable by approve. Under the amended text the holder's wallet can vouch for the signature in the transaction that uses it; the spender who sends it gains the allowance, so it can call the wallet first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the code has no upgradeTo selector.
- Ruled out: a rated issue that breaks with nobody migrating: permit is the only function among the code's selectors that takes a signature, and no replay is recorded for this code.
- Ruled out: the CCIP pool's own signer issue is a separate card on the pool, not on this token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
