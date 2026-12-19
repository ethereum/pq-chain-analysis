---
id: carryrouter-70ace3d4-signed-shortcut-lost
format: 2
title: CarryRouter borrowers lose agent-funded margin if the agent's account takes code
status: confirmed
severity: INFORMATIONAL
justification: The relayed funding needs an agent signature; the borrower's direct sellAndFund stays.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x70ace3d446e96894d881418c9c1beef798e95912"
  name: "CarryRouter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x70ace3d446e96894d881418c9c1beef798e95912#code
  proxy_of: "0xcf7cf5cb60949ca8830ae59d32e006c620be19a3"
  copies: 1
  family: "0x0d8680a7a97048362f1d57ca9ea55ec5e57c8f62ccaba28b5331f53f86ddd249"
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Fund loans with the direct sellAndFund when the agent's account takes code.
evidence_level: source
checks:
- id: agent-src
  source: "0xcf7cf5cb60949ca8830ae59d32e006c620be19a3"
  file: src/ethereum/CarryRouter.sol
  lines: [272, 291]
  has: "address signer = ECDSA.recover(hashAgentFund(f), agentSig);"
  says: sellAndFundFor relays the borrower's funding only on the agent's EIP-712 signature, checked against the
    agent registry
  for: [what, evidence-1, justification]
- id: direct-src
  source: "0xcf7cf5cb60949ca8830ae59d32e006c620be19a3"
  file: src/ethereum/CarryRouter.sol
  lines: [243, 259]
  has: "return _sellAndFund(msg.sender, msg.sender, loanId, fundingKind, amountUCD, minUSDC, maxFee, minFinalityThreshold);"
  says: sellAndFund funds the caller's loan by direct call, no signature
  for: [justification, action, evidence-2]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: sellAndFundFor recovers the agent's EIP-712 signature against the registry (source ok); the direct sellAndFund remains, which is PQ-19's shape"
  claims: "5d7fde296d053994846c66abfc3bbe9050f4f1c128d30715abd3243fef700144"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: sellAndFundFor recovers the agent's EIP-712 signature against the registry (source ok); the direct sellAndFund remains, which is PQ-19's shape"
  claims: "379328393af1e746f39f1f3e816f00d0a58a35d9a06079aa5fdb1883f5b5ea29"
related: []
---

## What happens

This CarryRouter instance relays a borrower's loan-margin funding: the delegated agent signs the request and the router pulls the UCD from the borrower's wallet. When the agent's account takes real code, the relayed path stops; the borrower's direct sellAndFund stays.

## Evidence

- [sellAndFundFor](https://etherscan.io/address/0xcf7cf5cb60949ca8830ae59d32e006c620be19a3#code) recovers the agent's EIP-712 signature and checks it against the agent registry.
- [sellAndFund](https://etherscan.io/address/0xcf7cf5cb60949ca8830ae59d32e006c620be19a3#code) funds the caller's loan by direct call.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of CarryRouter 0xcf7cf5cb60949ca8830ae59d32e006c620be19a3. sellAndFundFor (src/ethereum/CarryRouter.sol lines 272-317) recovers the agent's signature over hashAgentFund(f) and requires ICarryAgentRegistry.canCarry(f.loanId, signer); the funds leave the borrower's wallet within the allowance the borrower set. sellAndFund (lines 243-259) is the same act by direct call from the borrower, and the direct deposit path also takes a USDC permit (permit beside approve). A borrower loses nothing directly; the agent key's holder (a Lit PKP wallet) must keep an EOA account for the relayed path, or borrowers fund directly.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
