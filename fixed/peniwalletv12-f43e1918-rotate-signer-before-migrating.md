---
id: peniwalletv12-f43e1918-rotate-signer-before-migrating
format: 2
title: Signed swap plans stop if the quote signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer key takes real code; the Validator's owner can set another signer first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf43e1918cac38e0d39c502dd954b59df2701459d"
  name: "PeniwalletV12"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf43e1918cac38e0d39c502dd954b59df2701459d#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a quote signer that stays without code with setQuoterSigner before the current one migrates.
evidence_level: source
checks:
- id: plan-gate
  source: "0xf43e1918cac38e0d39c502dd954b59df2701459d"
  file: contracts/multidex/peniwallet_delegate.sol
  line: 623
  has: "if (auth.requiresSignedPlan) _verifyPlanSignature(params);"
  says: an aggregator swap checks a plan signature when the Validator asks for one
  for: [what, evidence-1]
- id: signer-read
  source: "0xf43e1918cac38e0d39c502dd954b59df2701459d"
  file: contracts/multidex/peniwallet_delegate.sol
  line: 1735
  has: "address signer = IValidator(VALIDATOR).quoterSigner();"
  says: the trusted signer is the Validator's quoterSigner
  for: [what, evidence-1]
- id: compare
  source: "0xf43e1918cac38e0d39c502dd954b59df2701459d"
  file: contracts/multidex/peniwallet_delegate.sol
  line: 1749
  has: "if (_recover(digest, params.planSig) != signer) {"
  says: the recovered address must equal the quote signer
  for: [what, evidence-1]
- id: recover
  source: "0xf43e1918cac38e0d39c502dd954b59df2701459d"
  file: contracts/multidex/peniwallet_delegate.sol
  line: 1764
  has: "signer = ecrecover(digest, v, r, s);"
  says: the plan signature is recovered with ecrecover
  for: [what, evidence-1]
- id: validator-immutable
  source: "0xf43e1918cac38e0d39c502dd954b59df2701459d"
  file: contracts/multidex/peniwallet_delegate.sol
  line: 144
  has: "address public immutable VALIDATOR;"
  says: the Validator is fixed in the code
  for: [notes]
- id: validator
  call: "0xf43e1918cac38e0d39c502dd954b59df2701459d"
  fn: VALIDATOR()(address)
  is: "0x43190cb39bD30c100391392e58C28247BCAe38AE"
  says: the Validator is 0x43190cb3
  for: [what, evidence-2]
- id: quoter
  call: "0x43190cb39bd30c100391392e58c28247bcae38ae"
  fn: quoterSigner()(address)
  is: "0x4a9ff9Cf51704F0B8ED9A8f5056E3873d6E7Faa8"
  says: the quote signer at the block is 0x4a9ff9cf
  for: [what, evidence-3]
- id: quoter-code
  code: "0x4a9ff9cf51704f0b8ed9a8f5056e3873d6e7faa8"
  is: empty
  says: the quote signer has no code
  for: [what, evidence-3]
- id: setter
  selector: "0x43190cb39bd30c100391392e58c28247bcae38ae"
  fn: setQuoterSigner(address)
  says: the Validator has setQuoterSigner
  for: [justification, action, evidence-2]
- id: owner
  call: "0x43190cb39bd30c100391392e58c28247bcae38ae"
  fn: owner()(address)
  is: "0x174e6A955e824888Dd4526e8E7d10d56b28321a2"
  says: the Validator's owner is 0x174e6a95
  for: [justification, action]
- id: set-owner
  call: "0x43190cb39bd30c100391392e58c28247bcae38ae"
  data: "0x452e4700000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x174e6a955e824888dd4526e8e7d10d56b28321a2"
  is: "0x"
  says: the owner's setQuoterSigner goes through at the block
  for: [justification, action, evidence-2]
- id: set-stranger
  call: "0x43190cb39bd30c100391392e58c28247bcae38ae"
  data: "0x452e4700000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: anyone else is refused
  for: [justification]
