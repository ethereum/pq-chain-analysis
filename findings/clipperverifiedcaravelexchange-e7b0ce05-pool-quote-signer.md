---
id: clipperverifiedcaravelexchange-e7b0ce05-pool-quote-signer
format: 2
title: "Clipper exchange moves pooled funds on one fixed ECDSA quote signer"
status: confirmed
severity: MEDIUM
justification: "LPs' pool pays out on one immutable ECDSA signer; only a new exchange that LPs move to fixes it: MEDIUM."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c"
  name: "ClipperVerifiedCaravelExchange"
  project: clipper
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd8cc0304de58fce5147796606db14500d94b5ef2"
value:
  usd: 6051
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy an exchange that verifies quotes with a post-quantum scheme, and move the liquidity to it."
evidence_level: source
checks:
- id: recover
  source: "0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c"
  file: "contracts/ClipperCommonExchange.sol"
  line: 351
  has: "address signingAddress = ecrecover(theDigest, theSignature.v, theSignature.r, theSignature.s);"
  says: every quote is recovered with ecrecover
  for: [what, evidence-1]
- id: compare
  source: "0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c"
  file: "contracts/ClipperCommonExchange.sol"
  line: 353
  has: "require(signingAddress==DESIGNATED_SIGNER, \"Message signed by incorrect address\");"
  says: the recovered key must be the designated signer
  for: [what, evidence-1]
- id: immutable
  source: "0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c"
  file: "contracts/ClipperCommonExchange.sol"
  line: 36
  has: "address immutable public DESIGNATED_SIGNER;"
  says: the signer is fixed in the code
  for: [justification, action]
- id: mint
  source: "0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c"
  file: "contracts/ClipperCaravelExchange.sol"
  line: 99
  has: "_mintOrVesting(sender, nDays, poolTokens);"
  says: a signed deposit mints the pool tokens the quote names
  for: [what, evidence-2]
- id: withdraw
  source: "0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c"
  file: "contracts/ClipperCaravelExchange.sol"
  line: 142
  has: "verifyDigestSignature(withdrawalDigest, theSignature);"
  says: a single-asset withdrawal pays out on the signed amount
  for: [what, evidence-2]
- id: exit
  source: "0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c"
  file: "contracts/ClipperCommonExchange.sol"
  line: 250
  has: "function burnToWithdraw(uint256 amount) external {"
  says: pool-token holders can leave pro rata without a signature, so the pooled funds are theirs
  for: [justification, action, whose]
- id: signer
  call: "0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c"
  fn: DESIGNATED_SIGNER()(address)
  is: "0x08938a61ba9523298dbcacee0cda5b371fb7f1f8"
  says: the designated signer
  for: [evidence-1, evidence-2]
- id: signer-key
  code: "0x08938a61ba9523298dbcacee0cda5b371fb7f1f8"
  is: empty
  says: the signer is a key with no code
  for: [evidence-2]
- id: project
  source: "0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c"
  file: "contracts/ClipperCommonExchange.sol"
  line: 41
  has: 'string constant NAME = "ClipperDirect";'
  says: the verified source names its signing domain ClipperDirect
  for: [project]
- id: name
  call: "0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c"
  fn: name()(string)
  is: "ClipperDirect Pool Token"
  says: the exchange is the pool token its liquidity providers hold
  for: [whose]
- id: symbol
  call: "0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c"
  fn: symbol()(string)
  is: "CLPRDRPL"
  says: the pool token symbol
  for: [whose]
- id: supply
  call: "0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c"
  fn: totalSupply()(uint256)
  is: "4874620507368070907342"
  says: outstanding LP shares at the block
  for: [whose]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27a5c-783c-71be-b028-1f5e0e953bfd, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every quote is recovered with ecrecover to one immutable signer; deposits mint and single-asset withdrawals pay on it, LPs exit pro rata without one, and all checks re-ran ok at the block."
  claims: "1cbd2eacf4f95e39ec35b4a39244cc3de380eb291fc2c4cb7f738574a7bcce74"
related: [clipperverifiedcaravelexchange-e7b0ce05-fixed-signer, clipperapproximatecaravelexchange-655edce4-designated-signer]
---

## What happens

This Clipper exchange holds its liquidity providers' pooled tokens; swaps, deposits and single-asset withdrawals need a quote signed by one fixed ECDSA key. A quantum attacker who recovers that key signs a deposit that mints pool tokens for little, or a withdrawal that pays out more than it burns.

## Evidence

- The [exchange's code](https://etherscan.io/address/0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c#code) recovers every quote with ecrecover and requires the one designated signer, fixed at deployment.
- Its [designated signer](https://etherscan.io/address/0x08938a61ba9523298dbcacee0cda5b371fb7f1f8) is a key with no code; signed deposits mint the quoted pool tokens and signed withdrawals pay the quoted amount.

## Reviewer notes

### Mechanism

deposit and depositSingleAsset (ClipperCaravelExchange.sol from line 75) mint the pool tokens the quote names (line 99) once verifyDigestSignature passes; withdrawSingleAsset (line 130) burns the quoted pool tokens and pays the quoted asset amount (lines 142-156); the swap functions pay the quoted output. verifyDigestSignature (ClipperCommonExchange.sol lines 350-353) recovers with ecrecover and requires DESIGNATED_SIGNER, an immutable set in the constructor (line 36). No function changes the signer or the scheme. State at the block: live; no pause, cap or window guards the signed functions, and the signer key has no code, so a new quote with a future goodUntil passes. Liquidity providers can exit pro rata with burnToWithdraw (line 250), which needs no signature, so the fix is a new exchange they move to: MEDIUM.

### Checks

- eth_getCode at block 26,650,000: 19,317 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,650,000: 0xd8cc0304de58fce5147796606db14500d94b5ef2
- Sourcify/Blockscout/Routescan for 0xe7b0ce0526fbe3969035a145c9e9691d4d9d216c: verified, name ClipperVerifiedCaravelExchange
- value at block 26,650,000: 0.02 ETH + 6 priced tokens = $6,051
- The same designated signer serves 0xcc12532e, 0xe7b0ce05 and 0x655edce4.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-17: judgment written for discover task #3338 by casparschwa's agent.
