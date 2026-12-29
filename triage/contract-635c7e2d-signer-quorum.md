---
id: contract-635c7e2d-signer-quorum
format: 2
title: "Two forged keys pay out thousands of custody vaults"
status: candidate
severity: "MEDIUM"
justification: "Two of three forged keys pay out every vault; only the same signers can move the vaults to a new custodian first."
category: "quantum-exposure"
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26734000
contract:
  address: "0x635c7e2de558a04a33525a9489045a7245281db7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x635c7e2de558a04a33525a9489045a7245281db7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 596137037
  whose:
  basis: "escrow"
activity:
  txs_90d: 1656
  last:
impact: "funds-loss"
action: "Move the vaults to a custodian that checks post-quantum signatures, by the signed custodian change."
evidence_level: "executed"
checks:
- id: signer-1
  call: "0x635c7e2de558a04a33525a9489045a7245281db7"
  fn: "signerSet(address)(bool)"
  args: ["0x7f669bfc0e8e58d7725428974e5d96d1aee59969"]
  is: True
  says: "signer 1 of three"
  for: [what, justification, notes]
- id: signer-1-plain
  code: "0x7f669bfc0e8e58d7725428974e5d96d1aee59969"
  is: "empty"
  says: "it is an account with no code"
  for: [notes, action]
- id: signer-2
  call: "0x635c7e2de558a04a33525a9489045a7245281db7"
  fn: "signerSet(address)(bool)"
  args: ["0xcf81afebda49f2be906efe9fb79da324ec8bf713"]
  is: True
  says: "signer 2 of three"
  for: [what, justification, notes]
- id: signer-2-plain
  code: "0xcf81afebda49f2be906efe9fb79da324ec8bf713"
  is: "empty"
  says: "it is an account with no code"
  for: [notes, action]
- id: signer-3
  call: "0x635c7e2de558a04a33525a9489045a7245281db7"
  fn: "signerSet(address)(bool)"
  args: ["0x2bdb56ed15daa309036865f9972013ebe76c6c57"]
  is: True
  says: "signer 3 of three"
  for: [what, justification, notes]
- id: signer-3-plain
  code: "0x2bdb56ed15daa309036865f9972013ebe76c6c57"
  is: "empty"
  says: "it is an account with no code"
  for: [notes, action]
- id: two-signers
  call: "0x635c7e2de558a04a33525a9489045a7245281db7"
  data: "0x3b3d5b88cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd000000000000000000000000000000000000000000000000000000000000001b936974abcd9e6fc313181181cb38263322213e11ea9778bc1e0c0704be77e7e315455a4db611ec5663a39e95964caecb7d5a1be601c5134b447a56c8eaaf6085000000000000000000000000000000000000000000000000000000000000001ce87554fb4d76c45eb4df7e2870b26eff9d767be71cf973b0ba3674438f8580402ce48e25ee3475372252a985f0f3fb34e507f96e9796a33e4d97c38917e80f1f"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x635c7e2de558a04a33525a9489045a7245281db7": {"stateDiff": {"0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c5": "0xabababababababababababababababababababababababababababababababab", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c6": "0x0000000000000000c963eb5b4c9e1d9251d012373c3d430f066bcdec2c8ef841", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c7": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c8": "0x000000000000000000000000000000000000000000000000000000006553f100", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c9": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x39e5a8ef4f789ba6b49324d069a53086b58cec9fce75ba53724f509beeadfaeb": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x62e0e5353a761a1ee8079326312d6d074469be783ea0793b129ecff83868bc17": "0x0000000000000000000000000000000000000000000000000000000000000001"}}, "0xc963eb5b4c9e1d9251d012373c3d430f066bcdec": {"stateDiff": {"0xa6d4f2e094a3b761a1ab1e5a609af7264e19138e14d5f0130ab88fa60a8d6aa8": "0x000000000000000000000000babababababababababababababababababababa", "0xa6d4f2e094a3b761a1ab1e5a609af7264e19138e14d5f0130ab88fa60a8d6aa9": "0x000000000000000000000000000000000000000000000878678326eac9000000"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a run with two test keys in the signers' place: a stranger's call completes a request for 40,000 ETH from a vault"
  for: [what, evidence-1, justification, notes]
