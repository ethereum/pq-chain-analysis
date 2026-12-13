---
id: applecaramel-0e540c7f-signed-shortcut-lost
format: 2
title: APLC holders whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct delegate
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e540c7ff02bb96b5d06ffe1ecbdfbf787ba3758'
  name: AppleCaramel
  code: bytecode
  code_url: https://etherscan.io/address/0x0e540c7ff02bb96b5d06ffe1ecbdfbf787ba3758#code
  copies: 2
  family: 3e023558766ef75cd12631e56649fd54
  upgradeable: 'no'
  admin: '0x632abe7b24972c9bc4589118da93853d55f61e2b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x0e540c7ff02bb96b5d06ffe1ecbdfbf787ba3758'
  fn: name()(string)
  is: AppleCaramel
  says: the token's name on chain is AppleCaramel
  for:
  - name
  - what
- id: symbol
  call: '0x0e540c7ff02bb96b5d06ffe1ecbdfbf787ba3758'
  fn: symbol()(string)
  is: APLC
  says: the token's symbol is APLC
  for:
  - what
- id: sel-dbs
  selector: '0x0e540c7ff02bb96b5d06ffe1ecbdfbf787ba3758'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-1
  - what
- id: sel-delegate
  selector: '0x0e540c7ff02bb96b5d06ffe1ecbdfbf787ba3758'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - what
- id: str-sig
  bytecode: '0x0e540c7ff02bb96b5d06ffe1ecbdfbf787ba3758'
  has: 4150504c453a3a64656c656761746542795369673a20696e76616c6964207369676e6174757265
  says: 'the code holds ''APPLE::delegateBySig: invalid signature'', the check that the recovered signer is not
    zero'
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x0e540c7ff02bb96b5d06ffe1ecbdfbf787ba3758'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x0e540c7ff02bb96b5d06ffe1ecbdfbf787ba3758'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: sig-ok
  call: '0x0e540c7ff02bb96b5d06ffe1ecbdfbf787ba3758'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c9171eebc0e82474a82465fb8dc862cdff15d24c64c19b65fd82c68e176e3567f246482e035c82d37b043f3de4d50d530e1841c1dad6b5cb5a85536e8bb6274d5'
  is: 0x
  says: delegateBySig accepts a fresh key's ECDSA signature over the AppleCaramel domain, nonce 0, and delegates
    its votes
  for:
  - evidence-1
  - justification
  - what
- id: direct-ok
  call: '0x0e540c7ff02bb96b5d06ffe1ecbdfbf787ba3758'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  is: 0x
  says: a direct delegate call from a holder's own address succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e540c7f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by bytecode checks and simulated calls: delegateBySig and delegate selectors are present, a fresh key's ECDSA signature is accepted and delegates its votes, a direct delegate call succeeds, the revert string shows the zero-signer check, and no ERC-1271 selector is present; name and symbol read AppleCaramel and APLC. It stays a candidate on unverified code."
  claims: "ba60e18c4361ec7d2cd2b6df18e38b3c4ba5d703a9bdaf348dd6b1730b6a9e23"
related: []
---

## What happens

The AppleCaramel (APLC) token lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x0e540c7ff02bb96b5d06ffe1ecbdfbf787ba3758#code) recovers the signer with ECDSA and delegates its votes; the code never asks the holder's account.
- [delegate](https://etherscan.io/address/0x0e540c7ff02bb96b5d06ffe1ecbdfbf787ba3758#code) sets the caller's own delegate without a signature.

## Reviewer notes

### Mechanism

The code is unverified; a decompilation and the revert strings guide the reading. delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32) builds a Compound-style digest from DOMAIN_TYPEHASH (name AppleCaramel, chain id, this address) and DELEGATION_TYPEHASH, recovers the signer with the ecrecover precompile, requires a nonzero signer ('APPLE::delegateBySig: invalid signature'), the next nonce and an unexpired deadline, then moves the signer's votes to the delegatee. A simulated call with a signature from a throwaway key, nonce 0, succeeds at the block. delegate(address) does the same for msg.sender with no signature, and a simulated direct call succeeds. Under EIP-8151 the recovery returns nothing for an account with real code, so its signatures are refused with 'invalid signature'; a delegated account still recovers. Nothing is locked: the holder still delegates directly and transfers its tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or legacy isValidSignature path for holders with code: neither selector is in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the decompiled call to the precompile forwards all remaining gas (gas opcode before staticcall), so nothing fails with nobody migrating.
- Ruled out: an unused copy: totalSupply() is 3,000,000 APLC at this address; the row says one more address runs this code, which the dossier does not name and this card does not cover.
- Ruled out: a closed path: a valid signature from a fresh key is accepted in a simulated call at the block, so delegateBySig is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
