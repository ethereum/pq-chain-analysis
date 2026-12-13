---
id: simplexsponsor-ec9a522c-entry-by-own-signature-only
format: 2
title: Name buyers with real code cannot register while public sales are closed
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a buyer moves to code without ERC-1271; the controller's owner can open direct sales.
category: migration-notice
pattern: PQ-21
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xec9a522c756e46fb3e44d3405ffdd9368501eb78"
  name: "SimplexSponsor"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xec9a522c756e46fb3e44d3405ffdd9368501eb78#code
  proxy_of: "0x2f3c5421143a549ddbe869b1b57cc3f8e11930e0"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb5b4938e108423cdeefa5a30bde73f1684550ce8"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Open public sales on the controller, or have buyers' new code answer ERC-1271, before buyers move to real code.
evidence_level: source
checks:
- id: sponsor-sig
  source: "0x2f3c5421143a549ddbe869b1b57cc3f8e11930e0"
  file: project/contracts/simplex/SimplexSponsor.sol
  lines: [79, 80]
  has: "_consumeIntent(registration, disputeDays, nonce, deadline, sig);"
  says: a sponsored registration needs the owner's signature unless the owner is the caller
  for: [what, evidence-1]
- id: check
  source: "0x2f3c5421143a549ddbe869b1b57cc3f8e11930e0"
  file: project/contracts/simplex/SimplexSponsor.sol
  lines: [166, 167]
  has: "if (!SignatureChecker.isValidSignatureNow(owner, digest, sig))"
  says: the owner's signature is checked with SignatureChecker
  for: [what, evidence-1]
- id: ecdsa-first
  source: "0x2f3c5421143a549ddbe869b1b57cc3f8e11930e0"
  file: npm/@openzeppelin/contracts@4.9.3/utils/cryptography/SignatureChecker.sol
  lines: [25, 28]
  has: "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);"
  says: that SignatureChecker (4.9) tries ecrecover first and falls back to ERC-1271
  for: [what]
- id: controller
  call: "0xec9a522c756e46fb3e44d3405ffdd9368501eb78"
  fn: controller()(address)
  is: "0x68fab655a0204865a2f3ab3a607037e09648c92b"
  says: the sponsor's controller
  for: [notes]
- id: public-gate
  source: "0x7e33b4ac0eca8b19c4051ae6151d519fa1da38cf"
  file: project/contracts/simplex/SimplexController.sol
  lines: [414, 416]
  has: "if (!publicSalesOpen) revert PublicSalesClosed();"
  says: the controller's direct, paid register works only while public sales are open
  for: [what, evidence-2]
- id: sales-closed
  call: "0x68fab655a0204865a2f3ab3a607037e09648c92b"
  fn: publicSalesOpen()(bool)
  is: "false"
  says: public sales are closed at the block
  for: [what, evidence-2]
- id: sales-setter
  source: "0x7e33b4ac0eca8b19c4051ae6151d519fa1da38cf"
  file: project/contracts/simplex/SimplexController.sol
  lines: [279, 280]
  has: "publicSalesOpen = open;"
  says: the controller's owner or beneficiary opens public sales
  for: [justification, action]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registerWithCredit needs the owner's signature (SimplexSponsor.sol:79-80, 166-167); the controller's direct register reverts while publicSalesOpen is false"
  claims: "2874d438b12658079c30b62a5c1f6dd7aa553c9b7b994eb67efe0ffb78c752ba"
related: []
---

## What happens

While the Simplex controller keeps public sales closed, a buyer registers a name only through this sponsor, with the buyer's signature, checked with ecrecover first and ERC-1271 second. A buyer whose account takes code that does not answer ERC-1271 can no longer register until direct sales open.

## Evidence

- [registerWithCredit](https://etherscan.io/address/0x2f3c5421143a549ddbe869b1b57cc3f8e11930e0#code) needs the owner's signature, checked with OpenZeppelin 4.9's SignatureChecker, ECDSA first.
- [The controller](https://etherscan.io/address/0x7e33b4ac0eca8b19c4051ae6151d519fa1da38cf#code)'s direct register reverts while public sales are closed, as they are at the block.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy of SimplexSponsor 0x2f3c5421. A registrar with an allowance calls registerWithCredit (lines 72-87); unless the name's owner is the caller, _consumeIntent (lines 133-171) requires SignatureChecker.isValidSignatureNow(owner, ...), which in OpenZeppelin 4.9 tries ECDSA first and falls back to ERC-1271 (lines 25-28). The controller's paid register (SimplexController lines 412-436) requires publicSalesOpen, which is false at the block; its owner or beneficiary sets it (lines 279-280). Under EIP-8151 a buyer with real code and no ERC-1271 cannot enter until then. Nothing already registered is affected.

### Checks

- Header facts at block 26,590,000; row 458 of the post-snapshot proxy rows (#524), family `0x9779b938`, alone in its family.
- The controller 0x68fab655 is a proxy of SimplexController 0x7e33b4ac (EIP-1967 slot).
- eth_getCode at block 26,590,000: 1,581 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x2f3c5421143a549ddbe869b1b57cc3f8e11930e0
- EIP-1967 admin slot at block 26,590,000: 0xb5b4938e108423cdeefa5a30bde73f1684550ce8
- Sourcify/Blockscout for 0xec9a522c756e46fb3e44d3405ffdd9368501eb78: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x2f3c5421143a549ddbe869b1b57cc3f8e11930e0: verified, name SimplexSponsor
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified sponsor and controller (task #561).
