---
id: delegatedmoonbirdnestinglevelgatedsettableprice-22e8b85c-rotate-signer-before-migrating
format: 2
title: Moonbird pass claims stop if PROOF's signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  name: DelegatedMoonbirdNestingLevelGatedSettablePrice
  project: proof-holdings
  code: verified
  code_url: https://etherscan.io/address/0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the steering role and replace the signer with changeAllowlistSigners before the signing key moves
  to real code.
evidence_level: source
checks:
- id: purchase
  source: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  file: mechanics/MoonbirdNestingLevelGated.sol
  line: 68
  has: function purchase(NestingLevelLib.SignedMoonbirdNestingLevel[] calldata sigs) public payable virtual {
  says: buyers purchase with a list of signed Moonbird nesting levels
  for:
  - what
- id: recover
  source: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  file: mechanics/NestingLevelLib.sol
  line: 67
  has: return ECDSA.recover(signed.payload.digest(chainId), signed.signature);
  says: each signed nesting level is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: contains
  source: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  file: mechanics/MoonbirdNestingLevelGated.sol
  lines:
  - 71
  - 73
  has: if (!_signers.contains(signer)) {
  says: the purchase reverts unless the recovered address is in the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  file: presets/DelegatedMoonbirdNestingLevelGatedSettablePrice.sol
  lines:
  - 53
  - 57
  has: onlyRole(DEFAULT_STEERING_ROLE)
  says: changeAllowlistSigners removes and adds signers, callable by the steering role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer0
  storage: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  slot: '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ace'
  is: '0x000000000000000000000000f49c86034d8dcd0e1db676b6ac014c69557a4d0c'
  says: the first entry of the signer set is 0xf49c86034d8dcd0e1db676b6ac014c69557a4d0c
  for:
  - evidence-1
- id: setlen
  storage: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signer set holds one key
  for:
  - evidence-1
- id: signercode
  code: '0xf49c86034d8dcd0e1db676b6ac014c69557a4d0c'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - evidence-1
- id: steer0
  call: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x1e4c11efbd6a865b1cba79eea33d1b33c1394d834190605ed6a14c71c480bf76'
  is: '0'
  says: the steering role has no member at the block
  for:
  - action
  - evidence-2
- id: admin
  call: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x70c71b539BDcB5b59Edd42a500Fd95bdeC962650'
  says: the admin role is held by the Safe 0x70c7…2650
  for:
  - evidence-2
- id: safe
  call: '0x70c71b539bdcb5b59edd42a500fd95bdec962650'
  fn: getThreshold()(uint256)
  is: '2'
  says: the admin is a Safe that needs two owner signatures
  for:
  - evidence-2
- id: grant
  call: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  from: '0x70c71b539bdcb5b59edd42a500fd95bdec962650'
  data: '0x2f2ff15d1e4c11efbd6a865b1cba79eea33d1b33c1394d834190605ed6a14c71c480bf7600000000000000000000000070c71b539bdcb5b59edd42a500fd95bdec962650'
  is: 0x
  says: the admin Safe can grant itself the steering role
  for:
  - action
  - evidence-2
  - justification
- id: norole
  call: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  from: '0x70c71b539bdcb5b59edd42a500fd95bdec962650'
  data: '0x3aedca7c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: is missing role
  says: changeAllowlistSigners by the Safe reverts until it holds the steering role
  for:
  - evidence-2
- id: comment
  source: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  file: mechanics/NestingLevelLib.sol
  lines:
  - 45
  - 46
  has: since we will be the only ones
  says: the source says the team itself signs the nesting levels
  for:
  - action
- id: team
  source: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  file: presets/DelegatedMoonbirdNestingLevelGatedSettablePrice.sol
  line: 2
  has: Copyright 2023 PROOF Holdings Inc
  says: the verified source names PROOF Holdings
  for:
  - project
- id: sellable
  call: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  fn: sellable()(address)
  is: '0xFab34fD377F0CFE9703e2D84477076B64B42B845'
  says: purchases are sent to the pass contract 0xfab3…b845
  for:
  - what
- id: passname
  call: '0xfab34fd377f0cfe9703e2d84477076b64b42b845'
  fn: name()(string)
  is: 'Diamond Exhibition: Regular Pass'
  says: the pass contract is the Diamond Exhibition Regular Pass
  for:
  - what
- id: moonbirds
  bytecode: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  has: 23581767a106ae21c074b2276d25e5c3e136a68b
  says: the gating token in the code is the Moonbirds contract
  for:
  - what
- id: live
  call: '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc'
  from: '0x49960769aa50b533aa628acdaa054bd5263d0d42'
  data: '0x0be5923a00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000419adb0c299cd5cefa1702acba25d43924ca312cd5fa8e9b512685af0937ee37b845026b348773ab68fb7d09c28a31a9abf6ec3a3d333929180d7b3ff2c9291db31c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc':
      stateDiff:
        '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ace': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0xc651ee22c6951bb8b5bd29e8210fb394645a94315fe10eff2cc73de1aa75c137': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with a test key as signer, a claim for Moonbird 1 at level Diamond succeeds, so no other guard closes the
    path
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-22e8b85c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PROOF Diamond Exhibition seller (DelegatedMoonbirdNestingLevelGatedSettablePrice): pass claims need
    an ECDSA signature of one stored key (no code, nonce 0, presumed live), no ERC-1271; the path is live (a claim
    with a test key passes). No account holds the steering role at the block, but the admin Safe (2 of 5, nonce
    94) can grant it and replace the key with changeAllowlistSigners. Migration notice, PQ-17, INFORMATIONAL. Refuter
    agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase recovers via ECDSA and needs the single EOA signer (signer0, setlen, signercode); live call with a test signer passes; admin Safe can grant steering role and rotate (grant, norole)"
  claims: "e18b733418b14c06d99906b921ece634d0da242d4b4568cd4adebf1e19a460ef"
related: []
---

## What happens

This seller lets Moonbird holders claim Diamond Exhibition passes with a nesting level that a stored key signs with ECDSA. If that key's account takes real code, claims revert until the key is replaced; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x22e8b85c376dda1731b0f40fff0fcbc6c8764fbc#code) recovers each signed nesting level with ECDSA and reverts unless the signer is in the stored set.
- changeAllowlistSigners replaces the set; the steering role it needs has no holder, and the [admin Safe](https://etherscan.io/address/0x70c71b539bdcb5b59edd42a500fd95bdec962650) can grant it.

## Reviewer notes

### Mechanism

purchase (MoonbirdNestingLevelGated.sol, line 68) recovers each SignedMoonbirdNestingLevel with ECDSA.recover over an EIP-191 hash of (tokenId, level, chainId) (NestingLevelLib.sol, line 67), reverts with UnauthorisedSigner unless the recovered address is in the stored set _signers (line 72), checks the level against the immutable requiredNestingLevel (5, Diamond), marks each Moonbird as used, checks the caller owns or is delegated the Moonbird (delegate.cash), and calls handleSale on the pass contract with the exact price (0 at the block). changeAllowlistSigners (onlyRole DEFAULT_STEERING_ROLE) removes and adds signers. At the block the set holds one key, 0xf49c86034d8dcd0e1db676b6ac014c69557a4d0c (no code, nonce 0). The steering role has no member; DEFAULT_ADMIN_ROLE, which administers it, is held by a Safe 1.3.0 (2 of 5 owners), which can grant the role and then rotate. The source comment says PROOF itself signs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path-closed: a purchase with the signer set overridden to a test key succeeds at the block (call returns empty), so the seller still holds the pass contract's seller role, the pass is not paused and no other guard closes the path.
- Ruled out: erc1271: the purchase path has no isValidSignature call; ECDSA.recover only (NestingLevelLib.sol, line 67).
- Ruled out: direct-path: there is no purchase function without a signed nesting level in this preset; the plain token-gated purchase(uint256[]) belongs to TokenGated, which this contract does not inherit.
- Ruled out: breaks-by-itself: no fixed gas amount; ECDSA.recover uses staticcall with all gas.
- Ruled out: unused-implementation: not a proxy or clone target in the dossier; it is a standalone contract with its own roles and signer set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
