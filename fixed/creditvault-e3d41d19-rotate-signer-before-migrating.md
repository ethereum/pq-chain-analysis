---
id: creditvault-e3d41d19-rotate-signer-before-migrating
format: 2
title: Native CreditVault signer must be replaced before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signer 0x0b89...0a5e moves to real code; the vault's owner can set another signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3d41d19564922c9952f692c5dd0563030f5f2ef'
  name: CreditVault
  code: verified
  code_url: https://etherscan.io/address/0xe3d41d19564922c9952f692c5dd0563030f5f2ef#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9b9dc7c56e18cfda57d402ca7ded491b1544dc56'
value:
  usd: 6756809
  basis: held
activity: {}
impact: liveness
action: Install a new signer with setSigner before 0x0b89...0a5e moves its account to real code.
evidence_level: source
checks:
- id: rec1
  source: '0xe3d41d19564922c9952f692c5dd0563030f5f2ef'
  file: src/CreditVault.sol
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: settlement approvals must recover, by ECDSA, to signer
  lines:
  - 561
  - 563
  for:
  - evidence-1
  - justification
  - what
- id: rec2
  source: '0xe3d41d19564922c9952f692c5dd0563030f5f2ef'
  file: src/CreditVault.sol
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: collateral removals must recover to signer
  lines:
  - 585
  - 587
  for:
  - evidence-1
  - what
- id: rec3
  source: '0xe3d41d19564922c9952f692c5dd0563030f5f2ef'
  file: src/CreditVault.sol
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: liquidations must recover to signer
  lines:
  - 610
  - 612
  for:
  - evidence-1
  - what
- id: set
  source: '0xe3d41d19564922c9952f692c5dd0563030f5f2ef'
  file: src/CreditVault.sol
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer
  lines:
  - 459
  - 462
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sg
  call: '0xe3d41d19564922c9952f692c5dd0563030f5f2ef'
  fn: signer()(address)
  is: '0x0b89c5eb76b15a4b09b05b01c953e19dedf80a5e'
  says: the signer at the block
  for:
  - justification
  - what
- id: sgcode
  code: '0x0b89c5eb76b15a4b09b05b01c953e19dedf80a5e'
  is: empty
  says: the signer has no code
  for:
  - what
- id: own
  call: '0xe3d41d19564922c9952f692c5dd0563030f5f2ef'
  fn: owner()(address)
  is: '0x9b9dc7c56e18cfda57d402ca7ded491b1544dc56'
  says: the vault's owner
  for:
  - action
  - justification
- id: own2
  call: '0x9b9dc7c56e18cfda57d402ca7ded491b1544dc56'
  fn: owner()(address)
  is: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  says: the owner contract is itself owned by Native's Safe
  for:
  - action
- id: ownsel
  bytecode: '0x9b9dc7c56e18cfda57d402ca7ded491b1544dc56'
  has: 6c19e783
  says: the owner contract's code holds the setSigner(address) selector
  for:
  - action
- id: setsim
  call: '0xe3d41d19564922c9952f692c5dd0563030f5f2ef'
  fn: setSigner(address)()
  args:
  - '0x0b89c5eb76b15a4b09b05b01c953e19dedf80a5e'
  from: '0x9b9dc7c56e18cfda57d402ca7ded491b1544dc56'
  is: ''
  says: the owner contract can call setSigner
  for:
  - action
  - justification
- id: no1271
  bytecode: '0xe3d41d19564922c9952f692c5dd0563030f5f2ef'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: safethr
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner Safe needs 3 owner signatures
  for:
  - action
- id: safever
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterN1, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Native CreditVault signer must be replaced before taking real code. Native''s CreditVault pays
    settlements, collateral removals and liquidations only with an ECDSA approval from its signer, today 0x0b89...0a5e,
    an account with no code. If that account takes real code, all three stop until the signer is replaced (an EIP-7702
    delegation keeps working). Install a new signer with setSigner before 0x0b89...0a5e moves its account to real
    code. INFORMATIONAL PQ-17 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

Native's CreditVault pays settlements, collateral removals and liquidations only with an ECDSA approval from its signer, today 0x0b89...0a5e, an account with no code. If that account takes real code, all three stop until the signer is replaced (an EIP-7702 delegation keeps working).

## Evidence

- [CreditVault](https://etherscan.io/address/0xe3d41d19564922c9952f692c5dd0563030f5f2ef#code) requires ECDSA.recover to equal signer for settle, removeCollateral and liquidate; owner-only setSigner replaces it.

## Reviewer notes

### Mechanism

settle, removeCollateral and liquidate call _verifySettleSignature (561-563), _verifyRemoveCollateralSignature (585-587) and _verifyLiquidationSignature (610-612); each requires ECDSA.recover(digest, signature) == signer, with no ERC-1271 path. setSigner (459-462) is onlyOwner. The owner 0x9b9d...dc56 is a contract whose code holds the setSigner selector, whose own owner is Native's Safe 1.3.0 (3 signatures); a simulated setSigner from it succeeds. The signer 0x0b89...0a5e has no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the vault has no 0x1626ba7e selector.
- Ruled out: Locked funds: the owner can replace the signer by a call, so nothing locks unless the signer migrates first.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
