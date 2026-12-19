---
id: nulinktoken-506a7cbb-signed-shortcut-lost
format: 2
title: NLK holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct delegate
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x506a7cbb75884c25a07bf46ec7853d499716c748'
  name: NuLinkToken
  code: verified
  code_url: https://etherscan.io/address/0x506a7cbb75884c25a07bf46ec7853d499716c748#code
  copies: 3
  family: 5c77a11b3e17dcbdcebc7ff5d16496d6
  upgradeable: 'no'
  admin: '0xafdb4af27cce6bf1a6d49630dd2de54f81c2195e'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Delegate NLK votes with a direct delegate call, not delegateBySig, once the holder's account takes real
  code.
evidence_level: source
checks:
- id: name
  source: '0x506a7cbb75884c25a07bf46ec7853d499716c748'
  file: contracts/NuLinkToken.sol
  line: 13
  has: contract NuLinkToken is DelegateERC20, Ownable {
  says: the verified contract is NuLinkToken
  for:
  - name
- id: recover
  source: '0x506a7cbb75884c25a07bf46ec7853d499716c748'
  file: contracts/util/DelegateERC20.sol
  line: 101
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x506a7cbb75884c25a07bf46ec7853d499716c748'
  file: contracts/util/DelegateERC20.sol
  line: 102
  has: 'require(signatory != address(0), "Token::delegateBySig: invalid signature");'
  says: a recovery that returns nothing is refused
  for:
  - evidence-1
  - what
- id: sig-delegate
  source: '0x506a7cbb75884c25a07bf46ec7853d499716c748'
  file: contracts/util/DelegateERC20.sol
  line: 105
  has: return _delegate(signatory, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - what
- id: delegate-body
  source: '0x506a7cbb75884c25a07bf46ec7853d499716c748'
  file: contracts/util/DelegateERC20.sol
  lines:
  - 52
  - 53
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-fn
  selector: '0x506a7cbb75884c25a07bf46ec7853d499716c748'
  fn: delegate(address)
  says: the runtime code has the direct delegate function
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x506a7cbb75884c25a07bf46ec7853d499716c748'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x506a7cbb75884c25a07bf46ec7853d499716c748'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x506a7cbb75884c25a07bf46ec7853d499716c748'
  fn: symbol()(string)
  is: NLK
  says: the token's symbol is NLK
  for:
  - what
- id: supply
  call: '0x506a7cbb75884c25a07bf46ec7853d499716c748'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is 1,000,000,000 NLK
  for:
  - evidence-3
  - what
  - whose
- id: owner
  call: '0x506a7cbb75884c25a07bf46ec7853d499716c748'
  fn: owner()(address)
  is: '0xAfDb4AF27CcE6BF1a6D49630DD2de54F81C2195e'
  says: the owner is 0xafdb…195e
  for:
  - evidence-3
  - what
  - whose
- id: owner-balance
  call: '0x506a7cbb75884c25a07bf46ec7853d499716c748'
  fn: balanceOf(address)(uint256)
  args:
  - '0xafdb4af27cce6bf1a6d49630dd2de54f81c2195e'
  is: '1000000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - evidence-3
  - what
  - whose
- id: owner-eoa
  code: '0xafdb4af27cce6bf1a6d49630dd2de54f81c2195e'
  is: empty
  says: the owner, who holds the supply, is an account without code at the block
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-506a7cbb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NuLinkToken: delegateBySig uses plain ecrecover and is live; direct delegate works; the owner
    holds the whole supply. PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NuLinkToken: delegateBySig uses plain ecrecover and is live; direct delegate works; owner holds the supply. Checks back each part. PQ-19 INFORMATIONAL."
  claims: "43990191e0256c1a8a59aa5e314649a035c8ce5ff90725b18df0796f5c4d9fdf"
related: []
---

## What happens

The NuLink token (NLK) lets a holder delegate votes by an ECDSA-signed delegateBySig or by a direct delegate call; the signed path is live, with no pause or guard. Its owner holds the whole supply. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x506a7cbb75884c25a07bf46ec7853d499716c748#code) recovers the signer with ecrecover and refuses a zero result; it never asks the signer's account.
- [delegate](https://etherscan.io/address/0x506a7cbb75884c25a07bf46ec7853d499716c748#code) sets the caller's own delegate without a signature.
- [The owner](https://etherscan.io/token/0x506a7cbb75884c25a07bf46ec7853d499716c748#balances) holds all 1,000,000,000 NLK of the supply.

## Reviewer notes

### Mechanism

delegateBySig (contracts/util/DelegateERC20.sol, lines 65-106) builds an EIP-712 digest, recovers the signatory with ecrecover (line 101), requires it to be non-zero (line 102), checks its nonce and the expiry, and calls _delegate(signatory, delegatee) (line 105). delegate (lines 52-53) does the same for msg.sender with no signature. No flag, pause or phase guards either path; the owner's Ownable powers (transferOwnership, renounceOwnership) touch neither. Under EIP-8151 the recovery returns nothing for an account with real code, so the zero check refuses its signature; an EIP-7702 delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature selector is in the runtime code, and delegateBySig has no such branch (lines 65-106).
- Ruled out: a second signed function: the contract does not inherit OpenZeppelin ERC20Permit or ERC20Votes (contract line 13: NuLinkToken is DelegateERC20, Ownable); delegateBySig is its only recovery.
- Ruled out: an unused address: totalSupply() is 1e27 base units at the block, all held by the owner 0xafdb4af27cce6bf1a6d49630dd2de54f81c2195e, an account with no code.
- Ruled out: a rated issue: the Solidity ecrecover builtin forwards the remaining gas to the precompile, and no party relies later on a delegation signature another has acted on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
