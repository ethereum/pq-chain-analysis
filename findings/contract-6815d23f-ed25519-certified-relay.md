---
id: contract-6815d23f-ed25519-certified-relay
format: 2
title: A cross-chain fact store trusts a committee of ECDSA keys
status: confirmed
severity: MEDIUM
justification: "Forged committee keys write false facts for any reader; the code can't change, so the fix is a new fact store."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x82144e003d7c24e733f5ed77ed7dc6e1d38351e1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last: 2026-12-07
impact: funds-loss
action: "Deploy a fact store whose committee signs with a post-quantum scheme, and have every reader of these facts move to it."
evidence_level: bytecode
checks:
- id: ed25519-lib
  bytecode: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  has: 8508787a2656c153719e4d7af79bc1b5eb209cab
  says: the contract embeds the address of a standalone Ed25519 library (BasePointMultiply, ecPow128)
  for:
  - what
  - notes
- id: register-gate-admin
  call: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  data: "0xf660ab910000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x82144e003d7c24e733f5ed77ed7dc6e1d38351e1"
  is: ""
  says: this one address can register a new source (bind an Ed25519-certified feed)
  for:
  - admin
  - notes
- id: register-gate-stranger
  call: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  data: "0xf660ab910000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Unauthorized source registration"
  says: anyone else is refused
  for:
  - notes
- id: admin-eoa
  code: "0x82144e003d7c24e733f5ed77ed7dc6e1d38351e1"
  is: empty
  says: the registering address is a key, not a contract
  for:
  - notes
- id: relayer-nonce
  nonce: "0xf28f8a9ab84499424324fb8e43f04ca8f8d533d8"
  min: 1572
  says: a single relayer key has posted every one of this contract's certified calls
  for:
  - notes
- id: signer-check
  bytecode: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  has: 5369676e65722061646472657373206d69736d617463682e
  says: 'the contract compares each recovered signer with a bound address ("Signer address mismatch.")'
  for: [what, evidence-1, justification, action]
- id: bindings
  tx: "0x653125ab119f51fbcf46bcbe7dc3b981f4b9afdf2fc1dd26bce4338680092b1f"
  ok: true
  says: sixteen Ed25519 identities were bound to secp256k1 addresses in one transaction
  for:
  - what
  - action
  - evidence-2
  - notes
- id: facts-call
  tx: "0x2ab6f38b6804088b4aec99ec96738c99a48230bf3e1ac2a046815e3ef30abf21"
  to: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  ok: true
  says: a facts call carrying eleven secp256k1 signatures succeeded
  for:
  - evidence-2
  - notes
- id: target-empty
  code: "0x7d67a4613a9823858017c269b5ec1d096761b73f"
  is: empty
  says: the contract a certified fact names as its target has no code
  for: [notes]
- id: lyquor-tag
  bytecode: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  has: 6c7971756f725f72656d6f74655f65766d5f7631
  says: the code carries the domain tag lyquor_remote_evm_v1
  for:
  - notes
- id: sibling-wired
  tx: "0x800fabde71e3e1326c08a9a1c49fa07fd026f99c7ad11dfefcdd69a1173e35e8"
  to: "0x034e144322baace2d4461f420e88d07e4d03c6ff"
  ok: true
  says: the same team set up its sibling contract 0x034e1443 with this address and sixteen Ed25519 identities
  for:
  - notes
- id: no-upgrade
  selector: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgrade function"
  for: [justification, action, notes]
- id: no-proxy
  storage: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "and it is no EIP-1967 proxy"
  for: [justification, action, notes]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25e73-e6f5-77ac-8777-939d973e31fb, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer-check, bindings and facts-call show facts signed by a bound secp256k1 committee; ed25519 only binds identities; the consumer question stays open"
  claims: "44df1393645ea7d8af99c3006761981b04821655eedb05a8a55856fb00977a51"
