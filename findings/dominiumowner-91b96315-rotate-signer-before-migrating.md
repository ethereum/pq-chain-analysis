---
id: dominiumowner-91b96315-rotate-signer-before-migrating
format: 2
title: Dominium owner multisig refuses owners that move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; two of three owners can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  name: DominiumOwner
  code: verified
  code_url: https://etherscan.io/address/0x91b9631508f0cc0c0c90d74038c6a669e8db08a0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an owner's key with ownerCut, signed by two of the three owners, before that owner's account takes
  real code.
unfixed: third-party
evidence_level: source
checks:
- id: recover
  source: '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  file: contracts/owner/base/ImmutableQuorumGovernanceGroup.sol
  line: 79
  has: signer = LibSignature._recoverSigner(hash, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  file: contracts/owner/base/ImmutableQuorumGovernanceGroup.sol
  lines:
  - 86
  - 88
  has: if (_owners.contains(signer) == false) {
  says: a recovered address that is not a stored owner makes the check revert
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  file: contracts/owner/base/ImmutableQuorumGovernanceGroup.sol
  line: 93
  has: return validSignaturesCount >= quorumGovernanceThreshold;
  says: the count of owner signatures must reach the threshold
  for:
  - evidence-1
  - what
- id: enact
  source: '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  file: contracts/owner/base/PartialMultisigWallet.sol
  has: _verifyHashGuard(propositionHash, signatures);
  says: a proposition (a call to another contract) runs only on the owners' signatures
  line: 61
  for:
  - what
- id: cut
  source: '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  file: contracts/owner/base/MutableQuorumGovernanceGroup.sol
  has: _verifyHashGuard(cutHash, signatures);
  says: ownerCut changes owners when the owners' quorum signs it
  lines:
  - 42
  - 61
  for:
  - action
  - evidence-2
  - justification
  - what
- id: replace
  source: '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  file: contracts/owner/base/MutableQuorumGovernanceGroup.sol
  has: _safeReplaceOwnerCut(cut.account, cut.prevAccount);
  says: a REPLACE cut swaps one owner for a new account
  lines:
  - 71
  - 72
  for:
  - action
  - evidence-2
  - justification
- id: novalue
  source: '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  file: contracts/owner/base/PartialMultisigWallet.sol
  has: revert ValueTransferUnsupported();
  says: a proposition that sends value reverts
  lines:
  - 42
  - 44
  for:
  - what
- id: nocall
  call: '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  fn: maxAllowedTransfer()(uint256)
  is: 0
  says: the wallet allows no value transfer
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  is: 0
  says: the wallet holds no ETH at the block
  for:
  - what
  - whose
- id: threshold
  call: '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  fn: quorumGovernanceThreshold()(uint256)
  is: 2
  says: two signatures are needed at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  fn: ownersLength()(uint256)
  is: 3
  says: the wallet has three owners at the block
  for:
  - what
  - whose
- id: owner0
  call: '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  fn: ownerAt(uint256)(address)
  args:
  - 0
  is: '0xc9a9b6c18fedc11278976a6a4b793b4fe875b4dc'
  says: first owner
  for:
  - what
- id: owner1
  call: '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  fn: ownerAt(uint256)(address)
  args:
  - 1
  is: '0x3236091359bec8323fdb64133baf056a1ca3b188'
  says: second owner
  for:
  - what
- id: owner2
  call: '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  fn: ownerAt(uint256)(address)
  args:
  - 2
  is: '0x641bc824f2c7e7007b3b3f0fb2c1b770382964f6'
  says: third owner
  for:
  - what
- id: code0
  code: '0xc9a9b6c18fedc11278976a6a4b793b4fe875b4dc'
  is: empty
  says: the first owner has no code
  for:
  - what
- id: code1
  code: '0x3236091359bec8323fdb64133baf056a1ca3b188'
  is: empty
  says: the second owner has no code
  for:
  - what
- id: code2
  code: '0x641bc824f2c7e7007b3b3f0fb2c1b770382964f6'
  is: empty
  says: the third owner has no code
  for:
  - what
- id: no1271
  selector: '0x91b9631508f0cc0c0c90d74038c6a669e8db08a0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the wallet has no ERC-1271 function
  for:
  - notes
- id: owns-dominium
  call: "0xa185d559f6da2fecd42583644e934b3937cfb4aa"
  fn: "owner()(address)"
  is: "0x91b9631508f0cc0c0c90d74038c6a669e8db08a0"
  says: "this multisig owns Dominium"
  for: [what, notes]
- id: shared-code
  source: "0xa185d559f6da2fecd42583644e934b3937cfb4aa"
  file: "contracts/Dominium.sol"
  line: 13
  has: "(so it is unique per group)"
  says: "Dominium holds the code, and each group's proxy its own storage"
  for: [what, notes]
- id: group-reads
  source: "0xd50a293362d994a0d04b93c39e16f7b6055eefb3"
  file: "contracts/proxy/DominiumProxy.sol"
  line: 32
  has: "address facet = IDiamondLoupe(ds.implementation).facetAddress(msg.sig);"
  says: "a group's proxy asks Dominium for the code of each call"
  for: [what, notes]
- id: group-made
  tx: "0x82fd4cf224521909659cd36609108bcc6898db83a4460a6a43984ded9fda2ee2"
  to: "0x18d501625ad2e1b01a4fc83d4417c985502c7925"
  ok: true
  says: "an outside account, 0xcec55a6b, made this group through the factory"
  for: [notes]
- id: group-holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd50a293362d994a0d04b93c39e16f7b6055eefb3"]
  is: 24600000000000000
  says: "that group holds 0.0246 ETH"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-91b96315, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: DominiumOwner (verified), a 2-of-3 ECDSA multisig whose owners ownerCut REPLACE swaps with two owner
    signatures: moved from wallets-fixed-signers to rotate-signer-before-migrating (PQ-17, INFORMATIONAL, from the
    study''s HIGH). No ERC-1271; owners have no code; no ETH, refuses value, no calls in 90 days. Refuter agrees
    (wording note only: a migrated owner''s signature in the set reverts the call, but the other two still reach
    quorum); no corrections.'
- who: "reader-11"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verified source: 2-of-3 ECDSA owners, ownerCut REPLACE swaps an owner, no 1271; owners have no code"
  claims: "37938714ec161b37e3b43a70f1d295b011c3d3dcb07593e54bda789578d97022"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Text equals what I read (only status changed); every part has a passing check, no question is open; the gaps are in the Reviewer notes, not a displayed claim; INFORMATIONAL with unfixed is coherent."
  claims: "c53edf3ff8e0f653079421188794deb94fbb721c766a136d6ebd6b957aa63958"
related: []
---

## What happens

This multisig acts only on ECDSA signatures from two of its three owners, to call other contracts or to change owners. No owner has real code today; one that takes it stops counting, while an EIP-7702 delegation keeps working. It owns Dominium, the code of users' group wallets, and holds nothing.

## Evidence

- [verifyHash](https://etherscan.io/address/0x91b9631508f0cc0c0c90d74038c6a669e8db08a0#code) recovers each signature with ECDSA, requires it to be an owner, and counts them against the threshold of 2.
- [ownerCut](https://etherscan.io/address/0x91b9631508f0cc0c0c90d74038c6a669e8db08a0#code) adds, replaces or removes an owner when the owners' quorum signs it.

## Reviewer notes

### Mechanism

verifyHash (ImmutableQuorumGovernanceGroup.sol, lines 65-94) recovers each signature with OpenZeppelin ECDSA.recover via LibSignature, requires the signers in ascending order, reverts InvalidOwner when a recovered address is not in the stored owner set, and returns true when the count reaches quorumGovernanceThreshold (60% of owners, rounded up: 2 of 3 at the block). enactProposition (PartialMultisigWallet.sol, lines 37-75) and ownerCut (MutableQuorumGovernanceGroup.sol, lines 42-78) both call _verifyHashGuard; ownerCut then adds, replaces or removes an owner. The caller does not count, and there is no ERC-1271 path. Under EIP-8151 an owner with real code no longer recovers, so its signature cannot be counted; while two owners still sign, ownerCut REPLACE swaps the key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: verifyHash has none and the isValidSignature selector 0x1626ba7e is absent from the code.
- Ruled out: a direct call by an owner: enactProposition and ownerCut accept anyone as caller and count only signatures.
- Ruled out: a fixed signer set (the row's old root issue): ownerCut REPLACE changes owners, so the root issue is rotation, not a fixed signer.
- Ruled out: the owners already having code: all three owner accounts are empty of code and have nonce 0 at the block.
- Ruled out: an upgrade path or proxy: the tool read no proxy slots and no upgrade selector.
- Whose money it governs: not its owners'. It owns only Dominium 0xa185d559, whose code users' group wallets run. Two groups were made, by outside accounts, in 2022 and 2023; one holds 0.0246 ETH. So the ruling's bullet on an operator's own money (8156439433) doesn't return the card to fixed/.
- Who loses if two owners migrate unprepared: the groups keep working, and only a change of Dominium's code stops. Group members can't make the owners vouch, hence `unfixed`. Nothing locks. No proposition was ever sent: this address has no transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its managers' own signatures change the set.
- 2026-12-28: re-read under the census's ruling on #6162 (8156439433): stays out of fixed/ until the money it governs is shown to be the owners' own.
- 2026-12-30: the open question answered (#6168): the wallet governs the code of users' groups, not its owners' own money. It stays out of fixed/, INFORMATIONAL, with `unfixed: third-party`.
