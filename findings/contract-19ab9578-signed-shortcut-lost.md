---
id: contract-19ab9578-signed-shortcut-lost
format: 2
title: Holders of this token whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: Only signed delegation stops for holders whose accounts take real code; a direct delegate call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19ab9578c7de2366591b6017f3037d15f8606992'
  name: IndexToken
  code: verified
  code_url: https://etherscan.io/address/0x19ab9578c7de2366591b6017f3037d15f8606992#code
  copies: 3
  family: 798b649ab438c171def8356b90d5b586
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that once their accounts take real code they set their delegate by calling delegate directly,
  not by signature.
evidence_level: source
checks:
- id: token
  call: '0x19ab9578c7de2366591b6017f3037d15f8606992'
  fn: symbol()(string)
  is: INDEX
  says: the contract is the token named INDEX on chain
  for:
  - what
- id: src-delegatebysig
  source: '0x19ab9578c7de2366591b6017f3037d15f8606992'
  file: IndexToken.sol
  line: 161
  has: function delegateBySig(address delegatee, uint nonce, uint expiry, uint8 v, bytes32 r, bytes32 s) public
  says: the verified source has the signed delegation function
  for:
  - evidence-1
  - justification
  - what
- id: src-recover
  source: '0x19ab9578c7de2366591b6017f3037d15f8606992'
  file: IndexToken.sol
  lines:
  - 165
  - 166
  has: 'address signatory = ecrecover(digest, v, r, s); require(signatory != address(0), "INDEX.delegateBySig: invalid signature");'
  says: delegateBySig recovers the signatory with ecrecover and requires it to be non-zero
  for:
  - evidence-1
  - what
- id: sig
  call: '0x19ab9578c7de2366591b6017f3037d15f8606992'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'INDEX.delegateBySig: invalid signature'
  says: delegateBySig refuses a signature that recovers no address, the result EIP-8151 gives for a signer with
    real code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-delegate
  source: '0x19ab9578c7de2366591b6017f3037d15f8606992'
  file: IndexToken.sol
  line: 148
  has: function delegate(address delegatee) public
  says: the verified source has the direct delegate function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: call-delegate
  call: '0x19ab9578c7de2366591b6017f3037d15f8606992'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  is: ''
  says: a direct delegate call from any account succeeds without a signature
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
reviews:
- who: r-19ab9578, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-56, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x19ab9578 is an unverified token whose symbol is INDEX (10M supply; not Index Coop''s INDEX
    token, whose code differs), one of 3 addresses with this code: delegateBySig recovers the signer through the
    ecrecover precompile with all gas and has no ERC-1271 path, so a holder whose account takes real code loses
    signed delegation; delegate() stays open, and there is no permit. PQ-19, INFORMATIONAL (re-rated from LOW),
    candidate on bytecode. Refuter agrees. Reader''s correction: the title and first sentence no longer call it
    the INDEX governance token, so the card does not read as Index Coop''s token.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: checks settle it: delegateBySig reverts 'INDEX.delegateBySig: invalid signature' on no recovery while direct delegate(address) succeeds (0x5c19a95c), exactly PQ-19's signed shortcut beside a surviving direct call"
  claims: "9a05f7d25764268a5ab4763fbc72c5b62040de55f43f935d0b88c0b7aaa2800d"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settled: the source's delegateBySig recovers with ecrecover only (no ERC-1271), the node re-ran the invalid-signature revert, and the direct delegate call works without a signature."
  claims: "5be4b65937f307b1567be5b8aa79009e3f5aff9e2fec372931bc7066c666223e"
related: []
---

## What happens

This token, whose symbol is INDEX, lets a holder choose a vote delegate with an ECDSA signature (delegateBySig) or by calling delegate itself. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working, and the direct call stays open.

## Evidence

- The [token's verified source](https://etherscan.io/address/0x19ab9578c7de2366591b6017f3037d15f8606992#code) rejects a delegateBySig whose signature recovers no signer: "INDEX.delegateBySig: invalid signature".
- The same [source](https://etherscan.io/address/0x19ab9578c7de2366591b6017f3037d15f8606992#code) has delegate(address), which sets the caller's delegate with no signature.

## Reviewer notes

### Mechanism

Verified code (IndexToken.sol on Etherscan), read by chain calls. delegateBySig(delegatee, nonce, expiry, v, r, s) (0xc3cda520) builds an EIP-712 digest from DOMAIN_TYPEHASH and DELEGATION_TYPEHASH, recovers the signatory with ecrecover (IndexToken.sol line 165; the compiler's precompile call forwards all remaining gas, so no fixed gas amount), requires it to be non-zero (line 166), checks and increments nonces[signatory], checks expiry, then sets delegates[signatory] = delegatee and moves the votes. Under EIP-8151 the recovery returns nothing for a signatory with real code, so the call reverts with 'invalid signature'. delegate(address) (0x5c19a95c, line 148) does the same for msg.sender with no signature. No permit exists (the source defines none); approve and transfer are direct. Nothing is locked: tokens move by transfer from the holder itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: fixed gas: the recovery is the compiler's ecrecover call (line 165), which forwards all remaining gas, so EIP-8151's higher price breaks nothing by itself.
- Ruled out: permit: the source defines no permit function, so the token has no signed approval.
- Ruled out: an ERC-1271 path for holders with code: the source defines no isValidSignature and delegateBySig has none.
- Ruled out: use: the dossier records no call to this address in the 90 days to the block; the card states no activity figure. No replays exist for this code family.
- Ruled out: upgrade or owner: no EIP-1967 implementation slot, no owner() or upgradeTo selector; nothing to rotate, and the act stays open by a direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: the code re-read as verified source (Routescan); bytecode and selector checks replaced with source checks.
