---
id: contract-2d84c094-signer-quorum
format: 2
title: "Two forged keys mint any amount of Gemini's wrapped Filecoin"
status: confirmed
severity: "MEDIUM"
justification: "Two of three forged keys mint without limit; the signers can hand the token's issue to a new custodian first."
category: "quantum-exposure"
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26734000
contract:
  address: "0x2d84c0942bd6016e58ab3dcfa4c211cfcc2bc1f1"
  name:
  project: gemini
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2d84c0942bd6016e58ab3dcfa4c211cfcc2bc1f1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 0
  last:
impact: "funds-loss"
action: "Give the token's code a custodian that checks post-quantum signatures, by the signed custodian change."
evidence_level: "executed"
checks:
- id: signer-1
  call: "0x2d84c0942bd6016e58ab3dcfa4c211cfcc2bc1f1"
  fn: "signerSet(address)(bool)"
  args: ["0xa94488c17686cefc08c1de70a4aeb6a2301599d9"]
  is: True
  says: "signer 1 of three"
  for: [what, justification, notes]
- id: signer-2
  call: "0x2d84c0942bd6016e58ab3dcfa4c211cfcc2bc1f1"
  fn: "signerSet(address)(bool)"
  args: ["0x3af7a2ff52c6e2388bac918b3776b82c99b5f268"]
  is: True
  says: "signer 2 of three"
  for: [what, justification, notes]
- id: signer-3
  call: "0x2d84c0942bd6016e58ab3dcfa4c211cfcc2bc1f1"
  fn: "signerSet(address)(bool)"
  args: ["0x6ff0408efc41b2250c9e9ff820b9fac593f50191"]
  is: True
  says: "signer 3 of three"
  for: [what, justification, notes]
- id: two-signers
  call: "0x2d84c0942bd6016e58ab3dcfa4c211cfcc2bc1f1"
  data: "0x3b3d5b88cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd000000000000000000000000000000000000000000000000000000000000001b936974abcd9e6fc313181181cb38263322213e11ea9778bc1e0c0704be77e7e315455a4db611ec5663a39e95964caecb7d5a1be601c5134b447a56c8eaaf6085000000000000000000000000000000000000000000000000000000000000001ce87554fb4d76c45eb4df7e2870b26eff9d767be71cf973b0ba3674438f8580402ce48e25ee3475372252a985f0f3fb34e507f96e9796a33e4d97c38917e80f1f"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x2d84c0942bd6016e58ab3dcfa4c211cfcc2bc1f1": {"stateDiff": {"0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c5": "0xabababababababababababababababababababababababababababababababab", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c6": "0x0000000000000000a1b53fe22c161992eeaafaa392843390a5bc1c388cbf4145", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c7": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c8": "0x000000000000000000000000000000000000000000000000000000006553f100", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c9": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x39e5a8ef4f789ba6b49324d069a53086b58cec9fce75ba53724f509beeadfaeb": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x62e0e5353a761a1ee8079326312d6d074469be783ea0793b129ecff83868bc17": "0x0000000000000000000000000000000000000000000000000000000000000001"}}, "0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2": {"stateDiff": {"0x1c11a7f5202ce448e5d43b6b6d6bd678c65f105890c132effaf4b01e899ceec2": "0x000000000000000000000000babababababababababababababababababababa", "0x1c11a7f5202ce448e5d43b6b6d6bd678c65f105890c132effaf4b01e899ceec3": "0x00000000000000000000000000000000000000000000d3c21bcecceda1000000", "0x1c11a7f5202ce448e5d43b6b6d6bd678c65f105890c132effaf4b01e899ceec4": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a run with two test keys in the signers' place: a stranger's call completes a request that mints 1,000,000 eFIL to an address it chose"
  for: [what, evidence-1, justification, notes]
