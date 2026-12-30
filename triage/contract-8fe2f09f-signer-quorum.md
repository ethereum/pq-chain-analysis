---
id: contract-8fe2f09f-signer-quorum
format: 2
title: "Two forged keys let a stranger empty Gemini's withdrawal contract"
status: candidate
severity: "MEDIUM"
justification: "Two of three forged keys authorize any account to spend the pool; the signers can move it to a new custodian first."
category: "quantum-exposure"
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26734000
contract:
  address: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  name:
  project: gemini
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8fe2f09f3684284e15822285d444c13d2cb99210#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2544038
  whose:
  basis: "escrow"
activity:
  txs_90d: 5
  last: 2026-12-16
impact: "funds-loss"
action: "Give the sweeper a custodian that checks post-quantum signatures, by the signed custodian change."
evidence_level: "executed"
checks:
- id: signer-1
  call: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  fn: "signerSet(address)(bool)"
  args: ["0xa94488c17686cefc08c1de70a4aeb6a2301599d9"]
  is: True
  says: "signer 1 of three"
  for: [what, justification, notes]
- id: signer-2
  call: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  fn: "signerSet(address)(bool)"
  args: ["0x3af7a2ff52c6e2388bac918b3776b82c99b5f268"]
  is: True
  says: "signer 2 of three"
  for: [what, justification, notes]
- id: signer-3
  call: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  fn: "signerSet(address)(bool)"
  args: ["0x6ff0408efc41b2250c9e9ff820b9fac593f50191"]
  is: True
  says: "signer 3 of three"
  for: [what, justification, notes]
- id: two-signers
  call: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  data: "0x3b3d5b88cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd000000000000000000000000000000000000000000000000000000000000001b936974abcd9e6fc313181181cb38263322213e11ea9778bc1e0c0704be77e7e315455a4db611ec5663a39e95964caecb7d5a1be601c5134b447a56c8eaaf6085000000000000000000000000000000000000000000000000000000000000001ce87554fb4d76c45eb4df7e2870b26eff9d767be71cf973b0ba3674438f8580402ce48e25ee3475372252a985f0f3fb34e507f96e9796a33e4d97c38917e80f1f"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x8fe2f09f3684284e15822285d444c13d2cb99210": {"stateDiff": {"0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c5": "0xabababababababababababababababababababababababababababababababab", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c6": "0x00000000000000005f65f7b609678448494de4c87521cdf6cef1e9326b2a8f65", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c7": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c8": "0x000000000000000000000000000000000000000000000000000000006553f100", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c9": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x39e5a8ef4f789ba6b49324d069a53086b58cec9fce75ba53724f509beeadfaeb": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x62e0e5353a761a1ee8079326312d6d074469be783ea0793b129ecff83868bc17": "0x0000000000000000000000000000000000000000000000000000000000000001"}}, "0x5f65f7b609678448494de4c87521cdf6cef1e932": {"stateDiff": {"0x3f2b70310e75ea7f9b5112b1617d6b8246284588cdad602d32851ec6b3a55b44": "0x000000000000000000000000babababababababababababababababababababa"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a run with two test keys in the signers' place: a stranger's call completes a request that authorizes a new account on the sweeper"
  for: [what, evidence-1, justification, notes]
- id: one-signer
  call: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  data: "0x3b3d5b88cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd000000000000000000000000000000000000000000000000000000000000001b936974abcd9e6fc313181181cb38263322213e11ea9778bc1e0c0704be77e7e315455a4db611ec5663a39e95964caecb7d5a1be601c5134b447a56c8eaaf6085000000000000000000000000000000000000000000000000000000000000001ce87554fb4d76c45eb4df7e2870b26eff9d767be71cf973b0ba3674438f8580402ce48e25ee3475372252a985f0f3fb34e507f96e9796a33e4d97c38917e80f1f"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x8fe2f09f3684284e15822285d444c13d2cb99210": {"stateDiff": {"0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c5": "0xabababababababababababababababababababababababababababababababab", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c6": "0x00000000000000005f65f7b609678448494de4c87521cdf6cef1e9326b2a8f65", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c7": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c8": "0x000000000000000000000000000000000000000000000000000000006553f100", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c9": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x39e5a8ef4f789ba6b49324d069a53086b58cec9fce75ba53724f509beeadfaeb": "0x0000000000000000000000000000000000000000000000000000000000000001"}}, "0x5f65f7b609678448494de4c87521cdf6cef1e932": {"stateDiff": {"0x3f2b70310e75ea7f9b5112b1617d6b8246284588cdad602d32851ec6b3a55b44": "0x000000000000000000000000babababababababababababababababababababa"}}}
  reverts: True
  says: "with only one of the two keys in the list, the same call is refused"
  for: [what, evidence-1, notes]