- id: one-signer
  call: "0x635c7e2de558a04a33525a9489045a7245281db7"
  data: "0x3b3d5b88cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd000000000000000000000000000000000000000000000000000000000000001b936974abcd9e6fc313181181cb38263322213e11ea9778bc1e0c0704be77e7e315455a4db611ec5663a39e95964caecb7d5a1be601c5134b447a56c8eaaf6085000000000000000000000000000000000000000000000000000000000000001ce87554fb4d76c45eb4df7e2870b26eff9d767be71cf973b0ba3674438f8580402ce48e25ee3475372252a985f0f3fb34e507f96e9796a33e4d97c38917e80f1f"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x635c7e2de558a04a33525a9489045a7245281db7": {"stateDiff": {"0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c5": "0xabababababababababababababababababababababababababababababababab", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c6": "0x0000000000000000c963eb5b4c9e1d9251d012373c3d430f066bcdec2c8ef841", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c7": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c8": "0x000000000000000000000000000000000000000000000000000000006553f100", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c9": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x39e5a8ef4f789ba6b49324d069a53086b58cec9fce75ba53724f509beeadfaeb": "0x0000000000000000000000000000000000000000000000000000000000000001"}}, "0xc963eb5b4c9e1d9251d012373c3d430f066bcdec": {"stateDiff": {"0xa6d4f2e094a3b761a1ab1e5a609af7264e19138e14d5f0130ab88fa60a8d6aa8": "0x000000000000000000000000babababababababababababababababababababa", "0xa6d4f2e094a3b761a1ab1e5a609af7264e19138e14d5f0130ab88fa60a8d6aa9": "0x000000000000000000000000000000000000000000000878678326eac9000000"}}}
  reverts: True
  says: "with only one of the two keys in the list, the same call is refused"
  for: [what, evidence-1, justification, notes]
