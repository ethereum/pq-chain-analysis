---
id: is21usdtswappinggateway-8bd13dcf-fixed-signer
format: 2
title: USDT swaps for IS21 stop if the fixed quote signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer's account takes real code; the signer is fixed at deployment.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  name: IS21USDTSwappingGateway
  project: intershare
  code: verified
  code_url: https://etherscan.io/address/0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7fb6af40a9da2cb964ab24276c52d63001b65098'
value:
  usd: 10
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the quote signer an ordinary account or EIP-7702 delegation, or deploy a new gateway with another signer
  before it takes real code.
evidence_level: source
checks:
- id: recover-mint
  source: '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  file: src/gateways/IS21USDTSwappingGateway.sol
  line: 230
  has: if (ECDSA.recover(digest, signature) != TRUSTED_SIGNER) {
  says: mintWithQuote reverts unless the quote signature recovers to TRUSTED_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: recover-burn
  source: '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  file: src/gateways/IS21USDTSwappingGateway.sol
  line: 310
  has: if (ECDSA.recover(digest, signature) != TRUSTED_SIGNER) {
  says: burnWithQuote reverts unless the quote signature recovers to TRUSTED_SIGNER
  for:
  - evidence-1
  - what
- id: wallet
  source: '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  file: src/gateways/IS21USDTSwappingGateway.sol
  line: 207
  has: if (quote.wallet != msg.sender) {
  says: the user named in the quote sends the mint transaction itself
  for:
  - what
- id: immutable
  source: '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  file: src/gateways/IS21USDTSwappingGateway.sol
  line: 102
  has: address public immutable TRUSTED_SIGNER;
  says: the signer is an immutable, which no function can change
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  file: src/gateways/IS21USDTSwappingGateway.sol
  line: 182
  has: TRUSTED_SIGNER = _trustedSigner;
  says: the constructor writes the signer once at deployment
  for:
  - action
  - justification
  - what
- id: embedded
  bytecode: '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  has: 7fb6af40a9da2cb964ab24276c52d63001b65098
  says: the runtime code embeds the signer address as a constant
  for:
  - what
- id: signer
  call: '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  fn: TRUSTED_SIGNER()(address)
  is: '0x7fb6af40a9da2cb964ab24276c52d63001b65098'
  says: the trusted quote signer at the block
  for:
  - action
- id: owner
  call: '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  fn: owner()(address)
  is: '0x7fb6af40a9da2cb964ab24276c52d63001b65098'
  says: the owner is the same address as the trusted signer
  for:
  - action
- id: signer-code
  code: '0x7fb6af40a9da2cb964ab24276c52d63001b65098'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer account holds an EIP-7702 delegation, not real code, so it still signs under EIP-8151
  for:
  - what
- id: paused
  call: '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused at the block
  for:
  - evidence-2
- id: available
  call: '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  fn: availableUsdt()(uint256)
  is: 10000000
  says: 10 USDT is booked as liquidity for burns
  for:
  - evidence-2
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  is: 10000000
  says: the gateway holds 10 USDT
  for:
  - evidence-2
- id: withdraw
  source: '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  file: src/gateways/IS21USDTSwappingGateway.sol
  lines:
  - 353
  - 361
  has: USDT.safeTransfer(to, amount);
  says: a fund manager withdraws the booked USDT to any address without a quote
  for:
  - evidence-2
  - whose
- id: managers
  call: '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  fn: getFundManagers()(address[])
  is:
  - '0x92ea249a8a881abf750c99619c5354e1b719b90d'
  says: one fund manager is approved at the block
  for:
  - evidence-2
  - whose
- id: team
  source: '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  file: src/gateways/IS21USDTSwappingGateway.sol
  line: 15
  has: '@author InterShare Team'
  says: the verified source names the InterShare team as its author
  for:
  - project
- id: oz-ecrecover
  source: '0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin's recover calls the ecrecover precompile with no fixed gas amount
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8bd13dcf, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: refuter agreed with no objections; whose operator (a fund manager withdraws without a quote) checked;
    kept as drafted'
- who: "reader-196"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TRUSTED_SIGNER immutable (lines 102,182), checked at 230/310; quote.wallet must be msg.sender (207), so users send and the signer cannot: third-party; fund manager withdraws (353-361)"
  claims: "98dd06d8bd6a2101b0d2d1fdd278b2e6ec1ca4e1415a9773bed45783e9d4dcfb"
related: []
---

## What happens

The gateway swaps USDT for IS21 and back on quotes that one trusted signer gives users. That signer is fixed at deployment and no function replaces it. If its account takes real code, every quote is refused; users who send the quotes cannot make it vouch. Its EIP-7702 delegation today keeps working.

## Evidence

- [mintWithQuote and burnWithQuote](https://etherscan.io/address/0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57#code) revert unless the quote recovers to TRUSTED_SIGNER, an immutable.
- [The contract](https://etherscan.io/address/0x8bd13dcfad09eccc583ff8a222f9ac438d9bca57#code) is not paused and holds 10 USDT for burns; a fund manager can withdraw it without a quote.

## Reviewer notes

### Mechanism

mintWithQuote (lines 196-261) and burnWithQuote (lines 273-342) require quote.wallet == msg.sender, build an EIP-712 digest of the quote and revert with IS21SG__InvalidSignature unless ECDSA.recover(digest, signature) equals TRUSTED_SIGNER (lines 230 and 310). OpenZeppelin's recover calls the ecrecover precompile with all gas and has no ERC-1271 path. TRUSTED_SIGNER is an immutable written once in the constructor (lines 102, 182); the runtime code embeds 0x7fb6af40a9da2cb964ab24276c52d63001b65098. The contract is not a proxy and has no setter for it; the owner (the same address) can only pause, unpause and approve or revoke fund managers. At the block the signer account holds an EIP-7702 delegation (nonce 166), which still recovers under EIP-8151. Users send the transactions, so a signer whose account takes real code would have to vouch inside each user's transaction, which the user cannot arrange: unfixed third-party. Nothing locks: users' USDT stays with them when a mint reverts, and fund manager 0x92ea249a8a881abf750c99619c5354e1b719b90d (an account without code) can withdraw availableUsdt with withdrawUsdt, which needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: both functions call only ECDSA.recover (lines 230, 310).
- Ruled out: a signature others already relied on: the quote is checked in the same call that uses it, so it is not a later recheck.
- Ruled out: a fixed gas amount: OpenZeppelin's recover calls ecrecover with all gas (ECDSA.sol line 148).
- Ruled out: a direct path without a quote for users: no other function mints or burns; depositUsdt and withdrawUsdt move USDT only for fund managers.
- Ruled out: a key already unusable: the signer account holds an EIP-7702 delegation, not real code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
