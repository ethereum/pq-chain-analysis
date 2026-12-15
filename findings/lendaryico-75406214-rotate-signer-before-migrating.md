---
id: lendaryico-75406214-rotate-signer-before-migrating
format: 2
title: KYC-gated purchases need a signer the owner must keep rotating
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the kyc signer's account takes real code; the owner can set another."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x754062141ee9f966c664b9ed77878bd292df10dd"
  name: "LendaryICO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x754062141ee9f966c664b9ed77878bd292df10dd#code
  proxy_of: "0x6d295f82e0da7ec4d63cfbcf8c07c26cd5981952"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc7ededb5bd1c6c18e87a2aa72ea01a41260e5b30"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh kyc signer with setKycSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: "0x754062141ee9f966c664b9ed77878bd292df10dd"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000006d295f82e0da7ec4d63cfbcf8c07c26cd5981952"
  says: "the proxy runs the ICO code 0x6d295f82"
  for: [what]
- id: recover
  source: "0x6d295f82e0da7ec4d63cfbcf8c07c26cd5981952"
  file: "project/contracts/KycSignatureGate.sol"
  lines: [108, 109]
  has: "if (recovered != signer) revert InvalidSignature();"
  says: "a KYC signature must recover to the stored kyc signer"
  for: [what, evidence-1]
- id: buy
  source: "0x6d295f82e0da7ec4d63cfbcf8c07c26cd5981952"
  file: "project/contracts/ICO.sol"
  line: 192
  has: "_verifyAndConsumeKycSignature(_msgSender(), _userId, _kycDeadline, _kycSig);"
  says: "buyTokens checks the KYC signature before anything else"
  for: [what, evidence-1]
- id: signer
  call: "0x754062141ee9f966c664b9ed77878bd292df10dd"
  fn: "kycSigner()(address)"
  is: "0x0797d0f3b910dad7e8e05d6f026f667c97a823c1"
  says: "the kyc signer at the block is 0x0797...23c1"
  for: [what, evidence-2]
- id: signer-code
  code: "0x0797d0f3b910dad7e8e05d6f026f667c97a823c1"
  is: empty
  says: "the kyc signer is a plain key"
  for: [what, evidence-2]
- id: setter
  source: "0x6d295f82e0da7ec4d63cfbcf8c07c26cd5981952"
  file: "project/contracts/ICO.sol"
  lines: [304, 306]
  has: "function setKycSigner(address _kycSigner) external onlyOwner {"
  says: "the owner replaces the kyc signer"
  for: [justification, action, evidence-3]
- id: owner
  call: "0x754062141ee9f966c664b9ed77878bd292df10dd"
  fn: "owner()(address)"
  is: "0x01b5b6a0f02aabf2d5343037f036b13c4986b9f8"
  says: "the proxy has an owner at the block"
  for: [justification, action, evidence-3]
- id: phase
  call: "0x754062141ee9f966c664b9ed77878bd292df10dd"
  fn: "getCurrentPhase()(uint8)"
  is: 0
  says: "no sale phase is running at the block"
  for: [what]
- id: one-phase
  call: "0x754062141ee9f966c664b9ed77878bd292df10dd"
  fn: "totalPhases()(uint8)"
  is: 1
  says: "the sale has one phase"
  for: [what, notes]
- id: phase-1
  call: "0x754062141ee9f966c664b9ed77878bd292df10dd"
  fn: "phaseInfo(uint256)(uint256,uint256,uint256,uint32,uint32,bool)"
  args: [1]
  is: [0, 50000000000000000000000000, 7500000, 1795526987, 1795548587, false]
  says: "phase 1 ran from 2026-11-24 13:29 to 19:29 UTC and sold no tokens"
  for: [what, notes]
- id: over
  source: "0x6d295f82e0da7ec4d63cfbcf8c07c26cd5981952"
  file: "project/contracts/ICO.sol"
  lines: [197, 198]
  has: "revert BuyingPhasesOver();"
  says: "buyTokens reverts once the last phase has expired"
  for: [what, notes]
