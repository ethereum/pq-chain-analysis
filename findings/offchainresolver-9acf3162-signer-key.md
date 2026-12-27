---
id: offchainresolver-9acf3162-signer-key
format: 2
title: "Fluidkey resolver accepts answers on a listed key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; the fix is a new resolver, which each name's owner must pick."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9acf316290aaa62edafdddac48b124032c36eb3c"
  name: "OffchainResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9acf316290aaa62edafdddac48b124032c36eb3c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdcc34c0da55cef7aed38bb749ad97dac12a9936c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a resolver that checks post-quantum signatures, and have each name's owner point its ENS record at it."
evidence_level: source
checks:
- id: "proof"
  source: "0x9acf316290aaa62edafdddac48b124032c36eb3c"
  file: "contracts/OffChainResolver.sol"
  has: "signers[signer],"
  says: "the recovered signer must be in the stored set"
  lines: [98, 101]
  for: [evidence-1, what, justification, action, notes]
- id: "rec"
  source: "0x9acf316290aaa62edafdddac48b124032c36eb3c"
  file: "contracts/SignatureVerifier.sol"
  has: "address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);"
  says: "the gateway signature is recovered with ECDSA"
  line: 27
  for: [evidence-1, what, justification, action, notes]
- id: "setsig"
  source: "0x9acf316290aaa62edafdddac48b124032c36eb3c"
  file: "contracts/OffChainResolver.sol"
  has: "function setSigners(address[] calldata _signers) external onlyOwner {"
  says: "the owner adds signers"
  lines: [128, 130]
  for: [evidence-1, justification, evidence-2, notes]
- id: "rmsig"
  source: "0x9acf316290aaa62edafdddac48b124032c36eb3c"
  file: "contracts/OffChainResolver.sol"
  has: "signers[_signer] = false;"
  says: "the owner removes a signer"
  lines: [140, 141]
  for: [justification, notes]
- id: "owner"
  call: "0x9acf316290aaa62edafdddac48b124032c36eb3c"
  fn: "owner()(address)"
  is: "0xdcc34c0da55cef7aed38bb749ad97dac12a9936c"
  says: "the owner"
  for: [justification, evidence-2, notes]
- id: "thr"
  call: "0xdcc34c0da55cef7aed38bb749ad97dac12a9936c"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner Safe needs three signatures"
  for: [justification, notes]
- id: name-resolver
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0x1868839acf4dc7b4a8c54131220b61009f91df235b0609a3769491a261b5f633"]
  is: "0x9acf316290aaa62edafdddac48b124032c36eb3c"
  says: "the ENS registry names this contract the resolver of fkey.id"
  for: [evidence-3, action, justification, notes, what]
- id: name-owner
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0x1868839acf4dc7b4a8c54131220b61009f91df235b0609a3769491a261b5f633"]
  is: "0xdcc34c0da55cef7aed38bb749ad97dac12a9936c"
  says: "the owner of fkey.id in the ENS registry is 0xdcc34c0d"
  for: [evidence-3, action, justification, notes]
- id: name-resolver-2
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0x96e95570f08eefbf756475d80667949312b814278e1e7baf8bc8543d8e4bee3f"]
  is: "0x9acf316290aaa62edafdddac48b124032c36eb3c"
  says: "the ENS registry names this contract the resolver of fkey.eth"
  for: [justification, notes]
- id: name-owner-2
  call: "0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401"
  fn: ownerOf(uint256)(address)
  args: ["68259192346870576395821212122933177397898719346667304826944785128421948386879"]
  is: "0xdcc34c0da55cef7aed38bb749ad97dac12a9936c"
  says: "the owner of fkey.eth, which is held in the ENS name wrapper, is 0xdcc34c0d"
  for: [justification, notes]
- id: name-safe
  call: "0xdcc34c0da55cef7aed38bb749ad97dac12a9936c"
  fn: getThreshold()(uint256)
  is: "3"
  says: "that owner is a Safe that needs 3 approvals"
  for: [evidence-3, notes]
- id: name-safe-guard
  storage: "0xdcc34c0da55cef7aed38bb749ad97dac12a9936c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the Safe has no guard that could refuse a transaction"
  for: [notes]
- id: move-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f0b046424fe82c82d846261fc1d287580de2ee89/gateway-resolvers/run.log
  says: "on a fork the owner pointed the name at a new resolver, and no other account could"
  for: [evidence-3, action, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: fluidkey resolver accepts answers on a listed key's forgeable signature."
  claims: "69784e7aba1a72c2c371e52e56a2b81f38691ba3cec087e36a708fbd9a0e8ccf"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000; answers are ECDSA-only; Two names use it, with one owner in all: up to ten owners decide the fix, so MEDIUM (the census session's #2876 ruling)."
  claims: "f5c24a510ffd1b3eb233645db026d3a69326c2851ec97115b3a9fbcf233f06b7"
related:
- offchainresolver-9acf3162-rotate-signer-before-migrating
---

## What happens

This ENS resolver for Fluidkey accepts a gateway's answer that a listed key signed with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x9acf316290aaa62edafdddac48b124032c36eb3c#code) needs the ECDSA-recovered signer in the stored set; setSigners is owner-only.
- The [owner](https://etherscan.io/address/0xdcc34c0da55cef7aed38bb749ad97dac12a9936c) can list another key, which still signs with ECDSA.
- [The ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract the resolver of fkey.id. Its [owner](https://etherscan.io/address/0xdcc34c0da55cef7aed38bb749ad97dac12a9936c), a 3-of-5 Safe, can pick another.

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup; the client fetches from the gateway and calls resolveWithProof (OffChainResolver.sol 97-103), which recovers the signer with ECDSA, checks the expiry and requires a listed key. The owner adds and removes keys. The signed path is live: resolveWithProof is open to any account and requires a listed signer; the owner can set signers. Rated MEDIUM (exposure rubric): the owner can list other signers, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. Two names use it at the block, with one owner in all, so up to ten owners decide the fix: MEDIUM (the owner's census session, #2876, 2026-12-27). The names come from the registry's NewResolver logs in blocks 9,380,000 to 26,700,000 (Xatu). The owner of fkey.id, a 3-of-5 Safe, 0xdcc34c0d, sets its ENS record. On a fork that owner named a new resolver and any other account was refused. Not shown on chain: the attacker must deliver the false answer to the wallet that asks.

### Checks

- eth_getCode at block 26,700,000: 4,387 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xdcc34c0da55cef7aed38bb749ad97dac12a9936c
- Sourcify for 0x9acf316290aaa62edafdddac48b124032c36eb3c: verified, name OffchainResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a stored answer being changed: signed answers aren't stored.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: the fix is each name's owner choosing a new resolver, counted per resolver); impact funds-loss, as the payment follows the answer.
