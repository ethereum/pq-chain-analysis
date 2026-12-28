---
id: bridgemanager-189d2ea2-owner-key
format: 2
title: Stacks NFT bridge mints on its owner key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: "Forging the owner key takes every NFT sent here and mints more; a contract with another check can take ownership."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce"
  name: "BridgeManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1036b547817bbe71de0c68de6116f63cf3218d77"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand ownership to a contract with a post-quantum check that lends it, per voucher, to a fresh key whose code it checks."
evidence_level: source
checks:
- id: recover
  source: '0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce'
  file: contracts/BridgeManager.sol
  line: 44
  has: (address signer, ) = ECDSA.tryRecover(msgHash, signature);
  says: bridge2Eth recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  selector: '0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - justification
  - notes
  - evidence-3
- id: pay
  source: '0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce'
  file: contracts/BridgeManager.sol
  line: 58
  has: collection.mint(msg.sender, tokenId);
  says: a signed bridge2Eth mints the collection NFT to the caller
  for:
  - what
  - evidence-2
- id: release
  source: '0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce'
  file: contracts/BridgeManager.sol
  lines: [55, 56]
  has: 'collection.transferFrom(address(this), msg.sender, tokenId);'
  says: 'When the NFT exists, a valid voucher transfers it from the bridge to the caller'
  for:
  - what
  - evidence-2
  - notes
- id: lock
  source: '0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce'
  file: contracts/NFT.sol
  line: 43
  has: '_transfer(sender, bridgeManager, tokenId);'
  says: 'bridge2Stacks moves the users NFT into the bridge'
  for:
  - what
  - notes
- id: collections
  call: '0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce'
  fn: get_collections()(address[])
  is: ["0x04a65e2f51274493daff25f12b050e42e2435540", "0x62d8f12a8afca0f9fb347ce2b19f7c2196f27181"]
  says: 'The bridge runs two collections'
  for:
  - notes
- id: held-1
  call: '0x04a65e2f51274493daff25f12b050e42e2435540'
  fn: balanceOf(address)(uint256)
  args:
  - '0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce'
  is: 0
  says: 'The bridge holds none of the first collection at the block'
  for:
  - notes
- id: held-2
  call: '0x62d8f12a8afca0f9fb347ce2b19f7c2196f27181'
  fn: balanceOf(address)(uint256)
  args:
  - '0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce'
  is: 0
  says: 'The bridge holds none of the second collection at the block'
  for:
  - notes
- id: no-proxy
  storage: '0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'The EIP-1967 implementation slot is empty, so the address is not a proxy'
  for:
  - action
- id: no-upgrade
  selector: '0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce'
  fn: upgradeTo(address)
  absent: true
  says: 'The code has no upgrade function, so a fix is a new deployment'
  for:
  - action
- id: "owner-moves"
  call: "0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce"
  data: "0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x1036b547817bbe71de0c68de6116f63cf3218d77"
  is: "0x"
  says: "the owner can hand ownership to another address"
  for: [action, evidence-3, justification]
- id: "owner-moves-other"
  call: "0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce"
  data: "0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can"
  for: [action, evidence-3, justification]
- id: "route-run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d21aca94f4b56e08ba04dee55880c3505cb1fa80/owner-set-signers/README.md"
  says: "the record of the fork run: a contract with its own check as owner, one voucher redeemed, forgeries refused"
  for: [justification, action, evidence-3, notes]
- id: "code-check-run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/bd22e4a61c5a411ab26db0194f6dcb110de2e93f/delegation-swap/README.md"
  says: "the record of the second run: a forger who swaps the fresh key's delegated code takes the bridge, unless the new owner checks that code"
  for: ["action", "notes"]
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card matches source and state at block 26,600,000: operator-key ECDSA path, holdings by balanceOf, exits read in source; MEDIUM by step 3"
  claims: "f6a056d22fe829af82f8a938625b37008938309e8d6940067cb928e60b3b032c"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 10 checks re-ran ok at block 26,600,000: bridge2Eth releases or mints an NFT on the owner key's ECDSA voucher; the signer must be the owner itself, transferOwnership only installs another ECDSA key."
  claims: "3f1bad33c0131c8d843417c19eee03554f9c4e48305837abf6740b9a1db89160"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge2Eth pays or mints on the owner key's ECDSA voucher; ownership moves by the owner's call, and the fork runs show the one-time route pays, with ownership back and a code check closing the swap."
  claims: "d6a4d1014b3b0bb288c93f46f5c8eab59c1bbf5610e9a6c73c56f014911d0e18"
