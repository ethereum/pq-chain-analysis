---
id: honeytoken-3996684b-signed-shortcut-lost
format: 2
title: HONEY holders whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Signed delegation fails once a holder's account takes real code; delegate() still works for that
  holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3996684ba2b572241a1b878d4aa81ef108264da4'
  name: HoneyToken
  code: verified
  code_url: https://etherscan.io/address/0x3996684ba2b572241a1b878d4aa81ef108264da4#code
  copies: 2
  family: 1595b92dce58aa170e91d0e04df7b996
  upgradeable: 'no'
  admin: '0x8d4e43912b31f09091966e12a11f1fb612667deb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call delegate() from their own address once their accounts take real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x3996684ba2b572241a1b878d4aa81ef108264da4'
  file: /Users/thanh/fork-sushiswap/contracts/HoneyToken.sol
  line: 117
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: signatory
  source: '0x3996684ba2b572241a1b878d4aa81ef108264da4'
  file: /Users/thanh/fork-sushiswap/contracts/HoneyToken.sol
  line: 121
  has: return _delegate(signatory, delegatee);
  says: the recovered signer's votes go to the chosen delegate
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x3996684ba2b572241a1b878d4aa81ef108264da4'
  file: /Users/thanh/fork-sushiswap/contracts/HoneyToken.sol
  lines:
  - 68
  - 70
  has: return _delegate(msg.sender, delegatee);
  says: delegate() lets the caller pick a delegate with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x3996684ba2b572241a1b878d4aa81ef108264da4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token never asks a signer contract through ERC-1271
  for:
  - what
- id: supply
  call: '0x3996684ba2b572241a1b878d4aa81ef108264da4'
  fn: totalSupply()(uint256)
  is: 0
  says: no HONEY exists at the block
  for:
  - evidence-2
  - what
- id: minter
  call: '0x8d4e43912b31f09091966e12a11f1fb612667deb'
  fn: honey()(address)
  is: '0x3996684ba2b572241a1b878d4aa81ef108264da4'
  says: the token's owner is a staking contract that mints this token
  for:
  - evidence-2
  - what
- id: pools
  call: '0x8d4e43912b31f09091966e12a11f1fb612667deb'
  fn: poolLength()(uint256)
  is: 0
  says: the staking contract has no pools at the block
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0x3996684ba2b572241a1b878d4aa81ef108264da4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: mint-owner
  source: '0x3996684ba2b572241a1b878d4aa81ef108264da4'
  file: /Users/thanh/fork-sushiswap/contracts/HoneyToken.sol
  line: 11
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: mint is owner-only
  for:
  - notes
- id: mint-reverts
  call: '0x3996684ba2b572241a1b878d4aa81ef108264da4'
  fn: mint(address,uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: a mint by another caller reverts at the block
  for:
  - notes
- id: token-owner
  call: '0x3996684ba2b572241a1b878d4aa81ef108264da4'
  fn: owner()(address)
  is: '0x8d4e43912b31f09091966e12a11f1fb612667deb'
  says: the token's owner is the staking contract 0x8d4e4391
  for:
  - evidence-2
  - what
- id: staking-owner
  call: '0x8d4e43912b31f09091966e12a11f1fb612667deb'
  fn: owner()(address)
  is: '0x7d54d5e7e0ba14193696e0d96af8237f2ea6b2b3'
  says: the staking contract's owner is 0x7d54d5e7
  for:
  - notes
- id: add-by-owner
  call: '0x8d4e43912b31f09091966e12a11f1fb612667deb'
  data: '0x1eaaa04500000000000000000000000000000000000000000000000000000000000000640000000000000000000000003996684ba2b572241a1b878d4aa81ef108264da40000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7d54d5e7e0ba14193696e0d96af8237f2ea6b2b3'
  is: 0x
  says: the staking contract's owner can add a pool at the block
  for:
  - notes
- id: add-reverts
  call: '0x8d4e43912b31f09091966e12a11f1fb612667deb'
  fn: add(uint256,address,bool)
  args:
  - '100'
  - '0x3996684ba2b572241a1b878d4aa81ef108264da4'
  - false
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller cannot add a pool
  for:
  - notes
- id: no-permit
  selector: '0x3996684ba2b572241a1b878d4aa81ef108264da4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the token has no ERC-2612 permit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3996684b1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled again after the card check rejected it as unproven: the reader had the flagged sentences
    backed by new checks (attempted calls that revert, storage, selector and source reads at block 26438999) or
    dropped them; the finding, pattern and rating are unchanged. The earlier settle note still describes the contract.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig delegates for the ecrecover signer (HoneyToken.sol:117, 121), delegate() for the caller (68-70); supply 0 and no pools at the block, the staking owner can add one"
  claims: "b0979619c49411f75e38448d40d99f0b49d623c66b80349ff2f6f19b8ce25308"
related: []
---

## What happens

HONEY lets a holder pick a voting delegate by a direct delegate() call or with delegateBySig, which recovers an ECDSA signature. A holder whose account takes real code loses the signed way; delegate() and an EIP-7702 delegation keep working. No HONEY exists yet and its minter has no pools.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x3996684ba2b572241a1b878d4aa81ef108264da4#code) recovers the signer with ecrecover and sets that signer's delegate; delegate() does the same for the caller.
- [totalSupply](https://etherscan.io/address/0x3996684ba2b572241a1b878d4aa81ef108264da4#readContract) is 0; its owner, the staking contract, has no pools yet.

## Reviewer notes

### Mechanism

delegateBySig (HoneyToken.sol lines 81-122) builds an EIP-712 digest, recovers the signatory with ecrecover (line 117), requires it non-zero, matches the nonce and expiry, and calls _delegate(signatory, delegatee) (line 121). delegate() (lines 68-70) calls _delegate(msg.sender, delegatee) with no signature. The code holds no permit selector and no ERC-1271 path. Under EIP-8151 a holder whose account has real code recovers nothing, so its signed delegation reverts; its direct call still works. mint (line 11) is onlyOwner, and a mint by another caller reverts at the block; the owner is the staking contract 0x8d4e4391, whose honey() is this token and whose poolLength() is 0 at the block, so no HONEY exists yet; that contract's owner 0x7d54d5e7 can add a pool (a simulated add from it succeeds, from another caller it reverts).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the code has no isValidSignature selector.
- Ruled out: a proxy or implementation: the EIP-1967 implementation slot is empty and the address runs its own token state.
- Ruled out: other copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
