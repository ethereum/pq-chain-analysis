---
id: stormtransfertoken-6fa54495-signed-shortcut-lost
format: 2
title: Storm Transfer Token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fa54495ef869705dacb1153bbeedc9a0e782f4f'
  name: StormTransferToken
  code: verified
  code_url: https://etherscan.io/address/0x6fa54495ef869705dacb1153bbeedc9a0e782f4f#code
  copies: 5
  family: 625165e1d529ce9b6aca2aa41a6a051c
  upgradeable: 'no'
  admin: '0x68356b9d503f36addc4bf8e45ef5b04afb08572d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: recover
  source: '0x6fa54495ef869705dacb1153bbeedc9a0e782f4f'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0x6fa54495ef869705dacb1153bbeedc9a0e782f4f'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x6fa54495ef869705dacb1153bbeedc9a0e782f4f'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 127
  - 131
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x6fa54495ef869705dacb1153bbeedc9a0e782f4f'
  file: StormTransferToken
  lines:
  - 17
  - 19
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: only the owner can mint new tokens
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0x6fa54495ef869705dacb1153bbeedc9a0e782f4f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x6fa54495ef869705dacb1153bbeedc9a0e782f4f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0x6fa54495ef869705dacb1153bbeedc9a0e782f4f'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token exists at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x6fa54495ef869705dacb1153bbeedc9a0e782f4f'
  fn: owner()(address)
  is: '0x68356B9D503F36addc4Bf8e45ef5B04AFB08572D'
  says: the owner, who alone can mint, is this account
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x68356b9d503f36addc4bf8e45ef5b04afb08572d'
  is: empty
  says: the owner's account has no code
  for:
  - what
- id: owner-nonce
  nonce: '0x68356b9d503f36addc4bf8e45ef5b04afb08572d'
  is: 12
  says: the owner's account has sent 12 transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6fa54495, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "73ffe3fb48f35d9004bdd4c4f872860db252cd4f52c436118c13dbeab107fd9e"
related: []
---

## What happens

The token sets an allowance when the holder calls approve, or when permit recovers the holder by ECDSA. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. No token exists yet; the owner, an account without real code, can mint.

## Evidence

- [permit](https://etherscan.io/address/0x6fa54495ef869705dacb1153bbeedc9a0e782f4f#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x6fa54495ef869705dacb1153bbeedc9a0e782f4f#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x6fa54495ef869705dacb1153bbeedc9a0e782f4f#readContract) has a total supply of zero, and only its owner can mint.

## Reviewer notes

### Mechanism

StormTransferToken inherits OpenZeppelin v5 ERC20, Ownable and ERC20Permit and adds only an owner-only mint (lines 17-19); it overrides neither permit nor approve. permit (ERC20Permit.sol, lines 44-67) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 148), reverts unless the signer equals the owner argument, and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20.sol, lines 127-131) sets the caller's own allowance with no signature. At block 26,438,999 totalSupply is zero, so no holder exists yet; the base ERC20 has no public burn, so tokens appear only through the owner's mint. owner() is 0x68356b9d503f36addc4bf8e45ef5b04afb08572d, an account without code and with nonce 12, so the owner is live and can mint. The signed path has no guard and stays open; it is dormant while no token exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 44-67) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas, no fixed gas amount (ECDSA.sol line 148).
- Ruled out: implementation code unused on its own: the address is not a proxy and its owner is set by its own constructor; the four other addresses running this code are separate rows.
- Ruled out: a second signed path: the source has no other recovery than permit; mint is owner-only.
- Ruled out: the path closed for good: no pause exists and the owner is a live account without code that can mint.

### Questions

- whose: no token exists at the block (totalSupply zero), so whose tokens the allowances would cover is not established; the owner can mint to any address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
