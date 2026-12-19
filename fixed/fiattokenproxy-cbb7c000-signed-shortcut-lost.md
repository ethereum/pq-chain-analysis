---
id: fiattokenproxy-cbb7c000-signed-shortcut-lost
format: 2
title: cbBTC holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  name: FiatTokenV2_1
  project: coinbase
  code: verified
  code_url: https://etherscan.io/address/0x7458bfdc30034eb860b265e6068121d18fa5aa72#code
  proxy_of: '0x7458bfdc30034eb860b265e6068121d18fa5aa72'
  copies: 7
  family: 56e8ea9990520420c2702e6ceaf7efbe
  upgradeable: 'yes'
  admin: '0x42d90b3faf2287475cdc863706bd7cc3e938c2af'
value:
  usd: 6887
  whose: users
  basis: held
activity:
  txs_90d: 207285
impact: liveness
action: Tell holders that permit and signed authorizations stop once their account takes real code; direct approve
  and transfer keep working.
evidence_level: source
checks:
- id: impl
  storage: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x0000000000000000000000007458bfdc30034eb860b265e6068121d18fa5aa72'
  says: the proxy's implementation slot holds FiatTokenV2_1 0x7458bfdc...aa72
  for:
  - proxy_of
  - what
- id: islot
  source: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  file: UpgradeabilityProxy.sol
  line: 52
  has: private constant IMPLEMENTATION_SLOT = 0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3;
  says: the proxy delegates to the address in this implementation slot
  for:
  - proxy_of
- id: adminslot
  storage: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x00000000000000000000000042d90b3faf2287475cdc863706bd7cc3e938c2af'
  says: the proxy's admin slot holds 0x42d90b3f...c2af
  for:
  - admin
  - upgradeable
- id: upgrade
  source: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  file: AdminUpgradeabilityProxy.sol
  line: 113
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy admin can replace the implementation
  for:
  - admin
  - upgradeable
