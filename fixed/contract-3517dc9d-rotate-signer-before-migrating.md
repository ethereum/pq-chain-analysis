---
id: contract-3517dc9d-rotate-signer-before-migrating
format: 2
title: Sale whitelist signer keys must be swapped before moving to real code
status: candidate
severity: INFORMATIONAL
justification: A trusted key that moves to real code stops counting; the owner can swap keys first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3517dc9df38e05ade7333c0d823ab9eb36806796'
  code: bytecode
  code_url: https://etherscan.io/address/0x3517dc9df38e05ade7333c0d823ab9eb36806796#code
  proxy_of: '0xea37d9f0fd2e2c190739010b3e9adaa95b71c5a0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1dc8f438ea90899cae07f63a24026974f9b9bd68'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new key with addSigner and remove the old one with removeSigner before a signer's account moves to
  real code.
evidence_level: bytecode
checks:
- id: msg
  bytecode: '0xea37d9f0fd2e2c190739010b3e9adaa95b71c5a0'
  has: 30606090811b8216602084015233901b16603482015260009081906048016040516020818303038152906040528051906020012090506015
  says: the check routine packs ADDRESS and CALLER, hashes them and uses mapping slot 0x15
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0xea37d9f0fd2e2c190739010b3e9adaa95b71c5a0'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code applies the Ethereum signed message prefix
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0xea37d9f0fd2e2c190739010b3e9adaa95b71c5a0'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code staticcalls precompile 1 (ecrecover) with all gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xea37d9f0fd2e2c190739010b3e9adaa95b71c5a0'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the implementation
  for:
  - justification
  - what
- id: buy-uses
  bytecode: '0xea37d9f0fd2e2c190739010b3e9adaa95b71c5a0'
  has: 610cd681610af3565b610d1657
  says: the purchase path jumps to the check routine at 0x0af3 and branches on its result
  for:
  - what
- id: wl-text
  bytecode: '0xea37d9f0fd2e2c190739010b3e9adaa95b71c5a0'
  has: 7768697465206c697374
  says: the code holds the revert text 'white list'
  for:
  - what
- id: nomint
  bytecode: '0xea37d9f0fd2e2c190739010b3e9adaa95b71c5a0'
  has: 87ca93ce
  absent: true
  says: the NFT mint selector of the earlier note is absent
  for:
  - notes
- id: verify-ok
  call: '0x3517dc9df38e05ade7333c0d823ab9eb36806796'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x6c8e7ec5000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000411340935de6d6a0e19e4b67ea5f78e7b06490a0545c03e5adef4041ace9b6d8693e731a5502f39c5ba7b174ab7d2a807ab3da3568de5e7f0f7f5deed9b2583a451b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x3517dc9df38e05ade7333c0d823ab9eb36806796':
      stateDiff:
        '0x41be3b5503f08d1b64512177a74e76b552fdd956a0e581127f9b6b2699967578': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with test key 0x70997970 marked trusted in slot 0x15, its signature over (contract, caller) returns true
  for:
  - evidence-1
  - what
- id: verify-no
  call: '0x3517dc9df38e05ade7333c0d823ab9eb36806796'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x6c8e7ec5000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000411340935de6d6a0e19e4b67ea5f78e7b06490a0545c03e5adef4041ace9b6d8693e731a5502f39c5ba7b174ab7d2a807ab3da3568de5e7f0f7f5deed9b2583a451b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same signature returns false when its key is not trusted
  for:
  - evidence-1
  - what
- id: owner
  call: '0x3517dc9df38e05ade7333c0d823ab9eb36806796'
  fn: owner()(address)
  is: '0xbca717647760b61b8cf1c351530c645d6e67c9ff'
  says: the owner is 0xbca71764
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-signer
  call: '0x3517dc9df38e05ade7333c0d823ab9eb36806796'
  fn: isSigner(address)(bool)
  args:
  - '0xbca717647760b61b8cf1c351530c645d6e67c9ff'
  is: true
  says: the owner's address is a trusted key
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0xbca717647760b61b8cf1c351530c645d6e67c9ff'
  is: empty
  says: the owner's account has no code
  for:
  - what
- id: owner-nonce
  nonce: '0xbca717647760b61b8cf1c351530c645d6e67c9ff'
  is: 7
  says: the owner's account has sent 7 transactions
  for:
  - what
- id: add-owner
  call: '0x3517dc9df38e05ade7333c0d823ab9eb36806796'
  from: '0xbca717647760b61b8cf1c351530c645d6e67c9ff'
  data: '0xeb12d61e00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: addSigner runs without revert when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-other
  call: '0x3517dc9df38e05ade7333c0d823ab9eb36806796'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xeb12d61e00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: '0x118cdaa7'
  says: addSigner reverts with OwnableUnauthorizedAccount for another caller
  for:
  - action
  - evidence-2
  - what
- id: remove-owner
  call: '0x3517dc9df38e05ade7333c0d823ab9eb36806796'
  from: '0xbca717647760b61b8cf1c351530c645d6e67c9ff'
  data: '0x0e316ab7000000000000000000000000bca717647760b61b8cf1c351530c645d6e67c9ff'
  is: 0x
  says: removeSigner runs without revert when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: start
  call: '0x3517dc9df38e05ade7333c0d823ab9eb36806796'
  fn: idoStartTime()(uint256)
  is: 1712476800
  says: the sale start time is 1712476800 (2024-04-07)
  for:
  - notes
