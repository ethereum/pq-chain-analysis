---
id: contract-b036b9d2-signer-quorum
format: 2
title: "Two forged keys replace the code of Gemini's wrapped Filecoin token"
status: confirmed
severity: "MEDIUM"
justification: "Two of six forged keys install any token code; the signers can hand the token to a new custodian first."
category: "quantum-exposure"
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26734000
contract:
  address: "0xb036b9d22173e39b59d564484415b33c250e6591"
  name:
  project: gemini
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb036b9d22173e39b59d564484415b33c250e6591#code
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
action: "Give the token's proxy and store a custodian that checks post-quantum signatures, by the signed custodian change."
evidence_level: "executed"
checks:
- id: signer-1
  call: "0xb036b9d22173e39b59d564484415b33c250e6591"
  fn: "signerSet(address)(bool)"
  args: ["0xd7c14ebd217ce757041dab619a99d740cda02dc5"]
  is: True
  says: "signer 1 of six"
  for: [what, justification, notes]
- id: signer-2
  call: "0xb036b9d22173e39b59d564484415b33c250e6591"
  fn: "signerSet(address)(bool)"
  args: ["0x35d13b3e90ea179cf572945e36aab8b5443bfc69"]
  is: True
  says: "signer 2 of six"
  for: [what, justification, notes]
- id: signer-3
  call: "0xb036b9d22173e39b59d564484415b33c250e6591"
  fn: "signerSet(address)(bool)"
  args: ["0xcf269986da781407b0eeeac3ea79ac1c9d857d38"]
  is: True
  says: "signer 3 of six"
  for: [what, justification, notes]
- id: signer-4
  call: "0xb036b9d22173e39b59d564484415b33c250e6591"
  fn: "signerSet(address)(bool)"
  args: ["0x3dfa83b9cb39d88c6dace9744d0f709532082296"]
  is: True
  says: "signer 4 of six"
  for: [what, justification, notes]
- id: signer-5
  call: "0xb036b9d22173e39b59d564484415b33c250e6591"
  fn: "signerSet(address)(bool)"
  args: ["0xec426164c0a2f89fa70942ca2499decff306ac5a"]
  is: True
  says: "signer 5 of six"
  for: [what, justification, notes]
- id: signer-6
  call: "0xb036b9d22173e39b59d564484415b33c250e6591"
  fn: "signerSet(address)(bool)"
  args: ["0xf43c8e5ca6072505e4cc8f74228e4d37740d2221"]
  is: True
  says: "signer 6 of six"
  for: [what, justification, notes]
- id: two-signers
  call: "0xb036b9d22173e39b59d564484415b33c250e6591"
  data: "0x3b3d5b88cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd000000000000000000000000000000000000000000000000000000000000001b936974abcd9e6fc313181181cb38263322213e11ea9778bc1e0c0704be77e7e315455a4db611ec5663a39e95964caecb7d5a1be601c5134b447a56c8eaaf6085000000000000000000000000000000000000000000000000000000000000001ce87554fb4d76c45eb4df7e2870b26eff9d767be71cf973b0ba3674438f8580402ce48e25ee3475372252a985f0f3fb34e507f96e9796a33e4d97c38917e80f1f"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0xb036b9d22173e39b59d564484415b33c250e6591": {"stateDiff": {"0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c5": "0xabababababababababababababababababababababababababababababababab", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c6": "0x00000000000000004b7ee45f30767f36f06f79b32bf1fca6f726deda8181b029", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c7": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c8": "0x000000000000000000000000000000000000000000000000000000006553f100", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c9": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x39e5a8ef4f789ba6b49324d069a53086b58cec9fce75ba53724f509beeadfaeb": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x62e0e5353a761a1ee8079326312d6d074469be783ea0793b129ecff83868bc17": "0x0000000000000000000000000000000000000000000000000000000000000001"}}, "0x4b7ee45f30767f36f06f79b32bf1fca6f726deda": {"stateDiff": {"0x3f2b70310e75ea7f9b5112b1617d6b8246284588cdad602d32851ec6b3a55b44": "0x000000000000000000000000babababababababababababababababababababa"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a run with two test keys in the signers' place: a stranger's call completes a request that gives the token new code"
  for: [what, evidence-1, justification, notes]
