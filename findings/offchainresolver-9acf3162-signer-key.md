---
id: offchainresolver-9acf3162-signer-key
format: 2
title: "Fluidkey resolver accepts answers on a listed key's forgeable signature"
status: confirmed
severity: LOW
justification: "A forged answer moves nothing here; the owner can replace the key by a direct call."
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
impact: liveness
action: "Deploy a resolver that checks a post-quantum gateway signature."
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
related:
- offchainresolver-9acf3162-rotate-signer-before-migrating
---

## What happens

This ENS resolver for Fluidkey accepts a gateway's answer that a listed key signed with ECDSA. A quantum attacker who derives that key can sign false answers, but must also get a wallet to fetch them instead of the gateway's. The contract holds nothing.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x9acf316290aaa62edafdddac48b124032c36eb3c#code) needs the ECDSA-recovered signer in the stored set; setSigners is owner-only.
- The [owner](https://etherscan.io/address/0xdcc34c0da55cef7aed38bb749ad97dac12a9936c) can list another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup; the client fetches from the gateway and calls resolveWithProof (OffChainResolver.sol 97-103), which recovers the signer with ECDSA, checks the expiry and requires a listed key. The owner adds and removes keys. The signed path is live: resolveWithProof is open to any account and requires a listed signer; the owner can set signers. Rated LOW (exposure rubric): an auxiliary check through which nothing the contract holds can be taken.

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
