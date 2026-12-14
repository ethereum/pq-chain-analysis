---
id: puppet-b805cd6a-signed-shortcut-lost
format: 2
title: PUPPET holders lose signed delegation once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: The signed way to delegate stops for a holder whose account takes real code; the direct delegate
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  name: Puppet
  code: verified
  code_url: https://etherscan.io/address/0xb805cd6a4591b962ec684bfc80cd03f192dd1295#code
  copies: 2
  family: 2063f829ac17c551d77853fe90620be9
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Tell holders to delegate by a direct call, or sign their delegation before moving their accounts to real
  code.
evidence_level: source
checks:
- id: name
  call: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  fn: name()(string)
  is: Puppet
  says: the token names itself Puppet
  for:
  - name
  - what
- id: supply
  call: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: votes-fn
  selector: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  fn: getVotes(address)
  says: the code tracks delegated voting power
  for:
  - what
- id: sig-fn
  selector: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a signed delegation
  for:
  - evidence-1
  - what
- id: delegate-fn
  selector: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  fn: delegate(address)
  says: the code has a direct delegate call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  bytecode: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  has: 60015afa
  says: the code calls the ecrecover precompile with all the gas that is left
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  has: e48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf
  says: the signed struct is Delegation(address delegatee,uint256 nonce,uint256 expiry)
  for:
  - evidence-1
  - what
- id: recover-src
  source: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines: [143, 156]
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signature with ECDSA.recover over the typed Delegation hash and delegates from
    the recovered signer
  for:
  - evidence-1
  - what
- id: direct-src
  source: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines: [135, 138]
  has: address account = _msgSender();
  says: delegate delegates from the caller's own account with no signature
  for:
  - evidence-2
  - justification
  - action
- id: sig-ok
  call: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1d559c123cb9896f9431812a072e6dbd615c9a1c'
  - 0
  - 1795969479
  - 27
  - '0x31adbd5c22d01a87c1c226968f4f4c19942dc6b2ad83e382f71b77b49547a080'
  - '0x6cd8ee539dfba908e046bcd2ba878158db086a23ac197ebb21bb3715336406f2'
  is: 0x
  says: a valid ECDSA signature from an account that did not send the call is accepted
  for:
  - evidence-1
  - what
- id: sig-empty
  call: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1d559c123cb9896f9431812a072e6dbd615c9a1c'
  - 0
  - 1795969479
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x6cd8ee539dfba908e046bcd2ba878158db086a23ac197ebb21bb3715336406f2'
  reverts_with: '0xf645eedf'
  says: a recovery that returns nothing is refused with ECDSAInvalidSignature, not read as a signer
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  fn: delegate(address)()
  args:
  - '0x145e9ee481bb885a49e1ff4c1166222587d61916'
  from: '0x09d6806e9bf36514ce5b1e221778af3eab9a1d52'
  is: 0x
  says: a direct call from an account with code is accepted and needs no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: no-permit
  selector: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code has no permit function
  for:
  - notes
- id: has-code
  code: '0x09d6806e9bf36514ce5b1e221778af3eab9a1d52'
  is: contract
  says: the account that delegated holds code
  for:
  - evidence-3
- id: tx
  tx: '0x14f2fe564ee2c5074e3fad45f103222ddec975ba4f9102c5c1a53956fd2d6ca6'
  to: '0x09d6806e9bf36514ce5b1e221778af3eab9a1d52'
  ok: true
  says: the transaction that carried the call succeeded
  for:
  - evidence-3
