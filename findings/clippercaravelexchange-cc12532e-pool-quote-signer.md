---
id: clippercaravelexchange-cc12532e-pool-quote-signer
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
  address: "0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7"
  name: "ClipperCaravelExchange"
  project: clipper
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x6538118df30c16e638ada9b2ee36d71d95c85600"
value:
  usd: 183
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
  source: "0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7"
  file: "contracts/ClipperCommonExchange.sol"
  line: 351
  has: "address signingAddress = ecrecover(theDigest, theSignature.v, theSignature.r, theSignature.s);"
  says: every quote is recovered with ecrecover
  for: [what, evidence-1]
- id: compare
  source: "0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7"
  file: "contracts/ClipperCommonExchange.sol"
  line: 353
  has: "require(signingAddress==DESIGNATED_SIGNER, \"Message signed by incorrect address\");"
  says: the recovered key must be the designated signer
  for: [what, evidence-1]
- id: immutable
  source: "0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7"
  file: "contracts/ClipperCommonExchange.sol"
  line: 36
  has: "address immutable public DESIGNATED_SIGNER;"
  says: the signer is fixed in the code
  for: [justification, action]
- id: mint
  source: "0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7"
  file: "contracts/ClipperCaravelExchange.sol"
  line: 99
  has: "_mintOrVesting(sender, nDays, poolTokens);"
  says: a signed deposit mints the pool tokens the quote names
  for: [what, evidence-2]
- id: withdraw
  source: "0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7"
  file: "contracts/ClipperCaravelExchange.sol"
  line: 142
  has: "verifyDigestSignature(withdrawalDigest, theSignature);"
  says: a single-asset withdrawal pays out on the signed amount
  for: [what, evidence-2]
- id: exit
  source: "0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7"
  file: "contracts/ClipperCommonExchange.sol"
  line: 250
  has: "function burnToWithdraw(uint256 amount) external {"
  says: pool-token holders can leave pro rata without a signature, so the pooled funds are theirs
  for: [justification, action, whose]
- id: signer
  call: "0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7"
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
  source: "0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7"
  file: "contracts/ClipperCommonExchange.sol"
  line: 41
  has: "string constant NAME = 'ClipperDirect';"
  says: the verified source names its signing domain ClipperDirect
  for: [project]
- id: name
  call: "0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7"
  fn: name()(string)
  is: "ClipperDirect Pool Token"
  says: the exchange is the pool token its liquidity providers hold
  for: [whose]
- id: symbol
  call: "0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7"
  fn: symbol()(string)
  is: "CLPRDRPL"
  says: the pool token symbol
  for: [whose]
- id: supply
  call: "0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7"
  fn: totalSupply()(uint256)
  is: "268580126895925886976"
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
  note: "tools/verify_card.py, another model, from --prepare: The code recovers every quote with ecrecover to one immutable signer; deposits mint and withdrawals pay on that quote, LPs can exit pro rata, and all checks re-ran ok at block 26,650,000."
  claims: "918e02844aed9c2e1a3c5ae4e5d8a04e5eb0ed5d5bab02aab94fb1c8712e4e0b"
related: [clippercaravelexchange-cc12532e-fixed-signer, clipperapproximatecaravelexchange-655edce4-designated-signer]
---

## What happens

This Clipper exchange holds its liquidity providers' pooled tokens; swaps, deposits and single-asset withdrawals need a quote signed by one fixed ECDSA key. A quantum attacker who recovers that key signs a deposit that mints pool tokens for little, or a withdrawal that pays out more than it burns.

## Evidence

- The [exchange's code](https://etherscan.io/address/0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7#code) recovers every quote with ecrecover and requires the one designated signer, fixed at deployment.
- Its [designated signer](https://etherscan.io/address/0x08938a61ba9523298dbcacee0cda5b371fb7f1f8) is a key with no code; signed deposits mint the quoted pool tokens and signed withdrawals pay the quoted amount.

## Reviewer notes

### Mechanism

deposit and depositSingleAsset (ClipperCaravelExchange.sol from line 75) mint the pool tokens the quote names (line 99) once verifyDigestSignature passes; withdrawSingleAsset (line 130) burns the quoted pool tokens and pays the quoted asset amount (lines 142-156); the swap functions pay the quoted output. verifyDigestSignature (ClipperCommonExchange.sol lines 350-353) recovers with ecrecover and requires DESIGNATED_SIGNER, an immutable set in the constructor (line 36). No function changes the signer or the scheme. State at the block: live; no pause, cap or window guards the signed functions, and the signer key has no code, so a new quote with a future goodUntil passes. Liquidity providers can exit pro rata with burnToWithdraw (line 250), which needs no signature, so the fix is a new exchange they move to: MEDIUM.

### Checks

- eth_getCode at block 26,650,000: 14,776 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,650,000: 0x6538118df30c16e638ada9b2ee36d71d95c85600
- Sourcify/Blockscout/Routescan for 0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7: verified, name ClipperCaravelExchange
- value at block 26,650,000: 0.00 ETH + 5 priced tokens = $183
- The same designated signer serves 0xcc12532e, 0xe7b0ce05 and 0x655edce4.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-17: judgment written for discover task #3338 by casparschwa's agent.
