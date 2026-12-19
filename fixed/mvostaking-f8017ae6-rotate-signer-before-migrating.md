---
id: mvostaking-f8017ae6-rotate-signer-before-migrating
format: 2
title: MVO staking rejects a node's signature once its signing account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signing account takes real code; the stored signing address can be replaced
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8017ae65f2ce39b07244e54eca9ec640f558c8a'
  name: MVOStaking
  code: verified
  code_url: https://etherscan.io/address/0xf8017ae65f2ce39b07244e54eca9ec640f558c8a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have a protocol admin set a new signing address with updateMvoStatus before a node moves its signing account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf8017ae65f2ce39b07244e54eca9ec640f558c8a'
  file: MVOStaking.sol
  lines:
  - 722
  - 724
  has: address _signAddr = ecrecover(_obHash, v, r, s); if (idToMVO[_mvoID].signingAddress != _signAddr) revert
    InvalidSignature();
  says: the signature is recovered with ecrecover and must equal the stored signing address
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xf8017ae65f2ce39b07244e54eca9ec640f558c8a'
  file: MVOStaking.sol
  lines:
  - 647
  - 651
  has: function updateMvoStatus( string calldata _mvoID, MVO calldata _mvo ) external onlyAdmin {
  says: updateMvoStatus is callable by an admin and takes a whole node record
  for:
  - action
  - evidence-2
  - justification
  - what
- id: assign
  source: '0xf8017ae65f2ce39b07244e54eca9ec640f558c8a'
  file: MVOStaking.sol
  line: 660
  has: idToMVO[_mvoID] = _mvo;
  says: the node's record, with its signing address, is overwritten by the one passed in
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  source: '0xf8017ae65f2ce39b07244e54eca9ec640f558c8a'
  file: MVOStaking.sol
  lines:
  - 187
  - 191
  has: modifier onlyAdmin() { if ( !IEnshroudProtocol_MVOStaking(enshroudProtocols[protoIndex-1]) .adminStatus(msg.sender)
  says: admin means adminStatus on the last protocol in the list
  for:
  - action
  - evidence-2
  - what
- id: stake
  source: '0xf8017ae65f2ce39b07244e54eca9ec640f558c8a'
  file: MVOStaking.sol
  lines:
  - 406
  - 411
  has: if (msg.sender != idToMVO[_mvoID].stakingAddress) revert IDAndMsgSenderMismatch();
  says: only the node's staking address stakes for it
  for:
  - notes
- id: withdraw
  source: '0xf8017ae65f2ce39b07244e54eca9ec640f558c8a'
  file: MVOStaking.sol
  lines:
  - 509
  - 514
  has: if (msg.sender != idToMVO[_mvoID].stakingAddress) revert IDAndMsgSenderMismatch();
  says: only the node's staking address withdraws its stake
  for:
  - notes
- id: held
  call: '0xbe819dc859c2ebe1f15fcad08727355ce1ce8f68'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf8017ae65f2ce39b07244e54eca9ec640f558c8a'
  is: '3150000000000000000000000'
  says: the contract holds 3.15 million ENSHROUD, the nodes' stake
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MVO staking rejects a node''s signature once its signing account takes real code. MVOStaking recovers
    a node''s ECDSA signature and accepts it only if it comes from the signing address stored for that node. If
    that account takes real code, its signatures stop passing; an EIP-7702 delegation keeps working. A protocol
    admin can store a new address with updateMvoStatus. Have a protocol admin set a new signing address with updateMvoStatus
    before a node moves its signing account INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter unsure,
    objections kept as the reader''s notes, none a failing part: children/breaks-by-itself: the caller EnshroudProtocol
    0x6aea2e04 holds 148,226 ENSHROUD and its use of checkMVOSig (gas forwarded, what it releases) was not read;
    action: admin liveness not shown; updateMvoStatus overwrites stakingQuantum too, so admin must copy current
    values. Reader (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

MVOStaking recovers a node's ECDSA signature and accepts it only if it comes from the signing address stored for that node. If that account takes real code, its signatures stop passing; an EIP-7702 delegation keeps working. A protocol admin can store a new address with updateMvoStatus.

## Evidence

- [checkMVOSig](https://etherscan.io/address/0xf8017ae65f2ce39b07244e54eca9ec640f558c8a#code) recovers the signer with ecrecover and reverts unless it equals the stored signing address.
- [updateMvoStatus](https://etherscan.io/address/0xf8017ae65f2ce39b07244e54eca9ec640f558c8a#code) replaces a node's whole record, signing address included, when a protocol admin calls it.

## Reviewer notes

### Mechanism

checkMVOSig (MVOStaking.sol, lines 716-724) splits a 65-byte signature, calls ecrecover on the operations-block hash and reverts with InvalidSignature unless the result equals idToMVO[_mvoID].signingAddress. There is no ERC-1271 branch and no other path. updateMvoStatus (lines 647-661) is gated by onlyAdmin (lines 187-193), which asks adminStatus(msg.sender) on the last protocol in enshroudProtocols, and overwrites idToMVO[_mvoID] with the struct passed in. At the block there is one protocol, 0x6aea2e04f281eC4eA01222dcC44Be6A30281EAb7 (protoIndex 1), and 21 nodes are registered, all active. The contract holds 3.15M ENSHROUD, staked through the nodes' staking addresses, which are also the addresses that withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: checkMVOSig has none (lines 716-724).
- Ruled out: a direct-call alternative to the signature: checkMVOSig is the only place the signing address is read.
- Ruled out: key unset or already a contract: the three addresses recovered in the traced transaction (nodes MVO-006, MVO-012, MVO-013) have no code and nonce 0 in the dossier.
- Ruled out: a failure under EIP-8151 alone: the dossier's replay of the traced transaction (gas limit 447,768) runs out of gas under the change and succeeded today, so the sender's gas limit needs a separate look; I did not read that transaction's calls, so it is not cited and a rated finding may be missing.
- Ruled out: other copies of this code: none (copies 1).

### Questions

- Is any account an admin (adminStatus true) on 0x6aea2e04f281eC4eA01222dcC44Be6A30281EAb7 at the block? adminStatus is a mapping, so only the protocol's updateAdmin logs show it; I read none and two accounts I tried (the traced transaction's sender and the owner of the contract it called) are not admins.
- Who holds each node's signing key, and does a replacement of it need the node's cooperation? Only the source comment says the nodes hold them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