- id: one-signer
  call: "0xb036b9d22173e39b59d564484415b33c250e6591"
  data: "0x3b3d5b88cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd000000000000000000000000000000000000000000000000000000000000001b936974abcd9e6fc313181181cb38263322213e11ea9778bc1e0c0704be77e7e315455a4db611ec5663a39e95964caecb7d5a1be601c5134b447a56c8eaaf6085000000000000000000000000000000000000000000000000000000000000001ce87554fb4d76c45eb4df7e2870b26eff9d767be71cf973b0ba3674438f8580402ce48e25ee3475372252a985f0f3fb34e507f96e9796a33e4d97c38917e80f1f"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0xb036b9d22173e39b59d564484415b33c250e6591": {"stateDiff": {"0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c5": "0xabababababababababababababababababababababababababababababababab", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c6": "0x00000000000000004b7ee45f30767f36f06f79b32bf1fca6f726deda8181b029", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c7": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c8": "0x000000000000000000000000000000000000000000000000000000006553f100", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c9": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x39e5a8ef4f789ba6b49324d069a53086b58cec9fce75ba53724f509beeadfaeb": "0x0000000000000000000000000000000000000000000000000000000000000001"}}, "0x4b7ee45f30767f36f06f79b32bf1fca6f726deda": {"stateDiff": {"0x3f2b70310e75ea7f9b5112b1617d6b8246284588cdad602d32851ec6b3a55b44": "0x000000000000000000000000babababababababababababababababababababa"}}}
  reverts: True
  says: "with only one of the two keys in the list, the same call is refused"
  for: [what, evidence-1, notes]
- id: time-lock
  call: "0xb036b9d22173e39b59d564484415b33c250e6591"
  data: "0x3b3d5b88cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd000000000000000000000000000000000000000000000000000000000000001b936974abcd9e6fc313181181cb38263322213e11ea9778bc1e0c0704be77e7e315455a4db611ec5663a39e95964caecb7d5a1be601c5134b447a56c8eaaf6085000000000000000000000000000000000000000000000000000000000000001ce87554fb4d76c45eb4df7e2870b26eff9d767be71cf973b0ba3674438f8580402ce48e25ee3475372252a985f0f3fb34e507f96e9796a33e4d97c38917e80f1f"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0xb036b9d22173e39b59d564484415b33c250e6591": {"stateDiff": {"0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c5": "0xabababababababababababababababababababababababababababababababab", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c6": "0x00000000000000004b7ee45f30767f36f06f79b32bf1fca6f726deda8181b029", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c7": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c8": "0x000000000000000000000000000000000000000000000000000000006b333c63", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c9": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x39e5a8ef4f789ba6b49324d069a53086b58cec9fce75ba53724f509beeadfaeb": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x62e0e5353a761a1ee8079326312d6d074469be783ea0793b129ecff83868bc17": "0x0000000000000000000000000000000000000000000000000000000000000001"}}, "0x4b7ee45f30767f36f06f79b32bf1fca6f726deda": {"stateDiff": {"0x3f2b70310e75ea7f9b5112b1617d6b8246284588cdad602d32851ec6b3a55b44": "0x000000000000000000000000babababababababababababababababababababa"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "an hour after the request the same call does nothing: a time lock runs first"
  for: [notes]
- id: fork-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/85f20ca8e1c6e74912bbe23ba77b6a2b9801b20a/custody-vaults/README.md"
  says: "the record of this deployer's custodians and of the fork runs, all sent by a stranger"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: proxy-custodian
  call: "0x4b7ee45f30767f36f06f79b32bf1fca6f726deda"
  fn: "custodian()(address)"
  is: "0xb036b9d22173e39b59d564484415b33c250e6591"
  says: "the token's proxy names this contract as its custodian"
  for: [what, justification, evidence-2, notes]
- id: store-custodian
  call: "0xa17254482b5d4abd55433ce4ecdff21932fcc6f2"
  fn: "custodian()(address)"
  is: "0xb036b9d22173e39b59d564484415b33c250e6591"
  says: "so does the store that keeps the balances"
  for: [what, justification, evidence-2, notes]