- id: time-lock
  call: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  data: "0x3b3d5b88cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd000000000000000000000000000000000000000000000000000000000000001b936974abcd9e6fc313181181cb38263322213e11ea9778bc1e0c0704be77e7e315455a4db611ec5663a39e95964caecb7d5a1be601c5134b447a56c8eaaf6085000000000000000000000000000000000000000000000000000000000000001ce87554fb4d76c45eb4df7e2870b26eff9d767be71cf973b0ba3674438f8580402ce48e25ee3475372252a985f0f3fb34e507f96e9796a33e4d97c38917e80f1f"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x8fe2f09f3684284e15822285d444c13d2cb99210": {"stateDiff": {"0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c5": "0xabababababababababababababababababababababababababababababababab", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c6": "0x00000000000000005f65f7b609678448494de4c87521cdf6cef1e9326b2a8f65", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c7": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c8": "0x000000000000000000000000000000000000000000000000000000006b333c63", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c9": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x39e5a8ef4f789ba6b49324d069a53086b58cec9fce75ba53724f509beeadfaeb": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x62e0e5353a761a1ee8079326312d6d074469be783ea0793b129ecff83868bc17": "0x0000000000000000000000000000000000000000000000000000000000000001"}}, "0x5f65f7b609678448494de4c87521cdf6cef1e932": {"stateDiff": {"0x3f2b70310e75ea7f9b5112b1617d6b8246284588cdad602d32851ec6b3a55b44": "0x000000000000000000000000babababababababababababababababababababa"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "an hour after the request the same call does nothing: a time lock runs first"
  for: [notes]
- id: fork-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/85f20ca8e1c6e74912bbe23ba77b6a2b9801b20a/custody-vaults/README.md"
  says: "the record of this deployer's custodians and of the fork runs, all sent by a stranger"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: sweeper-custodian
  call: "0x5f65f7b609678448494de4c87521cdf6cef1e932"
  fn: "custodian()(address)"
  is: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  says: "the sweeper names this contract as its custodian"
  for: [what, justification, evidence-2, notes]
- id: confirm-others
  call: "0x5f65f7b609678448494de4c87521cdf6cef1e932"
  data: "0x6b2a8f651111111111111111111111111111111111111111111111111111111111111111"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "unauthorized"
  says: "the sweeper refuses that confirmation from any other account"
  for: [what, justification, notes]
- id: confirm-custodian
  call: "0x5f65f7b609678448494de4c87521cdf6cef1e932"
  data: "0x6b2a8f651111111111111111111111111111111111111111111111111111111111111111"
  from: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  reverts_with: "no such lockId"
  says: "it accepts this custodian's call and only misses the request"
  for: [what, justification, notes]
- id: spend-others
  call: "0x5f65f7b609678448494de4c87521cdf6cef1e932"
  data: "0xfa558b71000000000000000000000000056fd409e1d7a124bd7017459dfea2f387b6d5cd000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "unauthorized"
  says: "an account that is not authorized cannot send tokens out"
  for: [what, evidence-1, notes]
