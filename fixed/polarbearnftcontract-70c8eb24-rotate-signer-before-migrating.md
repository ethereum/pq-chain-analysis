---
id: polarbearnftcontract-70c8eb24-rotate-signer-before-migrating
format: 2
title: 'PolarBearNFTContract: replace a signer before its account moves to real code'
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70c8eb24c5a2a429c635886a433571ee70a93db3'
  name: PolarBearNFTContract
  code: verified
  code_url: https://etherscan.io/address/0x70c8eb24c5a2a429c635886a433571ee70a93db3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x513dd56aba23c2458751ba4da491d040fa143d65'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before a signer's account moves to real code, have the owner use setupVerifyRole to let another key sign.
evidence_level: source
checks:
- id: recover
  source: '0x70c8eb24c5a2a429c635886a433571ee70a93db3'
  file: contracts/PolarBearNFTContract.sol
  line: 109
  has: return hasRole(VERIFY_ROLE, ECDSA.recover(digest, signature));
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x70c8eb24c5a2a429c635886a433571ee70a93db3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x70c8eb24c5a2a429c635886a433571ee70a93db3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-admin-role
  call: '0x70c8eb24c5a2a429c635886a433571ee70a93db3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - "0x513dd56aba23c2458751ba4da491d040fa143d65"
  is: false
  says: the owner does not hold DEFAULT_ADMIN_ROLE, so grantRole is not its way in
  for:
  - notes
- id: grant-role-fails
  call: '0x70c8eb24c5a2a429c635886a433571ee70a93db3'
  fn: grantRole(bytes32,address)()
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - "0x1111111111111111111111111111111111111111"
  from: "0x513dd56aba23c2458751ba4da491d040fa143d65"
  reverts_with: is missing role
  says: grantRole reverts for the owner too, confirming it is not the way in
  for:
  - notes
- id: owner
  call: '0x70c8eb24c5a2a429c635886a433571ee70a93db3'
  fn: owner()(address)
  is: "0x513dd56aba23c2458751ba4da491d040fa143d65"
  says: the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: "0x513dd56aba23c2458751ba4da491d040fa143d65"
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: owner-nonce
  nonce: "0x513dd56aba23c2458751ba4da491d040fa143d65"
  is: 449
  says: and has sent transactions
  for:
  - notes
- id: setter
  source: '0x70c8eb24c5a2a429c635886a433571ee70a93db3'
  file: contracts/PolarBearNFTContract.sol
  line: 53
  has: function setupVerifyRole(address account) external onlyOwner {
  says: setupVerifyRole, for the owner only, grants the signing role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setup-owner
  call: '0x70c8eb24c5a2a429c635886a433571ee70a93db3'
  fn: setupVerifyRole(address)()
  args:
  - "0x1111111111111111111111111111111111111111"
  from: "0x513dd56aba23c2458751ba4da491d040fa143d65"
  is: "0x"
  says: it passes from the owner
  for:
  - action
  - evidence-2
  - notes
- id: setup-stranger
  call: '0x70c8eb24c5a2a429c635886a433571ee70a93db3'
  fn: setupVerifyRole(address)
  args:
  - "0x1111111111111111111111111111111111111111"
  from: "0x7777777777777777777777777777777777777713"
  reverts_with: "Ownable: caller is not the owner"
  says: and is refused to a stranger
  for:
  - evidence-2
  - notes
- id: signer-code
  code: '0x60f433b642b0f6da7838f981c1f2e3925c627467'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews: []
related: []
---

## What happens

PolarBearNFTContract checks an ECDSA signature in _verify and accepts only a holder of its signing role. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. The owner grants the role with setupVerifyRole.

## Evidence

- [_verify](https://etherscan.io/address/0x70c8eb24c5a2a429c635886a433571ee70a93db3#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [setupVerifyRole](https://etherscan.io/address/0x70c8eb24c5a2a429c635886a433571ee70a93db3#code), for the owner only, grants the role to another key.
- The address recovered in its latest signature check on record is [0x60f4…7467](https://etherscan.io/address/0x60f433b642b0f6da7838f981c1f2e3925c627467), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/PolarBearNFTContract.sol, line 106) recovers a signer on line 109 and tests it on line 109 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code but is AccessControl's own, gated by DEFAULT_ADMIN_ROLE, which the owner does not hold; setupVerifyRole (line 53), onlyOwner, is the real setter: it calls _grantRole(VERIFY_ROLE, account) directly. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: grantRole as the setter: the owner holds no admin role over it, so AccessControl's own grantRole reverts for it.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2022-11-08, recovering 0x60f4…7467; 1 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: grantRole is gated by definition, but this card names no admin candidate and the
  frontmatter's admin field (0x513dd56a) does not hold DEFAULT_ADMIN_ROLE (checked directly against the node);
  getRoleMemberCount is absent (not enumerable) and a wider log scan is out of reach here, so who can actually call
  grantRole is unread. Moved from fixed/ to triage/, still a candidate, pending that answer.
- 2026-12-29: skylenet's disagree on pr://6159: the real setter is setupVerifyRole (onlyOwner), not grantRole. It
  passes from the owner (no code, nonce 449) and is refused to a stranger. Stays in fixed/, action and setter
  rewritten; still a candidate for a fresh stamp since the claim changed.
