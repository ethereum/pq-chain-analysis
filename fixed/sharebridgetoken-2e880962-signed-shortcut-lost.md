---
id: sharebridgetoken-2e880962-signed-shortcut-lost
format: 2
title: BOSS share token holders lose signed permits if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder's own move to real code breaks it; direct transfer and approve still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e880962a9609aa3eab4def919fe9e917e99073b'
  name: ShareBridgeToken
  code: verified
  code_url: https://etherscan.io/address/0xa8124db0a8ff6772f35923349e388d092522f712#code
  proxy_of: '0xa8124db0a8ff6772f35923349e388d092522f712'
  copies: 9
  family: f17f4ddfc3e8f83665e7bc91e4dfbaf2
  upgradeable: 'yes'
  admin: '0x096d430dff2be27eef1d6d6de7477adc1bcd2431'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Tell holders to use direct transfer and approve, not signed permits, once their accounts take real code.
evidence_level: source
checks:
- id: impl
  storage: '0x2e880962a9609aa3eab4def919fe9e917e99073b'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x000000000000000000000000a8124db0a8ff6772f35923349e388d092522f712'
  says: the proxy runs ShareBridgeToken at 0xa8124db0
  for:
  - proxy_of
- id: permit
  source: '0xa8124db0a8ff6772f35923349e388d092522f712'
  file: ShareBridgeToken.sol
  line: 2003
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner,
  says: permit accepts only a signature recovering to the owner
  for:
  - evidence-1
  - justification
  - what
- id: twa
  source: '0xa8124db0a8ff6772f35923349e388d092522f712'
  file: ShareBridgeToken.sol
  line: 2046
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: transferWithAuthorization accepts only a signature recovering to the payer
  for:
  - justification
  - what
- id: ecrecover
  source: '0xa8124db0a8ff6772f35923349e388d092522f712'
  file: ShareBridgeToken.sol
  line: 925
  has: address signer = ecrecover(digest, v, r, s);
  says: the signer comes from plain ecrecover
  for:
  - evidence-1
  - what
- id: transfer
  source: '0xa8124db0a8ff6772f35923349e388d092522f712'
  file: ShareBridgeToken.sol
  lines:
  - 1512
  - 1519
  has: _msgSender(),
  says: transfer moves tokens from the caller directly
  for:
  - action
  - justification
  - what
- id: approve
  source: '0xa8124db0a8ff6772f35923349e388d092522f712'
  file: ShareBridgeToken.sol
  line: 1597
  has: _approve(_msgSender(), _spender, _value);
  says: approve sets the caller's allowance directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x2e880962a9609aa3eab4def919fe9e917e99073b'
  fn: totalSupply()(uint256)
  is: '10650100'
  says: the token has supply at the block
  for:
  - notes
- id: admin
  storage: '0x2e880962a9609aa3eab4def919fe9e917e99073b'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x000000000000000000000000096d430dff2be27eef1d6d6de7477adc1bcd2431'
  says: the proxy's admin, who can upgrade it, is 0x096d430d
  for:
  - admin
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2e880962-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BOSS share token (ShareBridgeToken behind an upgradeable proxy): holders whose accounts take
    real code lose permit and the with-authorization functions, and keep direct transfer and approve. Re-rated from
    LOW to INFORMATIONAL PQ-19 (migration notice); the refuter agreed. The card''s name is now the implementation''s,
    as the tool reads it.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes on the node: permit and transferWithAuthorization compare plain ecrecover with the owner or payer, and transfer and approve act for the caller, so a holder that moves to real code loses only the signed path. That fits PQ-19, a migration notice rated INFORMATIONAL with liveness impact."
  claims: "6aae4118c9c36a89b27f1e50593714550467cebe78694309de689a457fcc967c"
related: []
---

## What happens

This share token lets a holder approve or transfer by an ECDSA signature (permit, transferWithAuthorization) that anyone can submit. A holder whose account takes real code can no longer sign these; an EIP-7702 delegation keeps working, and direct transfer and approve still work.

## Evidence

- [permit](https://repo.sourcify.dev/contracts/full_match/1/0xa8124db0a8ff6772f35923349e388d092522f712/) requires the ECDSA-recovered address to equal the owner, with no ERC-1271 path.

## Reviewer notes

### Mechanism

The proxy's zeppelinos implementation slot names ShareBridgeToken. permit, transferWithAuthorization, approveWithAuthorization, increase/decreaseApprovalWithAuthorization and cancelAuthorization each compare EIP712.recover (plain ecrecover, all gas) with the owner or authorizer argument. transfer and approve act for msg.sender directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path: the signed functions compare only the ecrecover result with the owner.
- Ruled out: a fixed gas for the recovery: ecrecover is called directly in Solidity, with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