- id: padmin-owner
  call: "0xc7ededb5bd1c6c18e87a2aa72ea01a41260e5b30"
  fn: "owner()(address)"
  is: "0x01b5b6a0f02aabf2d5343037f036b13c4986b9f8"
  says: "the ICO's owner also owns its proxy admin, so it can upgrade the code to open a new phase"
  for: [what, justification, notes]
- id: owner-live
  nonce: "0x01b5b6a0f02aabf2d5343037f036b13c4986b9f8"
  min: 56
  says: "that owner key has sent 56 transactions"
  for: [justification, action]
- id: owner-key
  code: "0x01b5b6a0f02aabf2d5343037f036b13c4986b9f8"
  is: empty
  says: "the owner is an account without code"
  for: [justification, action]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a262b4-169e-739f-81c9-c03ec0bafde9 (DeepSeek)"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy runs LendaryICO 0x6d295f82. buyTokens first requires a KYC signature that ECDSA.recover maps to the stored kyc signer, a key without code. Its one phase ran six hours on 2026-11-24 and sold nothing, so buyTokens now reverts with BuyingPhasesOver. The owner, a live key that also owns the proxy admin, can upgrade the code to open a phase and can replace the signer with setKycSigner, so the path is dormant, not closed. PQ-17 INFORMATIONAL fits."
  claims: "7b62113ecc989565cc5afe0737963ff70a15fdbc9d2e3d4194adbc56fbd87ff3"
related: []
---

## What happens

This ICO sells tokens only to buyers with a KYC signature from its kyc signer, recovered with ECDSA. Its only sale phase ran six hours on 2026-11-24 and sold nothing; the owner can upgrade it to open another. If the signer's account takes real code, purchases stop until the owner sets another.

## Evidence

- [_verifyAndConsumeKycSignature](https://etherscan.io/address/0x6d295f82e0da7ec4d63cfbcf8c07c26cd5981952#code) recovers the KYC signature and requires the stored signer.
- The [proxy](https://etherscan.io/address/0x754062141ee9f966c664b9ed77878bd292df10dd#readProxyContract) names `0x0797...23c1`, an account with no code, as its kyc signer.
- [setKycSigner](https://etherscan.io/address/0x6d295f82e0da7ec4d63cfbcf8c07c26cd5981952#code) is the owner's.

## Reviewer notes

### Mechanism

_verifyAndConsumeKycSignature (94-114) builds the KYC digest, recovers it with ECDSA.recover and requires the result to equal the stored kyc signer (108-109); buyTokens (184) calls it first. setKycSigner (304-307) is onlyOwner. The only phase (totalPhases is 1, set in initialize) ran from 2026-11-24 13:29 to 19:29 UTC and sold nothing; getCurrentPhase() is 0 at the block because that phase has expired, and buyTokens reverts with BuyingPhasesOver (197-198). The owner also owns the proxy admin and can upgrade the code to open one, so the path is dormant, not closed. Other guards on buyTokens: the KYC deadline and a used-signature flag in the gate, the phase window, and buy limits. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000.
- Moved here from the implementation's entry (6d295f82, removed in the same pull request): the implementation is a bare copy with its initializer disabled and no owner. This proxy was found by skylenet's second reader of #1565 (comment 7606898987): deployed and initialized at block 26,485,324 (tx 0x43dc2002...) with the implementation slot on 0x6d295f82; the owner is 0x01b5b6a0 (no code, nonce 56) with pending owner 0xbf2b621e, and only initialize and transferOwnership have run.
- The proxy holds no ETH or priced token.
- No other proxy of this code was searched here; skylenet's reader found none from 26,478,000 to 26,590,000 in the trace and storage-diff tables.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000, moved from the implementation entry (#1542, #1565).
- 2026-12-15: checked and confirmed by parithosh:01a257b2-46d3 (#2898), with the corrections below. The card said no sale phase had started; its one phase ran and expired on 2026-11-24, and only an upgrade can reopen it.
