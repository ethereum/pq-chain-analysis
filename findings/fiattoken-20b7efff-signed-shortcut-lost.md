---
id: fiattoken-20b7efff-signed-shortcut-lost
format: 2
title: gtXRP holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve and transfer
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20b7efff8e962fc22fb77458fa9b34ea1ce6ce27'
  name: FiatToken
  project: gate
  code: verified
  code_url: https://etherscan.io/address/0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941#code
  proxy_of: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  copies: 8
  family: d2d3a989a1d00529e520dfe388bee108
  upgradeable: 'yes'
  admin: '0x6a32eae1bf3f0527f6248e53ad89f2211bd919fc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve and transfer directly, not by signature, before their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x20b7efff8e962fc22fb77458fa9b34ea1ce6ce27'
  fn: name()(string)
  is: Gate Wrapped XRP
  says: the token's on-chain name is Gate Wrapped XRP
  for:
  - project
- id: symbol
  call: '0x20b7efff8e962fc22fb77458fa9b34ea1ce6ce27'
  fn: symbol()(string)
  is: gtXRP
  says: the token's symbol is gtXRP
  for:
  - notes
- id: supply
  call: '0x20b7efff8e962fc22fb77458fa9b34ea1ce6ce27'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens are minted at this address at the block
  for:
  - what
- id: owner
  call: '0x20b7efff8e962fc22fb77458fa9b34ea1ce6ce27'
  fn: owner()(address)
  is: '0x6a32eAe1bf3f0527f6248E53AD89F2211bD919fc'
  says: the owner is 0x6a32eAe1bf3f0527f6248E53AD89F2211bD919fc
  for:
  - what
