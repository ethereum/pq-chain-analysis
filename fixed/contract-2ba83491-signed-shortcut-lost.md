---
id: contract-2ba83491-signed-shortcut-lost
format: 2
title: BCMC holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Only the signed shortcuts stop for a holder that moves to real code; approve and delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ba8349123de45e931a8c8264c332e6e9cf593f9'
  code: bytecode
  code_url: https://etherscan.io/address/0x2ba8349123de45e931a8c8264c332e6e9cf593f9#code
  proxy_of: '0x6f3593849a1a3aa989c512c99a71b867e4baa47b'
  copies: 2
  family: f840d56c21c1bb594e782767d6bf396b
  upgradeable: 'yes'
value:
  usd: 34
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Tell holders to approve and delegate by direct call once their accounts take real code; their permit signatures
  stop counting.
evidence_level: bytecode
checks:
- id: name
  call: '0x2ba8349123de45e931a8c8264c332e6e9cf593f9'
  fn: symbol()(string)
  is: BCMC
  says: the token at this address is BCMC
  for:
  - what
- id: proxy
  storage: '0x2ba8349123de45e931a8c8264c332e6e9cf593f9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006f3593849a1a3aa989c512c99a71b867e4baa47b'
  says: the address runs the code at 0x6f35…b47b through its EIP-1967 slot
  for:
  - what
- id: sel-permit
  selector: '0x6f3593849a1a3aa989c512c99a71b867e4baa47b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - justification
  - what
- id: sel-dbs
  selector: '0x6f3593849a1a3aa989c512c99a71b867e4baa47b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-2
  - what
- id: sel-approve
  selector: '0x6f3593849a1a3aa989c512c99a71b867e4baa47b'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - evidence-2
- id: sel-delegate
  selector: '0x6f3593849a1a3aa989c512c99a71b867e4baa47b'
  fn: delegate(address)
  says: the code has delegate
  for:
  - evidence-2
- id: ecrecover
  bytecode: '0x6f3593849a1a3aa989c512c99a71b867e4baa47b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) by staticcall with all gas
  for:
  - evidence-1
  - what
- id: zero-reject
  bytecode: '0x6f3593849a1a3aa989c512c99a71b867e4baa47b'
  has: 6001600160a01b0381166146e1576000600192509250506146e8
  says: a zero recovered address gives the invalid-signature error
  for:
  - what
- id: ecdsa-msg
  bytecode: '0x6f3593849a1a3aa989c512c99a71b867e4baa47b'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the code carries OpenZeppelin''s ''ECDSA: invalid signature'' revert'
  for:
  - notes
- id: permit-cmp
  bytecode: '0x6f3593849a1a3aa989c512c99a71b867e4baa47b'
  has: 896001600160a01b0316816001600160a01b031614612e5f
  says: permit compares the recovered address with the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-msg
  bytecode: '0x6f3593849a1a3aa989c512c99a71b867e4baa47b'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'permit reverts with ''ERC20Permit: invalid signature'' on a mismatch'
  for:
  - evidence-1
- id: dbs-delegate
  bytecode: '0x6f3593849a1a3aa989c512c99a71b867e4baa47b'
  has: 612cce81613d3b565b8614612d1c
  says: delegateBySig checks the recovered signer's nonce before delegating for it
  for:
  - evidence-2
  - what
- id: approve-direct
  bytecode: '0x6f3593849a1a3aa989c512c99a71b867e4baa47b'
  has: 600061137e3384846130fb
  says: approve calls _approve with the caller as owner, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  bytecode: '0x6f3593849a1a3aa989c512c99a71b867e4baa47b'
  has: 6119ec3382613b0f
  says: delegate calls _delegate with the caller as delegator, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x6f3593849a1a3aa989c512c99a71b867e4baa47b'
  has: 1626ba7e
  absent: true
  says: the code never uses the ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x6f3593849a1a3aa989c512c99a71b867e4baa47b'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - notes
- id: not-paused
  call: '0x2ba8349123de45e931a8c8264c332e6e9cf593f9'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ba83491, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BCMC token proxy: permit and delegateBySig ECDSA only, approve and delegate stay; PQ-19 INFORMATIONAL,
    candidate on bytecode. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The BCMC proxy's permit and delegateBySig are ECDSA-only (OZ 4.x), and approve and delegate stay direct. PQ-19 INFORMATIONAL; a candidate on bytecode with the whose question."
  claims: "7d9deacbf46c555e758df6a15cfd3365ca256203a78bf4ab9eb663a028eeed2e"
related: []
---

## What happens

Blockchain Monster Coin (BCMC) lets holders approve spenders by a signed permit and delegate votes by delegateBySig, both checked with ECDSA only. A holder whose account takes real code loses both signed paths and keeps approve and delegate; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6f3593849a1a3aa989c512c99a71b867e4baa47b#code) recovers the owner by ECDSA and reverts with "ERC20Permit: invalid signature"; the code never calls ERC-1271.
- [approve and delegate](https://etherscan.io/address/0x6f3593849a1a3aa989c512c99a71b867e4baa47b#code) act for the caller with no signature, beside permit and delegateBySig.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code (Blockscout and Sourcify hold no source for it). The bytecode carries OpenZeppelin 4.x upgradeable ERC20Permit and ERC20Votes with the ECDSA library (tryRecover error strings). permit (0xd505accf) checks the deadline, builds the EIP-712 digest, recovers with the ecrecover precompile, compares the result with the owner argument and calls _approve(owner, spender, value). delegateBySig (0xc3cda520) recovers the signer, checks its nonce and calls _delegate(signer, delegatee). A zero recovery reverts with "ECDSA: invalid signature", so under EIP-8151 a holder with real code gets a revert on both. approve (0x095ea7b3) calls _approve(msg.sender, ...) and delegate (0x5c19a95c) calls _delegate(msg.sender, ...), so the same acts stay open by a direct call. Neither signed path reads the pause flag; paused() is false at the block anyway.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code, so the signer is never asked through its code; this is ECDSA only, not ECDSA-before-ERC-1271.
- Ruled out: a rated issue: the recovery forwards all gas through the solc builtin (no constant gas), and the dossier lists no replay that fails under EIP-8151 alone; a permit is checked in the same call that uses it, so nobody holds a signature they already acted on.
- Ruled out: the dossier's example transaction 0x005fd17c… is a CoW settlement that bundles other signed steps; it is not cited.
- Ruled out: verified source: Blockscout and Sourcify return no source for implementation 0x6f3593849a1a3aa989c512c99a71b867e4baa47b; only the proxy is verified.

### Questions

- Whose is the about $34 of SHIB this token contract holds? It looks sent by mistake, and the code read here shows no rescue function for it, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
