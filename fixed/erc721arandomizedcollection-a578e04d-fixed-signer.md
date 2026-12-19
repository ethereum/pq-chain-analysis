---
id: erc721arandomizedcollection-a578e04d-fixed-signer
format: 2
title: NFT collection can no longer be upgraded if its upgrade signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only upgrades stop, and only if the fixed upgrade signer moves its account to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa578e04d4c0937a834ed790c0a23b8d9f7b2cc25'
  name: ERC721ARandomizedCollection
  code: verified
  code_url: https://etherscan.io/address/0x7bbd504b73a45a80a198d0acb39c524408c488e3#code
  proxy_of: '0x7bbd504b73a45a80a198d0acb39c524408c488e3'
  copies: 48
  family: 69b88ee9bae0f594a1ed7d3084f7878e
  upgradeable: 'yes'
  admin: '0x18c65fa586dca38750419bc7332ac92760614a56'
value:
  usd: 1353
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Make any needed upgrade before the fixed upgrade signer moves its account to real code; no function can
  replace it.
evidence_level: source
checks:
- id: caller
  source: '0xa578e04d4c0937a834ed790c0a23b8d9f7b2cc25'
  file: BOLT100.sol
  line: 522
  has: require(msg.sender == 0x18C65FA586dca38750419bC7332aC92760614A56);
  says: upgradeTo accepts only one constant caller
  for:
  - admin
  - evidence-1
  - justification
  - upgradeable
  - what
- id: recover
  source: '0xa578e04d4c0937a834ed790c0a23b8d9f7b2cc25'
  file: BOLT100.sol
  line: 526
  has: require(ecrecover(hash, v, r, s) == 0x1BAAd9BFa20Eb279d2E3f3e859e3ae9ddE666c52);
  says: upgradeTo requires an ECDSA signature of one constant key
  for:
  - action
  - evidence-1
  - justification
  - upgradeable
  - what
- id: slot
  source: '0xa578e04d4c0937a834ed790c0a23b8d9f7b2cc25'
  file: BOLT100.sol
  line: 528
  has: StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value = newImplementation;
  says: an upgrade only changes the implementation slot, not the proxy's own code
  for:
  - action
  - justification
  - what
- id: signerstate
  code: '0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52'
  is: empty
  says: the upgrade signer has no code at the block
  for:
  - what
- id: withdraw
  source: '0x7bbd504b73a45a80a198d0acb39c524408c488e3'
  file: ERC721ARandomizedCollection.sol
  line: 1997
  has: payable(owner()).transfer(remainingAmount);
  says: the collection's ETH is paid out to its owner after the configured shares
  for:
  - whose
- id: owner-is-caller
  call: '0xa578e04d4c0937a834ed790c0a23b8d9f7b2cc25'
  fn: owner()(address)
  is: '0x18C65FA586dca38750419bC7332aC92760614A56'
  says: the fixed upgrade caller is the collection's owner
  for:
  - admin
  - what
- id: no-1271-proxy
  bytecode: '0xa578e04d4c0937a834ed790c0a23b8d9f7b2cc25'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 call in the proxy
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a578e04d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: ''Upgradeable: not established'' is wrong; the proxy is upgradeable via upgradeTo (fixed
    caller + fixed signer), should read yes with a check; children (not refuting the card): the same key 0x1BAA
    is the collection''s dualSignerAddress, recovered at impl lines 2230-2235/2687 for sales; that needs its own
    notice (owner can rotate via setDualSigner) (the card was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC721ARandomizedCollection proxy (verified, BOLT100): its own upgradeTo needs the fixed caller
    0x18c6..4a56 (the collection''s owner) and an ECDSA signature by the fixed key 0x1baa..6c52, both constants
    in the proxy''s code that no upgrade replaces, so the key cannot be rotated: moved from signer-upgrade-only
    to fixed-signer, INFORMATIONAL PQ-17 (only the owner''s own upgrades stop). The refuter''s objection is taken:
    the card now states upgradeable yes and the admin, with checks. Its second point (the same key is the collection''s
    dualSignerAddress, recovered for sales and replaceable by setDualSigner) is added as its own row.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that passed: upgradeTo needs a fixed caller and an ecrecover against a constant signer in the proxy's own code, and an upgrade writes only the implementation slot. A PQ-17 migration notice rated INFORMATIONAL with liveness impact follows the rules, since only upgrades stop and only if the signer migrates."
  claims: "08bc53208115ce8561b4bb4fc8f2f4d2520119e27bdef971ba0f4ba44f92c575"
related: [erc721arandomizedcollection-a578e04d-rotate-signer-before-migrating]
---

## What happens

This NFT collection's proxy changes its code only when a fixed caller sends a fixed key's ECDSA signature. Both addresses are written in the proxy's own code, which no upgrade replaces. If the signing key's account takes real code, upgrades stop for good; an EIP-7702 delegation keeps working.

## Evidence

- [upgradeTo](https://etherscan.io/address/0xa578e04d4c0937a834ed790c0a23b8d9f7b2cc25#code) requires the caller 0x18C6…4A56 and an ecrecover of 0x1BAA…6c52, both constants in the code.

## Reviewer notes

### Mechanism

BOLT100.upgradeTo (lines 514-533) requires msg.sender == 0x18C65FA586dca38750419bC7332aC92760614A56, hashes (this, newImplementation) as an eth_sign message and requires ecrecover == 0x1BAAd9BFa20Eb279d2E3f3e859e3ae9ddE666c52, then writes the EIP-1967 implementation slot. The proxy's own functions run before its fallback, so an upgraded implementation cannot change these constants. At the block the signer has no code and nonce 0; the caller has no code and is owner() of the collection. The collection's ETH goes out through withdrawBalance to the owner and its configured payees.

### Checks

- Header facts: this address alone, at block 26,438,999; 48 addresses run this code.
- Ruled out: an ERC-1271 path: upgradeTo has none (lines 522-526).
- Ruled out: a replacement of the signer: the constant is in the proxy's code, and upgradeTo writes only the implementation slot (line 528).
- Ruled out: the implementation's own ECDSA recovery (mint signatures by the owner or an alternate signer) is a separate path, not this row's.
- Ruled out: copies: 48 addresses run this proxy code family; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
