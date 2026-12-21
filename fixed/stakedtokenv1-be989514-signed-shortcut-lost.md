---
id: stakedtokenv1-be989514-signed-shortcut-lost
format: 2
title: cbETH holders whose accounts take real code lose permit and signed transfers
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
  address: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  name: StakedTokenV1
  project: coinbase
  code: verified
  code_url: https://etherscan.io/address/0x31724ca0c982a31fbb5c57f4217ab585271fc9a5#code
  proxy_of: '0x31724ca0c982a31fbb5c57f4217ab585271fc9a5'
  copies: 2
  family: a89eb8f1fe965079c5a9c052f97bfe5c
  upgradeable: 'yes'
  admin: '0xeee4ac8a22a6b310c53d59a7d59b3e0336c19577'
value:
  usd: 387
  basis: held
activity:
  txs_90d: 17751
impact: liveness
action: Tell holders that permit and signed authorizations stop once their account takes real code; direct approve
  and transfer keep working.
evidence_level: source
checks:
- id: impl
  storage: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x00000000000000000000000031724ca0c982a31fbb5c57f4217ab585271fc9a5'
  says: the proxy's implementation slot holds StakedTokenV1 0x31724ca0...c9a5
  for:
  - name
  - proxy_of
  - what
- id: islot
  source: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  file: UpgradeabilityProxy.sol
  line: 52
  has: private constant IMPLEMENTATION_SLOT = 0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3;
  says: the proxy delegates to the address in this implementation slot
  for:
  - proxy_of
- id: adminslot
  storage: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x000000000000000000000000eee4ac8a22a6b310c53d59a7d59b3e0336c19577'
  says: the proxy's admin slot holds 0xeee4ac8a...9577
  for:
  - admin
  - upgradeable
- id: upgrade
  source: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  file: AdminUpgradeabilityProxy.sol
  line: 113
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy admin can replace the implementation
  for:
  - admin
  - upgradeable
