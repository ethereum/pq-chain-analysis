---
id: contract-7a65dd82-signed-shortcut-lost
format: 2
title: Vote-escrowed UB holders whose accounts take real code lose signed delegation
status: candidate
severity: INFORMATIONAL
justification: 'Only a way of signing is lost: a holder with real code can still delegate votes by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a65dd8256124c1c3ea8c3b90ac2411a04dd9353'
  code: bytecode
  code_url: https://etherscan.io/address/0x7a65dd8256124c1c3ea8c3b90ac2411a04dd9353#code
  proxy_of: '0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91'
  copies: 2
  family: 8e72c3f0808d4899a70bf39ec9f1f099
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Tell holders whose accounts will take real code to delegate their votes with delegate, since delegateBySig
  stops working for them.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x7a65dd8256124c1c3ea8c3b90ac2411a04dd9353'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91'
  says: the proxy runs implementation 0xe5bd4b88
  for:
  - what
- id: name
  call: '0x7a65dd8256124c1c3ea8c3b90ac2411a04dd9353'
  fn: name()(string)
  is: Vote-escrowed UB
  says: the token's name read through the proxy, which is initialised
  for:
  - what
- id: sel-dbs
  selector: '0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has delegateBySig
  for:
  - action
  - evidence-1
  - what
- id: sel-delegate
  selector: '0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91'
  fn: delegate(address)
  says: the implementation has a direct delegate function
  for:
  - action
  - what
- id: typehash
  bytecode: '0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91'
  has: 7fe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf
  says: the code pushes the Delegation(address delegatee,uint256 nonce,uint256 expiry) typehash used by delegateBySig
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: sig-path
  bytecode: '0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91'
  has: 5b61393156
  says: after recovering and consuming the signer's nonce, delegateBySig jumps to the shared _delegate routine at
    0x3931 with the recovered signer
  for:
  - evidence-1
  - justification
  - what
- id: direct
  bytecode: '0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91'
  has: 5b3361393156
  says: delegate(address) calls the same _delegate routine at 0x3931 with the caller as delegator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call for signers with code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 call either
  for:
  - what
- id: no-pause
  selector: '0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91'
  fn: paused()
  absent: true
  says: the implementation has no pause flag
  for:
  - what
- id: no-permit
  selector: '0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the token has no permit
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7a65dd82, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Upgradeable proxy running an unverified vote-escrow token (implementation 0xe5bd4b88, code at
    the block matches the explorer copy): delegateBySig recovers the signer, rejects zero, uses the nonce and records
    the delegation, and delegate() does the same act directly; no ERC-1271 check. A holder whose account takes real
    code loses only signed delegation: PQ-19, INFORMATIONAL (was LOW). Live at the block: only expiry and nonce
    guard it. The tool reads an empty name, so the card id is generic; the upgrade role holder is not read. Candidate
    on bytecode evidence. Refuter agreed, no objection; no correction.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Implementation bytecode has delegateBySig and delegate both reaching _delegate at 0x3931 (signer vs CALLER), no ERC-1271 or paused() selector; proxy slot holds 0xe5bd4b88"
  claims: "d03d211b5d37e9f1784d46ced7efea13498f78b02db2c6f4a3fd54bf6d28ac73"
related: []
---

## What happens

This upgradeable voting token lets a holder delegate votes by an ECDSA signature or by calling delegate directly; the signed path has no pause. Under EIP-8151 a holder whose account takes real code loses the signed form only; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation's code](https://etherscan.io/address/0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91#code) makes the address recovered in delegateBySig the delegator and asks no ERC-1271; delegate uses the caller.

## Reviewer notes

### Mechanism

The proxy is an ERC1967 proxy whose implementation slot holds 0xe5bd4b88 (unverified, UUPS, AccessControl). delegateBySig (0xc3cda520, dispatcher to 0x21c6) checks expiry >= block.timestamp (0x21f4), hashes the Delegation(address delegatee,uint256 nonce,uint256 expiry) typehash (0x220f) into an EIP-712 digest, recovers the signer with ECDSA (0x3c4e to tryRecover at 0x44ba, STATICCALL to precompile 1 with all gas at 0x450a), consumes the signer's nonce (0x3c66) and jumps to _delegate(signer, delegatee) at 0x3931, which stores the delegate and emits DelegateChanged. delegate(address) (0x5c19a95c, 0x1446) calls the same _delegate with CALLER at 0x1463. The only guards on the signed path are the signed expiry and the per-signer nonce; no paused() selector exists. Under EIP-8151 the recovery returns nothing for an account with real code, so delegateBySig reverts for it, while delegate stays open.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: permit: selector 0xd505accf is absent, so no token approval is lost.
- Ruled out: an ERC-1271 path: 0x1626ba7e and 0x20c13b0b are absent from the implementation.
- Ruled out: fixed gas to the precompile: the recovery forwards all gas (GAS before STATICCALL at 0x4509), so no gas amount is fixed.
- Ruled out: implementation only used behind proxies: the row's address is the proxy itself, initialised (name() and totalSupply() answer through it, supply 9.1147 tokens).
- Ruled out: who holds the role that guards upgradeToAndCall was not read (holders are known only from logs); a notice for holders does not depend on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
