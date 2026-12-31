---
id: contract-01c344b8-bls-bn254
format: 2
title: Drosera trap claims rest on BLS operator keys a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: False claims trigger protected protocols' responses; the owner Safe can route claims to a post-quantum
  verifier.
category: classical-exposure
pattern: PQ-6
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01c344b8406c3237a6b9dbd06ef2832142866d87'
  project: drosera
  code: decompiled
  code_url: code/0x1fece1258a5fba896e5722f820e53a958ba37aeeeebcaba7c1ce51f72c34f8b1.sol
  copies: 1
  admin: '0xf5cd89a836860a6e634785a3244a745990248935'
value:
  usd: 65
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Route the claim selector to an implementation that verifies operator attestations with post-quantum signatures.
evidence_level: bytecode
checks:
- id: code
  code: '0x01c344b8406c3237a6b9dbd06ef2832142866d87'
  is: contract
  bytes: 839
  says: the router address holds contract code
  for:
  - evidence-1
  - justification
  - what
- id: sel-owner
  selector: '0x01c344b8406c3237a6b9dbd06ef2832142866d87'
  fn: owner()
  says: router has an owner
  for:
  - action
  - evidence-2
  - justification
- id: sel-transfer
  selector: '0x01c344b8406c3237a6b9dbd06ef2832142866d87'
  fn: transferOwnership(address)
  says: owner can hand over control
  for:
  - action
  - evidence-2
  - justification
- id: claim-code
  storage: "0x01c344b8406c3237a6b9dbd06ef2832142866d87"
  slot: "0x1ce8359a59d4db74499484e36c827a7dcc3601a9cfe34e3957ce62c9230efea5"
  is: "0x000000000000000000000000d569cb695a30f7dc593190c69e04cc4748e5def0"
  says: "the router sends claims (0x96051d56) to the code at 0xd569cb69"
  for: [what, evidence-1, notes]
- id: pairing
  bytecode: "0xd569cb695a30f7dc593190c69e04cc4748e5def0"
  has: "6101808560088cfa"
  says: "that code calls the BN254 pairing precompile on two pairs (0x180 bytes)"
  for: [what, evidence-1, notes]
- id: claim
  tx: "0xa7a26fca6e55035eaf9afd617ba37a7b0357abdd8f13aac2412634d63dda311b"
  to: "0x01c344b8406c3237a6b9dbd06ef2832142866d87"
  ok: true
  says: "a real claim"
  for: [what, evidence-1]
- id: claim-again
  call: "0x01c344b8406c3237a6b9dbd06ef2832142866d87"
  data: "0x96051d56000000000000000000000000a5d8daeb955c5a736abbd63f2740a77da064484400000000000000000000000000000000000000000000000000000000017dfb3276abe2642faaefa4d83aac93387e20a21995ebc67f06da72cafaeea9f8b55850cc5863b37ed42667bbb329b17ec6b53170803d3646830597486f0ded7e86bd0700000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000220281290cb008c7c1cb332d1bac377ad78f728231ef02ec8d03ee5537e8f2351031a0e19bdf689695736d762a76b65871fc7bd51d1a49a64845dfc79340bc9b26909dbcd3349f2f3e9ef3bc94c3faabecb351f11d596b800396efd7e80840e7bb50e4afc5dd59320f37ecf1d2ec2bbf1c869d2439f06ee2c744a965d5e309ee12a03696332264f3b4ac37f58074d7557d9f2fa69cc75b458df8af94de929814dc717eda05e55322059454cec22c02167fa4442fb32050e1d0920cec0a1d9b15626137643f12c412b4c6059a3b596f479339c9e82a69223f9cdee0bd718d3677db7280edfdb38937e965ad76e37e9a00aaffc1d6e09ace8eed6376175518e5afe8c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8b79fb6306998814e3a36967be53c2d852aad042"
  is: "0x"
  at: 25033553
  says: "run again one block earlier, the same claim passes"
  for: [what, evidence-1, notes]