- who: "casparschwa:T-01a26020-6207-7277-babc-141d8406a69a, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer-check, bindings and facts-call show a secp256k1 committee check; it moves no value and target-empty shows no consumer, so LOW holds"
  claims: "7b7a5595f9611382f6d1ff00ae99d13b3137f13cad6a2636a1b74c5fd19938c2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Forged committee keys write false facts; the code has no upgrade path, so readers must move to a new store: MEDIUM. Impact funds-loss fits a false fact."
  claims: "7cf4da8722f771241c307341c23b29c7360d7e252bdc1a47f1099a96a74e2e43"
related: []
---

## What happens

This contract stores "facts" from other chains once enough members of a committee sign them. Each member's Ed25519 identity is bound to a secp256k1 address, and each fact signature is recovered with ecrecover and matched to it. A quantum computer that recovers enough members' keys can forge facts.

## Evidence

- [The contract](https://etherscan.io/address/0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2#code) recovers each signer of a fact and refuses one that does not match its bound address.
- [Sixteen identities](https://etherscan.io/tx/0x653125ab119f51fbcf46bcbe7dc3b981f4b9afdf2fc1dd26bce4338680092b1f) were bound in one transaction; [a facts call](https://etherscan.io/tx/0x2ab6f38b6804088b4aec99ec96738c99a48230bf3e1ac2a046815e3ef30abf21) carried eleven signatures.

## Reviewer notes

### Mechanism

Unverified; read from heimdall 0.9.2 output and disassembly. 0xa7be2024 binds an Ed25519 identity to a secp256k1 address once, checked by the Ed25519 library 0x8508787a (Ed25519 is used only there). `facts` (0xeddfc069), open to any sender, recovers each signer with ecrecover and compares it with the bound address ("Signer address mismatch."); committee changes arrive as facts (epochs), so a forged quorum also replaces the committee. `registerSource` (0xf660ab91), gated to the key 0x82144e00, only adds sources. The contract has no CALL, DELEGATECALL, CREATE or SELFDESTRUCT: it moves no value and calls only ecrecover, the Ed25519 library and itself; `getConfig`, `getConfigHash` and `getEpoch` read facts back. The code carries Lyquor domain tags (lyquor_remote_evm_v1), a lead to the team, not a name.

### Checks

- Header facts at block 26,590,000: 13,618 bytes; not a proxy (no DELEGATECALL, no upgrade selector); `registerSource` is gated to 0x82144e00; unverified on Sourcify and Blockscout; holds no ETH and no priced token.
- Readers: traces from its creation to block 26,600,105 show only the 16 bindings (Multicall3), 5 `registerSource` calls, 1,563 `facts` calls from the relayer 0xf28f8a9a and 135 self-staticcalls; no contract calls or staticcalls it, and no contract created in that range embeds its address. The sampled fact names a target with no code.
- Why it stays in scope: the team's sibling 0x034e1443 (string lyquor_sequence_backend) was set up with this address (tx 0x800fabde, block 26,469,854), and a committee-signed epoch payload sent to that sibling (tx 0x76aa9089, block 26,470,633) names it twice; the sibling executes committee-certified calls itself. No contract on Ethereum was found to act on its facts, which decides nothing: the store exists to be read. Rated MEDIUM (exposure rubric, step 3) like the light client teloslightclient-d6716330: its readers must move to a new store.
- A removal as not affected was refused by a refuter (#1217): whether anything calls an address decides neither whether it has a finding nor its rating.
- The vote threshold is not established.
- Other addresses of the same registrar (0x06555306, 0x45cc82ca, 0x034e1443) are in use and are not filed.

### History

- 2026-12-28: LOW to MEDIUM at step 3 (#5908): LOW had rested on no contract reading its facts. Impact is funds-loss: a forged fact is false, not missing.
- 2026-12-10: checked by casparschwa (#1217): no Ethereum contract acts on its facts; rated LOW (step 3: the check guards only an auxiliary feature through which nothing can be taken). Confirmed.
- 2026-12-10: checked by casparschwa (#1048): facts are signed by a committee of secp256k1 keys (Ed25519 only binds identities), so PQ-4 became PQ-5 and the text was corrected; no consumer was found. Stayed a candidate.
- 2026-12-09: reported by CPerezz:01a257fe. Created at block 26,469,849, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
