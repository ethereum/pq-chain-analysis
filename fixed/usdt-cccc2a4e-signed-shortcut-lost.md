---
id: usdt-cccc2a4e-signed-shortcut-lost
format: 2
title: 'Token named USDT: permit and signed delegation stop for accounts with real code'
status: confirmed
severity: INFORMATIONAL
justification: Only the signed paths break, and only once a holder's account takes real code; the direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcccc2a4e083106041771371adab3043655dfa582'
  name: USDT
  code: verified
  code_url: https://etherscan.io/address/0xcccc2a4e083106041771371adab3043655dfa582#code
  copies: 3
  family: 01f50be026d87fdbcd2ff6748cac9ff0
  upgradeable: 'no'
  admin: '0xd442f66304f12d9e94d48e2abd8ef86e95eff743'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve and delegate from the holder account itself; permit and delegateBySig stop once that account
  takes real code.
evidence_level: source
checks:
- id: permit
  source: '0xcccc2a4e083106041771371adab3043655dfa582'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 62
  has: ECDSA.recover(hash, v, r, s); if (signer != owner)
  says: permit recovers the signature and requires the signer to equal the named owner
  for:
  - evidence-1
  - justification
  - what
- id: delegatesig
  source: '0xcccc2a4e083106041771371adab3043655dfa582'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 154
  - 159
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signature with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: delegated
  source: '0xcccc2a4e083106041771371adab3043655dfa582'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 160
  - 161
  has: _useCheckedNonce(signer, nonce); _delegate(signer, delegatee);
  says: delegateBySig consumes the signer's nonce and delegates the signer's votes
  for:
  - evidence-2
  - what
- id: ecrecover
  source: '0xcccc2a4e083106041771371adab3043655dfa582'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: both recoveries go through the ecrecover precompile call, which forwards all but a sixty-fourth of the gas
  for:
  - evidence-1
  - what
- id: approve
  source: '0xcccc2a4e083106041771371adab3043655dfa582'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0xcccc2a4e083106041771371adab3043655dfa582'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 135
  - 137
  has: address account = _msgSender(); _delegate(account, delegatee);
  says: delegate moves the caller's voting power directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: contract
  source: '0xcccc2a4e083106041771371adab3043655dfa582'
  file: contracts/udt.sol
  line: 11
  has: contract USDT is ERC20, Ownable, ERC20Permit, ERC20Votes, Pausable {
  says: the verified source is an OpenZeppelin-based ERC-20 with permit and votes
  for:
  - what
- id: mint
  source: '0xcccc2a4e083106041771371adab3043655dfa582'
  file: contracts/udt.sol
  line: 25
  has: _mint(msg.sender, 50_000_000 * 10 ** 6);
  says: the constructor minted the whole supply to the deployer
  for:
  - what
- id: decimals
  call: '0xcccc2a4e083106041771371adab3043655dfa582'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - what
- id: supply
  call: '0xcccc2a4e083106041771371adab3043655dfa582'
  fn: totalSupply()(uint256)
  is: 50000000000000
  says: the token's total supply at the block
  for:
  - what
- id: balance
  call: '0xcccc2a4e083106041771371adab3043655dfa582'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd442f66304f12d9e94d48e2abd8ef86e95eff743'
  is: 50000000000000
  says: the owner account holds the whole supply
  for:
  - what
- id: owner
  call: '0xcccc2a4e083106041771371adab3043655dfa582'
  fn: owner()(address)
  is: '0xd442f66304f12d9e94d48e2abd8ef86e95eff743'
  says: the token's owner account
  for:
  - what
- id: ownercode
  code: '0xd442f66304f12d9e94d48e2abd8ef86e95eff743'
  is: empty
  says: the owner account has no code, so the signed paths work for it today
  for:
  - what
- id: unpaused
  call: '0xcccc2a4e083106041771371adab3043655dfa582'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: tether
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint8)
  is: 6
  says: Tether's USDT, at its well-known address, has 6 decimals
  for:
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
- who: r-cccc2a4e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Named USDT in the study''s tables but is not Tether''s token: verified source is an OpenZeppelin-style
    ERC-20 (udt.sol, 18 decimals) with EIP-2612 permit and delegateBySig beside direct approve and delegate, no
    ERC-1271; the whole 5e13 raw-unit supply sits with owner EOA 0xd442f663 (no code, unpaused). PQ-19 migration
    notice, INFORMATIONAL, confirmed, no open questions; the row''s stale 90-day activity figure is left off the
    card as not re-runnable. Refuter agreed (18 checks).'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card is clear, complete and factually correct."
  claims: "e706b9793164116b3caf5ec21aa50de7cb32bd2b3d89a752bc37c7976ec3db8c"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the token is not Tether; permit and delegateBySig recover with the ecrecover precompile to the named holder; direct approve and delegate are signature-free; the whole supply sits at the owner EOA"
  claims: "e706b9793164116b3caf5ec21aa50de7cb32bd2b3d89a752bc37c7976ec3db8c"
