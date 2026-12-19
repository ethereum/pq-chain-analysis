---
id: contract-82b95810-signed-shortcut-lost
format: 2
title: Holders moving to real code lose this token's permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; approve and delegate by direct call
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82b95810be052a291be252f70dd58922c66e2596'
  code: bytecode
  code_url: https://etherscan.io/address/0x82b95810be052a291be252f70dd58922c66e2596#code
  proxy_of: '0x7dc7de0fcc4eec492774cbd217fc519590184fdc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6eff1d831463ad7380b1ec7a1a807a339dc62ada'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate directly once their accounts run real code; permit and delegateBySig
  stop for them.
evidence_level: bytecode
checks:
- id: copy
  storage: '0x82b95810be052a291be252f70dd58922c66e2596'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007dc7de0fcc4eec492774cbd217fc519590184fdc'
  says: the proxy's EIP-1967 implementation slot names the token code 0x7dc7de0f...
  for:
  - evidence-2
  - what
- id: proxy-delegates
  source: '0x82b95810be052a291be252f70dd58922c66e2596'
  file: ERC1967Proxy.sol
  line: 31
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy runs every call in the implementation's code with its own state
  for:
  - evidence-2
  - what
- id: permit-sel
  selector: '0x7dc7de0fcc4eec492774cbd217fc519590184fdc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an ERC-2612 permit
  for:
  - action
  - evidence-1
  - what
- id: dbs-sel
  selector: '0x7dc7de0fcc4eec492774cbd217fc519590184fdc'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has signed vote delegation
  for:
  - action
  - evidence-1
  - what
- id: approve-sel
  selector: '0x7dc7de0fcc4eec492774cbd217fc519590184fdc'
  fn: approve(address,uint256)
  says: approve, the direct twin of permit, is in the code
  for:
  - action
  - justification
  - what
- id: delegate-sel
  selector: '0x7dc7de0fcc4eec492774cbd217fc519590184fdc'
  fn: delegate(address)
  says: delegate, the direct twin of delegateBySig, is in the code
  for:
  - action
  - justification
  - what
- id: permit-ecdsa
  bytecode: '0x7dc7de0fcc4eec492774cbd217fc519590184fdc'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the code holds ''ERC20Permit: invalid signature'', permit''s check that the recovered signer is the owner'
  for:
  - evidence-1
  - justification
  - what
- id: votes-nonce
  bytecode: '0x7dc7de0fcc4eec492774cbd217fc519590184fdc'
  has: 4552433230566f7465733a20696e76616c6964206e6f6e6365
  says: 'the code holds ''ERC20Votes: invalid nonce'', delegateBySig''s check on the recovered signer''s nonce'
  for:
  - evidence-1
  - what
- id: ecdsa-lib
  bytecode: '0x7dc7de0fcc4eec492774cbd217fc519590184fdc'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the code holds the ECDSA library''s ''ECDSA: invalid signature'''
  for:
  - what
- id: no-1271
  bytecode: '0x7dc7de0fcc4eec492774cbd217fc519590184fdc'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-oz56
  bytecode: '0x7dc7de0fcc4eec492774cbd217fc519590184fdc'
  has: 0b135d3f
  absent: true
  says: nor its shifted compiled form
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7dc7de0fcc4eec492774cbd217fc519590184fdc'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: initialized
  storage: '0x82b95810be052a291be252f70dd58922c66e2596'
  slot: '0x0'
  is: 1
  says: the proxy's initializer has run (version 1, not initializing)
  for:
  - evidence-2
  - what
- id: supply
  call: '0x82b95810be052a291be252f70dd58922c66e2596'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: 10,000 tokens (18 decimals) exist at the proxy
  for:
  - what
- id: paused
  call: '0x82b95810be052a291be252f70dd58922c66e2596'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-2
  - what
- id: approve-direct
  call: '0x82b95810be052a291be252f70dd58922c66e2596'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a plain caller's approve, with no signature, succeeds at the block
  for:
  - action
  - justification
  - what
- id: delegate-direct
  call: '0x82b95810be052a291be252f70dd58922c66e2596'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a plain caller's delegate, with no signature, succeeds at the block
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-82b95810, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate, bytecode): this token proxy''s permit and
    delegateBySig recover with ECDSA only; direct approve and delegate succeed for a plain caller. Live: set up,
    10,000 tokens, not paused. The card check rejected the unbacked direct-path claim, which now has call checks;
    the refuter agreed and the second card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EIP-1967 slot names 0x7dc7de0f; its code has permit, delegateBySig, ECDSA and OZ permit/votes strings, no 1271 selector; direct approve and delegate succeed; supply exists, not paused"
  claims: "84dd30c0f2b31d6149819429fc6ab26d34a091750c602f8289201012088fbd3c"
related: []
---

## What happens

This token behind a proxy lets holders approve by permit and delegate votes by delegateBySig, with ECDSA only. Holders whose accounts take real code lose both; EIP-7702 delegations keep working, and direct approve and delegate stay open. Permit is live: tokens exist and the token is not paused.

## Evidence

- [The token code](https://etherscan.io/address/0x7dc7de0fcc4eec492774cbd217fc519590184fdc#code) checks permit and delegateBySig signers with ECDSA and has no ERC-1271 call.
- [The proxy](https://etherscan.io/address/0x82b95810be052a291be252f70dd58922c66e2596#code) runs that code at the block; it is set up and not paused.

## Reviewer notes

### Mechanism

The proxy delegates every call to the code named in its EIP-1967 slot (0x7dc7de0f..., no verified source; read from bytecode). permit (dispatch 0x06d1, body 0x1367): deadline check, struct hash with the owner's nonce taken and incremented (0x2192, mapping slot 0x161), EIP-712 digest (0x211c), ECDSA tryRecover (0x216a/0x26e9, STATICCALL to 0x01 forwarding GAS at 0x278b), require recovered == owner ('ERC20Permit: invalid signature'), then _approve (0x1654). delegateBySig (0x06b1, body 0x1231): expiry check, digest, recover, require nonce == _useNonce(signer) ('ERC20Votes: invalid nonce'), then _delegate(signer) (0x1e4f). The direct twins: approve (0x0276) calls _approve with CALLER; delegate (0x0467, 0x0c06) calls _delegate with CALLER. Guards on the signed paths: the caller-chosen deadline or expiry and the signer's own nonce. No pause or flag: _requireNotPaused (0x26a3) is reached only from _beforeTokenTransfer (0x21bb: transfer, mint, burn) and pause (0x2085), not from _approve or _delegate. At the block the proxy is initialized (version 1), holds a supply of 10,000 tokens and is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: none of 1626ba7e, 0b135d3f (its OpenZeppelin 5.6 compiled form) or 20c13b0b is in the code.
- Ruled out: a fixed gas amount (PQ-14): the recovery STATICCALL forwards all gas (GAS at 0x278b).
- Ruled out: a signature rechecked after others relied on it (PQ-15): permit and delegateBySig check the signature in the same call that uses it.
- Ruled out: a pause on the signed path: pausing gates transfers, mint and burn only; _approve and _delegate never reach the pause check.
- Ruled out: the implementation 0x7dc7de0f... alone: it is locked at creation and runs here behind this proxy; its own row was removed as not in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
