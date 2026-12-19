---
id: reserveattester-b5f729b1-rotate-signer-before-migrating
format: 2
title: Reserve attester rejects its auditor once the auditor takes real code
status: confirmed
severity: INFORMATIONAL
justification: Attestations fail if the auditor moves its account to real code, and the owner can rotate the auditor
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5f729b1a51a004b7b98a3697c2382184c22c4e3'
  name: ReserveAttester
  code: verified
  code_url: https://etherscan.io/address/0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75#code
  proxy_of: '0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75'
  copies: 5
  family: 9b65ea406b632db93093f20f5b5e2f1a
  upgradeable: 'yes'
  admin: '0xb770444ae0d9828e8fd10749b09267a4c33cbc2d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Rotate the auditor key with setAuditor and acceptAuditor before the auditor moves its account to real code.
evidence_level: source
checks:
- id: impl
  call: '0xb5f729b1a51a004b7b98a3697c2382184c22c4e3'
  fn: implementation()(address)
  is: '0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75'
  says: the proxy delegates to the ReserveAttester implementation
  for:
  - what
- id: stored
  source: '0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75'
  file: usdi.sol
  line: 2497
  has: address public auditor;
  says: the trusted signer is one auditor address kept in storage
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75'
  file: usdi.sol
  line: 3092
  has: return ecrecover(_ethSignedHash, v, r, s);
  says: the contract recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75'
  file: usdi.sol
  line: 2883
  has: if (recovered == address(0) || recovered != auditor) revert InvalidSignature();
  says: attest reverts unless the recovered address is the stored auditor
  for:
  - evidence-1
  - justification
  - what
- id: match-boot
  source: '0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75'
  file: usdi.sol
  line: 2802
  has: if (recovered == address(0) || recovered != auditor) revert InvalidSignature();
  says: bootstrapAttestation uses the same comparison with the stored auditor
  for:
  - evidence-1
  - justification
  - what
- id: caller
  source: '0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75'
  file: usdi.sol
  line: 2844
  has: require(msg.sender == auditor || msg.sender == owner(), "Not authorized");
  says: only the auditor or the owner may submit an attestation
  for:
  - what