- id: log
  logs: '0xb805cd6a4591b962ec684bfc80cd03f192dd1295'
  topic: '0x3134e8a2e6d97e929a7e54011ea5485d7d196dd5f0ba4d4ef95803e8e3fc257f'
  topics:
  - '0x00000000000000000000000009d6806e9bf36514ce5b1e221778af3eab9a1d52'
  from: 26235761
  to: 26235761
  count: 1
  says: the token recorded a delegation for that contract's own address
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b805cd6a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Puppet: a PQ-19 migration notice, kept (candidate, unverified code). delegateBySig recovers the delegator
    with ecrecover and reverts ECDSAInvalidSignature when the precompile returns nothing, while delegate(address)
    sets the caller''s own delegate without a signature; the code has no ERC-1271 selector and a real delegation
    by a contract is on chain. The refuter agreed, noting only that one check''s label says Delegate for a Delegation
    typehash, which no card sentence depends on.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the delegator with ecrecover and reverts when the precompile returns nothing (0xf645eedf), while delegate(address) sets the caller's own delegate without a signature; the code has no ERC-1271 selector and a real delegation by a contract is on chain."
  claims: "f664adbe568fd2ab52c54200b899a8f6dd7de3eb461efa1e3060919e1b205277"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at the block, now on verified source: delegateBySig recovers with ECDSA.recover over the Delegation typehash and reverts ECDSAInvalidSignature on an empty recovery (0xf645eedf), while delegate(address) delegates from the caller's own account with no signature; a real delegation by an account with code is on chain, and no ERC-1271 selector exists. The card's code fact was stale (the contract was verified after filing) and was corrected before this check."
  claims: "68f03be4f846bd5a1f89af67fc47bcf9dc8de5a1f6dd86cead56322db6bffc99"
related: []
---

## What happens

Puppet is an ERC-20 token whose voting power a holder can delegate by an ECDSA signature or by a direct call. The signed form recovers the signer with ecrecover. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working, and the direct call stays open.

## Evidence

- [The token's code](https://etherscan.io/address/0xb805cd6a4591b962ec684bfc80cd03f192dd1295#code) recovers a delegation signature with ecrecover and refuses a recovery that returns nothing.
- [delegate](https://etherscan.io/address/0xb805cd6a4591b962ec684bfc80cd03f192dd1295#code) sets the caller's own delegate with no signature, so the same delegation stays open.
- [This transaction](https://etherscan.io/tx/0x14f2fe564ee2c5074e3fad45f103222ddec975ba4f9102c5c1a53956fd2d6ca6) shows the token recording a delegation for an account that has code.

## Reviewer notes

### Mechanism

delegateBySig (entry 0x0a3b) rejects an expiry in the past, hashes Delegate(address delegatee,uint256 nonce,uint256 expiry) with the cached EIP-712 domain of name Puppet, version 1, chain 1 and this address, and calls ECDSA.recover (0x1067). Recover calls the ecrecover precompile with the gas that is left (0x165a-0x165d), reads its answer, and reverts with ECDSAInvalidSignature (0xf645eedf) when the answer is empty or zero. The recovered address goes through the nonce check (0x107f) and then into _delegate (0x0fa7), which writes it as the delegator and moves its votes; no stored key and no comparison with the caller stands in that path. delegate (entry 0x0628) reaches the same _delegate with CALLER as the delegator. The runtime has one STATICCALL, this ecrecover call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- The contract was verified on an explorer after this card was filed: the code field follows the verified source,
  and recover-src and direct-src cite it.
- Ruled out: An ERC-1271 path for a holder with code: neither isValidSignature selector is in the code (no-1271, no-1271-legacy), and the recovered address is compared with nothing but the nonce.
- Ruled out: A fixed gas budget on the recovery: the call to 0x01 forwards all remaining gas (GAS then STATICCALL, check ecrecover), so the higher price of a cold recovery does not fail it by itself.
- Ruled out: Another signed function: permit is absent (no-permit), and the one STATICCALL in the runtime is the ecrecover call.
- Ruled out: A garbage signer from an empty recovery: a call with r = 0 reverts with ECDSAInvalidSignature (sig-empty), so the zero answer is refused.
- Ruled out: A second copy: the study's family holds two addresses; this card reads this address's own name and supply and is about it alone.
- Ruled out: Nothing locked by the loss: delegate reaches the same _delegate with the caller as the delegator (direct), and a contract holding PUPPET has delegated that way (log, has-code).
- Ruled out: A wrong root issue: the signature is checked in the same call that uses it, and no other party holds it for a later check, so this is not a re-checked signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: the contract was verified on an explorer after filing; the code field follows the verified source,
  and the typehash label now matches it (sample of #1796).
