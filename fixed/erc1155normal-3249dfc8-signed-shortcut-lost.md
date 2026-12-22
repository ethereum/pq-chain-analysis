---
id: erc1155normal-3249dfc8-signed-shortcut-lost
format: 2
title: Collection claimants whose accounts take real code lose signed claims
status: confirmed
severity: INFORMATIONAL
justification: Only the signed claim is lost; the claimant can still call claim directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3249dfc80841c136ce5dc9c1b0d511f628b72b27'
  name: ERC1155Normal
  code: verified
  code_url: https://etherscan.io/address/0x1acf1538e886768aae9b9c246256275ee4b6f298#code
  proxy_of: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  copies: 34
  family: d89bbb67520d156281338eccb4d077b9
  upgradeable: 'yes'
  admin: '0x1944c091f3889eac7e0d9a36fd57d5f893ef777c'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell claimants that signed claims stop once their account takes real code; calling claim directly keeps
  working.
evidence_level: source
checks:
- id: recover
  source: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  file: contracts/collection/implementations/ERC1155Normal.sol
  line: 142
  has: .recover(_signature);
  says: verify recovers the signer with plain ECDSA, with no ERC-1271 call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: matches
  source: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  file: contracts/collection/implementations/ERC1155Normal.sol
  line: 144
  has: return signer == _req.from;
  says: the recovered address must be the request's from
  for:
  - evidence-1
  - what
- id: delegacy
  source: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  file: contracts/collection/implementations/ERC1155Normal.sol
  lines:
  - 182
  - 185
  has: function delegacyClaim(
  says: delegacyClaim requires verify to pass for the request's from
  for:
  - evidence-1
  - what
- id: same-act
  source: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  file: contracts/collection/implementations/ERC1155Normal.sol
  line: 197
  has: _claim(msg.sender, msg.sender, _tokenId, _phaseId, _amount, _data);
  says: claim does the same claim for the caller directly, as delegacyClaim does for from
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim-fn
  selector: '0x1acf1538e886768aae9b9c246256275ee4b6f298'
  fn: claim(uint256,uint256,uint256,bytes)
  says: the code has a direct claim function
  for:
  - evidence-2
- id: proxy
  storage: '0x3249dfc80841c136ce5dc9c1b0d511f628b72b27'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001acf1538e886768aae9b9c246256275ee4b6f298'
  says: this address runs the code of the implementation read here
  for:
  - what
- id: supply2-early
  call: '0x3249dfc80841c136ce5dc9c1b0d511f628b72b27'
  fn: totalSupply(uint256)(uint256)
  args:
  - '3'
  is: '2'
  at: 25600000
  says: token 3 supply was 2 at block 25,600,000
  for:
  - what
- id: supply2-now
  call: '0x3249dfc80841c136ce5dc9c1b0d511f628b72b27'
  fn: totalSupply(uint256)(uint256)
  args:
  - '3'
  is: '2'
  says: 'token 3 supply is still 2 at the pinned block: no claim since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3249dfc8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-2: at the block every phase is removed or ended and the owner would need a new verifier-signed
    phase, so delegacyClaim cannot mint today; the card must say the contract is dormant (checks supply2-early/supply2-now
    and eth-early/eth-now: supply and balance unchanged between blocks 25,600,000 and 26,438,999); optional: delegacyClaim
    is not payable, so for phases priced in ETH only claim works; relaying covers free and ERC-20 phases (the card
    was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Collection claimants whose accounts take real code lose signed claims. A claimant can sign a request
    that anyone relays through delegacyClaim; the contract recovers the signer with plain ECDSA. A claimant whose
    account takes real code can no longer sign it; claim still works directly, and a 7702 delegation keeps working.
    Its supply is unchanged since block 25.6M. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness,
    whose None. Refuter: disagree. Idleness sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() recovers with plain ECDSA == _req.from (ERC1155Normal.sol:142-144); claim() at line 197 does the same act for msg.sender directly."
  claims: "dac400f2bebfc53b3c28b854bd2a11ca0baee905ad5ff712fddb31e68e15130b"
related: []
---

## What happens

A claimant can sign a request that anyone relays through delegacyClaim; the contract recovers the signer with plain ECDSA. A claimant whose account takes real code can no longer sign it; claim still works directly, and a 7702 delegation keeps working. Its supply is unchanged since block 25.6M.

## Evidence

- [delegacyClaim](https://etherscan.io/address/0x1acf1538e886768aae9b9c246256275ee4b6f298#code) accepts a request only if plain ECDSA recovery of its signature gives the request's from address.
- [claim](https://etherscan.io/address/0x1acf1538e886768aae9b9c246256275ee4b6f298#code) mints to the caller with the same claim logic, so the direct path stays open.

## Reviewer notes

### Mechanism

delegacyClaim (ERC1155Normal.sol, lines 182-189) checks the data hash and the nonce of _req.from, then verify (lines 141-145) recovers the EIP-712 signer with ECDSAUpgradeable.recover, which makes no ERC-1271 call, and returns signer == _req.from. It then runs _claim(_req.from, _req.from, ...). claim (lines 196-198) runs _claim(msg.sender, msg.sender, ...): the same act for the same account. delegacyClaim is not payable, so only phases priced in an ERC-20 or at zero are reachable through it. State at the block: the collection is named Jukebox 1155 test; the phases read for tokens 0 to 4 (index 0, and index 1 where it exists) all end before the block time, most of them removed; none was seen open. The owner can reopen a phase only with a signature of the registry verifier, which is a separate trusted key (not this row). EIP-7702 delegations still recover.

### Checks

- Header facts: this address alone, at block 26,438,999; 34 addresses run this code.
- Ruled out: ERC-1271: verify has no call to the signer's code (lines 141-145); recovery is ECDSA only.
- Ruled out: a direct path missing: claim (lines 196-198) does the same act for msg.sender.
- Ruled out: the registry verifier key (getVerifier, an account with no code at the block) signs whitelist claims, lazyMint and setPhaseCondition (lines 213-220, 325, 345, 409-413): a trusted stored key, a separate notice for the reader to add as a PQ-17 row.
- Ruled out: the dossier replay (tx 0x0ef44223..., block 26414195) calls another address with setPhaseCondition, not delegacyClaim here: not cited.
- Ruled out: the other 33 addresses running this code are separate rows; this card is about this one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
