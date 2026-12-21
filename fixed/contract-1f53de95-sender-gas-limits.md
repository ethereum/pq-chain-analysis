---
id: contract-1f53de95-sender-gas-limits
format: 2
title: Payment-link claims sent with today's gas limits revert under EIP-8151
status: candidate
severity: LOW
justification: A real claim reverts under EIP-8151 at the gas limit its sender chose; that limit is the sender's
  to raise.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  code: decompiled
  code_url: code/0x08eb43ea4f4fbbcbc7f0558233d7342b47f366696126f384d827b728905691dc.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Re-estimate the gas limit of claim transactions under EIP-8151 pricing instead of reusing today's estimate.
evidence_level: bytecode
checks:
- id: allgas
  bytecode: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the precompile 0x01 that forwards all remaining gas (GAS)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claimsel
  bytecode: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  has: 63ecbd45af
  says: the code dispatches the claim function 0xecbd45af that the real claims call
  for:
  - what
- id: link3
  call: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  data: '0x393b6df30000000000000000000000000000000000000000000000000000000000000003'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000006b1f1be3000000000000000000000000066931a63774a135a5a449d042bc77cb697958d1000000000000000000000000e978f22157048e5db8e5d07971376e86671672b2000000000000000000000000c463bf803c0531b81c08a5cc5d53007a5f5adbd10000000000000000000000000000000000000000000000000000000000000000dced3a6ec64047ea11baafb81da3dc0e1d3ce9fef4ff0000000000000001050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000003d01cb5ed22c40d9e8c874b0d40531da02295650f001c7cf2727732b26158314cb3439d2f812195931f2ae25f61d97e094096551a03eaba2ac63347b2711000000'
  says: link 3 stores its creator, its token and the claim key 0xc463...bd1, and is claimed (status 4)
  for:
  - what
- id: claimtx
  tx: '0x3d50ff43554f87066bbb56b2728e34f83244bdeab9deab5dc58d07349febe848'
  to: '0x1f53de95888a82aaae1d90741009a559c107dce6'
  ok: true
  says: the real claim of link 3 calls this contract and succeeds
  for:
  - evidence-1
  - what
- id: today
  replay: '0x3d50ff43554f87066bbb56b2728e34f83244bdeab9deab5dc58d07349febe848'
  run: today
  ok: true
  says: replayed under today's rules the claim succeeds as in its receipt
  for:
  - evidence-1
  - justification
  - what
- id: eip8151
  replay: '0x3d50ff43554f87066bbb56b2728e34f83244bdeab9deab5dc58d07349febe848'
  run: eip8151
  ok: false
  says: replayed under EIP-8151 with the sender's gas limit the claim reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegated
  replay: '0x3d50ff43554f87066bbb56b2728e34f83244bdeab9deab5dc58d07349febe848'
  run: eip8151_signer_delegated
  ok: false
  says: with the claim key delegated, which still recovers, it reverts the same way
  for:
  - evidence-1
- id: signercode
  replay: '0x3d50ff43554f87066bbb56b2728e34f83244bdeab9deab5dc58d07349febe848'
  run: eip8151_signer_code
  ok: false
  says: when the claim key has real code the claim fails, so the recovered key is checked
  for:
  - what
- id: keyempty
  code: '0xc463bf803c0531b81c08a5cc5d53007a5f5adbd1'
  is: empty
  says: the claim key has no code at the block, so only the price of the recovery changes for this claim
  for:
  - evidence-1
- id: senderdeleg
  code: '0xa20660c6774b7d88f0177e520fc66a43357e5d96'
  is: delegation
  says: the sender holds an EIP-7702 delegation; it is not the recovered key
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f53de95, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: An unverified payment-link contract pays a link on a signature from its stored claim key, recovered
    through a STATICCALL to 0x01 that forwards all gas; a real claim succeeds today and reverts under EIP-8151 at
    its sender''s gas limit, also with the key delegated. No gas amount fixed in the code: PQ-18, LOW, kept; the
    sender raises the limit. Refuter agreed. Open questions kept: no eip8151_more_gas replay, and whether a nested
    token or FHE call fixes a gas amount.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim rests on a passing bytecode or replay check: all-gas STATICCALL to 0x01, the claim selector, the claimed link, the replay failing under EIP-8151. LOW for a sender's gas limit."
  claims: "e8a8f4e494917c06571d658bb84b560ea28b0337fdd80a1fd64d7100937713f1"
related: []
---

## What happens

This payment-link contract pays out a link when given a signature from the link's stored claim key, and gives the signature check all remaining gas. A real claim reverts when replayed under EIP-8151 with its sender's gas limit.

## Evidence

- This [claim](https://etherscan.io/tx/0x3d50ff43554f87066bbb56b2728e34f83244bdeab9deab5dc58d07349febe848) succeeds today and reverts under EIP-8151 with its gas limit, also with its claim key delegated.
- The [bytecode](https://etherscan.io/address/0x1f53de95888a82aaae1d90741009a559c107dce6#code) calls the signature check with all remaining gas, not a fixed amount.

## Reviewer notes

### Mechanism

Selector 0xecbd45af (decompiled as a claim of a link id to a recipient with a 65-byte signature) checks the link is open and unexpired, builds an EIP-712 digest and recovers the signer with a STATICCALL to 0x01 that forwards GAS (bytecode 0x1a6e-0x1a85). The link stores a claim key (getLink(3) returns 0xc463...bd1 for link 3, the key recovered in transaction 0x3d50...). On a match it marks the link claimed (status 4), grants the token a transient ACL permission and calls confidentialTransfer of the link's confidential token to the recipient. Under EIP-8151 the claim key has no code, so the only change for this transaction is the higher price of the recovery; the replay with EIP-8151 reverts at 424,081 gas used of a 435,266 limit, and the replay with the key delegated reverts the same way, while the unmodified run reproduces the receipt (420,044).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to 0x01 takes its gas from the GAS opcode (bytecode 60019060a0016020604051602081039080840390855afa).
- Ruled out: a failure from the signer's code: the claim key 0xc463...bd1 has no code at the block, and the replay with that key delegated (which still recovers under EIP-8151) also reverts.
- Ruled out: a migration notice for claim keys: the replay with the claim key holding real code reverts early (39,271 gas), so a claim key with real code cannot claim; claim keys look like per-link keys (nonce 0), and this is not filed here.
- Ruled out: the sender's own account: 0xa206...d96 sends the claim and holds an EIP-7702 delegation, but the recovered key is the link's claim key, not the sender.
- Ruled out: the other claim in the window (0x7a3143dc..., link 1, gas limit 435,254, 420,032 used) has no replay in the dossier and is not cited.

### Questions

- The dossier has no replay of transaction 0x3d50ff43... with more gas (run eip8151_more_gas): does the claim succeed under EIP-8151 with 300,000 more gas, and how much more gas does it use than the unmodified run (420,044)?
- The EIP-8151 replay reverts with about 11,000 gas of its limit unused, so the shortfall is likely inside a nested call (the confidential token or the FHE contracts) under the 63/64 rule: do those contracts forward all gas, or does one of them fix a gas amount?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
