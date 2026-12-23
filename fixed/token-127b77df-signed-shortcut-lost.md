---
id: token-127b77df-signed-shortcut-lost
format: 2
title: Token permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost for such a holder; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x127b77df02744930b4bfdc342c6cac289478a75b'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x127b77df02744930b4bfdc342c6cac289478a75b#code
  copies: 2
  family: bc7217ee5f0316dadbb224cadcb3a7d6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve directly, not by permit, before moving their account to real code.
evidence_level: source
checks:
- id: permit
  source: '0x127b77df02744930b4bfdc342c6cac289478a75b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and compares it with the owner on the next line
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x127b77df02744930b4bfdc342c6cac289478a75b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 141
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - justification
  - what
- id: supply-before
  call: '0x127b77df02744930b4bfdc342c6cac289478a75b'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  at: 24000000
  says: the supply was 0 at block 24,000,000
  for:
  - what
- id: supply
  call: '0x127b77df02744930b4bfdc342c6cac289478a75b'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: the supply is still 0 at the block
  for:
  - what
- id: minter
  call: '0x127b77df02744930b4bfdc342c6cac289478a75b'
  fn: minter()(address)
  args: []
  is: '0x1CEF885843595e96aFaF7EE8e3D85881B1a446c6'
  says: the minter is 0x1CEF885843595e96aFaF7EE8e3D85881B1a446c6
  for:
  - what
- id: minter-plain
  code: '0x1cef885843595e96afaf7ee8e3d85881b1a446c6'
  is: empty
  says: the minter has no code, so it is a plain account
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-127b77df, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: re-rated
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the signer with ECDSAUpgradeable.recover and requires signer == owner (draft-ERC20PermitUpgradeable.sol:71-72); approve (ERC20Upgradeable.sol:141) is the direct path; minter set by initialize."
  claims: "02ec2f5992ee3365a68e2ae6c81dcdce32c7c4d9cd4a6a536f87952ad11a1b83"
related: []
---

## What happens

This OpenZeppelin ERC-20 sets allowances through permit, which recovers the owner's signature with ECDSA. A holder whose account takes real code loses permit; approve still works. This address has no supply, and its minter, a plain account, could still mint.

## Evidence

- [permit](https://etherscan.io/address/0x127b77df02744930b4bfdc342c6cac289478a75b#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

permit (draft-ERC20PermitUpgradeable.sol, lines 56-74) recovers the signer with ECDSAUpgradeable.recover and requires it to equal the owner, then sets the allowance. approve (ERC20Upgradeable.sol, line 141) sets it for the caller without a signature. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner. The address is the implementation of the proxy 0x6917037f8944201b2648198a89906edf863b9517 (its own row); it was initialized between blocks 24,000,000 and 26,438,999, and the dossier shows no call to it in 90 days.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 56-74).
- Ruled out: a holder lock: approve and transfer need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