- id: owner-code
  code: '0x6a32eae1bf3f0527f6248e53ad89f2211bd919fc'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: paused
  call: '0x20b7efff8e962fc22fb77458fa9b34ea1ce6ce27'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: mint
  call: '0x20b7efff8e962fc22fb77458fa9b34ea1ce6ce27'
  fn: mint(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x6a32eae1bf3f0527f6248e53ad89f2211bd919fc'
  is: 'true'
  says: a mint call from the owner succeeds
  for:
  - what
- id: impl-slot
  storage: '0x20b7efff8e962fc22fb77458fa9b34ea1ce6ce27'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  says: the implementation slot holds 0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941
  for:
  - notes
- id: proxy-code
  code: '0x20b7efff8e962fc22fb77458fa9b34ea1ce6ce27'
  is: contract
  bytes: 170
  says: this address holds 170 bytes of proxy code
  for:
  - notes
- id: permit-fn
  source: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  file: contracts/FiatToken.sol
  line: 194
  has: function permit(
  says: permit is an external function of this token
  for:
  - what
- id: permit-recover
  source: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  file: contracts/EIP2612.sol
  line: 81
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twa-recover
  source: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  file: contracts/EIP3009.sol
  line: 112
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from
  says: a signed transfer recovers the payer with ECDSA and requires it to equal the payer
  for:
  - evidence-2
  - what
- id: rwa-recover
  source: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  file: contracts/EIP3009.sol
  line: 158
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from
  says: a receive authorization recovers the payer the same way
  for:
  - what
- id: cancel-recover
  source: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  file: contracts/EIP3009.sol
  line: 189
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == authorizer
  says: cancelling an authorization needs the authorizer's signature too
  for:
  - notes
- id: ecrecover
  source: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  file: contracts/util/ECRecover.sol
  line: 70
  has: address signer = ecrecover(digest, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - notes
- id: approve-fn
  source: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  file: contracts/base/BaseFiatToken.sol
  line: 228
  has: function approve(address spender, uint256 value)
  says: approve is an external function of this token
  for:
  - notes
- id: approve-body
  source: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  file: contracts/base/BaseFiatToken.sol
  line: 237
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer-fn
  source: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  file: contracts/base/BaseFiatToken.sol
  line: 294
  has: function transfer(address to, uint256 value)
  says: transfer is an external function of this token
  for:
  - notes
- id: transfer-body
  source: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  file: contracts/base/BaseFiatToken.sol
  line: 303
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-selector
  selector: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code carries permit
  for:
  - notes
- id: twa-selector
  selector: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: the implementation's code carries transferWithAuthorization
  for:
  - notes
- id: approve-selector
  selector: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  fn: approve(address,uint256)
  says: the implementation's code carries approve
  for:
  - notes
- id: transfer-selector
  selector: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  fn: transfer(address,uint256)
  says: the implementation's code carries transfer
  for:
  - notes
- id: no-1271
  bytecode: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: impl-owner
  call: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation has no owner, so it is not initialized itself
  for:
  - notes
- id: impl-name
  call: '0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941'
  fn: name()(string)
  is: ''
  says: the implementation has no name, so it was never initialized itself
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-20b7efff, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: gtXRP (Gate Wrapped XRP), a FiatToken proxy whose implementation 0x5e604474 holds the verified source:
    permit and both EIP-3009 signed transfers compare the ECDSA recovery with the holder or payer and have no ERC-1271
    path, while approve and transfer stay open, tested from an account with code. The token has no supply and 0
    calls in 90 days at the block, and its owner is a codeless EOA with nonce 7 that can still mint, so the card
    says the signed paths are open to a later holder; it is filed under the file-everything ruling, and the eight-copy
    family gets its own rows. The refuter agreed with three notes: DOMAIN_SEPARATOR reads zero at the block, so
    a standard EIP-712 permit reverts and only a signature over the zero separator is accepted, which the card does
    not say; the zero supply and zero activity are stated; and the Code and Evidence links point at the implementation
    rather than the proxy. project ''gate'' rests only on the on-chain name, backed by that one call. INFORMATIONAL,
    liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified permit and EIP-3009 paths recover with ECDSA and compare against the holder or payer, no ERC-1271 selector exists, and approve and transfer from a code-bearing account succeed."
  claims: "d8573cfaa754d0120f20dda019549ab79e8ed497fda03d2f6e6642c6daf167d7"
related: []
---

## What happens

gtXRP lets a holder approve a spender by ECDSA permit or a direct approve call, and pay by signed authorization or a direct transfer. A holder whose account takes real code loses the signed paths; an EIP-7702 delegation keeps working. The token has no supply at the block; its owner can still mint.

## Evidence

- [permit](https://etherscan.io/address/0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [transferWithAuthorization](https://etherscan.io/address/0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941#code) recovers the payer the same way before it moves the tokens.
- [approve](https://etherscan.io/address/0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941#code) sets the caller's own allowance and [transfer](https://etherscan.io/address/0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941#code) moves the caller's own tokens, with no signature.

## Reviewer notes

### Mechanism

permit (FiatToken.sol line 194) calls _permit (EIP2612.sol lines 61-86), which builds the EIP-712 digest and requires EIP712.recover(...) == owner at line 81. transferWithAuthorization and receiveWithAuthorization (FiatToken.sol lines 103, 141) require EIP712.recover(...) == from (EIP3009.sol lines 111-114, 157-160); cancelAuthorization (line 174) requires the authorizer's signature (lines 188-191) and has no direct-call replacement. EIP712.recover (EIP712.sol line 85) reaches ecrecover (ECRecover.sol line 70). approve (BaseFiatToken.sol line 228) sets the caller's own allowance at line 237, and transfer (line 294) moves the caller's own tokens at line 303, with no signature. No function asks the account itself: neither isValidSignature selector is in the implementation's code. Under EIP-8151 the precompile returns no address when the recovered account has real code, so those signatures are refused; an EIP-7702 delegation still recovers. This address is an initialized proxy whose EIP-1967 slot holds implementation 0x5e604474b7b2f79ab60b3ef0155eb5e2b54f9941. It has no supply at the block, and its owner 0x6a32eae1bf3f0527f6248e53ad89f2211bd919fc has no code and can mint, so the signed paths are open to a later holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 or code-check path for an account with real code: neither isValidSignature selector is in the implementation's code, and _permit has no code check.
- Ruled out: a direct-call alternative for every signed function: cancelAuthorization is signature-only; permit and the two signed transfers have one (approve, transfer).
- Ruled out: this address being the implementation: its code is 170 bytes and the EIP-1967 slot names 0x5e6044, which itself has no owner and no name.
- Ruled out: a paused or closed mint that would make the notice moot: paused() is false, the supply is zero and a mint call from the owner returns true.
- Ruled out: an address not in use: the proxy is initialized with its own name, symbol and owner, and that owner can mint, so holders can appear.
- Ruled out: another signed function in this code: only EIP2612 and EIP3009 reach ecrecover; no other function recovers a signature.
- Ruled out: a signature another party relies on and the contract re-checks later: a payer can cancel an unused authorization by signature today without migrating, so moving adds nothing; the card stays a notice.
- Ruled out: the other addresses running this code: they are their own rows; this card's supply, owner and state are this address's own.
- Ruled out: the project: the only naming on chain is the token's own name, Gate Wrapped XRP; the project field rests on that call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