- id: changed-signature
  call: "0x01c344b8406c3237a6b9dbd06ef2832142866d87"
  data: "0x96051d56000000000000000000000000a5d8daeb955c5a736abbd63f2740a77da064484400000000000000000000000000000000000000000000000000000000017dfb3276abe2642faaefa4d83aac93387e20a21995ebc67f06da72cafaeea9f8b55850cc5863b37ed42667bbb329b17ec6b53170803d3646830597486f0ded7e86bd0700000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000220281290cb008c7c1cb332d1bac377ad78f728231e002ec8d03ee5537e8f2351031a0e19bdf689695736d762a76b65871fc7bd51d1a49a64845dfc79340bc9b26909dbcd3349f2f3e9ef3bc94c3faabecb351f11d596b800396efd7e80840e7bb50e4afc5dd59320f37ecf1d2ec2bbf1c869d2439f06ee2c744a965d5e309ee12a03696332264f3b4ac37f58074d7557d9f2fa69cc75b458df8af94de929814dc717eda05e55322059454cec22c02167fa4442fb32050e1d0920cec0a1d9b15626137643f12c412b4c6059a3b596f479339c9e82a69223f9cdee0bd718d3677db7280edfdb38937e965ad76e37e9a00aaffc1d6e09ace8eed6376175518e5afe8c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8b79fb6306998814e3a36967be53c2d852aad042"
  reverts_with: "0xc39346ea"
  at: 25033553
  says: "with one digit of its G1 point changed it is refused"
  for: [what, evidence-1, notes]
- id: changed-key
  call: "0x01c344b8406c3237a6b9dbd06ef2832142866d87"
  data: "0x96051d56000000000000000000000000a5d8daeb955c5a736abbd63f2740a77da064484400000000000000000000000000000000000000000000000000000000017dfb3276abe2642faaefa4d83aac93387e20a21995ebc67f06da72cafaeea9f8b55850cc5863b37ed42667bbb329b17ec6b53170803d3646830597486f0ded7e86bd0700000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000220281290cb008c7c1cb332d1bac377ad78f728231ef02ec8d03ee5537e8f2351031a0e19bdf689695736d762a76b65871fc7bd51d1a49a64845dfc79340bc9b26909dbcd3349f2f3e9ef3bc94c3faabecb351f11d506b800396efd7e80840e7bb50e4afc5dd59320f37ecf1d2ec2bbf1c869d2439f06ee2c744a965d5e309ee12a03696332264f3b4ac37f58074d7557d9f2fa69cc75b458df8af94de929814dc717eda05e55322059454cec22c02167fa4442fb32050e1d0920cec0a1d9b15626137643f12c412b4c6059a3b596f479339c9e82a69223f9cdee0bd718d3677db7280edfdb38937e965ad76e37e9a00aaffc1d6e09ace8eed6376175518e5afe8c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8b79fb6306998814e3a36967be53c2d852aad042"
  reverts_with: "0x643f6096"
  at: 25033553
  says: "and with one digit of its G2 point changed"
  for: [what, evidence-1, notes]
- id: router-owner
  call: "0x01c344b8406c3237a6b9dbd06ef2832142866d87"
  fn: "owner()(address)"
  is: "0xf5cd89a836860a6e634785a3244a745990248935"
  says: "the router belongs to this Safe"
  for: [justification, action, evidence-2, whose, notes]
- id: safe-need
  call: "0xf5cd89a836860a6e634785a3244a745990248935"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [evidence-2, justification, notes]
- id: safe-owners
  call: "0xf5cd89a836860a6e634785a3244a745990248935"
  fn: "getOwners()(address[])"
  is: ["0x17611b6313b0b4786a48ff9d057d02573c4bf303", "0x871842cb75af5443b609f2213ffe25db1a599df6", "0x4d1c87ec4fc08391e8b7a09bc988e87ca54bec0b", "0x957194906004097ccadfc7df51afca50688f15bd", "0xe10d98b97e1980899412058138cdd86a40218530", "0x43e62c35f845ead443f08c1d5ffce290492518d4", "0xeebaecfb55e2a0dc7ee89566d10519d372e1317e"]
  says: "its seven owners"
  for: [evidence-2, notes]