- id: impl-others
  source: "0x4b7ee45f30767f36f06f79b32bf1fca6f726deda"
  file: "./contracts/ERC20ImplUpgradeable.sol"
  line: 88
  has: "function confirmImplChange(bytes32 _lockId) external onlyCustodian {"
  says: "only the custodian can confirm new code"
  for: [what, justification, notes]
- id: change-custodian
  source: "0x4b7ee45f30767f36f06f79b32bf1fca6f726deda"
  file: "./contracts/CustodianUpgradeable.sol"
  line: 88
  has: "function confirmCustodianChange(bytes32 _lockId) external onlyCustodian {"
  says: "and only the custodian can confirm another custodian"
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
  data: "0x0000000000000000000000004c2f150fc90fed3d8281114c2349f1906cde5346000000000000000000000000000000000000000000000000000000000000006a000000000000000000000000000000000000000000000000000000000000132c"
  override: {"0x000000000000000000000000000000000000c0de": {"code": "0x5f5b8060051b602001361115610083578060051b6020013580610100116100435761d89460f01b5f3560501b175f52608260f81b8160e81b1760165250601961005a565b61d69460f01b5f3560501b175f5260f81b60165260175b5f2073ffffffffffffffffffffffffffffffffffffffff168160051b6101000152600101610001565b60051b610100f3"}}
  is: "0x000000000000000000000000056fd409e1d7a124bd7017459dfea2f387b6d5cd000000000000000000000000b036b9d22173e39b59d564484415b33c250e6591"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: two of six fixed signers confirm new eFIL code after a time lock, and confirmCustodianChange lets them give the proxy and store a new custodian first: MEDIUM."
  claims: "fa30ce5d85765e4d554b3f0d732d5f97056ff2a403e3ce0a7bac156f74bf4225"
related:
- contract-2d84c094-signer-quorum
---

## What happens

This custodian can replace the code behind Gemini's wrapped Filecoin token, eFIL. It obeys two ECDSA signatures from six fixed signers. A quantum attacker who forges two of those keys installs code of its own, which can mint tokens or move every holder's balance.

## Evidence

- In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/85f20ca8e1c6e74912bbe23ba77b6a2b9801b20a/custody-vaults/README.md), a stranger with two forged signatures replaced the token's code after seven days.
- [The token](https://etherscan.io/address/0x4b7ee45f30767f36f06f79b32bf1fca6f726deda#code) and its [store](https://etherscan.io/address/0xa17254482b5d4abd55433ce4ecdff21932fcc6f2#code) name this custodian. 18,725.66 eFIL are outstanding.

## Reviewer notes

### Mechanism

requestUnlock (0xa706a2e2) is open to anyone who stakes 1 ETH; completeUnlock (0x3b3d5b88) checks no sender, recovers two signatures with ecrecover, requires two different members of signerSet, waits for the time lock and calls the target. signerSet is written only at deployment. The time lock is two days for the account 0xd24400ae and seven days for others.

The proxy's requestImplChange is open to anyone, and confirmImplChange takes only this custodian's call. The store obeys whatever implementation it names, by the same kind of vote.

The target can get another custodian by confirmCustodianChange, which takes this custodian's call, so the same signers can vote for one before anyone can forge a key: a function the code names moves the token to a new custodian, so MEDIUM, on the footing the census gave contract-635c7e2d-signer-quorum (#6288, 11:29). It has never been used: no request was ever entered here.

### Checks

- eth_getCode at block 26,734,000: 5,520 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,734,000: no answer
- Sourcify and Etherscan for 0xb036b9d22173e39b59d564484415b33c250e6591: not verified
- value at block 26,734,000: 0.00 ETH + 0 priced tokens = $0
- activity (txs_90d=0, last=None) given by the caller
- Value: this contract holds nothing. The token's supply has no price in `tools/tokens.json`, so no market cap is given.
- What a signer's move to real code does: once fewer than two of the six sign with plain keys, the token's code and custodian are frozen; holders keep every function. Nobody loses, so no notice is filed.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26734000.
- 2026-12-29: found from the deployer of contract-9f42a800 (#6288).
