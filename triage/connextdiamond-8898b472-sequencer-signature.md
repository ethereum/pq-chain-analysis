---
id: connextdiamond-8898b472-sequencer-signature
format: 2
title: Connext hub pays out router liquidity on a sequencer's ECDSA signature
status: candidate
severity: MEDIUM
justification: A forged sequencer key and one router key pay out that router's liquidity; the paused hub's owner can remove the keys.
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
  whose:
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
reviews: []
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
- id: connext-config
  ref: https://github.com/connext/monorepo/blob/7758e62037bba281b8844c37831bde0b838edd36/packages/deployments/contracts/src/cli/init/config/mainnet/production.ts
  says: Connext's mainnet config at that commit lists the sequencer and router allowlists
  for:
  - project
---

## What happens

execute pays a transfer's recipient from routers' balances when an approved sequencer and each router signed it. Both checks use ECDSA and ask no smart account. A quantum computer forges those keys, pays itself and takes that router's liquidity. The hub is paused; its owner can unpause it.

## Evidence

- [execute](https://etherscan.io/address/0x3606b0d9c84224892c7407d4e8dcfd7e9e2126a2#code) recovers the sequencer and each router with ECDSA, accepts only an approved sequencer, and holds no ERC-1271 selector.
- [_handleExecuteLiquidity](https://etherscan.io/address/0x3606b0d9c84224892c7407d4e8dcfd7e9e2126a2#code) pays the transfer's recipient and debits `routerBalances[router][local]`, so the loss is that router's liquidity.
- At block 26,625,000 the [hub](https://etherscan.io/address/0x8898b472c54c31894e3b9bb83cea802a5d0e63c6#code) is paused and holds 0.019 ETH and 52,200,633 CLEAR; sequencer 0x4fFA…82E7 is approved.

## Reviewer notes

### Mechanism

The hub is an EIP-2535 diamond. `execute` lives in the facet at 0x3606b0d9 (BridgeFacet.sol line 446) and is gated by `whenNotPaused`. `_executeSanityChecks` (line 753) admits the caller when it is an approved relayer or the `delegate` named in the transfer's own params, which the attacker sets. With at least one router in the path it requires `approvedSequencers[_args.sequencer]` (line 786), recovers the sequencer over `keccak256(abi.encode(transferId, routers))` (line 795) and each router over `keccak256(abi.encode(transferId, pathLength))` (line 816). `_recoverSignature` (line 745) is `ECDSA.recover` over the eth-signed hash; nothing checks for code or calls ERC-1271. `_handleExecuteLiquidity` then pays `_args.params.to` and debits `routerBalances[router][local]` (line 900). So a forged sequencer key plus one approved router's key executes a transfer that pays the attacker and takes that router's balance. The sequencer's signature travels in calldata, so its public key is published.

The hub's other release path is out of scope here. The RootManager is in optimistic mode (`optimisticMode()` true), so `aggregate` from the AMB connectors reverts (RootManager.sol line 645) and the aggregate root is whatever the allowlisted proposer proposes; that is a call, which #1729 rules out. The AMB connectors (Gnosis, Polygon and the rollup bridges) are named on the task, not carded here.

### Checks

- Every read is at block 26,625,000.
- The facet that answers for `execute` was found by calling `approvedSequencers(address)` on each of the diamond's 13 facets: only 0x3606b0d9 answers. Its verified source matches connext/monorepo main at 7758e620 (BridgeFacet.sol lines 446, 745, 786, 795, 816, 900).
- `paused()` is true, `owner()` is 0x4d50a469…, `domain()` is 6648936, `approvedSequencers(0x4fFA5968857a6C8242E4A6Ded2418155D33e82E7)` is true (the sequencer in the team's mainnet config).
- The facet's code holds no `1626ba7e` selector, so no account is asked whether it signed.
- `diamondCut` is present on the diamond (selector 0x1f931c1c, facet 0x324c5834), and `removeSequencer` is `onlyOwnerOrAdmin`; the owner is a contract with 345 bytes of code.
- Ruled out: the slow path (RootManager optimistic mode, `aggregate` reverts); the RelayerProxyHub relay (PQ-19, carded for another copy); the AMB connectors (they feed `aggregate`, which is off).
- Not read: which routers still hold a balance in this hub. ETH balances of three allowlisted routers read 0; the 52,200,633 CLEAR the hub holds was not attributed to a router.

### Questions

- Is the pause permanent? The owner can unpause (`unpause`, onlyOwnerOrAdmin), so the path is dormant and reopenable rather than closed.

### History

- 2026-12-14: filed at block 26,625,000 from the task's scope; the sequencer allowlist read from the team's mainnet config at 7758e620.