related: []
---

## What happens

The token is not Tether's USDT; its whole supply sits with its owner account, which has no code. A holder can approve or delegate votes by ECDSA signature or by direct call; one whose account takes real code loses the signed paths (an EIP-7702 delegation still signs), and the direct calls work.

## Evidence

- [permit](https://etherscan.io/address/0xcccc2a4e083106041771371adab3043655dfa582#code) recovers the signature with the ecrecover precompile and requires the signer to equal the named owner; approve sets the allowance with no signature.
- [delegateBySig](https://etherscan.io/address/0xcccc2a4e083106041771371adab3043655dfa582#code) recovers the signature and delegates the recovered signer's votes; the direct delegate call needs no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol lines 42-65) recovers the signature with ECDSA (line 59), requires the signer to equal the permit's owner (lines 60-61), then sets the allowance. delegateBySig (Votes.sol lines 143-162) recovers the signature (lines 154-159), consumes the signer's nonce and delegates the signer's votes (lines 160-161). Both recoveries are the ecrecover precompile call (ECDSA.sol line 148), which forwards all but a sixty-fourth of the gas; neither path asks the signer's account, and no other function on the token recovers a signature. Under EIP-8151 the precompile returns nothing for an account that holds real code, so permit reverts on the signer comparison and delegateBySig reverts on the recovery, while approve (ERC20.sol lines 120-124), delegate (Votes.sol lines 135-138) and plain transfers keep working; an account holding an EIP-7702 delegation still recovers. The verified source (contracts/udt.sol) is an OpenZeppelin-based token, not Tether's USDT: its constructor minted 50,000,000 * 10 ** 6 raw units to the deployer (line 25), decimals() returns 18 where Tether's returns 6, and at block 26,438,999 the whole supply sits with the owner account 0xd442f66304f12d9e94d48e2abd8ef86e95eff743, which has no code, so the signed paths work today; the token is unpaused. The study's tables count 3 addresses in this code family; this card describes this address alone. The row's old data records no call in the 90 days before the block; not re-checked, and nothing rests on it.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders whose accounts have code: permit and delegateBySig only use the recovered signer, and the source has no isValidSignature call or code-size branch
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin, which forwards all but a sixty-fourth of the gas; no replay is on record for this address
- Ruled out: a signature another party already holds and the contract checks later: both paths check the signature in the same call that sets the allowance or delegates
- Ruled out: a closed path: the token is unpaused, and both functions are public with no gate beside the signature itself
- Ruled out: an unused implementation or retired copy: the token runs at its own address with its own supply; the study's tables count 3 addresses in the code family, and this card describes this address alone
- Ruled out: a stored key: nothing is stored to compare signatures against; the comparison is with the holder named in the call (permit) or the recovered signer itself (delegateBySig)

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
