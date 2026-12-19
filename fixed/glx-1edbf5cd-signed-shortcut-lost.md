---
id: glx-1edbf5cd-signed-shortcut-lost
format: 2
title: GLX holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation shortcut is lost, and only by moving the account to real code; the direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  name: GLX
  code: verified
  code_url: https://etherscan.io/address/0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa8f7e6d63c30b5a244d2d8180f4f5d13aaf31e25'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call delegate directly, or use delegateBySig before moving to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  fn: symbol()(string)
  is: GLX
  says: the token's symbol is GLX
  for:
  - what
- id: bysig-fn
  selector: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the delegateBySig function
  for:
  - what
- id: bysig-recover
  source: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  file: GLX.sol
  line: 210
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with the ECDSA precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-zero
  source: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  file: GLX.sol
  line: 211
  has: 'require(signatory != address(0), "GLX::delegateBySig: invalid signature");'
  says: a recovery that returns no address makes delegateBySig revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  file: GLX.sol
  line: 214
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-1
  - what
- id: bysig-revert-call
  call: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 9999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'GLX::delegateBySig: invalid signature'
  says: a signature that recovers no address is refused
  for:
  - notes
- id: delegate-fn
  selector: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  fn: delegate(address)
  says: the code has a direct delegate function
  for:
  - action
  - what
- id: delegate-body
  source: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  file: GLX.sol
  lines:
  - 193
  - 194
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-impl
  source: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  file: GLX.sol
  lines:
  - 283
  - 286
  has: delegates[delegator] = delegatee;
  says: both paths set the delegator's delegate in the same function
  for:
  - evidence-2
  - justification
  - what
- id: delegate-call
  call: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: delegate succeeds for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: total-supply
  call: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens have been minted at this address
  for:
  - evidence-3
  - what
- id: minter
  call: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  fn: minter()(address)
  is: '0xa8f7e6d63c30b5a244d2d8180f4f5d13aaf31e25'
  says: the minter is 0xa8f7...1e25
  for:
  - evidence-3
  - what
- id: minter-code
  code: '0xa8f7e6d63c30b5a244d2d8180f4f5d13aaf31e25'
  is: empty
  says: the minter account has no code
  for:
  - evidence-3
  - what
- id: minter-nonce
  nonce: '0xa8f7e6d63c30b5a244d2d8180f4f5d13aaf31e25'
  is: 54
  says: the minter account has sent 54 transactions
  for:
  - evidence-3
  - what
- id: mint-fn
  source: '0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9'
  file: GLX.sol
  line: 394
  has: function mint(address toAccount, uint256 amount) external minterOnly {
  says: the minter can mint tokens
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
  pattern: PQ-19
reviews:
- who: r-1edbf5cd, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GLX at 0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9: delegateBySig recovers the signer with ecrecover
    and reverts on a zero recovery; delegate calls _delegate(msg.sender, delegatee) directly. LOW -> INFORMATIONAL
    PQ-19, liveness: a holder whose account takes real code loses only the signed delegation; direct delegate still
    works. totalSupply is 0 at block 26,438,999; admin, minter and stakeModifier are the EOA 0xa8f7...1e25 (nonce
    54), so the minter can mint. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: GLX delegateBySig recovers the signer with ecrecover and rejects zero (line 211), while delegate delegates msg.sender directly (193-194); totalSupply is 0 and the minter EOA can mint; the PQ-19 notice holds."
  claims: "7ee26671539a65baea39a841aa4382c466941296e03f79d9d44860f3d8fb2c13"
related: []
---

## What happens

GLX lets a holder delegate votes by an ECDSA signature in delegateBySig, or by calling delegate directly. A holder whose account takes real code loses delegateBySig; the direct call still works, and an EIP-7702 delegation keeps working. No tokens are minted yet; the minter can mint.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9#code) recovers the signer with ECDSA, refuses a zero address, and delegates that signer's votes; it never asks the signer's account.
- [delegate](https://etherscan.io/address/0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9#code) sets the caller's own delegate without a signature.
- [GLX](https://etherscan.io/address/0x1edbf5cd44fa39585ad03b1881c2f56fd67a83f9#code) has a total supply of 0 at this block; its minter is a live account that can mint.

## Reviewer notes

### Mechanism

delegateBySig (GLX.sol, lines 206-215) builds the EIP-712 digest and recovers the signer with ecrecover (line 210); it requires a non-zero address (line 211), the signer's next nonce (line 212) and an unexpired deadline (line 213), then calls _delegate(signatory, delegatee) (line 214). delegate (lines 193-194) calls _delegate(msg.sender, delegatee). _delegate (lines 283-291) sets delegates[delegator] = delegatee and moves the delegator's voting power. Nothing in the code calls the signer's account: neither ERC-1271 selector is present. Under EIP-8151 ecrecover returns no address for an account with real code, so delegateBySig reverts at line 211 for such a signer; an EIP-7702 delegation still recovers, and the direct delegate call works for any caller. At the block totalSupply is 0, and the minter (0xa8f7...1e25, an account with no code and nonce 54) can mint through mint (line 394).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for signers with code: delegateBySig calls ecrecover directly, and neither isValidSignature selector is in the code.
- Ruled out: another signed function left out of this card: the source has one ecrecover call, in delegateBySig, and no permit.
- Ruled out: a different direct path: delegate calls the same _delegate as delegateBySig and sets the caller's own delegate.
- Ruled out: a fixed gas amount on the recovery: delegateBySig uses Solidity's ecrecover built-in, which forwards all gas; this is not a gas-limit issue.
- Ruled out: a real transaction or replay: the dossier has no scan or replay leads for this row, so none is cited; evidence is the verified source.
- Ruled out: an unused contract: total supply is 0 and the row records no transaction in 90 days, but the contract is deployed with a live minter that can mint, so the row is not set aside.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
