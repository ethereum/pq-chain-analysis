---
id: multichainlayerzerotellerwithmultiassetsupport-d65d39c8-dvn-mint
format: 2
title: "Forged bridge messages could mint Elixir vault shares once unpaused"
status: confirmed
severity: MEDIUM
justification: "Paused today, but holders on Plume can't bridge back while it is, so it's rated as open; no verifier resists a CRQC."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"
  name: "MultiChainLayerZeroTellerWithMultiAssetSupport"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Keep the teller paused until a verifier checks post-quantum signatures, and give holders on Plume another way out."
evidence_level: executed
checks:
- id: "mint"
  source: "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"
  file: "src/base/Roles/CrossChain/MultiChainLayerZeroTellerWithMultiAssetSupport.sol"
  line: 73
  has: "vault.enter(address(0), ERC20(address(0)), 0, receiver, shareAmount);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"
  fn: "vault()(address)"
  is: "0x9fbc367b9bb966a2a537989817a088afcaffdc4c"
  says: "the vault whose shares it mints"
  for: [what]
- id: "paused"
  call: "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"
  fn: "isPaused()(bool)"
  is: true
  says: "the teller is paused"
  for: [what, evidence-2, justification, notes]
- id: "pause-rule"
  source: "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"
  file: "src/base/Roles/CrossChain/CrossChainTellerBase.sol"
  line: 128
  has: "if (isPaused) revert TellerWithMultiAssetSupport__Paused();"
  says: "a paused teller refuses every message"
  for: [what, notes]
- id: "unpause-rule"
  source: "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"
  file: "src/base/Roles/TellerWithMultiAssetSupport.sol"
  line: 142
  has: "function unpause() external requiresAuth {"
  says: "an authorized account may unpause it"
  for: [notes]
- id: "unpause-owner"
  call: "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"
  data: "0x3f4ba83a"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "0x"
  says: "its owner, the Safe, may unpause it in one call"
  for: [what, evidence-2, action, notes]
- id: "unpause-other"
  call: "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"
  data: "0x3f4ba83a"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "UNAUTHORIZED"
  says: "another account may not"
  for: [notes]
- id: "route-open"
  call: "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"
  fn: "selectorToChains(uint32)(bool,bool,address,uint64,uint64)"
  args: [30370]
  is: [true, true, "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15", 300000, 100000]
  says: "messages from Plume are let in once the teller is unpaused"
  for: [what, notes]
- id: "vault-lets-mint"
  call: "0x1320b933bfcaebf5c84a47a46d491d612653d807"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15", "0x9fbc367b9bb966a2a537989817a088afcaffdc4c", "0x39d6ba32"]
  is: true
  says: "the vault still lets this teller mint its shares"
  for: [what, notes]
- id: "plume"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/7b904f6aaee277908b88cce16d649222bf7f36c5/message-minters-below-10/plume-nelixir.md"
  says: "2,062.82 nELIXIR exist on Plume, and the teller there, the way back to Ethereum, is paused too"
  for: [justification, action, notes]
