---
id: bridgesquishiverseitem-f1a46a67-signer-key
format: 2
title: "NFT bridge hands out items on one stored key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key claims the items; the owner can replace the signer by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf1a46a67a8abb2adcfce4b2184646cfd8b134ce8"
  name: "BridgeSquishiverseItem"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf1a46a67a8abb2adcfce4b2184646cfd8b134ce8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb95fd2042d75ded4fca1223d6ca552e59f92306b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks a post-quantum signature on claims."
evidence_level: source
checks:
- id: "recover"
  source: "0xf1a46a67a8abb2adcfce4b2184646cfd8b134ce8"
  file: "contracts/BridgeSquishiverseItem.sol"
  line: 134
  has: "if (data.toEthSignedMessageHash().recover(signature) != oracleAddress) {"
  says: "claim recovers a signer with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "no-1271-legacy"
  bytecode: "0xf1a46a67a8abb2adcfce4b2184646cfd8b134ce8"
  has: "20c13b0b"
  absent: true
  says: "the code holds no legacy isValidSignature selector"
  for: [evidence-1, what, notes]
- id: "setter"
  source: "0xf1a46a67a8abb2adcfce4b2184646cfd8b134ce8"
  file: "contracts/BridgeSquishiverseItem.sol"
  line: 203
  has: "function setOracleAddress"
  says: "setOracleAddress changes the signer"
  for: [evidence-2, what, notes]
- id: "set-signer"
  call: "0xf1a46a67a8abb2adcfce4b2184646cfd8b134ce8"
  data: "0x4c69c00f0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xb95fd2042d75ded4fca1223d6ca552e59f92306b"
  is: "0x"
  says: "the owner can store another signer"
  for: [evidence-2, justification, action, notes]
- id: "set-signer-other"
  call: "0xf1a46a67a8abb2adcfce4b2184646cfd8b134ce8"
  data: "0x4c69c00f0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action, notes]
- id: "paused"
  call: "0xf1a46a67a8abb2adcfce4b2184646cfd8b134ce8"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for: [what, notes]
- id: "oracle"
  call: "0xf1a46a67a8abb2adcfce4b2184646cfd8b134ce8"
  fn: "oracleAddress()(address)"
  is: "0xecd0a0ea653be5c1f9936c3bcf06c7045b820a63"
  says: "the stored oracle address is set"
  for: [what, notes]
- id: "nonce"
  source: "0xf1a46a67a8abb2adcfce4b2184646cfd8b134ce8"
  file: "contracts/BridgeSquishiverseItem.sol"
  lines: [147, 159]
  has: "revert BridgeSquishiverseItem__InvalidClaimNonce();"
  says: "claim requires a rising nonce for the recipient"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: nFT bridge hands out items on one stored key's forgeable signature."
  claims: "06fb929ce9275fa59bfb584dae657582682ec405c153ee1f44b645e73702c7d5"
related:
- bridgesquishiverseitem-f1a46a67-rotate-signer-before-migrating
---

## What happens

This bridge gives a Squishiverse item to whoever shows a claim that one stored key signed with ECDSA. A quantum attacker who derives that key can claim any item the bridge can give.

## Evidence

- [claim](https://etherscan.io/address/0xf1a46a67a8abb2adcfce4b2184646cfd8b134ce8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOracleAddress](https://etherscan.io/address/0xf1a46a67a8abb2adcfce4b2184646cfd8b134ce8#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

claim (BridgeSquishiverseItem.sol 118) recovers a signer with ECDSA and requires oracleAddress() (134), then hands over the items named. setOracleAddress (203) is the owner's. Not a proxy. The last claim was in block 18,114,032. The signed path is live: the contract is not paused, oracleAddress is set, and claim checks a rising nonce and matching ids and amounts. Rated MEDIUM (exposure rubric, step 3): a new contract; the owner can replace the key meanwhile.

### Checks

- eth_getCode at block 26,700,000: 5,103 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xb95fd2042d75ded4fca1223d6ca552e59f92306b
- Sourcify for 0xf1a46a67a8abb2adcfce4b2184646cfd8b134ce8: verified, name BridgeSquishiverseItem
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second check on a claim: the signature decides.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; pause, oracle and nonce guard read.
