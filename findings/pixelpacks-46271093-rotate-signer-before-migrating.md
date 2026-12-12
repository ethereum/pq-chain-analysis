---
id: pixelpacks-46271093-rotate-signer-before-migrating
format: 2
title: Pixel Packs whitelist mints stop if its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  name: PixelPacks
  code: verified
  code_url: https://etherscan.io/address/0x46271093dd8b9b4228a7a7b8a75057f34e43e770#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9540868d4a9068fc3636d450b7a4e8a01c69ee81'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  file: contracts/PixelPacks.sol
  line: 308
  has: if (!hasRole(SIGNER_ROLE, msgHash.recover(sig))) revert PP__InvalidSignature();
  says: the signature is recovered with ECDSA and the recovered address must hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: msg
  source: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  file: contracts/PixelPacks.sol
  lines:
  - 305
  - 307
  has: abi.encodePacked(phase, msg.sender, address(this), block.chainid)
  says: the signed message names the phase, the buyer, this contract and the chain
  for:
  - evidence-1
- id: gtd
  source: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  file: contracts/PixelPacks.sol
  lines:
  - 174
  - 179
  has: _validateSignature(PHASE_GTD, signature);
  says: mintGTD checks the whitelist signature before minting
  for:
  - what
- id: fcfs
  source: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  file: contracts/PixelPacks.sol
  lines:
  - 181
  - 186
  has: _validateSignature(PHASE_FCFS, signature);
  says: mintFCFS checks the whitelist signature before minting
  for:
  - what
