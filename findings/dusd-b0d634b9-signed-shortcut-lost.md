---
id: dusd-b0d634b9-signed-shortcut-lost
format: 2
title: dUSD holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: 'Only a signing shortcut is lost: approve stays open to every holder, so nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0d634b9c006ffa1e36fec5e8af2133b21df4934'
  name: dUSD
  code: bytecode
  code_url: https://etherscan.io/address/0xb0d634b9c006ffa1e36fec5e8af2133b21df4934#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc0ef14276a77a2d2ba24842ce4c027c4e7816401'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell holders to approve directly once their accounts take real code; permit then refuses their ECDSA signatures.
evidence_level: bytecode
checks:
- id: name
  call: '0xb0d634b9c006ffa1e36fec5e8af2133b21df4934'
  fn: name()(string)
  is: dUSD
  says: the token names itself dUSD on chain
  for:
  - name
  - what
- id: supply
  call: '0xb0d634b9c006ffa1e36fec5e8af2133b21df4934'
  fn: totalSupply()(uint256)
  is: '5883929354858510211644'
  says: holders own 5,883.9 dUSD in balances the token keeps for them
  for:
  - whose
- id: permit-sel
  selector: '0xb0d634b9c006ffa1e36fec5e8af2133b21df4934'
  fn: permit(address,address,uint256,uint256,bytes)
  says: the code dispatches permit with a bytes signature
  for:
  - what
- id: recover-owner
  bytecode: '0xb0d634b9c006ffa1e36fec5e8af2133b21df4934'
  has: 6004356102005161028052610260516102a052610220516102c052610240516102e052602060c0608061028060015afa5060c05114
  says: permit calls the ecrecover precompile (0x01) with all remaining gas and compares the result with the owner
    argument (calldataload(4))
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0xb0d634b9c006ffa1e36fec5e8af2133b21df4934'
  fn: permit(address,address,uint256,uint256,bytes)(bool)
  args:
  - '0x6ec21eAA29ac54eaa235dEaa60B3e20BCD7A308E'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 9999999999
  - '0xb3394ced0998917fc4d3fa328516c1b53189a3c821835dac72624122bb47ac262067f1e3940869de43e3c80fe02d05d154429f0239e1036edd96a5d2fe63decd1c'
  is: true
  says: a permit signed with ECDSA by the owner's key is accepted at the block
  for:
  - evidence-1
  - what
- id: permit-wrong-owner
  call: '0xb0d634b9c006ffa1e36fec5e8af2133b21df4934'
  fn: permit(address,address,uint256,uint256,bytes)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 9999999999
  - '0xb3394ced0998917fc4d3fa328516c1b53189a3c821835dac72624122bb47ac262067f1e3940869de43e3c80fe02d05d154429f0239e1036edd96a5d2fe63decd1c'
  reverts: true
  says: 'the same signature naming another owner is refused: the recovered address must equal the owner'
  for:
  - evidence-1
- id: no-1271-call
  call: '0xb0d634b9c006ffa1e36fec5e8af2133b21df4934'
  fn: permit(address,address,uint256,uint256,bytes)(bool)
  args:
  - '0x6ec21eAA29ac54eaa235dEaa60B3e20BCD7A308E'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 9999999999
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  override:
    '0x6ec21eaa29ac54eaa235deaa60b3e20bcd7a308e':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts: true
  says: 'with ERC-1271 code at the owner, a signature its key did not make is refused: the account is never asked'
  for:
  - action
  - evidence-2
  - what
- id: no-1271-sel
  bytecode: '0xb0d634b9c006ffa1e36fec5e8af2133b21df4934'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value is not in the code
  for:
  - evidence-2
  - what
- id: approve-ok
  call: '0xb0d634b9c006ffa1e36fec5e8af2133b21df4934'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x6ec21eAA29ac54eaa235dEaa60B3e20BCD7A308E'
  is: true
  says: approve called directly by a holder succeeds with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b0d634b9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: dUSD, unverified (disassembly; live calls with a throwaway key): permit compares the all-gas ecrecover
    result with the named owner and never asks the owner''s account (an owner given ERC-1271 code with a junk signature
    is refused; no ERC-1271 magic in the code); approve works directly. A holder whose account takes real code loses
    only permit: PQ-19, INFORMATIONAL. Holders own about 5,883.9 dUSD. Refuter agreed on every part. Project left
    empty. Candidate: bytecode evidence. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: calls at the block: the owner key's permit passes, the same signature for another owner and a junk signature for an owner with ERC-1271 code are refused; approve works directly; supply 5,883.9 at 18 decimals"
  claims: "dacda7589ee671fe2fbfff94e7dfe874e3a58642bfd7982b491b423434cb2da0"
related: []
---

## What happens

dUSD, an unverified ERC-20 token, lets a holder approve a spender by signing a permit with ECDSA, or by calling approve directly. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xb0d634b9c006ffa1e36fec5e8af2133b21df4934#code) recovers the signer with ecrecover and requires the owner it names; another owner is refused.
- The [code](https://etherscan.io/address/0xb0d634b9c006ffa1e36fec5e8af2133b21df4934#code) never asks an owner's account: with code at the owner, a signature its key did not make is refused.
- [approve](https://etherscan.io/address/0xb0d634b9c006ffa1e36fec5e8af2133b21df4934#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code, compiled by Vyper (identity-precompile copies). permit(address owner,address spender,uint256 value,uint256 deadline,bytes sig), selector 0x9fd5a6cf, requires owner != 0, deadline >= block.timestamp and sig length <= 65; it builds the EIP-712 digest from the DOMAIN_SEPARATOR and the standard Permit typehash with nonces(owner), splits sig into r, s, v, and calls the ecrecover precompile with all remaining gas (GAS, STATICCALL to 0x01). The result is compared with calldataload(4), the owner argument; on a match it writes allowance[owner][spender] = value, increments the nonce and emits Approval. No code-size test and no isValidSignature call. approve(spender, value) writes allowance[msg.sender][spender] with no signature. A signed permit from a fresh key passes in an eth_call at the block; the same signature for another owner reverts; with code that answers isValidSignature at the owner, a garbage signature reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile passes GAS, all remaining gas (bytecode sequence ...60015afa...), so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: an ERC-1271 path: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) magic value is in the code, and an override owner whose code answers isValidSignature does not make a garbage signature pass.
- Ruled out: copies and replays: the dossier lists no other address running this code and no replays; the address is a live token (total supply 5,883.9 dUSD, 12 transactions in the 90 days to the block), not an implementation behind proxies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