- id: key-registered
  logs: "0x43190cb39bd30c100391392e58c28247bcae38ae"
  topic: "0xd28126e43b1b94b54f4c84ccd328a87faa93abc360f99c0f245ade7dd72452a3"
  from: 26429881
  to: 26429881
  count: 1
  has: "2b776932f141f2ec3e5a92a2ae9af30c0d76935c72aa2e20be75df3f8a159f83"
  says: the Validator registers its only key, 0x2b776932, at block 26,429,881
  for: [notes]
- id: key-count
  storage: "0x43190cb39bd30c100391392e58c28247bcae38ae"
  slot: "0x4"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the Validator's key counter is 1 at the block
  for: [notes]
- id: key-flags
  storage: "0x43190cb39bd30c100391392e58c28247bcae38ae"
  slot: "0x394b1e2a909432c0e7c34617127f5f70ea4a3a8291779786f1bfaa6a0a601d5c"
  is: "0x00000000010101010000001e5b2ba9a29472e1846b259249d20a4ded51bdfded"
  says: that key's settings word has the signed-plan flag (byte at bit 200) set
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: _verifyPlanSignature compares ecrecover with quoterSigner (lines 1735-1764); the one key's flag word is set at the block; the owner's setQuoterSigner goes through"
  claims: "d09dd78cc89f24aa5f62d2aafd85f09ac3c4454537dcbd9595c9d46d0f977c70"
related:
- peniwalletstorage-d6fceb73-rotate-signer-before-migrating
---

## What happens

This swap core checks the signed swap plans its Validator requires for aggregator calls under its one registered key against the Validator's quote signer, recovered with ecrecover. If that signer's account takes real code, its plans are refused until the Validator's owner sets another signer.

## Evidence

- [_verifyPlanSignature](https://etherscan.io/address/0xf43e1918cac38e0d39c502dd954b59df2701459d#code) recovers the plan signature with ecrecover and accepts only the Validator's quote signer.
- [The Validator](https://etherscan.io/address/0x43190cb39bd30c100391392e58c28247bcae38ae) has setQuoterSigner, which its owner can call.
- The quote signer at the block is [0x4a9f…faa8](https://etherscan.io/address/0x4a9ff9cf51704f0b8ed9a8f5056e3873d6e7faa8), an account without code.

## Reviewer notes

### Mechanism

swap (line 548) asks the Validator 0x43190cb3, an immutable, to authorize the call; in aggregator context, when the answer requires a signed plan (line 623), _verifyPlanSignature (lines 1734-1752) reads quoterSigner() from the Validator and compares it with the address _recover gets from ecrecover (line 1764). No ERC-1271 path exists. Under EIP-8151 a quote signer with real code is not recovered and signed-plan swaps revert; the Validator's owner calls setQuoterSigner to replace it.

### Checks

- Header facts at block 26,590,000; row 433 of the post-snapshot rows (#524), an EIP-7702 delegate target alone in its family.
- The Validator is unverified: setQuoterSigner (0x452e4700) is in its code, an eth_call from its owner 0x174e6a95 (no code, nonce 34) succeeds and one from another address reverts with Unauthorized (0x82b42900).
- The quote signer 0x4a9ff9cf has no code and nonce 0.
- Key settings live in the Validator's mapping at slot 2, two words per key; authorize returns requiresSignedPlan from byte 25 (bit 200) of the second word (pc 0x1978). The key counter (slot 4) is 1: one key, 0x2b776932, registered at block 26,429,881 (owner-only 0x0d73269d). Its second word at the block has that byte set, so aggregator swaps under it need the quote signer's plan signature. The owner-only 0x455a50d8 rewrites these settings per key.
- The Validator's core() names another core, 0x5168dc6e; authorize does not check its caller against it, so this core still gets the key's answer.
- Delegated swaps, transfers and sprays also need the relayer permit and user signatures checked by the storage contract 0xd6fceb73, which has its own card; this card covers only the quote signer.
- eth_getCode at block 26,590,000: 18,740 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xf43e1918cac38e0d39c502dd954b59df2701459d: verified, name PeniwalletV12
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified core and calls to its unverified Validator (task #561).
- 2026-12-10: second reading (#1449): the Validator's one key read; it requires signed plans, so the question is closed.