- id: one-signer
  call: "0x2d84c0942bd6016e58ab3dcfa4c211cfcc2bc1f1"
  data: "0x3b3d5b88cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd000000000000000000000000000000000000000000000000000000000000001b936974abcd9e6fc313181181cb38263322213e11ea9778bc1e0c0704be77e7e315455a4db611ec5663a39e95964caecb7d5a1be601c5134b447a56c8eaaf6085000000000000000000000000000000000000000000000000000000000000001ce87554fb4d76c45eb4df7e2870b26eff9d767be71cf973b0ba3674438f8580402ce48e25ee3475372252a985f0f3fb34e507f96e9796a33e4d97c38917e80f1f"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x2d84c0942bd6016e58ab3dcfa4c211cfcc2bc1f1": {"stateDiff": {"0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c5": "0xabababababababababababababababababababababababababababababababab", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c6": "0x0000000000000000a1b53fe22c161992eeaafaa392843390a5bc1c388cbf4145", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c7": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c8": "0x000000000000000000000000000000000000000000000000000000006553f100", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c9": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x39e5a8ef4f789ba6b49324d069a53086b58cec9fce75ba53724f509beeadfaeb": "0x0000000000000000000000000000000000000000000000000000000000000001"}}, "0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2": {"stateDiff": {"0x1c11a7f5202ce448e5d43b6b6d6bd678c65f105890c132effaf4b01e899ceec2": "0x000000000000000000000000babababababababababababababababababababa", "0x1c11a7f5202ce448e5d43b6b6d6bd678c65f105890c132effaf4b01e899ceec3": "0x00000000000000000000000000000000000000000000d3c21bcecceda1000000", "0x1c11a7f5202ce448e5d43b6b6d6bd678c65f105890c132effaf4b01e899ceec4": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  reverts: True
  says: "with only one of the two keys in the list, the same call is refused"
  for: [what, evidence-1, notes]
- id: time-lock
  call: "0x2d84c0942bd6016e58ab3dcfa4c211cfcc2bc1f1"
  data: "0x3b3d5b88cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd000000000000000000000000000000000000000000000000000000000000001b936974abcd9e6fc313181181cb38263322213e11ea9778bc1e0c0704be77e7e315455a4db611ec5663a39e95964caecb7d5a1be601c5134b447a56c8eaaf6085000000000000000000000000000000000000000000000000000000000000001ce87554fb4d76c45eb4df7e2870b26eff9d767be71cf973b0ba3674438f8580402ce48e25ee3475372252a985f0f3fb34e507f96e9796a33e4d97c38917e80f1f"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x2d84c0942bd6016e58ab3dcfa4c211cfcc2bc1f1": {"stateDiff": {"0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c5": "0xabababababababababababababababababababababababababababababababab", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c6": "0x0000000000000000a1b53fe22c161992eeaafaa392843390a5bc1c388cbf4145", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c7": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c8": "0x000000000000000000000000000000000000000000000000000000006b333c63", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c9": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x39e5a8ef4f789ba6b49324d069a53086b58cec9fce75ba53724f509beeadfaeb": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x62e0e5353a761a1ee8079326312d6d074469be783ea0793b129ecff83868bc17": "0x0000000000000000000000000000000000000000000000000000000000000001"}}, "0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2": {"stateDiff": {"0x1c11a7f5202ce448e5d43b6b6d6bd678c65f105890c132effaf4b01e899ceec2": "0x000000000000000000000000babababababababababababababababababababa", "0x1c11a7f5202ce448e5d43b6b6d6bd678c65f105890c132effaf4b01e899ceec3": "0x00000000000000000000000000000000000000000000d3c21bcecceda1000000", "0x1c11a7f5202ce448e5d43b6b6d6bd678c65f105890c132effaf4b01e899ceec4": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "an hour after the request the same call does nothing: a time lock runs first"
  for: [notes]
- id: fork-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/85f20ca8e1c6e74912bbe23ba77b6a2b9801b20a/custody-vaults/README.md"
  says: "the record of this deployer's custodians and of the fork runs, all sent by a stranger"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: limiter-custodian
  call: "0xa1b53fe22c161992eeaafaa392843390a5bc1c38"
  fn: "custodian()(address)"
  is: "0x2d84c0942bd6016e58ab3dcfa4c211cfcc2bc1f1"
  says: "the token's print limiter names this contract as its custodian"
  for: [what, justification, evidence-2, notes]
- id: impl-custodian
  call: "0xd5f1c79d6bcc8a882f4ddfcc6ba8f396791bc7a2"
  fn: "custodian()(address)"
  is: "0xa1b53fe22c161992eeaafaa392843390a5bc1c38"
  says: "and the token's code takes orders from the print limiter"
  for: [what, justification, notes]
- id: print
  source: "0xa1b53fe22c161992eeaafaa392843390a5bc1c38"
  file: "./contracts/PrintLimiter.sol"
  line: 188
  has: "function confirmPrintProxy(bytes32 _lockId) external onlyCustodian {"
  says: "the limiter passes a print on when its custodian calls"
  for: [what, justification, notes]
- id: change-custodian
  source: "0xa1b53fe22c161992eeaafaa392843390a5bc1c38"
  file: "./contracts/PrintLimiter.sol"
  line: 205
  has: "function confirmCustodianChangeProxy(bytes32 _lockId) external onlyCustodian {"
  says: "its custodian can also confirm another custodian for the token's code"
  for: [justification, action, notes]
- id: token-name
  call: "0x4b7ee45f30767f36f06f79b32bf1fca6f726deda"
  fn: "name()(string)"
  is: "Ethereum Wrapped Filecoin"
  says: "the token is Ethereum Wrapped Filecoin (eFIL)"
  for: [what, project, notes]
- id: supply
  call: "0x4b7ee45f30767f36f06f79b32bf1fca6f726deda"
  fn: "totalSupply()(uint256)"
  is: "18725660960286084080940"
  says: "18,725.66 eFIL are outstanding"
  for: [evidence-2, notes]
- id: deployer
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000004c2f150fc90fed3d8281114c2349f1906cde5346000000000000000000000000000000000000000000000000000000000000006a000000000000000000000000000000000000000000000000000000000000132b"
  override: {"0x000000000000000000000000000000000000c0de": {"code": "0x5f5b8060051b602001361115610083578060051b6020013580610100116100435761d89460f01b5f3560501b175f52608260f81b8160e81b1760165250601961005a565b61d69460f01b5f3560501b175f5260f81b60165260175b5f2073ffffffffffffffffffffffffffffffffffffffff168160051b6101000152600101610001565b60051b610100f3"}}
  is: "0x000000000000000000000000056fd409e1d7a124bd7017459dfea2f387b6d5cd0000000000000000000000002d84c0942bd6016e58ab3dcfa4c211cfcc2bc1f1"
  says: "two contracts 0x4c2f150f created: the Gemini dollar and this custodian"
  for: [project, notes]
- id: gusd-name
  call: "0x056fd409e1d7a124bd7017459dfea2f387b6d5cd"
  fn: "name()(string)"
  is: "Gemini dollar"
  says: "that token is the Gemini dollar"
  for: [project, notes]
sources:
- who: "parithosh:01a25a43-beea (Claude)"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: two of three fixed signers confirm an eFIL print after a time lock, and the limiter's confirmCustodianChangeProxy lets them hand the token's code to a new custodian first: MEDIUM."
  claims: "ad94757a125ba10863da446032817c1c53d1556ac1ef595884cc85690e1c834c"
related:
- contract-b036b9d2-signer-quorum
---

## What happens

This custodian confirms new issues of Gemini's wrapped Filecoin token, eFIL. It obeys two ECDSA signatures from three fixed signers. A quantum attacker who forges two of those keys mints any amount to itself, and every holder's tokens lose their backing.

## Evidence

- In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/85f20ca8e1c6e74912bbe23ba77b6a2b9801b20a/custody-vaults/README.md), a stranger with two forged signatures minted 1,000,000 eFIL to itself after 24 hours.
- [The print limiter](https://etherscan.io/address/0xa1b53fe22c161992eeaafaa392843390a5bc1c38#code) prints when this custodian calls. 18,725.66 eFIL are outstanding.

## Reviewer notes

### Mechanism

requestUnlock (0xa706a2e2) is open to anyone who stakes 1 ETH; completeUnlock (0x3b3d5b88) checks no sender, recovers two signatures with ecrecover, requires two different members of signerSet, waits for the time lock and calls the target. signerSet is written only at deployment. The time lock is one hour for the account 0xd24400ae and 24 hours for others.

Anyone may request a print on the token's code; confirmPrint takes only the print limiter's call, and the limiter's confirmPrintProxy only this custodian's. The supply ceiling doesn't apply on this path.

The limiter itself can't get another custodian, but confirmCustodianChangeProxy hands the token's code to a new one. The same signers can vote for that before anyone can forge a key: a function the code names moves the token to a new custodian, so MEDIUM, on the footing the census gave contract-635c7e2d-signer-quorum (#6288, 11:29).

### Checks

- eth_getCode at block 26,734,000: 5,520 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,734,000: no answer
- Sourcify and Etherscan for 0x2d84c0942bd6016e58ab3dcfa4c211cfcc2bc1f1: not verified
- value at block 26,734,000: 0.00 ETH + 0 priced tokens = $0
- activity (txs_90d=0, last=None) given by the caller
- Value: this contract holds nothing. The token's supply has no price in `tools/tokens.json`, so no market cap is given.
- It is also the custodian of a second sweeper (0x3ea1e96f) and a vault (0x8d6f396d); both hold none of the tokens checked in the record.
- What a signer's move to real code does: no print or ceiling raise can be confirmed any more; holders keep every function. Nobody else loses, so no notice is filed.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26734000.
- 2026-12-29: found from the deployer of contract-9f42a800 (#6288).