related: []
---

## What happens

The bridge hands a collection's NFT to any caller once its owner key signs the bridge-in voucher with ECDSA: an NFT it holds is transferred, a missing one minted. Forging the owner key releases NFTs sent to the bridge and mints unbacked ones that dilute the collections.

## Evidence

- [bridge2Eth](https://etherscan.io/address/0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce#code) recovers the signature with ECDSA and requires the owner, then mints the NFT to the caller.
- A valid voucher [transfers](https://etherscan.io/address/0x189d2ea2cf7e0073b29dd5e5108d337cef6841ce#code) an NFT the bridge holds to the caller, or mints it.
- Only the [owner](https://etherscan.io/address/0x1036b547817bbe71de0c68de6116f63cf3218d77) can move ownership. In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/d21aca94f4b56e08ba04dee55880c3505cb1fa80/owner-set-signers/README.md) a new owner contract lent it to a fresh key for one voucher; forged vouchers were refused.

## Reviewer notes

### Mechanism

bridge2Eth (contracts/BridgeManager.sol 40-59) is open to any caller: it recovers the voucher signature with ECDSA (44) and requires owner() (46), refunds the unused fee (52), pays the fee (54) and transfers the NFT from the bridge to the caller when it exists (55-56), else mints it (58). bridge2Stacks moves the user's NFT into the bridge (NFT.sol 43). Ownership changes only by a call from the owner (OpenZeppelin Ownable). The collections' holders bear the dilution. The code is immutable: no proxy, no upgrade selector. bridge2Stacks still takes NFTs in, and each collection has this bridge fixed in its code.

Rated MEDIUM (exposure rubric, step 3; the one-time-signer route, the owner, 2026-12-26). The signer must be the owner itself, and an owner contract cannot sign. But a new contract with its own check can hold ownership and, for each voucher, lend it to a fresh key in one transaction: that key's delegated code (EIP-7702) redeems its own voucher, forwards the NFT and hands ownership back. The new owner must first compare that account's code hash with the approved delegation: without this, a forger who recovers the fresh key while the transaction is pending can swap the code and take the bridge. No signature passes while the contract owns the bridge. The current owner is a plain account, so it has to hand over before its key can be forged.

### Checks

- eth_getCode at block 26,600,000: 12,914 bytes
- not a proxy: EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty, no DELEGATECALL, no upgrade selector
- owner() at block 26,600,000: 0x1036b547817bbe71de0c68de6116f63cf3218d77
- Sourcify/Blockscout: verified, name BridgeManager
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The bridge holds no priced value at block 26,600,000, and none of its two collections' NFTs (balanceOf); XATU transfer logs show no ERC-20 sent to it. NFTs bridged to Stacks later are exposed the same way.
- Fork run at the block: one voucher redeemed through the new owner. Refused: vouchers by the old key, by the fresh key before and after the transaction, a copied proof with other calls, and the old owner taking ownership back. A second run swaps the delegated code: refused with the code check, a loss without it.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: confirmed by parithosh:01a257b2-46d3; corrected the payout (a voucher also releases NFTs the bridge holds, not only mints).
- 2026-12-26: MEDIUM to CRITICAL (the owner's census session, 2026-12-26): rated by design, not by what it holds.
- 2026-12-27: CRITICAL to MEDIUM at step 3 (#5890): an owner contract cannot sign, but it can lend ownership to a fresh key for one voucher (the census ruling on #5477, 2026-12-27), run on a fork.