- id: rotate
  source: '0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75'
  file: usdi.sol
  line: 2656
  has: function setAuditor(address _auditor) external onlyOwner {
  says: the owner proposes a new auditor key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: accept
  source: '0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75'
  file: usdi.sol
  line: 2676
  has: function acceptAuditor() external onlyOwner {
  says: the owner accepts the proposed auditor key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-set
  source: '0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75'
  file: usdi.sol
  line: 2681
  has: auditor = pendingAuditor;
  says: acceptAuditor writes the proposed key into the auditor slot
  for:
  - action
  - evidence-2
  - what
- id: delay
  source: '0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75'
  file: usdi.sol
  line: 2529
  has: uint256 public constant SETTER_DELAY = 48 hours;
  says: the auditor rotation takes effect after a 48-hour delay
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb5f729b1a51a004b7b98a3697c2382184c22c4e3'
  fn: owner()(address)
  is: '0xb770444ae0d9828e8fd10749b09267a4c33cbc2d'
  says: the owner at the block is 0xb770444ae0d9828e8fd10749b09267a4c33cbc2d
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xb770444ae0d9828e8fd10749b09267a4c33cbc2d'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xb770444ae0d9828e8fd10749b09267a4c33cbc2d'
  is: 18
  says: the owner account has sent transactions
  for:
  - action
  - evidence-2
  - what
- id: auditor
  call: '0xb5f729b1a51a004b7b98a3697c2382184c22c4e3'
  fn: auditor()(address)
  is: '0x342a00004b0b5be851a94bfd3077bfb4344a8ebd'
  says: the stored auditor at the block is 0x342a00004b0b5be851a94bfd3077bfb4344a8ebd
  for:
  - what
- id: auditor-code
  code: '0x342a00004b0b5be851a94bfd3077bfb4344a8ebd'
  is: empty
  says: the auditor account holds no code at the block
  for:
  - what
- id: frozen
  call: '0xb5f729b1a51a004b7b98a3697c2382184c22c4e3'
  fn: attestationFrozen()(bool)
  is: false
  says: attestations are not frozen at the block
  for:
  - what
- id: nonce
  call: '0xb5f729b1a51a004b7b98a3697c2382184c22c4e3'
  fn: attestationNonce()(uint256)
  is: 0
  says: no attestation has been made yet
  for:
  - what
- id: last
  call: '0xb5f729b1a51a004b7b98a3697c2382184c22c4e3'
  fn: lastAttestation()(uint256)
  is: 0
  says: no attestation timestamp is set
  for:
  - what
- id: no-1271
  bytecode: '0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: upgrade-auth
  source: '0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75'
  file: usdi.sol
  line: 2651
  has: function _authorizeUpgrade(address newImplementation) internal override onlyUpgrader {}
  says: the implementation's upgrade authority is the upgrader role
  for:
  - notes
- id: upgrader
  call: '0xb5f729b1a51a004b7b98a3697c2382184c22c4e3'
  fn: upgrader()(address)
  is: '0xb770444ae0d9828e8fd10749b09267a4c33cbc2d'
  says: the upgrader at the block is the same account as the owner
  for:
  - notes
- id: op-reserve
  call: '0x4e2da0e5cbb959757f072a1c4c9fcce3bbe7a615'
  fn: reserveAttester()(address)
  is: '0xb5f729b1a51a004b7b98a3697c2382184c22c4e3'
  says: the Operator names this address as its reserve attester
  for:
  - evidence-3
  - what
- id: op-canmint
  source: '0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75'
  file: usdi.sol
  line: 4044
  has: if (!IReserveAttester(reserveAttester).canMint(req.amount)) revert ReservesNotBacked();
  says: the Operator checks this contract's canMint before fulfilling a mint
  for:
  - evidence-3
  - what
- id: op-token
  call: '0x4e2da0e5cbb959757f072a1c4c9fcce3bbe7a615'
  fn: token()(address)
  is: '0x49dd6a308c96b3ecc4e4fc4fab61d5c898a3d365'
  says: the Operator's token is 0x49dd6a308c96b3ecc4e4fc4fab61d5c898a3d365
  for:
  - evidence-3
  - what
- id: usdi-symbol
  call: '0x49dd6a308c96b3ecc4e4fc4fab61d5c898a3d365'
  fn: symbol()(string)
  is: USDi
  says: the token's symbol is USDi
  for:
  - evidence-3
  - what
- id: attester-token
  call: '0xb5f729b1a51a004b7b98a3697c2382184c22c4e3'
  fn: token()(address)
  is: '0x49dd6a308c96b3ecc4e4fc4fab61d5c898a3d365'
  says: this attester is wired to the USDi token
  for:
  - evidence-3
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
- who: r-b5f729b1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): attestations require an ECDSA signature from
    the stored auditor, which the owner can rotate with setAuditor/acceptAuditor after a 48-hour delay. At block
    26,438,999 the auditor account has no code, no attestation exists yet, owner and upgrader are the same live
    EOA, and this proxy is the USDi Operator''s active reserve attester. Fix: replace the auditor before that account
    takes real code. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: attest recovers with ecrecover and requires auditor; setAuditor/acceptAuditor onlyOwner with 48h delay; owner live EOA, auditor code-less, no ERC-1271, Operator names this reserve attester"
  claims: "b20cfcf613a34496155c1108b936d0a1bfdf600f2c22a8deadf3cd501887a826"
related: []
---

## What happens

ReserveAttester accepts ECDSA signatures from its stored auditor. Its attestation path is live; no attestation exists yet, and the USDi Operator checks canMint before minting. If the auditor takes real code, attestations fail until the owner rotates the key; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0xd9f9d3a042e65bb01b0e6fa8390e05415d100d75#code) recovers attestation signatures with ecrecover, compares the result with the stored auditor, and never asks that account.
- The [owner](https://etherscan.io/address/0xB770444AE0D9828E8Fd10749B09267A4c33CbC2d) can replace the auditor with setAuditor and acceptAuditor after a 48-hour delay.
- The [Operator](https://etherscan.io/address/0x4e2dA0e5Cbb959757f072A1C4c9fCCe3BBe7a615) names this address as its reserve attester and calls canMint before fulfilling a mint.

## Reviewer notes

### Mechanism

ReserveAttester runs behind the ERC-1967 proxy 0xb5f7… (implementation 0xd9f9…). It keeps one auditor address in storage (usdi.sol line 2497). attest() requires msg.sender to be the auditor or the owner (line 2844), hashes the attestation fields and calls recover(), which uses ecrecover (lines 3082-3092); it reverts InvalidSignature unless the recovered address equals auditor (line 2883). bootstrapAttestation(), callable by the owner while attestationNonce is 0, uses the same comparison (line 2802). The owner replaces the auditor in two steps: setAuditor() proposes a new address (line 2656) and acceptAuditor() installs it after SETTER_DELAY = 48 hours (lines 2529, 2676-2681). At block 26,438,999: owner and upgrader are the same EOA 0xB770… (no code, nonce 18), auditor is the EOA 0x342A… (no code, nonce 0), pendingAuditor is zero, attestationFrozen is false, attestationNonce and lastAttestation are 0. The signed path is live: no freeze blocks attest() and either key can submit a valid signature now, though no attestation has been made yet. This proxy is the reserve attester of the USDi Operator 0x4e2d…, which calls canMint() before fulfilling a mint (line 4044). Under EIP-8151 ecrecover returns nothing for an account with real code, so an auditor that takes real code is refused until the owner rotates the key; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for the auditor: the source calls ecrecover directly and neither isValidSignature selector is in the code.
- Ruled out: a key that is unset or a contract: auditor() returns 0x342a00004b0b5be851a94bfd3077bfb4344a8ebd and that account has no code at the block.
- Ruled out: a closed path: attestationFrozen is false, attestationNonce and lastAttestation are 0, and owner() and auditor() are accounts with no code, so both attestation functions are open.
- Ruled out: a direct path for the same act without a signature: both attestation functions require recovered == auditor (lines 2883, 2802); the owner can only relay an auditor-signed message.
- Ruled out: a signature another party already held and acted on: the auditor signs for a submission made in the same call, so this is a notice, not a later re-check.
- Ruled out: something failing with nobody migrating: no fixed gas amount and no replay is in the dossier, and ecrecover is called with all gas.
- Ruled out: the upgrade path: _authorizeUpgrade is onlyUpgrader (line 2651) and upgrader() is the same EOA as the owner; an upgrade is a second way to replace the check.
- Ruled out: other copies: the header counts 5 addresses running this proxy code; this address is the active reserve attester of the USDi Operator, and other copies are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
