---
id: token-549e2c52-signed-shortcut-lost
format: 2
title: BTW token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x549e2c527b47a9f08ada19feeb3a7d2bceb23cf4'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x549e2c527b47a9f08ada19feeb3a7d2bceb23cf4#code
  copies: 7
  family: 94346a2aa62cead0743e7cb7e21bbfc8
  upgradeable: 'no'
  admin: '0x6712b7932669f45a3b07b8934d4b15ef246593c2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 31
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x549e2c527b47a9f08ada19feeb3a7d2bceb23cf4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x549e2c527b47a9f08ada19feeb3a7d2bceb23cf4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x549e2c527b47a9f08ada19feeb3a7d2bceb23cf4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x549e2c527b47a9f08ada19feeb3a7d2bceb23cf4'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0x549e2c527b47a9f08ada19feeb3a7d2bceb23cf4'
  file: BTW.sol
  line: 1399
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x549e2c527b47a9f08ada19feeb3a7d2bceb23cf4'
  file: BTW.sol
  line: 1435
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x549e2c527b47a9f08ada19feeb3a7d2bceb23cf4'
  file: BTW.sol
  lines:
  - 1436
  - 1437
  has: revert ERC2612InvalidSigner(signer, owner_);
  says: permit reverts unless the recovered address is the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x549e2c527b47a9f08ada19feeb3a7d2bceb23cf4'
  file: BTW.sol
  lines:
  - 1123
  - 1125
  has: _approve(owner_, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x549e2c527b47a9f08ada19feeb3a7d2bceb23cf4'
  fn: totalSupply()(uint256)
  is: '101000000000000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x549e2c527b47a9f08ada19feeb3a7d2bceb23cf4'
  fn: symbol()(string)
  is: BTW
  says: the token's symbol is BTW
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-549e2c52, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BTW token: permit accepts only the holder''s ECDSA signature, direct approve stays open; INFORMATIONAL
    PQ-19. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and reverts unless the holder (BTW.sol 1435-1437); approve sets the caller's allowance with no signature (1123-1125); no ERC-1271 selectors"
  claims: "c4a1e4ceb6d5233587ffeb58fcb49da90230da940041f605f03a9029f382380e"
related: []
---

## What happens

The BTW token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x549e2c527b47a9f08ada19feeb3a7d2bceb23cf4#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x549e2c527b47a9f08ada19feeb3a7d2bceb23cf4#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (BTW.sol, line 1399) builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover on line 1435 and reverts unless it equals the holder (lines 1436-1437); it then calls _approve. approve (line 1123) calls _approve for msg.sender with no signature. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. _approve refuses a spender the owner or creator has blacklisted (line 1354), for both paths alike.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (lines 1399-1440).
- Ruled out: another signed function: permit is the only caller of ECDSA.recover in the source.
- Ruled out: an unused address: totalSupply() is 101,000 BTW at the block and the dossier counts 31 transactions to it in the 90 days before it.
- Ruled out: a difference between the two paths beyond the signature: the owner's spender blacklist in _approve applies to approve and permit alike; the owner's controls over transfers (blacklist, mint) are not an EIP-8151 effect and are not part of this card.
- Ruled out: a rated issue: the recovery uses the Solidity ecrecover call with all gas and no replay is listed for this code family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