- id: staked
  source: '0x31724ca0c982a31fbb5c57f4217ab585271fc9a5'
  file: StakedTokenV1.sol
  line: 33
  has: contract StakedTokenV1 is FiatTokenV2_1 {
  says: the implementation is the verified contract StakedTokenV1, built on FiatTokenV2_1
  for:
  - name
  - what
- id: name
  call: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  fn: name()(string)
  is: Coinbase Wrapped Staked ETH
  says: the token's name on chain is Coinbase Wrapped Staked ETH
  for:
  - project
  - what
- id: symbol
  call: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  fn: symbol()(string)
  is: cbETH
  says: the token's symbol is cbETH
  for:
  - notes
- id: supply
  call: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  fn: totalSupply()(uint256)
  is: '393750601365061869784889'
  says: '393,750.60 cbETH (18 decimals) are outstanding: the token is in use'
  for:
  - what
- id: paused
  call: '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: cbbtc-held
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbe9895146f7af43049ca1c1ae358b0541ea49704'
  is: '595211'
  says: the token address itself holds 0.00595211 cbBTC
  for:
  - notes
- id: permit-match
  source: '0x31724ca0c982a31fbb5c57f4217ab585271fc9a5'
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
  source: '0x31724ca0c982a31fbb5c57f4217ab585271fc9a5'
  file: EIP2612.sol
  line: 85
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - evidence-1
- id: twa-match
  source: '0x31724ca0c982a31fbb5c57f4217ab585271fc9a5'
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
  source: '0x31724ca0c982a31fbb5c57f4217ab585271fc9a5'
  file: EIP3009.sol
  line: 117
  has: _transfer(from, to, value);
  says: a valid authorization moves the named payer's tokens
  for:
  - evidence-2
- id: rwa-match
  source: '0x31724ca0c982a31fbb5c57f4217ab585271fc9a5'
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
  source: '0x31724ca0c982a31fbb5c57f4217ab585271fc9a5'
  file: EIP712.sol
  line: 85
  has: return ECRecover.recover(digest, v, r, s);
  says: EIP712.recover hands the signature to ECRecover
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x31724ca0c982a31fbb5c57f4217ab585271fc9a5'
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
  source: '0x31724ca0c982a31fbb5c57f4217ab585271fc9a5'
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
  source: '0x31724ca0c982a31fbb5c57f4217ab585271fc9a5'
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
  bytecode: '0x31724ca0c982a31fbb5c57f4217ab585271fc9a5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x31724ca0c982a31fbb5c57f4217ab585271fc9a5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-bytes-permit
  selector: '0x31724ca0c982a31fbb5c57f4217ab585271fc9a5'
  fn: permit(address,address,uint256,uint256,bytes)
  absent: true
  says: the code has no bytes-signature permit, unlike FiatToken v2.2
  for:
  - notes
- id: full-gas
  bytecode: '0x31724ca0c982a31fbb5c57f4217ab585271fc9a5'
  has: 6020604051602081039080840390855afa15
  says: the precompile is called with no fixed gas amount (GAS, STATICCALL)
  for:
  - notes
- id: r-8151
  replay: '0xc1b360cb8dec6c39519569cc0b8ffe11b968145ef7c886d57c109de1a6089b47'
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
- who: r-be989514, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: cbETH proxy (StakedTokenV1 on FiatTokenV2_1): permit and transfer/receive authorizations ECDSA
    only (no ERC-1271) beside approve and transfer; 393,750 cbETH outstanding; admin 0xeee4...9577 can upgrade.
    LOW -> INFORMATIONAL PQ-19, liveness. Refuter agreed; the reader unset whose because the card''s $387 is stray
    cbBTC stuck at the token address.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team coinbase rests on `name`: Coinbase Wrapped Staked ETH"
  claims: "e0d630a2c249151c2557f45e191ab26c5bae3f0271887ec0bbf3670e34552cd8"
related: []
---

## What happens

Coinbase Wrapped Staked ETH lets holders of its 393,750.60 cbETH approve or pay by ECDSA signature (permit, transferWithAuthorization, receiveWithAuthorization) or by direct approve and transfer. A holder whose account takes real code loses the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x31724ca0c982a31fbb5c57f4217ab585271fc9a5#code) recovers the signer with ECDSA and requires it to equal the owner named; the code never asks the owner's account.
- [transferWithAuthorization and receiveWithAuthorization](https://etherscan.io/address/0x31724ca0c982a31fbb5c57f4217ab585271fc9a5#code) require the recovered signer to equal the payer named, then move that payer's tokens.
- [approve and transfer](https://etherscan.io/address/0x31724ca0c982a31fbb5c57f4217ab585271fc9a5#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

The address is a FiatTokenProxy whose implementation slot (0x7050c9e0...f8c3) holds StakedTokenV1 0x31724ca0c982a31fbb5c57f4217ab585271fc9a5, which extends FiatTokenV2_1; the token answers name Coinbase Wrapped Staked ETH, symbol cbETH. permit (FiatTokenV2 190-200, EIP2612 61-86) requires EIP712.recover(...) == owner (line 81) and sets the owner's allowance (line 85). transferWithAuthorization and receiveWithAuthorization (EIP3009 89-118 and 134-164) require the recovered signer to equal from (lines 112, 158) and transfer from's tokens (lines 117, 163); receive also requires the caller to be the payee (line 145). EIP712.recover calls ECRecover.recover (EIP712 line 85), which uses plain ecrecover and reverts on a zero result (ECRecover lines 70-71). approve (FiatTokenV1 208-218) and transfer (272-282) act for msg.sender with no signature, so a holder with real code keeps both acts by direct call. StakedTokenV1 adds only an oracle-set exchange rate (onlyOracle, lines 63-108) with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 route (as in FiatToken v2.2's SignatureChecker): the implementation is StakedTokenV1 on FiatTokenV2_1, with no isValidSignature selector (0x1626ba7e or 0x20c13b0b) and no bytes-signature permit (0x9fd5a6cf) in its code.
- Ruled out: a fixed gas amount on the recovery: the implementation calls the precompile through Solidity's plain ecrecover sequence (GAS, STATICCALL), with no fixed gas amount.
- Ruled out: cancelAuthorization (EIP3009 lines 174-195) has no direct twin, but an authorization signed before the holder takes real code stops recovering anyway, so it needs no cancelling.
- Ruled out: signature checked again later: each signed function acts in the same call; nobody relies on the signature afterwards.
- Ruled out: the held value as the exposure: the address itself holds 0.00595211 cbBTC; the holders' balances make up the 393,750.60 cbETH supply, and nothing of theirs is locked since approve and transfer stay open.
- Ruled out: a break with nobody migrating: the family's replay 0xc1b360cb8dec6c39519569cc0b8ffe11b968145ef7c886d57c109de1a6089b47 (selector 0x13d79a0b, a settlement that bundles other steps) succeeds under EIP-8151 alone; its failure with test code at the signer is not cited, since other steps may check the same signer.
- Ruled out: the old filing: the format-1 card stakedtokenv1-be989514-signed-shortcut-lost rated this LOW; a key holder that must move its own account to real code first is a migration notice, so it is INFORMATIONAL. The tool read the owner 0x4b8741c89abff2562e854899e24d67a36406ea03 as admin; the proxy's admin slot holds 0xeee4ac8a22a6b310c53d59a7d59b3e0336c19577, which can upgrade.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