- id: v21
  source: '0x7458bfdc30034eb860b265e6068121d18fa5aa72'
  file: FiatTokenV2_1.sol
  line: 35
  has: contract FiatTokenV2_1 is FiatTokenV2 {
  says: the implementation is the verified contract FiatTokenV2_1
  for:
  - what
- id: name
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: name()(string)
  is: Coinbase Wrapped BTC
  says: the token's name on chain is Coinbase Wrapped BTC
  for:
  - project
  - what
- id: symbol
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: symbol()(string)
  is: cbBTC
  says: the token's symbol is cbBTC
  for:
  - notes
- id: supply
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: totalSupply()(uint256)
  is: '5314813718129'
  says: '53,148.14 cbBTC (8 decimals) are outstanding: the token is in use'
  for:
  - what
  - whose
- id: paused
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  is: '6622599097'
  says: the token address itself holds 6,622.60 USDC
  for:
  - notes
- id: permit-match
  source: '0x7458bfdc30034eb860b265e6068121d18fa5aa72'
  file: EIP2612.sol
  line: 81
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner,
  says: permit requires the recovered signer to be the owner named
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x7458bfdc30034eb860b265e6068121d18fa5aa72'
  file: EIP2612.sol
  line: 85
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - evidence-1
  - whose
- id: twa-match
  source: '0x7458bfdc30034eb860b265e6068121d18fa5aa72'
  file: EIP3009.sol
  line: 112
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: transferWithAuthorization requires the recovered signer to be the payer named
  for:
  - action
  - evidence-2
  - justification
  - what
- id: twa-act
  source: '0x7458bfdc30034eb860b265e6068121d18fa5aa72'
  file: EIP3009.sol
  line: 117
  has: _transfer(from, to, value);
  says: a valid authorization moves the named payer's tokens
  for:
  - evidence-2
  - whose
- id: rwa-match
  source: '0x7458bfdc30034eb860b265e6068121d18fa5aa72'
  file: EIP3009.sol
  line: 158
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: receiveWithAuthorization requires the recovered signer to be the payer named
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x7458bfdc30034eb860b265e6068121d18fa5aa72'
  file: EIP712.sol
  line: 85
  has: return ECRecover.recover(digest, v, r, s);
  says: EIP712.recover hands the signature to ECRecover
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x7458bfdc30034eb860b265e6068121d18fa5aa72'
  file: ECRecover.sol
  lines:
  - 70
  - 71
  has: address signer = ecrecover(digest, v, r, s);
  says: ECRecover uses plain ecrecover and reverts on a zero result
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0x7458bfdc30034eb860b265e6068121d18fa5aa72'
  file: FiatTokenV1.sol
  lines:
  - 208
  - 218
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer-direct
  source: '0x7458bfdc30034eb860b265e6068121d18fa5aa72'
  file: FiatTokenV1.sol
  lines:
  - 272
  - 282
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0x7458bfdc30034eb860b265e6068121d18fa5aa72'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7458bfdc30034eb860b265e6068121d18fa5aa72'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-bytes-permit
  selector: '0x7458bfdc30034eb860b265e6068121d18fa5aa72'
  fn: permit(address,address,uint256,uint256,bytes)
  absent: true
  says: the code has no bytes-signature permit, unlike FiatToken v2.2
  for:
  - notes
- id: full-gas
  bytecode: '0x7458bfdc30034eb860b265e6068121d18fa5aa72'
  has: 6020604051602081039080840390855afa15
  says: the precompile is called with no fixed gas amount (GAS, STATICCALL)
  for:
  - notes
- id: r-8151
  replay: '0xa462647e02b0b9f6aa35c6d83f03f638632008b4eaacad8faa1dbe91709fe33e'
  run: eip8151
  ok: true
  says: the family's real signed transaction succeeds under EIP-8151 alone
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cbb7c000, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: cbBTC FiatTokenProxy on FiatTokenV2_1 (proxy admin 0x42d9...c2af, owner 0xbbc9...db4f): permit
    and EIP-3009 transfer/receive authorizations recover by plain ecrecover against the named holder (no ERC-1271),
    beside approve and transfer with the same pause/blacklist gates. 53,148.14 cbBTC. LOW -> INFORMATIONAL PQ-19,
    liveness, users. Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team coinbase rests on `name`: Coinbase Wrapped BTC"
  claims: "78776a46cb98fc31f65a7ed139167bf400f9a95d2518306e141929aa22f9ff7f"
related: []
---

## What happens

Coinbase Wrapped BTC lets holders of its 53,148.14 cbBTC approve or pay by ECDSA signature (permit, transferWithAuthorization, receiveWithAuthorization) or by direct approve and transfer calls. A holder whose account takes real code loses the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7458bfdc30034eb860b265e6068121d18fa5aa72#code) recovers the signer with ECDSA and requires it to equal the owner named; the code never asks the owner's account.
- [transferWithAuthorization and receiveWithAuthorization](https://etherscan.io/address/0x7458bfdc30034eb860b265e6068121d18fa5aa72#code) require the recovered signer to equal the payer named, then move that payer's tokens.
- [approve and transfer](https://etherscan.io/address/0x7458bfdc30034eb860b265e6068121d18fa5aa72#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

The address is a FiatTokenProxy whose implementation slot (0x7050c9e0...f8c3) holds FiatTokenV2_1 0x7458bfdc30034eb860b265e6068121d18fa5aa72; the token answers name Coinbase Wrapped BTC, symbol cbBTC. permit (FiatTokenV2 190-200, EIP2612 61-86) requires EIP712.recover(...) == owner (line 81) and sets the owner's allowance (line 85). transferWithAuthorization and receiveWithAuthorization (EIP3009 89-118 and 134-164) require the recovered signer to equal from (lines 112, 158) and transfer from's tokens (lines 117, 163); receive also requires the caller to be the payee (line 145). EIP712.recover calls ECRecover.recover (EIP712 line 85), which uses plain ecrecover and reverts on a zero result (ECRecover lines 70-71). approve (FiatTokenV1 208-218) and transfer (272-282) act for msg.sender with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so the signed functions revert for it; an EIP-7702 delegation still recovers. This version has no bytes-signature overloads and no ERC-1271 call: neither the bytes permit selector 0x9fd5a6cf nor 0x1626ba7e is in the implementation's code. The token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 route (as in FiatToken v2.2's SignatureChecker): the implementation is FiatTokenV2_1, with no isValidSignature selector (0x1626ba7e or 0x20c13b0b) and no bytes-signature permit (0x9fd5a6cf) in its code.
- Ruled out: a fixed gas amount on the recovery: the implementation calls the precompile through Solidity's plain ecrecover sequence (GAS, STATICCALL), with no fixed gas amount.
- Ruled out: cancelAuthorization (EIP3009 lines 174-195) has no direct twin, but an authorization signed before the holder takes real code stops recovering anyway, so it needs no cancelling.
- Ruled out: signature checked again later: each signed function acts in the same call; nobody relies on the signature afterwards.
- Ruled out: the held value as the exposure: the address itself holds 6,622.60 USDC; the holders' balances make up the 53,148.14 cbBTC supply, and nothing of theirs is locked since approve and transfer stay open.
- Ruled out: a break with nobody migrating: the family's replay 0xa462647e02b0b9f6aa35c6d83f03f638632008b4eaacad8faa1dbe91709fe33e succeeds under EIP-8151 alone; it fails only with test code at the signer. Not cited.
- Ruled out: the old filing: the format-1 card fiattokenv2-1-cbb7c000-signed-shortcut-lost rated this LOW; a key holder that must move its own account to real code first is a migration notice, so it is INFORMATIONAL. The tool read the owner 0xbbc9b6001cf0a4fccffab7bdda1ab16cafb9db4f as admin; the proxy's admin slot holds 0x42d90b3faf2287475cdc863706bd7cc3e938c2af.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-07: name from the implementation.
