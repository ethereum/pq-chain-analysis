---
id: chilicointest-3a4aae96-signed-shortcut-lost
format: 2
title: CHITEST holders with real-code accounts lose permit, keep direct approve
status: candidate
severity: INFORMATIONAL
justification: 'Nothing is locked: a holder whose account takes real code loses the signed approval and keeps the
  direct one.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a4aae9621dedeb55b281383b5d006d9134d85ec'
  name: ChiliCoinTest
  code: bytecode
  code_url: https://etherscan.io/address/0x3a4aae9621dedeb55b281383b5d006d9134d85ec#code
  proxy_of: '0x29e68c217978f11e1ac5d170ba79a2649815f5fe'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3d7f68aac572e9a33494fa23965fbc3fcf46409e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops for an account once it takes real code; that account can still call approve
  directly.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x3a4aae9621dedeb55b281383b5d006d9134d85ec'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000029e68c217978f11e1ac5d170ba79a2649815f5fe'
  says: the proxy's EIP-1967 implementation slot names the token code it runs
  for:
  - evidence-1
- id: name
  call: '0x3a4aae9621dedeb55b281383b5d006d9134d85ec'
  fn: name()(string)
  is: ChiliCoinTest
  says: the token's name, read through the proxy
  for:
  - name
  - what
- id: symbol
  call: '0x3a4aae9621dedeb55b281383b5d006d9134d85ec'
  fn: symbol()(string)
  is: CHITEST
  says: the token's symbol, read through the proxy
  for:
  - what
- id: typehash
  bytecode: '0x29e68c217978f11e1ac5d170ba79a2649815f5fe'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the code holds the EIP-2612 permit typehash
  for:
  - what
- id: ecrecover
  bytecode: '0x29e68c217978f11e1ac5d170ba79a2649815f5fe'
  has: '0x5f600188888888604051'
  says: the recovery call targets the precompile at address 1 (PUSH1 0x01) with the digest and signature
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-gas
  bytecode: '0x29e68c217978f11e1ac5d170ba79a2649815f5fe'
  has: '0x855afa1580156131ce57'
  says: that static call forwards all remaining gas (GAS, STATICCALL)
  for:
  - what
- id: permit-ok
  call: '0x3a4aae9621dedeb55b281383b5d006d9134d85ec'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b4fca228aafb6edf04ee7dfd997077b61de6ef3f5019be4ae198f50b59b7f2863690b2880f8c1037105876561d758abc5643f8c43031c6843ff7571ae3902d59b'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a permit signed by the owner named in the call succeeds at the block, sent by another caller
  for:
  - action
  - justification
  - what
- id: permit-bad
  call: '0x3a4aae9621dedeb55b281383b5d006d9134d85ec'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b4fca228aafb6edf04ee7dfd997077b61de6ef3f5019be4ae198f50b59b7f2863690b2880f8c1037105876561d758abc5643f8c43031c6843ff7571ae3902d59b'
  reverts_with: '0x4b800e46'
  says: the same signature naming another owner reverts with the invalid-signer error
  for:
  - evidence-1
  - what
- id: approve-live
  call: '0x3a4aae9621dedeb55b281383b5d006d9134d85ec'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: a holder's direct approve call succeeds at the block without a signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x29e68c217978f11e1ac5d170ba79a2649815f5fe'
  has: '0x1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-shifted
  bytecode: '0x29e68c217978f11e1ac5d170ba79a2649815f5fe'
  has: '0x0b135d3f'
  absent: true
  says: the pre-shifted form of that selector is absent too
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x29e68c217978f11e1ac5d170ba79a2649815f5fe'
  has: '0x20c13b0b'
  absent: true
  says: the legacy isValidSignature selector is absent too
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a4aae9621dedeb55b281383b5d006d9134d85ec'
  is: '0'
  says: the proxy holds no ETH at the block
  for:
  - notes
- id: delegation
  ref: https://github.com/skylenet/pq-chain-analysis/blob/050d5f5c2854d40da2f3f51a61ff33d8404732f2/studies/eip-8151-impact/README.md
  says: 'the study''s description of the change: the precompile still answers an account whose code is a 7702 delegation'
  for:
  - evidence-2
  - justification
  - what
- id: permit-1271
  call: '0x3a4aae9621dedeb55b281383b5d006d9134d85ec'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b4fca228aafb6edf04ee7dfd997077b61de6ef3f5019be4ae198f50b59b7f2863690b2880f8c1037105876561d758abc5643f8c43031c6843ff7571ae3902d59b'
  override:
    '0x000000000000000000000000000000000000dead':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'permit for an owner whose code accepts any ERC-1271 signature still reverts with the invalid-signer error:
    the token never asks the account'
  for:
  - what