- id: spend-granted
  call: "0x5f65f7b609678448494de4c87521cdf6cef1e932"
  data: "0xfa558b71000000000000000000000000056fd409e1d7a124bd7017459dfea2f387b6d5cd000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x5f65f7b609678448494de4c87521cdf6cef1e932": {"stateDiff": {"0x77468996d19e0125117ef815b1f26c9be03907698e036a61b22eb60eaead74e9": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "with the grant written to storage, the same account can send the sweeper's tokens to itself"
  for: [what, evidence-1, justification, notes]
- id: change-custodian
  call: "0x5f65f7b609678448494de4c87521cdf6cef1e932"
  data: "0x3a8343ee1111111111111111111111111111111111111111111111111111111111111111"
  from: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  reverts_with: "no such lockId"
  says: "it accepts a change of custodian from this custodian only, and here misses the request"
  for: [justification, action, notes]
- id: sweeper-gusd
  call: "0x056fd409e1d7a124bd7017459dfea2f387b6d5cd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5f65f7b609678448494de4c87521cdf6cef1e932"]
  is: "126400728"
  says: "the sweeper holds 1,264,007 GUSD"
  for: [what, evidence-2, whose, notes]
- id: sweeper-xaut
  call: "0x68749665ff8d2d112fa859aa293f07a622782f38"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5f65f7b609678448494de4c87521cdf6cef1e932"]
  is: "219181523"
  says: "it holds 219.18 XAUt"
  for: [what, evidence-2, whose, notes]
- id: sweeper-crv
  call: "0xd533a949740bb3306d119cc777fa900ba034cd52"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5f65f7b609678448494de4c87521cdf6cef1e932"]
  is: "2828665246950418104154486"
  says: "it holds 2,828,665 CRV"
  for: [what, evidence-2, whose, notes]
- id: deployer
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000004c2f150fc90fed3d8281114c2349f1906cde5346000000000000000000000000000000000000000000000000000000000000006a00000000000000000000000000000000000000000000000000000000000003d0"
  override: {"0x000000000000000000000000000000000000c0de": {"code": "0x5f5b8060051b602001361115610083578060051b6020013580610100116100435761d89460f01b5f3560501b175f52608260f81b8160e81b1760165250601961005a565b61d69460f01b5f3560501b175f5260f81b60165260175b5f2073ffffffffffffffffffffffffffffffffffffffff168160051b6101000152600101610001565b60051b610100f3"}}
  is: "0x000000000000000000000000056fd409e1d7a124bd7017459dfea2f387b6d5cd0000000000000000000000008fe2f09f3684284e15822285d444c13d2cb99210"
  says: "two contracts 0x4c2f150f created: the Gemini dollar and this custodian"
  for: [project, notes]
- id: gusd-name
  call: "0x056fd409e1d7a124bd7017459dfea2f387b6d5cd"
  fn: "name()(string)"
  is: "Gemini dollar"
  says: "that token is the Gemini dollar"
  for: [project, notes]
- id: not-a-proxy
  storage: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [notes]
- id: no-upgrade-to
  selector: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [notes]
- id: no-upgrade-call
  selector: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [notes]
- id: no-owner
  selector: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  fn: "owner()"
  absent: true
  says: "it has no owner function"
  for: [notes]
- id: no-delegatecall
  bytecode: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  has: "5af4"
  absent: true
  says: "it never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [notes]
- id: signers-act
  tx: "0xd5480776e05fba3f0bf338471bee1f5a4f1d391ad1dc8c1965d1085a83e5604d"
  to: "0x8fe2f09f3684284e15822285d444c13d2cb99210"
  ok: true
  says: "the last completeUnlock, which needs two of the signers, went through in block 19,143,069"
  for: [action, justification, notes]
sources:
- who: "parithosh:01a25a43-beea (Claude)"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-635c7e2d-signer-quorum
---

## What happens

This custodian decides which accounts may spend from Gemini's sweeper, which collects deposits and pays withdrawals. It obeys two ECDSA signatures from three fixed signers. A quantum attacker who forges two keys authorizes an account of its own and takes what the sweeper holds.

## Evidence

- In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/85f20ca8e1c6e74912bbe23ba77b6a2b9801b20a/custody-vaults/README.md), a stranger with two forged signatures was authorized after 24 hours and took all of the sweeper's GUSD, XAUt and CRV.
- [The sweeper](https://etherscan.io/address/0x5f65f7b609678448494de4c87521cdf6cef1e932) names this custodian. It held $2.5 million of priced tokens and 1,264,007 GUSD, and runs in thousands of transactions a month.

## Reviewer notes

### Mechanism

requestUnlock (0xa706a2e2) is open to anyone who stakes 1 ETH; completeUnlock (0x3b3d5b88) checks no sender, recovers two signatures with ecrecover, requires two different members of signerSet, waits for the time lock and calls the target. signerSet is written only at deployment. The time lock is one hour for the account 0xd24400ae and 24 hours for others.

The sweeper's requestAddAuth (0x3f53c36c) is open to anyone and its confirmation (0x6b2a8f65) takes only this custodian's call. An authorized account can send out all ETH and tokens of the sweeper, sweep every deposit address and make any call as the sweeper. Its source on Etherscan is someone's reconstruction (function names marked as unrecovered), so the checks run the bytecode.

The target can get another custodian by confirmCustodianChange, which takes this custodian's call, so the same signers can vote for one before anyone can forge a key: MEDIUM, as the census rated contract-635c7e2d-signer-quorum (#6288, 10:22). Gemini's authorized accounts can also move the money at any time.

### Checks

- eth_getCode at block 26,734,000: 3,490 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,734,000: no answer
- Sourcify and Etherscan for 0x8fe2f09f3684284e15822285d444c13d2cb99210: not verified
- value at block 26,734,000: 0.00 ETH + 0 priced tokens = $0
- activity (txs_90d=5, last=2026-12-16) given by the caller
- Value: the sweeper's tokens of `tools/tokens.json`, $2,544,038; it holds no ETH. GUSD and about 40 other tokens are left out, and so is what later deposits bring.
- What a signer's move to real code does: no new account can be authorized and none removed, and the accounts already authorized keep working. Gemini's own migration, nobody else loses: no notice filed.

### Questions

- How much of what the sweeper holds belongs to customers? `whose` stays empty, as on contract-635c7e2d-signer-quorum.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26734000.
- 2026-12-29: found from the deployer of contract-9f42a800 (#6288).
- 2026-12-29: checks for no owner and no upgrade and one for the party that makes the fix.
