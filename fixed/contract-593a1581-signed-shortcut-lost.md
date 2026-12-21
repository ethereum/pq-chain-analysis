---
id: contract-593a1581-signed-shortcut-lost
format: 2
title: DICO holders whose accounts take real code lose signed approvals and delegation
status: candidate
severity: INFORMATIONAL
justification: Signed approvals and vote delegation stop for holders that move to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x593a1581b7499d857de95a2333a8941fa2ebd6b5'
  code: bytecode
  code_url: https://etherscan.io/address/0x593a1581b7499d857de95a2333a8941fa2ebd6b5#code
  copies: 10
  family: 0909a416370a25ab326e7eed78295811
  upgradeable: 'no'
  admin: '0x9e35d63116236c1d64cdc2d12e2727855a7ce165'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to use approve and delegate by direct call, not signatures, once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x593a1581b7499d857de95a2333a8941fa2ebd6b5'
  data: '0xd505accf0000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c23000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cfee8e7e0b1a498ffa90cda21fa72d00246acd0d4bca19d0be159390957e421407c7a7fb5466775fcc1e52faddb528ec9819665071a4174ab997f04c68ed2c19e'
  is: 0x
  says: permit accepts an ECDSA signature of a test key for its own address (0x2c75...5c23)
  for:
  - justification
  - what
- id: permit-bad
  call: '0x593a1581b7499d857de95a2333a8941fa2ebd6b5'
  data: '0xd505accf0000000000000000000000009e35d63116236c1d64cdc2d12e2727855a7ce165000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cfee8e7e0b1a498ffa90cda21fa72d00246acd0d4bca19d0be159390957e421407c7a7fb5466775fcc1e52faddb528ec9819665071a4174ab997f04c68ed2c19e'
  reverts_with: '0x4b800e46'
  says: 'the same signature for another owner reverts with ERC2612InvalidSigner: the recovered address must equal
    the owner'
  for:
  - evidence-1
  - justification
  - what
- id: dbs-ok
  call: '0x593a1581b7499d857de95a2333a8941fa2ebd6b5'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b325d5189845e29f490f93172e8ad98db90051e64e64872ce6971c56fe898bbd42dee908f29a6424b756de5bbb0d669a9c0e7a4fc783a9de2c5ab7fe55d071b9a'
  is: 0x
  says: delegateBySig accepts an ECDSA signature of the test key
  for:
  - evidence-2
  - justification
  - what
- id: approve-ok
  call: '0x593a1581b7499d857de95a2333a8941fa2ebd6b5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23'
  is: true
  says: approve works by a direct call from the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-ok
  call: '0x593a1581b7499d857de95a2333a8941fa2ebd6b5'
  data: '0x5c19a95c0000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c23'
  from: '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23'
  is: 0x
  says: delegate works by a direct call from the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x593a1581b7499d857de95a2333a8941fa2ebd6b5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - evidence-1
  - what
- id: supply-0
  call: '0x593a1581b7499d857de95a2333a8941fa2ebd6b5'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-3
  - what
- id: cap-1
  call: '0x593a1581b7499d857de95a2333a8941fa2ebd6b5'
  fn: cap()(uint256)
  is: 1
  says: the supply cap is one token
  for:
  - evidence-3
  - what
- id: mint-ok
  call: '0x593a1581b7499d857de95a2333a8941fa2ebd6b5'
  data: '0x40c10f190000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c230000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9e35d63116236c1d64cdc2d12e2727855a7ce165'
  is: 0x
  says: the owner can mint one token at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x593a1581b7499d857de95a2333a8941fa2ebd6b5'
  fn: owner()(address)
  is: '0x9e35d63116236c1d64cdc2d12e2727855a7ce165'
  says: the owner
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x9e35d63116236c1d64cdc2d12e2727855a7ce165'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x9e35d63116236c1d64cdc2d12e2727855a7ce165'
  min: 469
  says: the owner has sent transactions
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-593a1581, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Diamond Collection (DICO), unverified (judged from live calls with a test key): permit and delegateBySig
    accept only the holder''s ECDSA signature, no ERC-1271, all-gas recovery; approve and delegate are the direct
    twins: PQ-19, INFORMATIONAL. Supply is 0 at the block with a cap of one token (decimals 0); the live codeless
    owner can mint it, as the card says. redeemWithPermit is named only under ruled out (its direct twin rests on
    the decompile). Refuter agreed on every part. My correction: the action spoke to holders; it now tells the team
    what to tell holders. Candidate: bytecode evidence.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: calls at the block: a test key's permit and delegateBySig pass, the same permit for another owner reverts; approve and delegate work directly; supply 0, cap 1, the codeless owner can mint"
  claims: "aff93a64ac8309f78ec6e76283e2904aa4e282f6874fc34583cdc0193e5d2f6a"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts the test key's signature for its own address and reverts ERC2612InvalidSigner (0x4b800e46) for another owner, delegateBySig accepts an ECDSA signature, the 0x1626ba7e selector is absent so a signer with code is never asked, and direct approve and delegate succeed from the holder; supply 0, cap 1, and the codeless owner (469 txs) can mint one token"
  claims: "aff93a64ac8309f78ec6e76283e2904aa4e282f6874fc34583cdc0193e5d2f6a"
related: []
---

## What happens

This token lets a holder approve a spender or delegate votes with an ECDSA signature, or by calling approve and delegate directly. A holder whose account takes real code loses the signed calls; an EIP-7702 delegation keeps working. No tokens exist at the block; the owner can mint one.

## Evidence

- [permit](https://etherscan.io/address/0x593a1581b7499d857de95a2333a8941fa2ebd6b5#code) rejects a signature that does not recover the owner, and has no ERC-1271 path for owners with code.
- [delegateBySig](https://etherscan.io/address/0x593a1581b7499d857de95a2333a8941fa2ebd6b5#code) accepts a holder's ECDSA signature; approve and delegate work when the holder calls them.
- [Total supply](https://etherscan.io/address/0x593a1581b7499d857de95a2333a8941fa2ebd6b5#readContract) is zero, the cap is one, and the owner, an account without code, can mint.

## Reviewer notes

### Mechanism

Unverified code, judged from calls at the block. permit (0xd505accf) accepts an EIP-712 signature from a fresh test key for its own address and reverts with ERC2612InvalidSigner(recovered, owner) when the owner named differs, so it compares the ECDSA-recovered address with the owner. delegateBySig (0xc3cda520) accepts a test key's signature. approve and delegate succeed when called from the holder. The token is named Diamond Collection, decimals 0, cap 1; total supply is 0 at the block, and this year's redemption limit of 1 is used (redemptionCount 1). mint is owner-only (OwnableUnauthorizedAccount for others; ERC20ExceededCap above 1). The owner is an EOA with 469 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the runtime code.
- Ruled out: the path being closed: total supply is 0, but the live owner can mint one token, and permit and delegateBySig work for any address today, holder or not.
- Ruled out: redeemWithPermit (0x93e00c86) is a third signed path; redeem by direct call reverts 'yearly limit reached' at the block, and the decompiler reading that redeem is the direct twin is a lead only, so the card does not name it.
- Ruled out: a rated issue: the scan reports no fixed gas amount for the recovery and no replay fails; nothing here breaks with nobody migrating.
- Ruled out: the other 9 addresses running this code are separate rows; this card is this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
