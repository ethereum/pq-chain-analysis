---
id: diamond-449f661c-rotate-signer-before-migrating
format: 2
title: OnCyber drops refuse the manager key once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the manager's account moves to real code; the owner can then set a new manager by a direct
  call.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x449f661c53ae0611a24c2883a910a563a7e42489'
  name: Diamond
  project: oncyber
  code: verified
  code_url: https://etherscan.io/address/0x449f661c53ae0611a24c2883a910a563a7e42489#code
  copies: 1
  admin: '0x1d8298b03e96ca6294a22ff9f1139eb6d13d11eb'
value:
  usd: 833
  basis: held
activity: {}
impact: liveness
action: Call initialize with a new manager key and the current URI, forwarder and payee settings before the manager's
  account takes real code.
evidence_level: source
checks:
- id: rec-drop
  source: '0x07d049f64da6df1555cdbfa48ed6c1cf4fb0a0ab'
  file: contracts/CyberDropBase.sol
  line: 69
  has: address recoveredAddress = keccak256(_message).toEthSignedMessageHash().recover(_signature);
  says: createDrop recovers the signer of the drop's terms with ECDSA
  for:
  - evidence-1
  - what
- id: eq-drop
  source: '0x07d049f64da6df1555cdbfa48ed6c1cf4fb0a0ab'
  file: contracts/CyberDropBase.sol
  line: 70
  has: require(recoveredAddress == layout.manager, 'NM');
  says: createDrop requires the recovered signer to be the stored manager
  for:
  - evidence-1
  - justification
  - what
- id: rec-mint
  source: '0x07d049f64da6df1555cdbfa48ed6c1cf4fb0a0ab'
  file: contracts/CyberDropBase.sol
  line: 126
  has: address recoveredAddress = keccak256(_message).toEthSignedMessageHash().recover(_signature);
  says: mint recovers the signer of the mint with ECDSA
  for:
  - evidence-1
  - what
- id: eq-mint
  source: '0x07d049f64da6df1555cdbfa48ed6c1cf4fb0a0ab'
  file: contracts/CyberDropBase.sol
  line: 127
  has: require(recoveredAddress == layout.manager, 'NM');
  says: mint requires the recovered signer to be the stored manager
  for:
  - evidence-1
  - justification
  - what
- id: init-owner
  source: '0x07d049f64da6df1555cdbfa48ed6c1cf4fb0a0ab'
  file: contracts/CyberTokenBase.sol
  line: 28
  has: require(LibDiamond.diamondStorage().contractOwner == msg.sender, 'NO');
  says: initialize may be called by the diamond's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-set
  source: '0x07d049f64da6df1555cdbfa48ed6c1cf4fb0a0ab'
  file: contracts/CyberTokenBase.sol
  line: 33
  has: LibAppStorage.layout().manager = _manager;
  says: initialize writes the manager key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: route-init
  call: '0x449f661c53ae0611a24c2883a910a563a7e42489'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x0b885ac3'
  is: '0x07d049f64da6df1555cdbfa48ed6c1cf4fb0a0ab'
  says: the diamond routes initialize to the facet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: route-drop
  call: '0x449f661c53ae0611a24c2883a910a563a7e42489'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xe751c981'
  is: '0x07d049f64da6df1555cdbfa48ed6c1cf4fb0a0ab'
  says: the diamond routes createDrop to the facet
  for:
  - evidence-1
  - what
- id: route-mint
  call: '0x449f661c53ae0611a24c2883a910a563a7e42489'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x08dc9f42'
  is: '0x07d049f64da6df1555cdbfa48ed6c1cf4fb0a0ab'
  says: the diamond routes mint to the facet
  for:
  - evidence-1
  - what
- id: manager
  call: '0x449f661c53ae0611a24c2883a910a563a7e42489'
  fn: manager()(address)
  is: '0x3df87ac0977b206cd5626e74d8854fbf2dcdc3ed'
  says: the stored manager key is set
  for:
  - what
- id: manager-code
  code: '0x3df87ac0977b206cd5626e74d8854fbf2dcdc3ed'
  is: empty
  says: the manager's account has no code today
  for:
  - notes
- id: owner
  storage: '0x449f661c53ae0611a24c2883a910a563a7e42489'
  slot: '0xc8fcad8db84d3cc18b4c41d551ea0ee66dd599cde068d998e57d5e09332c1320'
  is: '0x0000000000000000000000001d8298b03e96ca6294a22ff9f1139eb6d13d11eb'
  says: the diamond's contractOwner, which initialize checks, is 0x1d8298b0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x1d8298b03e96ca6294a22ff9f1139eb6d13d11eb'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x1d8298b03e96ca6294a22ff9f1139eb6d13d11eb'
  min: 116
  says: the owner has sent transactions
  for:
  - notes
