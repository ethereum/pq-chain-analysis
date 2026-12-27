---
id: whoiztoken-396a6db1-signed-shortcut-lost
format: 2
title: WhoIzToken holders lose signed permits once their accounts run real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder that moves to real code; approve by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x396a6db1dd5f5c46ee45d362a64d15c7fe0765a9'
  name: WhoIzToken
  code: verified
  code_url: https://etherscan.io/address/0x396a6db1dd5f5c46ee45d362a64d15c7fe0765a9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xceae724e2af7849466dec723d1dcdac0c1e7ebc2'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: call approve directly instead of signing a permit once your account runs real code.'
evidence_level: source
checks:
- id: recover
  source: '0x396a6db1dd5f5c46ee45d362a64d15c7fe0765a9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x396a6db1dd5f5c46ee45d362a64d15c7fe0765a9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 61
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x396a6db1dd5f5c46ee45d362a64d15c7fe0765a9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance on the holder's own tokens
  for:
  - whose
- id: approve
  source: '0x396a6db1dd5f5c46ee45d362a64d15c7fe0765a9'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the same allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: paused
  call: '0x396a6db1dd5f5c46ee45d362a64d15c7fe0765a9'
  fn: paused()(bool)
  is: 'true'
  says: the token is paused at the block
  for:
  - what
- id: trading
  call: '0x396a6db1dd5f5c46ee45d362a64d15c7fe0765a9'
  fn: tradingActive()(bool)
  is: 'false'
  says: trading is not enabled at the block
  for:
  - what
- id: unpause
  source: '0x396a6db1dd5f5c46ee45d362a64d15c7fe0765a9'
  file: contracts/WhoIzToken.sol
  lines:
  - 247
  - 249
  has: _unpause();
  says: the owner can unpause the token
  for:
  - what
- id: owner
  call: '0x396a6db1dd5f5c46ee45d362a64d15c7fe0765a9'
  fn: owner()(address)
  is: '0xceae724e2af7849466dec723d1dcdac0c1e7ebc2'
  says: the owner at the block
  for:
  - what
- id: owner-code
  code: '0xceae724e2af7849466dec723d1dcdac0c1e7ebc2'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0xceae724e2af7849466dec723d1dcdac0c1e7ebc2'
  is: 40
  says: the owner key has sent 40 transactions, so it is live
  for:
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
- who: r-396a6db1, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WhoIzToken: permit is ECDSA-only, approve stays open. Paused, with a live owner who can unpause.
    PQ-19, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only the holder's ECDSA signature; approve stays open; paused at the block and the live owner can unpause, as the card says."
  claims: "db7199a600f2f6b7bb7a07ab2ff8a10fc7028faf64aa48218a1eaa2c7161117b"
related: []
---

## What happens

WhoIzToken lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. The token is paused, trading is off; its owner, a live key, can unpause it.

## Evidence

- [permit](https://etherscan.io/address/0x396a6db1dd5f5c46ee45d362a64d15c7fe0765a9#code) recovers the signer with ECDSA and reverts unless it equals the holder.
- [approve](https://etherscan.io/address/0x396a6db1dd5f5c46ee45d362a64d15c7fe0765a9#code) lets the holder set the same allowance by calling the token itself.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) hashes the EIP-712 permit, recovers the signer with ECDSA.recover (ECDSA.sol line 190 calls ecrecover), reverts unless it equals owner, then calls _approve(owner, spender, value). There is no ERC-1271 branch. approve (ERC20.sol, lines 120-124) sets the same allowance for msg.sender. Under EIP-8151 a holder whose account has real code recovers to nothing, so its permit reverts; approve is unaffected. The token is paused at the block (paused() true) and tradingActive is false; _update carries whenNotPaused (WhoIzToken.sol line 258), so no allowance can be spent until the owner calls unpause (lines 247-249). approve and permit do not pass through _update and still run while paused. The owner 0xceae724e2af7849466dec723d1dcdac0c1e7ebc2 is an account without code that has sent 40 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit.sol lines 59-61).
- Ruled out: a fixed gas amount: ECDSA.tryRecover calls ecrecover with all gas (ECDSA.sol line 190), so nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and acts on later: a permit is used in the transaction that submits it, and the holder can override it with approve.
- Ruled out: the token's own holdings: the contract holds no ETH and none of the priced tokens, and its ETH exit (withdrawETH) is an owner call that needs no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