- id: setstart
  call: '0x3517dc9df38e05ade7333c0d823ab9eb36806796'
  from: '0xbca717647760b61b8cf1c351530c645d6e67c9ff'
  data: '0x93228a75000000000000000000000000000000000000000000000000000000006afd0da8'
  is: 0x
  says: setIDOStartTime runs without revert when the owner calls it
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3517dc9df38e05ade7333c0d823ab9eb36806796'
  is: 0
  says: the proxy holds 0 ETH
  for:
  - notes
- id: wl-end
  bytecode: '0xea37d9f0fd2e2c190739010b3e9adaa95b71c5a0'
  has: 601354601254610d7891906113b7565b421115610dc157
  says: the white-list purchase branches on whether the block time is above slot 0x12 plus slot 0x13
  for:
  - what
- id: wl-over-text
  bytecode: '0xea37d9f0fd2e2c190739010b3e9adaa95b71c5a0'
  has: 763bb434ba32b634b9ba103937bab7321034b99037bb32b9
  says: that branch pushes the revert text 'whitelist round is over', stored shifted by one bit
  for:
  - what
- id: start-slot
  storage: '0x3517dc9df38e05ade7333c0d823ab9eb36806796'
  slot: '0x12'
  is: '0x0000000000000000000000000000000000000000000000000000000066125280'
  says: slot 0x12 holds 1712476800 (2024-04-07 08:00 UTC)
  for:
  - what
- id: len-slot
  storage: '0x3517dc9df38e05ade7333c0d823ab9eb36806796'
  slot: '0x13'
  is: '0x000000000000000000000000000000000000000000000000000000000000fd20'
  says: slot 0x13 holds 64800 seconds (18 hours)
  for:
  - what
- id: set-start-owner
  call: '0x3517dc9df38e05ade7333c0d823ab9eb36806796'
  from: '0xbca717647760b61b8cf1c351530c645d6e67c9ff'
  data: '0x93228a75000000000000000000000000000000000000000000000000000000006afd0da8'
  is: 0x
  says: setIDOStartTime runs without revert for the owner
  for:
  - what
- id: set-start-other
  call: '0x3517dc9df38e05ade7333c0d823ab9eb36806796'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x93228a75000000000000000000000000000000000000000000000000000000006afd0da8'
  reverts_with: '0x118cdaa7'
  says: setIDOStartTime reverts with OwnableUnauthorizedAccount for another caller
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3517dc9d, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the white-list round has been shut since 2024-04-08 (start slot 0x12 plus 64,800 s);
    the card should say the signed path is dormant and that the owner can reopen it with setIDOStartTime. (the card
    was edited after this answer)'
- who: reader-206, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Sale proxy with unverified code; re-labelled from an upgrade-only signer to trusted keys the owner
    adds and removes, PQ-17, INFORMATIONAL, covered (no unfixed). A candidate, as bytecode evidence is. Reader''s
    correction after the refuter: the white list round ended in April 2024, so the card now says the path is dormant
    and that the owner can reopen it.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the white-list purchase hashes the contract and buyer, recovers with ecrecover and looks the signer up in slot 0x15; owner-only addSigner and removeSigner; the round's end is slot 0x12 plus slot 0x13."
  claims: "9d575f5f96a4ae7715ca68fcc2d84aebf9596d622d1224001415ca3fdf4755d9"
related: []
---

## What happens

This sale lets a buyer into its white list round only with a signature from a key the owner trusts. A key whose account moves to real code stops counting; the owner can add and remove keys. That round ended in April 2024, so the path is dormant; the owner can reopen it.

## Evidence

- The [implementation code](https://etherscan.io/address/0xea37d9f0fd2e2c190739010b3e9adaa95b71c5a0#code) hashes the contract and buyer addresses, recovers the signer with ecrecover and looks it up among trusted keys.
- On the [sale contract](https://etherscan.io/address/0x3517dc9df38e05ade7333c0d823ab9eb36806796), addSigner and removeSigner run for the owner and revert for other callers; the owner is itself a trusted key.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0xea37d9f0. Function 0x6c8e7ec5(bytes) and the payable white list purchase 0xffe600c3(bytes) both jump to the routine at 0x0af3: it hashes abi.encodePacked(address(this), msg.sender), applies the Ethereum signed message prefix, recovers with the ecrecover precompile (all gas, no ERC-1271 branch) and reads the trusted-key mapping at slot 0x15; the purchase continues only if it is set. A simulated purchase with 0.1 ETH, a test key set in slot 0x15 and the start time moved to the block succeeded; without the key it reverted 'not in white list'. addSigner (0xeb12d61e) and removeSigner (0x0e316ab7) set and clear that mapping behind an owner check (OwnableUnauthorizedAccount 0x118cdaa7). init set the initializer as a trusted key; the owner 0xbca71764 is one, an account with no code and 7 transactions. The sale started on 2024-04-07 (idoStartTime 1712476800); setIDOStartTime (owner only) can move the start, so the white list round, which ended 64,800 seconds after that start (slot 0x13) and now reverts 'whitelist round is over', can reopen. At the block the proxy holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The earlier note described an NFT mint() checking a stored _signer with no setter; that code (ERC721V1 in the proxy's verified bundle) is not what runs here: the mint selector 0x87ca93ce is absent from the implementation.
- Ruled out: An ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the implementation.
- Ruled out: A key replaceable only by an upgrade: addSigner and removeSigner replace keys on a direct owner call at this address, so the amended text covers the contract and no unfixed applies.
- Ruled out: Other trusted keys besides the owner: the mapping has no enumeration and the add and remove functions emit no event, so they were not listed; the card claims only that the owner's key is one.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
