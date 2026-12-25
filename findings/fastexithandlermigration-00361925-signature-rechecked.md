---
id: fastexithandlermigration-00361925-signature-rechecked
format: 2
title: Dormant Plasma exit challenge fails against owners whose accounts take real code
status: confirmed
severity: LOW
justification: 'Dormant: no exit is open and new exits revert. A live admin upgrade can restart exits and fix the
  check alike.'
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0036192587fd788b75829fbf79be7f06e4f23b21'
  name: FastExitHandlerMigration
  code: verified
  code_url: https://etherscan.io/address/0x985377478341fa9d4f09a8ec95b58b4c7fb80c6e#code
  proxy_of: '0x985377478341fa9d4f09a8ec95b58b4c7fb80c6e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2a224e87b56eec82b744f2af3bbe753231ce3d87'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Before an upgrade restarts exits, change challengeExit so a spend signed by an owner whose account has real
  code still counts.
evidence_level: source
checks:
- id: recover
  source: '0x985377478341fa9d4f09a8ec95b58b4c7fb80c6e'
  file: FastExitHandlerMigration.sol
  lines:
  - 1006
  - 1012
  has: require(exits[utxoId].owner == signer);
  says: challengeExit recovers the spend's signer with ecrecover and requires it to be the exit's owner
  for:
  - action
  - evidence-1
  - what
- id: payout
  source: '0x985377478341fa9d4f09a8ec95b58b4c7fb80c6e'
  file: FastExitHandlerMigration.sol
  lines:
  - 1034
  - 1040
  has: msg.sender.transfer(exits[utxoId].stake);
  says: a passing challenge needs an open exit, pays its stake to the challenger and deletes it
  for:
  - evidence-1
  - what
- id: startexit-src
  source: '0x985377478341fa9d4f09a8ec95b58b4c7fb80c6e'
  file: FastExitHandlerMigration.sol
  lines:
  - 1112
  - 1117
  has: revert("not implemented");
  says: startExit and startDepositExit are replaced by functions that revert
  for:
  - evidence-2
- id: startexit-call
  call: '0x0036192587fd788b75829fbf79be7f06e4f23b21'
  fn: startExit(bytes32[],bytes32[],uint8,uint8)()
  args:
  - []
  - []
  - 0
  - 0
  reverts_with: not implemented
  says: startExit through the proxy reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: depositexit-call
  call: '0x0036192587fd788b75829fbf79be7f06e4f23b21'
  fn: startDepositExit(uint256)()
  args:
  - 1
  reverts_with: not implemented
  says: startDepositExit through the proxy reverts
  for:
  - evidence-2
  - justification
  - what
- id: queue0
  call: '0x0036192587fd788b75829fbf79be7f06e4f23b21'
  fn: tokens(uint16)(address,uint256)
  args:
  - 0
  is:
  - '0x78230e69d6e6449db1e11904e0bd81c018454d7a'
  - 2
  says: the LEAP exit queue holds two entries
  for:
  - evidence-2
  - justification
  - what
- id: queue1
  call: '0x0036192587fd788b75829fbf79be7f06e4f23b21'
  fn: tokens(uint16)(address,uint256)
  args:
  - 1
  is:
  - '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  - 0
  says: the color 1 exit queue is empty
  for:
  - what
- id: queue2
  call: '0x0036192587fd788b75829fbf79be7f06e4f23b21'
  fn: tokens(uint16)(address,uint256)
  args:
  - 2
  is:
  - '0x3cc0df021dd36eb378976142dc1de3f5726bfc48'
  - 0
  says: the color 2 exit queue is empty
  for:
  - what
- id: nftcount
  call: '0x0036192587fd788b75829fbf79be7f06e4f23b21'
  fn: erc20TokenCount()(uint16)
  is: 3
  says: only colors 0 to 2 are registered fungible tokens
  for:
  - what
- id: nftcount2
  call: '0x0036192587fd788b75829fbf79be7f06e4f23b21'
  fn: nftTokenCount()(uint16)
  is: 0
  says: no NFT color is registered
  for:
  - notes
- id: heap1
  storage: '0x0036192587fd788b75829fbf79be7f06e4f23b21'
  slot: '0x8127bc9a28f700c723d92ded6741741c56fee79ab388c4e01386b67f21186a01'
  is: '0x000000005d0af9b5000000000000001000fb92f379ae1ae1d1f2d7bbaac89f05'
  says: the first LEAP queue entry names exit 0x00fb92f3...9f05
  for:
  - evidence-2
- id: heap2
  storage: '0x0036192587fd788b75829fbf79be7f06e4f23b21'
  slot: '0x8127bc9a28f700c723d92ded6741741c56fee79ab388c4e01386b67f21186a02'
  is: '0x000000005d0afdd50000000000000004009db27eeb8f732ff7719b29ffa0a533'
  says: the second LEAP queue entry names exit 0x009db27e...a533
  for:
  - evidence-2
- id: exita
  call: '0x0036192587fd788b75829fbf79be7f06e4f23b21'
  fn: exits(bytes32)(uint256,uint16,address,bool,uint32,uint256)
  args:
  - '0x0000000000000000000000000000000000fb92f379ae1ae1d1f2d7bbaac89f05'
  is:
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - false
  - 0
  - 0
  says: the first queued exit is deleted
  for:
  - evidence-2
  - justification
  - what