- id: time-lock
  call: "0x635c7e2de558a04a33525a9489045a7245281db7"
  data: "0x3b3d5b88cdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcdcd000000000000000000000000000000000000000000000000000000000000001b936974abcd9e6fc313181181cb38263322213e11ea9778bc1e0c0704be77e7e315455a4db611ec5663a39e95964caecb7d5a1be601c5134b447a56c8eaaf6085000000000000000000000000000000000000000000000000000000000000001ce87554fb4d76c45eb4df7e2870b26eff9d767be71cf973b0ba3674438f8580402ce48e25ee3475372252a985f0f3fb34e507f96e9796a33e4d97c38917e80f1f"
  from: "0x9999999999999999999999999999999999999999"
  override: {"0x635c7e2de558a04a33525a9489045a7245281db7": {"stateDiff": {"0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c5": "0xabababababababababababababababababababababababababababababababab", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c6": "0x0000000000000000c963eb5b4c9e1d9251d012373c3d430f066bcdec2c8ef841", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c7": "0x00000000000000000000000000000000000000000000000000000000000f4240", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c8": "0x000000000000000000000000000000000000000000000000000000006b333c63", "0xda8cc538ff1c883bc53d1d3d8d5d4029fe6b488525932a7189b0e21b03e1f9c9": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x39e5a8ef4f789ba6b49324d069a53086b58cec9fce75ba53724f509beeadfaeb": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x62e0e5353a761a1ee8079326312d6d074469be783ea0793b129ecff83868bc17": "0x0000000000000000000000000000000000000000000000000000000000000001"}}, "0xc963eb5b4c9e1d9251d012373c3d430f066bcdec": {"stateDiff": {"0xa6d4f2e094a3b761a1ab1e5a609af7264e19138e14d5f0130ab88fa60a8d6aa8": "0x000000000000000000000000babababababababababababababababababababa", "0xa6d4f2e094a3b761a1ab1e5a609af7264e19138e14d5f0130ab88fa60a8d6aa9": "0x000000000000000000000000000000000000000000000878678326eac9000000"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "an hour after the request the same call pays nothing: a time lock runs first"
  for: [notes]
- id: fork-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b952bbdd684b8c66c7fef73a8d4d0eec157b8a23/custody-vaults/README.md"
  says: "the record of the vaults found and of the fork runs: request, time lock and payout, all sent by a stranger"
  for: [what, evidence-1, evidence-2, justification, notes]
- id: vaults-eth
  call: "0x635c7e2de558a04a33525a9489045a7245281db7"
  data: "0xafcd96e580138cfa2332c632e66308eacd45c5dac963eb5b4c9e1d9251d012373c3d430f066bcdecad10a0ec7a7fdd54b9d13fa8e2ee1d5f4e94627ad7c612e7b9ed0260b80ab1ab76d63d57390de46e2752ceb98e64a2423f79ab552d71fdbee72ef4a59247ae45052f5cee8cb599cc00b6f6295cb794f64399f61795d3e50096e236a6d31ab24470c99fd5f0b0d3ef9a0a8162abe874b126ee63319384c5f59635be1091e3c9bd6018f17dbe6db800862363e62629bf288c3aedae8ddb3eb678df9f7ccc18711f2f64838188fe84406b2461ddcebaa3152b91ecd9d3855475e57647f9e36fb748686e6887adf4768f"
  override: {"0x635c7e2de558a04a33525a9489045a7245281db7": {"code": "0x5f5f5b368110601057505f5260205ff35b803560601c632c8ef84160e01b5f525f5f60245f5f855af16058573d5f5f3e3d5f207f58aa9eeae3840b8f6ba722b20e188bad2fcd66ec41e2a110946d67d68949903414605c575b5f5ffd5b3182019150601401600256"}}
  is: "0x000000000000000000000000000000000000000000004fcbd9756d79b3bb2be7"
  says: "called as this custodian, a helper adds up the twelve largest vaults, stopping if one refuses its call: 376,827.31 ETH"
  for: [what, evidence-2, justification, whose, notes]
- id: largest-new
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xafcd96e580138cfa2332c632e66308eacd45c5da"]
  is: "275262896777899578613418"
  says: "the largest of them holds 275,262.90 ETH"
  for: [evidence-2, notes]
- id: vault-takes-custodian
  call: "0xafcd96e580138cfa2332c632e66308eacd45c5da"
  data: "0x2c8ef8411111111111111111111111111111111111111111111111111111111111111111"
  from: "0x635c7e2de558a04a33525a9489045a7245281db7"
  reverts_with: "no such lockId"
  says: "the vault accepts this contract's call and only misses the request"
  for: [what, evidence-2, justification, notes]
- id: vault-refuses-others
  call: "0xafcd96e580138cfa2332c632e66308eacd45c5da"
  data: "0x2c8ef8411111111111111111111111111111111111111111111111111111111111111111"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "unauthorized"
  says: "any other account is refused"
  for: [what, evidence-2, justification, notes]
- id: pointer
  call: "0xd934830d99c68d2f38b2cb4a0f255f463832b023"
  fn: "custodian()(address)"
  is: "0x635c7e2de558a04a33525a9489045a7245281db7"
  says: "the newer vaults ask this contract for their custodian, and it names this one"
  for: [what, justification, action, notes]
- id: pointer-change
  call: "0xd934830d99c68d2f38b2cb4a0f255f463832b023"
  data: "0x3a8343ee1111111111111111111111111111111111111111111111111111111111111111"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "unauthorized"
  says: "only the present custodian can confirm a change"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-635c7e2d-fixed-signer
- contract-9f42a800-signer-quorum
---

## What happens

This custodian releases the ETH of 4,570 vaults on two ECDSA signatures from three fixed signers. A quantum attacker who forges two of those keys needs nothing else: anyone may enter a request and complete it. The twelve largest vaults alone held 376,827 ETH.

## Evidence

- [The custodian](https://etherscan.io/address/0x635c7e2de558a04a33525a9489045a7245281db7#code) takes two of its three signers' signatures. In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/b952bbdd684b8c66c7fef73a8d4d0eec157b8a23/custody-vaults/README.md), a stranger with two forged ones took 275,000 ETH from one vault after three days.
- [The largest vault](https://etherscan.io/address/0xafcd96e580138cfa2332c632e66308eacd45c5da) held 275,262.90 ETH. The vaults pay out only when this contract calls.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and run. A vault takes a request to pay ETH, a token or an NFT from anyone, and pays only when its custodian calls. requestUnlock (0xa706a2e2) at the custodian is open to anyone who stakes 1 ETH, and completeUnlock (0x3b3d5b88) checks no sender: it recovers two signatures with ecrecover, requires two different members of signerSet, waits for a time lock (30 minutes for requests by the fixed account 0x4c2f150f, three days for others) and calls the vault. No function cancels a request. The signers' keys can be recovered from the signatures already on chain.

Rated MEDIUM (exposure rubric, step 3): the vaults ask 0xd934830d for their custodian, and that contract can name a new one when the present custodian confirms it. So the signers can move every vault to a custodian that checks post-quantum signatures, by their own vote, as the Sui bridge's committee can upgrade its bridge. It moved here from contract-9f42a800 in block 16,530,012. They have to do it before two keys can be forged: afterwards the forger can make the same change (the record's last run).

### Checks

- eth_getCode at block 26,734,000: 5,715 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,734,000: no answer
- Sourcify and Etherscan for 0x635c7e2de558a04a33525a9489045a7245281db7: not verified
- Value: only the ETH of the twelve largest vaults, at $1,581.99. All 4,570 vaults hold about 386,596 ETH by Xatu's balance history.

### Questions

- Whose ETH do the vaults hold? The chain shows payouts to about a dozen accounts, one of which has since paid thousands of others. That fits a platform holding its customers' money, and it doesn't show it. `whose` stays empty until the census or the team answers.
- Is the rating right when the only fix is the forgeable signers' own vote? I followed the Sui bridge's MEDIUM; its committee has more than ten members and this one three.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26734000.
- 2026-12-29: filed for #6288, while the value of contract-9f42a800-fixed-signer was corrected.
