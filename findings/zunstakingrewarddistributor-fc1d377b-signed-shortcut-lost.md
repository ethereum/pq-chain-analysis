---
id: zunstakingrewarddistributor-fc1d377b-signed-shortcut-lost
format: 2
title: Signed delegations stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The direct delegate call is declared beside the signed one; the signed one recovers its signer with
  ECDSA.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc1d377b1bdd82731872cb9a7c823961d00f5c10'
  name: ZUNStakingRewardDistributor
  code: verified
  code_url: https://etherscan.io/address/0x36bae88cb53264662db66db6ac6c7830dbb9e8ea#code
  proxy_of: '0x36bae88cb53264662db66db6ac6c7830dbb9e8ea'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: proxy
  storage: '0xfc1d377b1bdd82731872cb9a7c823961d00f5c10'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000036bae88cb53264662db66db6ac6c7830dbb9e8ea'
  says: the EIP-1967 implementation slot of this address holds the implementation address
  for:
  - proxy_of
- id: name
  source: '0x36bae88cb53264662db66db6ac6c7830dbb9e8ea'
  file: ZUNStakingRewardDistributor.sol
  says: the implementation's contract declaration line
  has: contract ZUNStakingRewardDistributor is
  line: 12
  for:
  - name
- id: sig-head
  source: '0x36bae88cb53264662db66db6ac6c7830dbb9e8ea'
  file: VotesUpgradeable.sol
  says: the signed delegation function's header
  has: function delegateBySig(
  line: 165
  for:
  - what
- id: sig-whole
  source: '0x36bae88cb53264662db66db6ac6c7830dbb9e8ea'
  file: VotesUpgradeable.sol
  says: the whole signed function recovers the signer with ECDSA
  has: address signer = ECDSA.recover(
  lines:
  - 165
  - 184
  for:
  - evidence-1
  - justification
  - what
- id: sig-expiry
  source: '0x36bae88cb53264662db66db6ac6c7830dbb9e8ea'
  file: VotesUpgradeable.sol
  says: the signed function reverts when the block time is past the expiry argument
  has: if (block.timestamp > expiry) {
  line: 173
  for:
  - what
- id: sig-nonce
  source: '0x36bae88cb53264662db66db6ac6c7830dbb9e8ea'
  file: VotesUpgradeable.sol
  says: the signed function uses the signer's nonce
  has: _useCheckedNonce(signer, nonce);
  line: 182
  for:
  - what
- id: sig-act
  source: '0x36bae88cb53264662db66db6ac6c7830dbb9e8ea'
  file: VotesUpgradeable.sol
  says: the signed function delegates for the recovered signer
  has: _delegate(signer, delegatee);
  line: 183
  for:
  - evidence-1
  - what
- id: dir-head
  source: '0x36bae88cb53264662db66db6ac6c7830dbb9e8ea'
  file: VotesUpgradeable.sol
  says: the direct delegation function's header
  has: function delegate(address delegatee) public virtual {
  line: 157
  for:
  - evidence-2
  - justification
  - what
- id: dir-act
  source: '0x36bae88cb53264662db66db6ac6c7830dbb9e8ea'
  file: VotesUpgradeable.sol
  says: the direct function delegates for the caller's own account
  has: address account = _msgSender(); _delegate(account, delegatee);
  lines:
  - 158
  - 159
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x36bae88cb53264662db66db6ac6c7830dbb9e8ea'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's code does not contain the ERC-1271 selector
  for:
  - notes
- id: supply
  call: '0xfc1d377b1bdd82731872cb9a7c823961d00f5c10'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: nonce0
  call: '0xfc1d377b1bdd82731872cb9a7c823961d00f5c10'
  fn: nonces(address)(uint256)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 0
  says: a fresh throwaway signer's nonce reads 0
  for:
  - what
- id: sig-ok
  call: '0xfc1d377b1bdd82731872cb9a7c823961d00f5c10'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001cd989b668cd0cf61437c8fe46313c7fb32ea39fdaba5b4e6a8677a6a5cc094eb72693b46144ea608348f22cc71a86c768c7fc566ad13e9a41d22cc66a97c5a5f7'
  is: 0x
  says: a delegateBySig call with a throwaway key's valid signature, nonce 0 and a far expiry returns without reverting
  for:
  - what
- id: sig-bad-nonce
  call: '0xfc1d377b1bdd82731872cb9a7c823961d00f5c10'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001cd989b668cd0cf61437c8fe46313c7fb32ea39fdaba5b4e6a8677a6a5cc094eb72693b46144ea608348f22cc71a86c768c7fc566ad13e9a41d22cc66a97c5a5f7'
  reverts_with: '0x752d88c0'
  says: the same call with the nonce argument changed to 1 reverts with the wrong-nonce error
  for:
  - what
- id: perm-head
  source: '0x36bae88cb53264662db66db6ac6c7830dbb9e8ea'
  file: ERC20PermitUpgradeable.sol
  says: the permit function's header
  has: function permit(
  line: 49
  for:
  - notes
- id: perm-whole
  source: '0x36bae88cb53264662db66db6ac6c7830dbb9e8ea'
  file: ERC20PermitUpgradeable.sol
  says: the whole permit function recovers with ECDSA
  has: address signer = ECDSA.recover(hash, v, r, s);
  lines:
  - 49
  - 72
  for:
  - notes
- id: tf-revert
  source: '0x36bae88cb53264662db66db6ac6c7830dbb9e8ea'
  file: ZUNStakingRewardDistributor.sol
  says: transferFrom's body reverts
  has: revert NotTransferable();
  lines:
  - 214
  - 220
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xfc1d377b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The direct delegate call is declared beside the signed one; the signed one
    recovers its signer with ECDSA.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both halves backed: delegateBySig recovers with ECDSA (sig-whole, lines 165-184) and delegates for the signer (sig-act); direct delegate acts for the caller (dir-head, dir-act). Neither is overridden in the contract source (grep). Live state stated: valid signed call returns, wrong nonce reverts (sig-ok, sig-bad-nonce); no ERC-1271 selector."
  claims: "bf21d3712005eebefad8f1e1bbab5c0e839d59735277d9686b3da9e2a49b4c40"
related: []
---

## What happens

The signed delegation function recovers its signer with ECDSA and delegates that signer's votes. A holder can delegate by calling delegate directly. Total supply reads 0. A valid signed call with nonce 0 returns; nonce 1 reverts.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x36bae88cb53264662db66db6ac6c7830dbb9e8ea#code) recovers the signer with ECDSA, then delegates for it.
- [delegate](https://etherscan.io/address/0x36bae88cb53264662db66db6ac6c7830dbb9e8ea#code) delegates for the caller's own account.

## Reviewer notes

### Mechanism

sig-head and sig-whole: the signed function recovers the signer with ECDSA; sig-expiry and sig-nonce are its guards; sig-act delegates for that signer. dir-head and dir-act: the direct twin delegates for the caller. proxy: this address holds the implementation in its EIP-1967 slot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271 reads the implementation's code for the ERC-1271 selector: absent.
- Ruled out: perm-head and perm-whole: permit also recovers with ECDSA; tf-revert: transferFrom's body reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