- id: exitb
  call: '0x0036192587fd788b75829fbf79be7f06e4f23b21'
  fn: exits(bytes32)(uint256,uint16,address,bool,uint32,uint256)
  args:
  - '0x00000000000000000000000000000000009db27eeb8f732ff7719b29ffa0a533'
  is:
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  - false
  - 0
  - 0
  says: the second queued exit is deleted
  for:
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x0036192587fd788b75829fbf79be7f06e4f23b21'
  file: ExitHandlerProxy.sol
  line: 256
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy's admin can replace the code it runs
  for:
  - action
  - evidence-3
  - justification
  - what
- id: adminslot
  storage: '0x0036192587fd788b75829fbf79be7f06e4f23b21'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x2a224e87b56eec82b744f2af3bbe753231ce3d87'
  says: the admin is the governance contract 0x2a224e87
  for:
  - evidence-3
- id: govowner
  call: '0x2a224e87b56eec82b744f2af3bbe753231ce3d87'
  fn: owner()(address)
  is: '0xc5cdcd5470aef35fc33bddff3f8ecec027f95b1d'
  says: the governance contract is owned by multisig 0xc5cdcd54
  for:
  - evidence-3
  - justification
- id: govpropose
  selector: '0x2a224e87b56eec82b744f2af3bbe753231ce3d87'
  fn: propose(address,bytes)
  says: the governance contract has propose(address,bytes), to queue a call
  for:
  - evidence-3
- id: msreq
  call: '0xc5cdcd5470aef35fc33bddff3f8ecec027f95b1d'
  fn: required()(uint256)
  is: 2
  says: the multisig needs two confirmations
  for:
  - evidence-3
  - justification
- id: msowners
  nonce: '0x5b4df17ca5a3339d722028a585582693742e5b5a'
  is: 705
  says: one multisig owner is an EOA that has sent 705 transactions
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00361925, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-172, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: LEAP fast-exit handler proxy (ZeppelinOS slot, implementation 0x9853…0c6e). challengeExit deletes
    an exit only when ecrecover of the spend equals the exit''s owner, with no ERC-1271 path, so an owner whose
    account takes real code escapes the challenge. PQ-15 LOW: dormant at the block (startExit and startDepositExit
    revert, the queued exits are zeroed, the colour queues are empty) and the governance admin, owned by a live
    2-of-3 MultiSigWallet, can upgrade it. Refuter agreed on all 13 attempts; no correction by the reader.'
- who: "reader-172"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: challengeExit requires ecrecover == exit owner (lines 1006-1012) before paying the stake; start functions revert, queued exits are deleted, admin upgrade via 2-of-3 multisig can restart exits"
  claims: "e2bd85718989ddb257fc978f823a3b2574075cd54a14794b34e73e41a9ee31a6"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "b6fca26320f67ae39ca617ad46cadb690b6674c707b6dd306304119085425a4c"
related: []
---

## What happens

A challenge deletes a Plasma exit and takes its stake when the owner's signature on a later spend recovers. An owner whose account takes real code no longer recovers, so this challenge of its double-spent exit fails. Dormant: no exit is open and new exits revert; an admin upgrade can restart exits.

## Evidence

- [challengeExit](https://etherscan.io/address/0x985377478341fa9d4f09a8ec95b58b4c7fb80c6e#code) recovers the spend's signer, requires the exit's owner, then pays the stake to the challenger and deletes the exit.
- [startExit and startDepositExit](https://etherscan.io/address/0x985377478341fa9d4f09a8ec95b58b4c7fb80c6e#code) revert, and the exit queues point only at deleted exits.
- The [proxy](https://etherscan.io/address/0x0036192587fd788b75829fbf79be7f06e4f23b21#code) lets its admin, a governance contract owned by a 2-of-3 multisig, replace the code.

## Reviewer notes

### Mechanism

The proxy runs FastExitHandlerMigration. challengeExit (lines 979-1041) validates the exiting tx and a spending Transfer tx, recovers the spend's input signer with ecrecover (1006-1011) and requires it to equal exits[utxoId].owner (1012); it then needs an open, unfinalized exit (1034-1035), pays the stake to the challenger and deletes the exit (1038-1040). Under EIP-8151 an exit owner whose account has real code recovers nothing, so the proof of its double spend fails and the exit would finalize; only that owner could vouch, and it gains from not doing so. Today the path is dormant: deposit and every start-exit function revert 'not implemented' (1108-1122). Every started exit enters its color's queue and leaves it only through finalizeExits, which marks it finalized, so an open exit sits in a queue. Colors 0-2 are the only ones registered; color 0 holds two entries whose exits are deleted, colors 1 and 2 are empty. The admin is a governance contract (propose selector; owner a 2-of-3 MultiSigWallet with live EOA owners) that can call upgradeTo (proxy line 256) and restart exits. Its source is not in the dossier.

Read under R4 (the owner, 2026-12-25): stays LOW; no exit is open and new exits revert, so no funds are lost without the update.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an exit owner with code: challengeExit has none (lines 1004-1012).
- Ruled out: taken-back: the exit owner cannot withdraw the challenger's evidence; but at the block no exit is open (queue entries point at deleted exits), so nothing is at stake until an upgrade restarts exits.
- Ruled out: challengeYoungestInput (lines 1043-1076) recovers no signature; it is a different challenge, not a way to prove a double spend.
- Ruled out: path-closed: not closed for good, since the admin governance contract, owned by a live 2-of-3 multisig, can upgrade the proxy.
- Ruled out: the contract holds 10,646 of token 0x3cc0df02 and 0.02 LEAP at the block; withdrawSupply (lines 1132-1136) lets the multisig 0xc5cd sweep any token without a signature check.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-read under R4, the owner, 2026-12-25: stays LOW; no exit is open and new exits revert, so no funds are lost without the update.

