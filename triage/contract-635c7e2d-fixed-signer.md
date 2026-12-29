---
id: contract-635c7e2d-fixed-signer
format: 2
title: "Vault payouts stop if two of their custodian's three signers take real code"
status: candidate
severity: "HIGH"
justification: "Anyone sends the signers' signatures and can't make them vouch; only the signers' own vote can name a new custodian."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-12-29
block: 26734000
contract:
  address: '0x635c7e2de558a04a33525a9489045a7245281db7'
  code: decompiled
  code_url: code/0x1c3e9d6e5a7b00ae0729530d0198a5afb379ba7d871743db6015e49e76838a2c.sol
  copies: 3
  family: 42cce71fab3deffda1c9446981d7a261
  upgradeable: 'no'
value:
  usd: 596137037
  basis: "escrow"
activity:
  txs_90d: 1656
impact: funds-locked
unfixed: third-party
action: "Have the signers confirm a custodian with replaceable signers before a second signer's account takes real code."
evidence_level: executed
checks:
- id: sig1
  bytecode: '0x635c7e2de558a04a33525a9489045a7245281db7'
  has: 696e76616c69642073696731
  says: the first signature must recover a listed signer ('invalid sig1')
  for:
  - evidence-2
  - justification
  - what
- id: sig2
  bytecode: '0x635c7e2de558a04a33525a9489045a7245281db7'
  has: 696e76616c69642073696732
  says: the second signature must recover a listed signer ('invalid sig2')
  for:
  - evidence-2
  - justification
  - what
- id: dup
  bytecode: '0x635c7e2de558a04a33525a9489045a7245281db7'
  has: 6475706c696361746520736967
  says: the two signers must differ ('duplicate sig')
  for:
  - evidence-2
  - justification
  - what
- id: tx
  tx: '0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a'
  to: '0x635c7e2de558a04a33525a9489045a7245281db7'
  ok: true
  says: the replayed unlock calls this vault directly and succeeded
  for:
  - evidence-1
- id: replay-8151
  replay: '0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a'
  run: eip8151
  ok: true
  says: the unlock passes under EIP-8151 when nobody migrates
  for:
  - evidence-1
  - what
- id: replay-code
  replay: '0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a'
  run: eip8151_signer_code
  ok: false
  says: it reverts once signer 0xcf81afeb… has real code
  for:
  - evidence-1
  - justification
  - what
- id: replay-deleg
  replay: '0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a'
  run: eip8151_signer_delegated
  ok: true
  says: it passes when that signer has only an EIP-7702 delegation
  for:
  - evidence-1
  - justification
  - what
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
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related:
- contract-635c7e2d-signer-quorum
---

## What happens

This custodian releases the ETH of 4,570 vaults on two ECDSA signatures from three fixed signers; anyone may send them. If two signers' accounts take real code, no vault can pay out: the sender can't make them vouch. The signers can name a new custodian, but only by the same signatures.

## Evidence

- [An unlock](https://etherscan.io/tx/0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a) passes under EIP-8151 and reverts when one of its signers has real code.
- [The largest vault](https://etherscan.io/address/0xafcd96e580138cfa2332c632e66308eacd45c5da) held 275,262.90 ETH and the twelve largest 376,827.31. The vaults pay out only when this contract calls.

## Reviewer notes

### Mechanism

Unverified runtime (5,715 bytes), read and run. completeUnlock (0x3b3d5b88) recovers two signatures with ecrecover and all remaining gas, requires two different members of signerSet (slot 1; 'invalid sig1', 'invalid sig2', 'duplicate sig'), waits for the time lock and calls the vault. It checks no sender (`two-signers`). Nothing writes signerSet.

The vaults are small clones that ask 0xd934830d for their custodian and pay out only on its call. That contract changes the custodian with confirmCustodianChange, open to the present custodian only, so a change needs two signatures of the same three keys. The record's last run does it.

Rated HIGH (protocol-change rubric): if nobody acts, others' funds lock, and an update prevents it. The signers' vote for a new custodian is an upgrade, which counts even when only the same signers can vote for it (R4, the owner, 2026-12-25; as contract-c0385863). Amended text: the sender can't make a signer's code vouch: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,734,000; 3 addresses run this code.
- Vaults: 743 clones of 0xe0744ac9 and 3,827 of 0xaa1c1b3b. They hold about 386,596 ETH by Xatu's balance history; only the twelve largest are counted in the value, at $1,581.99.
- Ruled out: a fixed gas amount: both recoveries forward all remaining gas.
- Ruled out: another exit: a vault refuses a payout call from any other account (`vault-refuses-others`).

### Questions

- Whose ETH do the vaults hold? The chain shows payouts to about a dozen accounts, one of which has since paid thousands of others. That fits a platform holding its customers' money, and it doesn't show it. `whose` stays empty until the census or the team answers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: INFORMATIONAL to HIGH and back from `fixed/` (#6288). The open question is answered: 4,570 vaults trust this contract as their custodian. The old card said only the primary account sends an unlock; any account can. Read again at block 26,734,000, without its old reviews.