- id: supply
  call: '0x449f661c53ae0611a24c2883a910a563a7e42489'
  fn: totalSupply()(uint256)
  is: '239'
  says: 239 drops have been created
  for:
  - notes
- id: project
  source: '0x07d049f64da6df1555cdbfa48ed6c1cf4fb0a0ab'
  file: contracts/Diamantaires/Community/OnCyberCommunityFactoryFacet.sol
  line: 7
  has: contract OnCyberCommunityFactoryFacet is CyberDropBase {}
  says: the verified facet is OnCyber's community factory
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-449f661c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-193, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: OnCyber Diamond: createDrop and mint accept only a signature from the stored manager key (an account
    without code), and the owner, a live account without code, can set a new manager through the facet''s initialize
    at any time, so the author moved the row from fixed-signer to rotate-signer-before-migrating: PQ-17 INFORMATIONAL,
    covered (no unfixed). Kept a candidate: whose the 0.46 ETH it holds is is not established. Refuter agrees; no
    corrections.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. OnCyber Diamond: createDrop and mint accept only a signature from the stored manager key (an account without code), and the owner, a live account without code, can set a new manager through the facet's initialize at any time, so the author moved the row from fixed-signer to rotate-signer-before-migrating: PQ-17 INFORMATIONAL, covered (no unfixed). Kept a candidate: whose the 0.46 ETH it holds is is not established. Refuter agrees; no corrections."
  claims: "6a0fb0d3f86814dd9ee846260e74e2c7951ef7c8d4836375572d8c66dde60050"
related: []
---

## What happens

This OnCyber contract creates a drop, or mints from one for a payment, only with a signature of its stored manager key. If the manager's account takes real code, both stop until the owner sets a new manager; an EIP-7702 delegation keeps working.

## Evidence

- [createDrop and mint](https://etherscan.io/address/0x07d049f64da6df1555cdbfa48ed6c1cf4fb0a0ab#code) require the recovered signer to equal the stored manager.
- [initialize](https://etherscan.io/address/0x07d049f64da6df1555cdbfa48ed6c1cf4fb0a0ab#code) lets the diamond's owner, an account without code, write a new manager.

## Reviewer notes

### Mechanism

The address is an EIP-2535 diamond; its fallback delegates createDrop (0xe751c981), mint (0x08dc9f42) and initialize (0x0b885ac3) to the facet 0x07d049f6. createDrop (CyberDropBase.sol line 69-70) and mint (lines 126-127) recover an EIP-191 signature with OpenZeppelin ECDSA and require it to equal LibAppStorage.manager, 0x3df87ac0 (no code, nonce 0: it only signs off chain). Users send these calls with the manager's signature, so users cannot make the manager vouch. initialize (CyberTokenBase.sol lines 21-36) checks only that msg.sender is the diamond's contractOwner (line 28) and writes manager (line 33); it has no one-time guard, so the owner, 0x1d8298b0 (an account without code, nonce 116), can set a new manager by a direct call at any time, before or after the manager migrates. It also rewrites the URI, trusted forwarder, opensea and oncyber settings, so the call must pass their current values. The owner can also replace facets through diamondCut. 239 tokens (drops) exist.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed signer (the row's claim): initialize is still routed by the diamond and has no one-time guard, so the owner can replace the manager by a direct call.
- Ruled out: an ERC-1271 or code-size path for a manager with code: createDrop and mint compare only the ECDSA-recovered address (CyberDropBase.sol lines 69-70, 126-127).
- Ruled out: a direct path without the manager's signature: createDrop and mint are the only functions that create a drop or mint, and both require it.
- Ruled out: a failure with nobody migrating: the recovery uses the Solidity ecrecover builtin with all remaining gas, not a fixed amount.
- Ruled out: the 2,300-gas transfers in mint to the drop's creator and to oncyber are a separate concern of the payees' code, not of the manager key; not judged here.

### Questions

- Whose is the 0.46 ETH the diamond holds at the block? mint forwards each payment in full to the drop's creator and to oncyber (CyberDropBase.sol lines 134-140), so the balance came in another way (receive or the payable constructor), and no routed function sends it out; only the owner adding a facet through diamondCut could. Who sent it, and whether it belongs to OnCyber or to someone else, needs the address's incoming transfers.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