- id: supply
  call: '0x3a4aae9621dedeb55b281383b5d006d9134d85ec'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: the token's supply at the block is 1e29 units
  for:
  - notes
- id: proxy-bal
  call: '0x3a4aae9621dedeb55b281383b5d006d9134d85ec'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a4aae9621dedeb55b281383b5d006d9134d85ec'
  is: '97000000000000000000000000000'
  says: the proxy holds 9.7e28 of its own units
  for:
  - notes
- id: ico
  call: '0x3a4aae9621dedeb55b281383b5d006d9134d85ec'
  fn: isICOActive()(bool)
  is: true
  says: the ICO is marked active at the block
  for:
  - notes
- id: dex
  call: '0x3a4aae9621dedeb55b281383b5d006d9134d85ec'
  fn: isDEXActive()(bool)
  is: false
  says: the DEX sale is marked inactive at the block
  for:
  - notes
- id: owner
  call: '0x3a4aae9621dedeb55b281383b5d006d9134d85ec'
  fn: owner()(address)
  is: '0x3d7f68aac572e9a33494fa23965fbc3fcf46409e'
  says: the token's owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x3d7f68aac572e9a33494fa23965fbc3fcf46409e'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: upgrade-sel
  selector: '0x29e68c217978f11e1ac5d170ba79a2649815f5fe'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation has an upgradeToAndCall function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3a4aae96b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled again after the card check rejected it as unproven: the reader had the ERC-1271 claim backed
    by a call that gives the holder code answering ERC-1271 and shows permit (and delegateBySig on ROOK) still reverts,
    plus reads for unbacked notes; Backed bIB01 now states its path is live for the whitelisted burner. Finding
    and rating unchanged.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok (live permit at the block), permit-bad and permit-1271 reverting with 0x4b800e46, all-gas ecrecover bytecode and approve-live returning true settle every claim"
  claims: "81d65fdda31c587c5ecb90531c9cd24da99b0b350f9ba86272ebf7beb1469989"
related: []
---

## What happens

The ChiliCoinTest token lets a holder approve a spender by permit signature, not a transaction. Permit recovers the signer and reverts unless it is the holder named in the call. A holder whose account takes real code loses permit and keeps the direct approve; an EIP-7702 delegation still permits.

## Evidence

- [The token's code](https://etherscan.io/address/0x29e68c217978f11e1ac5d170ba79a2649815f5fe#code), run by this proxy, recovers the permit signer and reverts with an invalid-signer error when it is not the named holder.
- [What the change does](https://github.com/skylenet/pq-chain-analysis/blob/050d5f5c2854d40da2f3f51a61ff33d8404732f2/studies/eip-8151-impact/README.md): the recovery precompile stops answering an account with real code; a 7702 delegation still gets an answer.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation slot names 0x29e68c21 (unverified, 19,886 bytes). Permit (0xd505accf) builds the EIP-2612 digest over the permit typehash with the owner named in the call, the spender, value, nonce and deadline, under the domain ChiliCoin, version 1. It recovers the signer through a static call to the recovery precompile (PUSH1 0x01 as target) with all remaining gas, compares the result with the named owner and reverts with ERC2612InvalidSigner (0x4b800e46) on a difference. A live permit signed by the owner named in the call succeeded at the block from a caller that is not the owner; the same signature naming another owner reverted with that error. approve called directly by an account succeeded at the block. Under the change an account with real code gets no answer from the precompile, so its permit reverts; it keeps approve. An EIP-7702 delegation still recovers. At the block the token has a supply of 1e29 units, an ICO marked active, the DEX sale inactive, and the proxy holds 9.7e28 of its own units and no ETH. The implementation has upgradeToAndCall, and owner() names an account without code. With the owner's address given code that accepts any ERC-1271 signature, a permit whose signature does not recover to it still reverts with ERC2612InvalidSigner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: no isValidSignature selector (final, legacy or pre-shifted) is in the implementation's code, and a permit for an owner whose code accepts any ERC-1271 signature still reverts with the invalid-signer error.
- Ruled out: A fixed gas amount on the recovery: the precompile call forwards all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: An unused proxy or another copy: the implementation slot names this code, the proxy holds supply and state, and the study's copy table lists this proxy as the only runner of that implementation.
- Ruled out: Other static calls in the code (five more) send an ABI-encoded call to a contract address rather than to the precompile; the card does not rest on them.
- Ruled out: A guard on approve: a direct approve from an account that is not the owner returned true at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
