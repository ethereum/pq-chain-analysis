---
id: swapdistributegateway-33ca5366-signer-key
format: 2
title: "Swap gateway pulls users' tokens on one listed ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A forged signer key plus the executor's spends users' approvals; a role holder can only replace signers."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  name: "SwapDistributeGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x33ca5366bbb08f4602861d84eb65376b41da134f#code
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
  txs_90d:
  last:
impact: funds-loss
action: "Have users cancel approvals and move to a gateway that checks a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  file: "src/SwapDistributeGateway.sol"
  line: 428
  has: "address recovered = ECDSA.recover(digest, signatures_[i].v, signatures_[i].r, signatures_[i].s);"
  says: "_validateSignatures recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  file: "src/SwapDistributeGateway.sol"
  line: 228
  has: "function updateSigners"
  says: "updateSigners changes who may sign"
  for:
  - evidence-2
  - justification
  - action
- id: "pull"
  source: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  file: "src/SwapDistributeGateway.sol"
  line: 347
  has: "tokenIn.safeTransferFrom(user_, address(this)"
  says: "the gateway takes the user's approved tokens"
  for:
  - evidence-3
  - what
  - notes
- id: "execonly"
  source: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  file: "src/SwapDistributeGateway.sol"
  line: 301
  has: "onlyRole(EXECUTOR_ROLE)"
  says: "only an executor can send the call"
  for:
  - evidence-3
  - what
  - notes
- id: "no-1271"
  bytecode: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for:
  - notes
- id: "no-1271-legacy"
  bytecode: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  has: "20c13b0b"
  absent: true
  says: "the code holds no legacy isValidSignature selector"
  for:
  - notes
- id: "not-paused"
  call: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  fn: "paused()(bool)"
  is: false
  says: "the gateway is not paused at the block"
  for:
  - notes
- id: "pause-guard"
  source: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  file: "src/SwapDistributeGateway.sol"
  lines: [299, 301]
  has: "onlyRole(EXECUTOR_ROLE)"
  says: "distribute runs only while unpaused and only for an executor"
  for:
  - notes
  - what
- id: "signers"
  call: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  fn: "getSigners()(address[])"
  is: ["0x880cca12f0c5bdc5abcfce497e20950f9ea99cc5", "0x077b212a2b4ee6c9f4a1e5feefafc10ea4acf8e3"]
  says: "two signers are listed"
  for:
  - notes
  - what
- id: "threshold"
  call: "0x33ca5366bbb08f4602861d84eb65376b41da134f"
  fn: "signerThreshold()(uint256)"
  is: "1"
  says: "one signature is enough"
  for:
  - notes
  - what
- id: "signer-1-code"
  code: "0x880cca12f0c5bdc5abcfce497e20950f9ea99cc5"
  is: "empty"
  says: "the first signer is a key account"
  for:
  - notes
- id: "signer-2-code"
  code: "0x077b212a2b4ee6c9f4a1e5feefafc10ea4acf8e3"
  is: "empty"
  says: "the second signer is a key account"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source: not paused, executor plus one of two signer keys, threshold 1, no upgrade; MEDIUM per step 3; a wrong line number in the notes fixed."
  claims: "3790fcec09879471a0cc56e403eb8a61bc41c7825179108ac59ca22f7f2480ec"
related:
- swapdistributegateway-33ca5366-rotate-signer-before-migrating
---

## What happens

This gateway swaps the tokens a user approved to it and pays the result to that user's recipients. An executor sends the call with a listed signer's ECDSA signature. A quantum attacker who derives both keys can take approved tokens through a bad swap.

## Evidence

- [_validateSignatures](https://etherscan.io/address/0x33ca5366bbb08f4602861d84eb65376b41da134f#code) recovers the signature with ECDSA and accepts only an address in the signer set it keeps.
- [updateSigners](https://etherscan.io/address/0x33ca5366bbb08f4602861d84eb65376b41da134f#code) changes who may sign; only a role holder can call it.
- It [pulls the user's tokens](https://etherscan.io/address/0x33ca5366bbb08f4602861d84eb65376b41da134f#code) after the signature check.

## Reviewer notes

### Mechanism

_validateSignatures (src/SwapDistributeGateway.sol, line 417) recovers a signer on line 428 and tests it on line 434 against an address in the signer set it keeps. Neither isValidSignature selector is in the code, so that account is never asked. updateSigners (src/SwapDistributeGateway.sol, line 228) writes it. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to. At the block distribute is not paused; it needs an executor as sender and one signature from either of two listed signers, both key accounts without code.

### Checks

- eth_getCode at block 26,700,000: 17,791 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x33ca5366bbb08f4602861d84eb65376b41da134f: verified, name SwapDistributeGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the pause flag, the signer list, the threshold and the signer accounts read at the block; MEDIUM kept (exposure rubric, step 3: signers can only be other keys, so the fix is a new deployment).