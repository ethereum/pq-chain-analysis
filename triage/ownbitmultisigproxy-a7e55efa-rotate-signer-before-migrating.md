---
id: ownbitmultisigproxy-a7e55efa-rotate-signer-before-migrating
format: 2
title: Ownbit multisig keys must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a key holder moves to real code; the owners can replace signers and owners before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7e55efa7177699544a11adc6c51b846c3bdc48f'
  name:
  project: ownbit
  code: bytecode
  code_url: https://etherscan.io/address/0xa7e55efa7177699544a11adc6c51b846c3bdc48f#code
  copies: 9
  family: a4064f898bf43deed57e3270131c5ffc
value:
  usd: 10
  whose:
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Replace a key with changeSigners or changeOwners before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: recover-signer
  source: '0xc013da3eca3e73cf4aea2dc3a9ecae78f151dfb1'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 187
  - 192
  has: address a = ecrecover(message, vs[i]+27, rs[i], ss[i]);
  says: each spending signature is recovered with ECDSA, must be a stored signer, and adds its weight
  for:
  - evidence-1
  - justification
  - what
- id: spend
  source: '0xc013da3eca3e73cf4aea2dc3a9ecae78f151dfb1'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 167
  - 173
  has: require(accWeight >= signRequired, "insufficient signer weight");
  says: spend sends the wallet's own funds once the signers' weight reaches the threshold
  for:
  - what
- id: recover-owner
  source: '0xc013da3eca3e73cf4aea2dc3a9ecae78f151dfb1'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 251
  - 253
  has: require(isOwner[a], "not owner");
  says: each owner signature is recovered with ECDSA and must be a stored owner
  for:
  - evidence-1
  - justification
  - what
- id: change-signers
  source: '0xc013da3eca3e73cf4aea2dc3a9ecae78f151dfb1'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 291
  - 295
  has: _resetSigners(newSigners, newWeights);
  says: changeSigners replaces the signer set once enough owners sign
  for:
  - action
  - justification
- id: change-owners
  source: '0xc013da3eca3e73cf4aea2dc3a9ecae78f151dfb1'
  file: OwnbitMultiSigImplementation.sol
  lines:
  - 268
  - 272
  has: _resetOwners(newOwners);
  says: changeOwners replaces the owner set once enough owners sign
  for:
  - action
  - justification
  - what
- id: title
  source: '0xc013da3eca3e73cf4aea2dc3a9ecae78f151dfb1'
  file: OwnbitMultiSigImplementation.sol
  line: 4
  has: Ownbit Multisig
  says: the verified source names the wallet Ownbit
  for:
  - project
- id: owners-0
  call: '0xa7e55efa7177699544a11adc6c51b846c3bdc48f'
  fn: owners(uint256)(address)
  args:
  - 0
  is: '0x763a8b2BB10c8AF0bb770aF418A0EB4d68847A17'
  says: the first stored owner
  for:
  - action
  - what
- id: owners-1
  call: '0xa7e55efa7177699544a11adc6c51b846c3bdc48f'
  fn: owners(uint256)(address)
  args:
  - 1
  is: '0xb1ABE196ca0b9e7F5792aBAB3d74E97deb37eafe'
  says: the second stored owner
  for:
  - action
  - what
- id: owner-required
  call: '0xa7e55efa7177699544a11adc6c51b846c3bdc48f'
  fn: getOwnerRequired()(uint256)
  is: '2'
  says: both owners must sign a change
  for:
  - action
  - what
- id: sign-required
  call: '0xa7e55efa7177699544a11adc6c51b846c3bdc48f'
  fn: getSignRequired()(uint256)
  is: '3'
  says: spending needs signer weight 3
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7e55efa, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OwnbitMultiSigProxy (verified): spending needs signer weight 3 (weights 1, 1, 3, 1) and owner
    changes need both of 2 owners, all by ecrecover with no ERC-1271; changeSigners/changeOwners rotate keys, and
    if an owner migrates first nobody can change them again. Re-rated from LOW to INFORMATIONAL PQ-17; none of the
    keys has code; holds $10. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing source and call checks; the node shows exactly two owners (owners(2) reverts), signer weights 1,1,3,1 and threshold 3, so one migrated key leaves spending live, and INFORMATIONAL PQ-17 with liveness impact follows the migration-notice rules."
  claims: "d524efbc8da2e2c6646a0d296ff98dbc5cb8d013231dd469cea8ed42d944095e"
related: []
---

## What happens

This Ownbit multisig spends when signers holding weight 3 sign with ECDSA; its two owners, both needed, sign to change signers or owners. A key whose account moves to real code stops counting; an EIP-7702 delegation keeps working. If an owner moves first, nobody can change the keys again.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xc013da3eca3e73cf4aea2dc3a9ecae78f151dfb1#code) recovers each signer and owner signature with ECDSA and checks it against the stored sets.

## Reviewer notes

### Mechanism

The proxy delegates every call to the constant implementation 0xc013da3e. spend (lines 155-176) recovers each (v,r,s) with ecrecover in _verifySignerSigsAndAccumulate (lines 179-194), requires isSigner and sums signerWeight up to signRequired (3 at the block; signers weigh 1,1,3,1). changeSigners and changeOwners (lines 261-300) recover owner signatures with ecrecover in _verifyOwnerSigsCount (lines 241-258) and need ownerRequired (2 of the 2 owners). Under EIP-8151 a key whose account has real code recovers nothing, so its signature reverts. A signer that migrates can be replaced by the owners; an owner that migrates leaves the 2-of-2 owner quorum unreachable, so signers and owners are fixed from then on, while spending continues with the remaining signers if they reach the weight.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: ERC-1271 or a code-size branch: none; both verify loops call ecrecover only (lines 187, 251).
- Ruled out: a direct path: spend and the change functions have no msg.sender check; every act needs signatures.
- Ruled out: fixed gas: ecrecover is the Solidity builtin with all gas; the replay 0xde6371cb under EIP-8151 alone succeeds and reverts only with real code at the signer.
- Ruled out: key state: all four signers and both owners have no code at the block.
- Ruled out: unused implementation: this address is an initialized proxy with spendNonce 10, called 12 times in the 90 days to the block; the 8 other copies are their own rows.

### Questions

- Is the wallet's money its owners' own? Only that returns it to fixed/ (the census's ruling on #6162 (8156439433)); the owners' 2-of-2 signatures alone replace the keys. Nothing read so far shows whose it is: the owners 0x763a8b2b and 0xb1abe196 never paid in, and of its two payers 0x6cb33e71 sent signer 0x6b708593 0.002 ETH while 0xc7bbec68 has no tie to a signer; funding a signer does not show the payment was the owners' (parithosh on #6677, 8253745972).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its managers' own signatures change the set.
- 2026-12-28: re-read under the census's ruling on #6162 (8156439433): stays out of fixed/ until the money is shown to be the owners' own. Code set to bytecode: the explorer shows a Similar Match only.
- 2026-12-31: whose emptied: nothing shows whose money the wallet holds (#6677, 8253745972).
