---
id: polsv2-c51590f4-signed-shortcut-lost
format: 2
title: POLSv2 token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  name: POLSv2
  code: verified
  code_url: https://etherscan.io/address/0xc51590f434cba555b5443686d4492d93f46dd9e9#code
  copies: 2
  family: ff604f65a8801943ade18923ae1e3a24
  upgradeable: 'no'
  admin: '0xcaa1622234dd336f48aaaa2b7da87e6b92c4b0bc'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Approve spenders with approve, not permit, from any holder account that takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered signer is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 67
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: zero-recovery
  source: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 142
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero result from ecrecover is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with "ECDSA: invalid signature" on an invalid signature'
  for:
  - what
- id: approve
  source: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 140
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-nopause
  source: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 308
  - 313
  has: _allowances[owner][spender] = amount;
  says: _approve writes the allowance without calling the pause hook
  for:
  - notes
- id: pause-hook
  source: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  file: src/POLSv2.sol
  lines:
  - 90
  - 96
  has: ) internal virtual override whenNotPaused {
  says: the pause guard sits on the transfer hook only
  for:
  - notes
- id: paused
  call: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - notes
- id: name-src
  source: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  file: src/POLSv2.sol
  line: 21
  has: ERC20("Polkastarter", "POLS")
  says: the verified source names the token Polkastarter, symbol POLS
  for:
  - what
- id: name
  call: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  fn: name()(string)
  is: Polkastarter
  says: the token's name on chain is Polkastarter
  for:
  - what
- id: supply
  call: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1 billion tokens exist
  for:
  - what
  - whose
- id: owner
  call: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  fn: owner()(address)
  is: '0xCAA1622234Dd336F48aaAa2b7da87e6b92c4B0Bc'
  says: the token's owner is 0xcaa1...b0bc
  for:
  - what
  - whose
- id: pending
  call: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: bal-owner
  call: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcaa1622234dd336f48aaaa2b7da87e6b92c4b0bc'
  is: '1000000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
- id: nonce-owner
  call: '0xc51590f434cba555b5443686d4492d93f46dd9e9'
  fn: nonces(address)(uint256)
  args:
  - '0xcaa1622234dd336f48aaaa2b7da87e6b92c4b0bc'
  is: '0'
  says: the owner has never had a permit accepted
  for:
  - what
- id: owner-code
  code: '0xcaa1622234dd336f48aaaa2b7da87e6b92c4b0bc'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - notes
- id: copy-owner
  call: '0x694169bac2ae80260a4d3878668f49ddff1f7867'
  fn: owner()(address)
  is: '0xCAA1622234Dd336F48aaAa2b7da87e6b92c4B0Bc'
  says: the second POLSv2 has the same owner
  for:
  - notes
- id: copy-supply
  call: '0x694169bac2ae80260a4d3878668f49ddff1f7867'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the second POLSv2 also has 1 billion tokens
  for:
  - notes
- id: copy-bal
  call: '0x694169bac2ae80260a4d3878668f49ddff1f7867'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcaa1622234dd336f48aaaa2b7da87e6b92c4b0bc'
  is: '1000000000000000000000000000'
  says: the owner holds the second POLSv2's whole supply
  for:
  - notes
- id: copy-nonce
  call: '0x694169bac2ae80260a4d3878668f49ddff1f7867'
  fn: nonces(address)(uint256)
  args:
  - '0xcaa1622234dd336f48aaaa2b7da87e6b92c4b0bc'
  is: '0'
  says: the owner has never used permit on the second POLSv2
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
- who: r-c51590f4, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: POLSv2 (''Polkastarter'', POLS) 0xc515: permit is ECDSA only; approve stays open and pausing
    does not block it; not paused, so live. The owner (EIP-7702-delegated account) holds the whole 1B supply and
    never used permit (whose = operator). No project slug: nothing ties this deployment to the team. An identical
    untouched copy 0x6941 by the same owner (added as a row). LOW -> INFORMATIONAL PQ-19, liveness. The refuter
    agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve establish PQ-19; pinned-block checks confirm the path is live, owner delegation, supply and zero nonce, with no duplicate finding."
  claims: "502a43432fa2b0eb4a1437bb94e1c1616bfd91573e030ba90eb5bea7f4951d2d"
related: []
---

## What happens

The POLSv2 token, named Polkastarter (POLS), lets holders approve spenders by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its owner holds the whole supply and has never used permit.

## Evidence

- [permit](https://etherscan.io/address/0xc51590f434cba555b5443686d4492d93f46dd9e9#code) sets an allowance only when ECDSA recovery returns the owner; approve sets it for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 49-68) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover turns a zero recovery into InvalidSignature and recover reverts with "ECDSA: invalid signature" (ECDSA lines 26-27, 139-142, 151-153). There is no ERC-1271 branch. approve (ERC20, lines 136-140) sets the caller's allowance without a signature, so the act stays open by a direct call. The pause guard sits on _beforeTokenTransfer (POLSv2, lines 90-96), and _approve (ERC20, lines 308-313) does not call it, so permit stays open even while paused; paused() is false at the block. At the block totalSupply is 1,000,000,000 POLS and the owner 0xcaa1...b0bc holds all of it; its permit nonce is 0. The owner's account holds an EIP-7702 delegation, which EIP-8151 still recovers. No ownership transfer is pending.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit recovers with ECDSA only and compares the result with owner (ERC20Permit lines 64-65).
- Ruled out: a rated issue: the recovery forwards all gas to the precompile, and nobody holds a permit the token checks later (the only holder's permit nonce is 0); nothing breaks with nobody migrating.
- Ruled out: a closed path: pause blocks transfers only, not approvals, and paused() is false; permit's only guards are the deadline and the per-owner nonce.
- Ruled out: an unused implementation: this is a standalone token, not a proxy target; its constructor minted the supply to the owner, who still holds it.
- Ruled out: a retired copy: the same owner deployed a second POLSv2 at 0x694169bac2ae80260a4d3878668f49ddff1f7867 whose state matches this one (same owner, whole supply with the owner, permit nonce 0), so no read shows this address retired in favour of it; that address is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