- id: zero
  source: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 154
  has: if (signer == address(0)) {
  says: a zero recovery from ecrecover is reported as InvalidSignature
  for:
  - what
- id: zerorevert
  source: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with ECDSA: invalid signature on that error'
  for:
  - what
- id: grantrole
  source: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role can grant that role
  for:
  - action
  - evidence-3
  - justification
- id: revokerole
  source: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role can revoke that role
  for:
  - action
  - evidence-3
- id: roleadmin
  call: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin role is DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
- id: admin
  call: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9540868d4a9068fc3636d450b7a4e8a01c69ee81'
  is: true
  says: the owner 0x9540868d4a9068fc3636d450b7a4e8a01c69ee81 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
- id: ownercode
  code: '0x9540868d4a9068fc3636d450b7a4e8a01c69ee81'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-3
  - justification
- id: ownernonce
  nonce: '0x9540868d4a9068fc3636d450b7a4e8a01c69ee81'
  is: 109
  says: the owner has sent 109 transactions, so its key is live
  for:
  - notes
- id: operator
  call: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x9540868d4a9068fc3636d450b7a4e8a01c69ee81'
  is: true
  says: the owner holds OPERATOR_ROLE
  for:
  - evidence-3
- id: setphase
  source: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  file: contracts/PixelPacks.sol
  lines:
  - 148
  - 152
  has: function setPhaseEnabled(uint8 phase, bool enabled) external onlyRole(OPERATOR_ROLE)
  says: an OPERATOR_ROLE holder turns a phase on or off
  for:
  - evidence-3
- id: signerrole
  call: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x1552a68057d962fce8045193ab63facef22c2be9'
  is: true
  says: 0x1552a68057d962fce8045193ab63facef22c2be9 holds the signer role at the block
  for:
  - evidence-2
- id: signercode
  code: '0x1552a68057d962fce8045193ab63facef22c2be9'
  is: empty
  says: the signer account has no code
  for:
  - evidence-2
- id: granttx
  tx: '0xe1b44b857f97c3b216999b9bfbba4bec436c559167eb1d3158e7b0e10d88ddce'
  to: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  ok: true
  says: the owner's grantRole transaction succeeded
  for:
  - evidence-2
- id: grantlog
  logs: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 25465869
  to: 25467868
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x0000000000000000000000001552a68057d962fce8045193ab63facef22c2be9'
  - '0x0000000000000000000000009540868d4a9068fc3636d450b7a4e8a01c69ee81'
  count: 1
  says: one RoleGranted of the signer role to 0x1552a68057d962fce8045193ab63facef22c2be9 by the owner in blocks
    25465869 to 25467868
  for:
  - evidence-2
- id: phase0
  call: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  fn: phaseEnabled(uint8)(bool)
  args:
  - '0'
  is: false
  says: the GTD whitelist phase is off
  for:
  - what
- id: phase1
  call: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  fn: phaseEnabled(uint8)(bool)
  args:
  - '1'
  is: false
  says: the FCFS whitelist phase is off
  for:
  - what
- id: phase2
  call: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  fn: phaseEnabled(uint8)(bool)
  args:
  - '2'
  is: false
  says: the public phase is off
  for:
  - what
- id: paused
  call: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: supply
  call: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
  - whose
- id: later-name
  call: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  fn: name()(string)
  is: Pixel Packs
  says: 0xca6e…9cce is another contract named Pixel Packs
  for:
  - what
- id: later-owner
  call: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  fn: owner()(address)
  is: '0x9540868d4a9068fc3636d450b7a4e8a01c69ee81'
  says: it has the same owner, 0x9540…ee81
  for:
  - what
- id: later-supply
  call: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  fn: totalSupply()(uint256)
  is: 55
  says: 55 tokens were minted there
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: withdraw
  source: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  file: contracts/PixelPacks.sol
  line: 334
  has: function withdraw(address payable to) external onlyOwner nonReentrant
  says: mint payments are withdrawn by the owner
  for:
  - whose
- id: public
  source: '0x46271093dd8b9b4228a7a7b8a75057f34e43e770'
  file: contracts/PixelPacks.sol
  line: 188
  has: function mintPublic(uint8 mintType, uint256 quantity) external payable whenNotPaused nonReentrant {
  says: the public mint takes no signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-46271093, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''nothing is minted yet'' reads as a sale still to come; the owner left this deployment
    for a second PixelPacks at 0xca6e5959159d643546f2e7d554fba3254c8c9cce 432 blocks later and ran the sale there
    (55 minted, public phase on). The card should state the dormancy, e.g. ''No phase was ever turned on here and
    nothing was minted: the team runs its sale from a later Pixel Packs contract; the owner could still turn these
    phases on.'' (Or a reader rules it a retired deployment, not in use.) (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PixelPacks (first deployment): mintGTD and mintFCFS accept a buyer only with an ECDSA signature
    from a key holding the signer role (one key, 0x1552); a zero recovery reverts ''ECDSA: invalid signature''.
    The owner (EOA, 109 txs) holds the admin role and can rotate the signer. Dormant: all phases off, supply 0,
    holds no ETH, but the owner can turn phases on. LOW -> INFORMATIONAL PQ-17, liveness. The refuter objected that
    ''nothing is minted yet'' implied a coming sale, when the owner ran the sale on a later Pixel Packs contract,
    0xca6e5959 (55 minted); I reworded what-3 with checks on that contract and resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified signature checks and pinned role/phase reads establish PQ-17: whitelist mints depend on a replaceable ECDSA signer; phases are dormant and reopenable, with no duplicate."
  claims: "fce839ac56e056e3468d377e841e4a92f95611534443e81b70150a4ad27c9f59"
related: []
---

## What happens

Pixel Packs' two whitelist mint phases accept a buyer only with an ECDSA signature from a key holding the signer role. If that key's account takes real code, these mints revert; an EIP-7702 delegation keeps working. All phases are off; the owner sold through a later Pixel Packs contract instead.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x46271093dd8b9b4228a7a7b8a75057f34e43e770#code) recovers the buyer's whitelist signature and requires the signer role.
- [The owner granted the signer role](https://etherscan.io/tx/0xe1b44b857f97c3b216999b9bfbba4bec436c559167eb1d3158e7b0e10d88ddce) to 0x1552a68057d962fce8045193ab63facef22c2be9, an account without code.
- The owner, an account without code, holds the [admin role](https://etherscan.io/address/0x46271093dd8b9b4228a7a7b8a75057f34e43e770#code) that grants and revokes signers, and can turn the phases on.

## Reviewer notes

### Mechanism

mintGTD (phase 0) and mintFCFS (phase 1) call _validateSignature, which hashes (phase, msg.sender, this contract, chain id) as an Ethereum signed message, recovers it with OpenZeppelin ECDSA 4.8 and requires the recovered address to hold SIGNER_ROLE. If ecrecover returns zero, which EIP-8151 does for a signer whose account has real code, tryRecover returns InvalidSignature and recover reverts with "ECDSA: invalid signature". The owner 0x9540868d4a9068fc3636d450b7a4e8a01c69ee81 granted SIGNER_ROLE to 0x1552a68057d962fce8045193ab63facef22c2be9 at block 25,465,917; that account has no code and still holds the role. SIGNER_ROLE's admin role is DEFAULT_ADMIN_ROLE, which the owner holds, so the owner can grant the role to a new key and revoke the old one with grantRole and revokeRole. State at the block: phases 0, 1 and 2 are all off, the contract is not paused, totalSupply is 0 and the contract holds no ETH. The owner also holds OPERATOR_ROLE and can turn a phase on with setPhaseEnabled, so the signed path is dormant, not closed. Mint payments stay in the contract until the owner withdraws them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _validateSignature has none, only ECDSA recovery and hasRole (line 308).
- Ruled out: a fixed gas amount for the precompile: ECDSA calls the ecrecover built-in, which forwards all gas (ECDSA.sol line 152).
- Ruled out: a closed path: the phases are off at the block, but the owner holds OPERATOR_ROLE and setPhaseEnabled turns them on.
- Ruled out: a lock of funds or tokens: mintPublic takes no signature and ownerMint lets the operator mint to any address, so the signer migrating stops only the whitelist phases; nothing is minted and the contract holds no ETH.
- Ruled out: other signer-role holders: the first 2,000 blocks after deployment show one grant; later grants would not change the verdict.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
