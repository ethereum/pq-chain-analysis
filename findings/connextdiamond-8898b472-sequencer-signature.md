---
id: connextdiamond-8898b472-sequencer-signature
format: 2
title: Connext hub pays out router liquidity on a sequencer's ECDSA signature
status: confirmed
severity: LOW
justification: Paused, and one team Safe can remove the sequencer before reopening; forged keys would take router liquidity.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-14
block: 26625000
contract:
  address: "0x8898b472c54c31894e3b9bb83cea802a5d0e63c6"
  name: "ConnextDiamond"
  project: connext
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8898b472c54c31894e3b9bb83cea802a5d0e63c6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4d50a469fc788a3c0cdc8fd67868877dcb246625"
value:
  usd: 28
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Remove the approved sequencer with removeSequencer, or move the hub to a scheme a quantum computer cannot forge, before unpausing.
evidence_level: source
sources:
- who: "skylenet:T-01a27399-d175-7420-a919-e9c7e7633acb"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers sequencer and routers by ECDSA (BridgeFacet.sol 795, 816); hub paused; approved router 0xba11aa59 holds 100,275,126 WZOOMER; either team Safe can removeSequencer"
  claims: "9f2017b2cf4e6d62ed2a94eef952f35d9b571511ae35c3eaecaa1b086516cc11"