- id: "symbol"
  call: "0x9fbc367b9bb966a2a537989817a088afcaffdc4c"
  fn: "symbol()(string)"
  is: "nELIXIR"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x9fbc367b9bb966a2a537989817a088afcaffdc4c"
  fn: "totalSupply()(uint256)"
  is: 28781745654
  says: "the supply here is 28,781 nELIXIR"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"
  fn: "peers(uint32)(bytes32)"
  args: [30370]
  is: "0x000000000000000000000000d65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"
  says: "a sender is set for Plume, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15", 30370]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Plume counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d65d39c859c6754b3bc14f5c03c4a1ae80fc4c1500000000000000000000000000000000000000000000000000000000000076a2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Plume counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"]
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "this account may change the verifiers"
  for: [what, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d65d39c859c6754b3bc14f5c03c4a1ae80fc4c15000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a20000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d65d39c859c6754b3bc14f5c03c4a1ae80fc4c15000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076a20000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 6 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"
  fn: "owner()(address)"
  is: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f6487c7d7d29ed779818a080bcee8cf7670aeefb/message-minters-below-10/run-nelixir.txt"
  says: "the runs: refused as things stand; once the owner unpauses, minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f6487c7d7d29ed779818a080bcee8cf7670aeefb/message-minters-below-10/MintersBelow8.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0xa08a0dc480bd60d1d56c8eec6c722125eafea982"
  fn: "getOwners()(address[])"
  is: ["0xe57f85ddf8923ebf787d09e4d20968d266731199", "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3", "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4", "0x8583383122c98985d50a49ddb8dd1e550ac49631", "0x635123a42549896177612eaa6f8218f752b03783", "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"]
  says: "the owners of that Safe"
  for: [what, notes]
- id: "delegate-owner-1"
  code: "0xe57f85ddf8923ebf787d09e4d20968d266731199"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0x1d90a75791a1d3ce6cd56d4184f7a8f255f41ae3"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-3"
  code: "0xa2bf2ad8e8982992e7d558721e7e3177488b6ac4"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-4"
  code: "0x8583383122c98985d50a49ddb8dd1e550ac49631"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-5"
  code: "0x635123a42549896177612eaa6f8218f752b03783"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-6"
  code: "0xeb74798214b99fc36c065238cb4d8555c5fb3f89"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "redeem-pot"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9fbc367b9bb966a2a537989817a088afcaffdc4c"]
  is: 29986498260
  says: "the vault held 29,986 USDC"
  for: [notes]
- id: "redeem-solver"
  call: "0x1320b933bfcaebf5c84a47a46d491d612653d807"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x77fb098a1c28a5b50bfadb69ca1bee515a7fc974", "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15", "0x3e64ce99"]
  is: true
  says: "the contract that carries out requests may withdraw from the vault"
  for: [notes]
- id: "redeem-stranger"
  call: "0x1320b933bfcaebf5c84a47a46d491d612653d807"
  fn: "canCall(address,address,bytes4)(bool)"
  args: ["0x9999999999999999999999999999999999999999", "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15", "0x3e64ce99"]
  is: false
  says: "a stranger may not"
  for: [notes]
- id: "redeem-last"
  tx: "0x278c356ad382b3e3c2bf3c0ef1156c39ccc1ec61c32824656f3fe0e0f87e613d"
  to: "0x77fb098a1c28a5b50bfadb69ca1bee515a7fc974"
  ok: true
  says: "the last request paid in USDC, while this contract was paused"
  for: [notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/56fa572f2295c0c4a1e99df8fedb11abf72c905a/minter-homes-7402/README.md"
  says: "who pays USDC for nELIXIR"
  for: [notes]
- id: "peer-weak"
  call: "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"
  fn: "peers(uint32)(bytes32)"
  args: [30318]
  is: "0x000000000000000000000000d65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"
  says: "a sender is set for Plume's first chain, so its messages are accepted too"
  for: [what, notes]
- id: "library-weak"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15", 30318]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the same library decides whether a message from Plume's first chain counts"
  for: [evidence-2, notes]
- id: "verifiers-weak"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d65d39c859c6754b3bc14f5c03c4a1ae80fc4c15000000000000000000000000000000000000000000000000000000000000766e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Plume's first chain counts with one required verifier, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "route-weak"
  call: "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15"
  fn: "selectorToChains(uint32)(bool,bool,address,uint64,uint64)"
  args: [30318]
  is: [true, true, "0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15", 100000, 0]
  says: "messages from Plume's first chain are let in too, once the teller is unpaused"
  for: [what, notes]
- id: "run-weak"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run.txt"
  says: "the run on a fork for Plume's first chain, once unpaused: minted with two test keys, refused without them"
  for: [what, evidence-3, justification, notes]
- id: "run-weak-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/WeakRoutes.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every re-runnable check holds: paused, and a 3-of-6 Safe can unpause and switch the verifiers; with the pause lifted the recorded run mints with test keys"
  claims: "3ae1b6b239f3656a94fe3c1850decf1d57bc560ed7cc0d48a1a5ec8c69f820c4"
- who: "skylenet:T-01a2d4de-20f4-7587-964c-4d45cb859238, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Paused teller: its 3-of-6 Safe owner unpauses and switches verifiers (3 keys); Plume's first chain route needs 2 keys (one verifier, quorum 2); the fork run mints unpaused and refuses without keys."
  claims: "110fdab007d02a7786dc4f8f15b6d6803268f69e12fb3a4bc162fd3761eebdef"
related: []
---

## What happens

This LayerZero teller mints Nest Elixir vault shares, with nothing paid in, when a message from another chain says so. It is paused. Three forged keys of its owner, a Safe, can unpause it and switch the verifiers. Once open, two forged verifier keys on the route from Plume's first chain are enough.

## Evidence

- [Its code](https://etherscan.io/address/0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15#code) has the vault mint shares for whatever amount a delivered message states, with nothing paid in.
- [Its settings](https://etherscan.io/address/0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15#readContract) have it paused; [a Safe](https://etherscan.io/address/0xa08a0dc480bd60d1d56c8eec6c722125eafea982) that needs three owners can unpause it in one call.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run.txt), once the Safe unpauses, two test keys in one verifier's place mint shares through Plume's first chain; without them, the message is refused. [As things stand](https://github.com/ethereum/pq-chain-analysis/blob/f6487c7d7d29ed779818a080bcee8cf7670aeefb/message-minters-below-10/run-nelixir.txt), all are.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The teller refuses every message while paused (CrossChainTellerBase.sol line 128), then a chain that is switched off (line 67 of MultiChainLayerZeroTellerWithMultiAssetSupport.sol), and has the vault mint shares with vault.enter, which takes no asset (line 73). It is paused at the block. The route from Plume is switched on, and the vault still lets this teller mint.

Rating: the teller is shut by its pause, and only its owner or authority can reopen it. But 2,062.82 nELIXIR are on Plume, where the teller back to Ethereum is paused too, so keeping it shut strands their holders. It is rated as open, as the other shut minters are.

Peers are set for 2 chains. Plume needs three verifiers, four keys; Plume's first chain (30318) needs one, two keys. Who can change it: 0xa08a0dc4, a Safe that needs 3 of 6 owners, sets the verifiers.

- Where forged nELIXIR can go: a holder can ask the team for USDC from the vault, which had 29,986 USDC (redeem-pot). One account of the team carries a request out (home), and a stranger can't withdraw alone (redeem-stranger). The pause doesn't stop that (redeem-last).
- A shorter way in: three ECDSA keys of the same Safe can unpause this contract (unpause-owner) and name other verifiers (switch). While the teller is paused, that is the only way.

The same Safe can switch the verifiers, but none checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,012 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,740,000: 0xa08a0dc480bd60d1d56c8eec6c722125eafea982
- Sourcify for 0xd65d39c859c6754b3bc14f5c03c4a1ae80fc4c15: verified, name MultiChainLayerZeroTellerWithMultiAssetSupport
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Each of the two routes has a run (run, run-weak).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: who pays USDC for nELIXIR, and the Safe's owners added; confirmed for #7402.
- 2027-01-02: the weakest open route, Plume's first chain, gives the number of keys (#7435).