- id: reroute
  call: "0x01c344b8406c3237a6b9dbd06ef2832142866d87"
  data: "0x7ae920ec0000000000000000000000002f97f8d4a57e8fd8c40671348bc0a7dab2e673930000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000196051d5600000000000000000000000000000000000000000000000000000000"
  from: "0xf5cd89a836860a6e634785a3244a745990248935"
  is: "0x"
  says: "the Safe can point claims at other code"
  for: [justification, action, evidence-2, notes]
- id: reroute-stranger
  call: "0x01c344b8406c3237a6b9dbd06ef2832142866d87"
  data: "0x7ae920ec0000000000000000000000002f97f8d4a57e8fd8c40671348bc0a7dab2e673930000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000196051d5600000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can"
  for: [justification, evidence-2, notes]
- id: withdraw
  call: "0x01c344b8406c3237a6b9dbd06ef2832142866d87"
  data: "0x690d8320000000000000000000000000f5cd89a836860a6e634785a3244a745990248935"
  from: "0xf5cd89a836860a6e634785a3244a745990248935"
  is: "0x"
  says: "the Safe can withdraw the router's ETH"
  for: [whose, notes]
- id: withdraw-stranger
  call: "0x01c344b8406c3237a6b9dbd06ef2832142866d87"
  data: "0x690d83200000000000000000000000009999999999999999999999999999999999999999"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can"
  for: [whose, notes]
- id: withdrawn
  tx: "0x8a7ea0a6a5ba93063875d458b24c025ccb10d2a9ecc5344d17014f9f08c96fa2"
  to: "0xf5cd89a836860a6e634785a3244a745990248935"
  ok: true
  says: "it did so before, for 14.544 ETH"
  for: [whose, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review15 (finding review)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: re-run: the real claim passes and fails with either point changed; in it the trap runs its response; the 2-of-7 owner Safe can reroute claims, and only it can withdraw the ETH."
  claims: "6a722419b035ecdb641e56d84b9fac8b51655086a8bda98771833088c32c5b6f"
related: []
---

## What happens

This Drosera router accepts trap claims on a BN254 pairing check of operator BLS signatures. With recovered operator keys, a quantum attacker submits false claims that trigger protected protocols' responses.

## Evidence

- [Claim transaction](https://etherscan.io/tx/0xa7a26fca6e55035eaf9afd617ba37a7b0357abdd8f13aac2412634d63dda311b) passes a G1 and a G2 point. Run again it passes; with one digit of either point changed it is refused.
- [The router](https://etherscan.io/address/0x01c344b8406c3237a6b9dbd06ef2832142866d87#code) belongs to [a Safe](https://etherscan.io/address/0xf5cd89a836860a6e634785a3244a745990248935) that two of its seven owners run, and only it can point claims at other code.

## Reviewer notes

### Mechanism

The 839-byte router looks up an implementation for msg.sig and DELEGATECALLs it. For claim selector 0x96051d56 it delegates to 0xd569cb69. That implementation takes the trap address, block number, two hashes, a G1 point and a G2 point. It runs one two-pair ecpairing (precompile 0x08, 0x180-byte input) against operator keys registered at opt-in (OperatorOptedIntoTrap). It then calls the trap config (ClaimMade, ResponseFunctionInvoked), pays operators through sDRO and emits ClaimSubmitted. Forged BLS signatures from recovered keys pass this check. The owner, a 2-of-7 Safe, changes the code behind a selector with 0x7ae920ec.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not a SNARK verifier: the pairing input is BLS-shaped (two pairs).
- Ruled out: Value held by the router is small; the stake is what the trap responses do.
- Whose money: Drosera's. The router holds 0.036 ETH. Only the owner Safe can withdraw it, and it took out 14.544 ETH before (checks withdraw, withdrawn). None of the accounts that paid in took anything back.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: corrected after a second reading (#7059): checks added for the pairing, the real claim, the owner Safe and the change of route; whose set.