related: []
checks:
- id: exec-fn
  source: "0x3606b0d9c84224892c7407d4e8dcfd7e9e2126a2"
  file: contracts/core/connext/facets/BridgeFacet.sol
  line: 446
  has: function execute(ExecuteArgs calldata _args) external nonReentrant whenNotPaused returns (bytes32) {
  says: the facet that answers for execute on the hub runs it only when the hub is not paused
  for:
  - what
  - notes
- id: sequencer-allowlist
  source: "0x3606b0d9c84224892c7407d4e8dcfd7e9e2126a2"
  file: contracts/core/connext/facets/BridgeFacet.sol
  line: 786
  has: if (!s.approvedSequencers[_args.sequencer]) {
  says: only a sequencer on the allowlist passes
  for:
  - what
  - justification
- id: sequencer-sig
  source: "0x3606b0d9c84224892c7407d4e8dcfd7e9e2126a2"
  file: contracts/core/connext/facets/BridgeFacet.sol
  lines:
  - 794
  - 796
  has: _args.sequencer != _recoverSignature(keccak256(abi.encode(transferId, _args.routers)), _args.sequencerSignature)
  says: the sequencer is recovered from its signature over the transfer id and the router path
  for:
  - what
  - evidence-1
  - justification
- id: router-sig
  source: "0x3606b0d9c84224892c7407d4e8dcfd7e9e2126a2"
  file: contracts/core/connext/facets/BridgeFacet.sol
  line: 816
  has: if (_args.routers[i] != _recoverSignature(routerHash, _args.routerSignatures[i])) {
  says: each router in the path is recovered from its own signature
  for:
  - what
  - evidence-1
- id: ecdsa-only
  source: "0x3606b0d9c84224892c7407d4e8dcfd7e9e2126a2"
  file: contracts/core/connext/facets/BridgeFacet.sol
  line: 745
  has: return ECDSA.recover(ECDSA.toEthSignedMessageHash(_signed), _sig);
  says: the recovery is ECDSA over the eth-signed hash, with no other scheme
  for:
  - evidence-1
  - justification
- id: no-1271
  bytecode: "0x3606b0d9c84224892c7407d4e8dcfd7e9e2126a2"
  has: "1626ba7e"
  absent: true
  says: the facet's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
- id: debit
  source: "0x3606b0d9c84224892c7407d4e8dcfd7e9e2126a2"
  file: contracts/core/connext/facets/BridgeFacet.sol
  line: 900
  has: s.routerBalances[_args.routers[0]][local] -= toSwap;
  says: a fast transfer pays the recipient and debits the router's own balance
  for:
  - evidence-2
  - what
- id: paused
  call: "0x8898b472c54c31894e3b9bb83cea802a5d0e63c6"
  fn: paused()(bool)
  is: true
  says: the hub is paused at the block
  for:
  - what
  - evidence-3
  - action
- id: sequencer-approved
  call: "0x8898b472c54c31894e3b9bb83cea802a5d0e63c6"
  fn: approvedSequencers(address)(bool)
  args:
  - "0x4ffa5968857a6c8242e4a6ded2418155d33e82e7"
  is: true
  says: the sequencer the team's mainnet config names is still on the allowlist
  for:
  - evidence-3
  - what
- id: owner
  call: "0x8898b472c54c31894e3b9bb83cea802a5d0e63c6"
  fn: owner()(address)
  is: "0x4d50a469fc788a3c0cdc8fd67868877dcb246625"
  says: the hub's owner is the address that can remove a sequencer and cut the diamond
  for:
  - action
- id: remove-sequencer
  source: "0x3606b0d9c84224892c7407d4e8dcfd7e9e2126a2"
  file: contracts/core/connext/facets/BridgeFacet.sol
  line: 260
  has: function removeSequencer(address _sequencer) external onlyOwnerOrAdmin {
  says: the owner or an admin can take a sequencer off the allowlist
  for:
  - action
- id: upgrade
  call: "0x8898b472c54c31894e3b9bb83cea802a5d0e63c6"
  fn: facetAddress(bytes4)(address)
  args:
  - "0x1f931c1c"
  is: "0x324c5834cd3bd19c4991f4fc5b3a0ff5257a692b"
  says: the hub routes diamondCut to the DiamondCutFacet, so its owner can cut it
  for:
  - upgradeable
- id: unpause
  source: "0x086b5a16d7bd6b2955fcc7d5f9aa2a1544b67e0d"
  file: contracts/core/connext/facets/ProposedOwnableFacet.sol
  line: 270
  has: function unpause() public onlyOwnerOrAdmin {
  says: the owner or an admin can unpause the hub
  for:
  - what
  - action
- id: connext-deployments
  ref: https://github.com/connext/monorepo/blob/7758e62037bba281b8844c37831bde0b838edd36/packages/deployments/contracts/deployments.json#L26635
  says: Connext's mainnet deployment record at that commit lists this address as its Connext_DiamondProxy
  for:
  - project
- id: connext-config
  ref: https://github.com/connext/monorepo/blob/7758e62037bba281b8844c37831bde0b838edd36/packages/deployments/contracts/src/cli/init/config/mainnet/production.ts#L751-L753
  says: Connext's mainnet config at that commit names sequencer 0x4fFA5968 as its allowlisted sequencer
  for:
  - notes
- id: clear-held
  call: "0x58b9cb810a68a7f3e1e4f8cb45d1b9b3c79705e8"
  fn: balanceOf(address)(uint256)
  args:
  - "0x8898b472c54c31894e3b9bb83cea802a5d0e63c6"
  is: "52200633755999460121476261"
  says: the hub holds 52,200,633 CLEAR
  for:
  - evidence-3
- id: clear-symbol
  call: "0x58b9cb810a68a7f3e1e4f8cb45d1b9b3c79705e8"
  fn: symbol()(string)
  is: CLEAR
  says: token 0x58b9cb81 is CLEAR
  for:
  - evidence-3
- id: wzoomer-held
  call: "0x425f81e2fe53256b9a7aea91949da2210bd049be"
  fn: balanceOf(address)(uint256)
  args:
  - "0x8898b472c54c31894e3b9bb83cea802a5d0e63c6"
  is: "100306637470185830892377662"
  says: the hub holds 100,306,637 WZOOMER
  for:
  - evidence-3
- id: wzoomer-symbol
  call: "0x425f81e2fe53256b9a7aea91949da2210bd049be"
  fn: symbol()(string)
  is: WZOOMER
  says: token 0x425f81e2 is WZOOMER (Wrapped ZoomerCoin)
  for:
  - evidence-3
- id: router-approved
  call: "0x8898b472c54c31894e3b9bb83cea802a5d0e63c6"
  fn: getRouterApproval(address)(bool)
  args:
  - "0xba11aa59645a56031fedbccf60d4f111534f2502"
  is: true
  says: router 0xba11aa59 is on the router allowlist
  for:
  - evidence-3
  - what
- id: router-balance
  call: "0x8898b472c54c31894e3b9bb83cea802a5d0e63c6"
  fn: routerBalances(address,address)(uint256)
  args:
  - "0xba11aa59645a56031fedbccf60d4f111534f2502"
  - "0x425f81e2fe53256b9a7aea91949da2210bd049be"
  is: "100275126155687330724657204"
  says: that router has 100,275,126 WZOOMER of liquidity in the hub, which a forged execute debits
  for:
  - evidence-3
  - what
  - justification
- id: allowlist-on
  call: "0x8898b472c54c31894e3b9bb83cea802a5d0e63c6"
  fn: routerAllowlistRemoved()(bool)
  is: false
  says: the router allowlist applies, so a forged path must name an approved router
  for:
  - notes
- id: owner-threshold
  call: "0x4d50a469fc788a3c0cdc8fd67868877dcb246625"
  fn: getThreshold()(uint256)
  is: "7"
  says: the owner is a Safe that needs 7 signatures
  for:
  - justification
  - notes
- id: admin-role
  call: "0x8898b472c54c31894e3b9bb83cea802a5d0e63c6"
  fn: queryRole(address)(uint8)
  args:
  - "0xf2964cccb7cda9e808aabe8db0dddaf7890dd378"
  is: "3"
  says: 0xf2964ccc holds the admin role, which can also unpause and remove a sequencer
  for:
  - what
  - notes
- id: admin-threshold
  call: "0xf2964cccb7cda9e808aabe8db0dddaf7890dd378"
  fn: getThreshold()(uint256)
  is: "3"
  says: the admin is a Safe that needs 3 signatures
  for:
  - justification
  - notes
- id: admin-gate
  source: "0x3606b0d9c84224892c7407d4e8dcfd7e9e2126a2"
  file: contracts/core/connext/facets/BaseConnextFacet.sol
  line: 101
  has: if (LibDiamond.contractOwner() != msg.sender && s.roles[msg.sender] != Role.Admin)
  says: the owner or any admin passes onlyOwnerOrAdmin alone
  for:
  - justification
  - notes
- id: receive
  source: "0x8898b472c54c31894e3b9bb83cea802a5d0e63c6"
  file: contracts/core/connext/helpers/ConnextDiamond.sol
  line: 76
  has: receive() external payable {}
  says: the hub takes plain ETH from anyone, and no facet pays out its own ETH, so the ETH it holds is what senders left
  for:
  - whose
---

## What happens

execute pays a transfer's recipient from routers' balances when an approved sequencer and each router signed it. Both checks use ECDSA and ask no smart account. A quantum computer forges those keys, pays itself and takes that router's liquidity. The hub is paused; its owner or admin can unpause it.

## Evidence

- [execute](https://etherscan.io/address/0x3606b0d9c84224892c7407d4e8dcfd7e9e2126a2#code) recovers the sequencer and each router with ECDSA, accepts only an approved sequencer, and holds no ERC-1271 selector.
- [_handleExecuteLiquidity](https://etherscan.io/address/0x3606b0d9c84224892c7407d4e8dcfd7e9e2126a2#code) pays the transfer's recipient and debits `routerBalances[router][local]`, so the loss is that router's liquidity.
- The [hub](https://etherscan.io/address/0x8898b472c54c31894e3b9bb83cea802a5d0e63c6#code) is paused and holds 52,200,633 CLEAR and 100,306,637 WZOOMER; an approved router has 100,275,126 WZOOMER of it.

## Reviewer notes

### Mechanism

The hub is an EIP-2535 diamond. `execute` lives in the facet at 0x3606b0d9 (BridgeFacet.sol line 446) and is gated by `whenNotPaused`. `_executeSanityChecks` (line 753) admits the caller when it is an approved relayer or the `delegate` named in the transfer's own params, which the attacker sets. With at least one router in the path it requires `approvedSequencers[_args.sequencer]` (line 786), recovers the sequencer over `keccak256(abi.encode(transferId, routers))` (line 795) and each router over `keccak256(abi.encode(transferId, pathLength))` (line 816). `_recoverSignature` (line 745) is `ECDSA.recover` over the eth-signed hash; nothing checks for code or calls ERC-1271. `_handleExecuteLiquidity` then pays `_args.params.to` and debits `routerBalances[router][local]` (line 900). So a forged sequencer key plus one approved router's key executes a transfer that pays the attacker and takes that router's balance. The sequencer's signature travels in calldata, so its public key is published.

### Checks

- Every read is at block 26,625,000.
- The facet that answers for `execute` was found by calling `approvedSequencers(address)` on each of the diamond's 13 facets: only 0x3606b0d9 answers. Its verified source matches connext/monorepo main at 7758e620 (BridgeFacet.sol lines 446, 745, 786, 795, 816, 900).
- `paused()` is true, `owner()` is 0x4d50a469…, `domain()` is 6648936, `approvedSequencers(0x4fFA5968857a6C8242E4A6Ded2418155D33e82E7)` is true (the sequencer in the team's mainnet config).
- The facet's code holds no `1626ba7e` selector, so no account is asked whether it signed.
- `diamondCut` is present on the diamond (selector 0x1f931c1c, facet 0x324c5834), and `removeSequencer` is `onlyOwnerOrAdmin`; two team Safes pass that gate alone: the owner 0x4d50a469 (7 signatures, owner-threshold) and the admin 0xf2964ccc (3 signatures, admin-role and admin-threshold).
- Ruled out: the slow path (RootManager optimistic mode, `aggregate` reverts at RootManager.sol 645; proposers act by call, #1729); the RelayerProxyHub relay (PQ-19, carded for another copy); the AMB connectors (they feed `aggregate`, which is off).
- Router liquidity: RouterLiquidityAdded and Removed logs (an explorer lead) point to two routers; router 0xba11aa59 is approved with 100,275,126 WZOOMER, router 0xf26c772c is approved with 0 CLEAR. The 0.019 ETH came in through receive(); no facet of the diamond sends its own ETH.
- Unpause is onlyOwnerOrAdmin, so the path is dormant and reopenable, not closed; removeSequencer by either Safe closes it.

### History

- 2026-12-14: filed at block 26,625,000 from the task's scope; the sequencer allowlist read from the team's mainnet config at 7758e620.
- 2026-12-14: re-rated MEDIUM to LOW for #2585 at step 2: paused, and one team Safe (owner or admin) closes the path by removeSequencer, as in bkbridgerouter-22ce84a7 and myoftadapter-801642b6.
- 2026-12-14: confirmed for #2585; the pause is dormant and reopenable.
