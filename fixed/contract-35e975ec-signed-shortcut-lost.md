---
id: contract-35e975ec-signed-shortcut-lost
format: 2
title: TTS holders whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way to delegate, and only by moving to real code; direct delegate
  calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35e975ec8260033b6f889be3f1bb77bd0dbfd917'
  code: bytecode
  code_url: https://etherscan.io/address/0x35e975ec8260033b6f889be3f1bb77bd0dbfd917#code
  copies: 3
  family: c14cea03febe304d4d27d083c8b78497
  upgradeable: 'no'
  admin: '0x94665be180b1771e7b78ff38b25261ae9b9b40f0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell TTS holders that delegateBySig stops once their account takes real code; a direct delegate call keeps
  working.
evidence_level: bytecode
checks:
- id: name
  call: '0x35e975ec8260033b6f889be3f1bb77bd0dbfd917'
  fn: name()(string)
  is: Test Token
  says: the token's name is Test Token
  for:
  - what
- id: symbol
  call: '0x35e975ec8260033b6f889be3f1bb77bd0dbfd917'
  fn: symbol()(string)
  is: TTS
  says: the token's symbol is TTS
  for:
  - what
- id: supply
  call: '0x35e975ec8260033b6f889be3f1bb77bd0dbfd917'
  fn: totalSupply()(uint256)
  is: '2000000000000000000000000'
  says: 2,000,000 TTS exist at the block
  for:
  - what
- id: owner-bal
  call: '0x35e975ec8260033b6f889be3f1bb77bd0dbfd917'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94665be180b1771e7b78ff38b25261ae9b9b40f0'
  is: '0'
  says: the owner's address holds no TTS
  for:
  - notes
- id: self-bal
  call: '0x35e975ec8260033b6f889be3f1bb77bd0dbfd917'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35e975ec8260033b6f889be3f1bb77bd0dbfd917'
  is: '0'
  says: the address holds no TTS of its own
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x35e975ec8260033b6f889be3f1bb77bd0dbfd917'
  is: '0'
  says: the address holds no ETH
  for:
  - notes
- id: bysig-sel
  selector: '0x35e975ec8260033b6f889be3f1bb77bd0dbfd917'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-sel
  selector: '0x35e975ec8260033b6f889be3f1bb77bd0dbfd917'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bad-sig
  bytecode: '0x35e975ec8260033b6f889be3f1bb77bd0dbfd917'
  has: 514e533a3a64656c656761746542795369673a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert reason ''QNS::delegateBySig: invalid signature'''
  for:
  - evidence-1
  - justification
  - what
- id: no-pause
  selector: '0x35e975ec8260033b6f889be3f1bb77bd0dbfd917'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: no-1271
  bytecode: '0x35e975ec8260033b6f889be3f1bb77bd0dbfd917'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x35e975ec8260033b6f889be3f1bb77bd0dbfd917'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-35e975ec, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or delegateBySig with no ERC-1271 path, direct
    approve or delegate open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "0552bbbe1840883e26bcac9854bdb67cfe5afe5b0f28538e191dcb42ca98699d"
related: []
---

## What happens

This Test Token (TTS) lets a holder delegate its votes by an ECDSA signature or by a direct delegate call. Nothing in the code pauses the signed path, and 2,000,000 TTS exist. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x35e975ec8260033b6f889be3f1bb77bd0dbfd917#code) has delegateBySig, refuses a signature that recovers no address, and has no ERC-1271 isValidSignature selector.
- [The code](https://etherscan.io/address/0x35e975ec8260033b6f889be3f1bb77bd0dbfd917#code) also has a direct delegate function that takes no signature.

## Reviewer notes

### Mechanism

The address is unverified; the runtime code read at the block has the dossier's code hash 0xcae830fc. Its selectors and revert strings match a Compound-style governance token (strings prefixed QNS::): delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32) builds an EIP-712 digest with DOMAIN_TYPEHASH and DELEGATION_TYPEHASH, calls the ecrecover precompile once (a STATICCALL that forwards all remaining gas), reverts with 'QNS::delegateBySig: invalid signature' when no address comes back, checks the signer's nonce ('invalid nonce') and expiry ('signature expired'), then delegates the signer's votes. delegate(address) delegates the caller's votes without a signature. Under EIP-8151 the recovery returns no address for an account with real code, so its signed delegation reverts; a direct delegate call from that account still works. The token is Ownable; the owner can mint up to maxSupply (300,000,000 TTS). The reading of delegateBySig's body is from the selectors and revert strings, not from decompiled code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the one call to the precompile forwards all remaining gas (GAS before STATICCALL).
- Ruled out: a permit: the code has no permit selector; approve is a direct call.
- Ruled out: funds at this address: it holds no ETH and no TTS at the block.
- Ruled out: copies: the study counts 3 addresses running this code; the dossier names none, and this card covers this address only.

### Questions

- Who holds the 2,000,000 TTS at the block (the owner's address holds none), and when was delegateBySig last used? This needs the token's Transfer and DelegateChanged logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
