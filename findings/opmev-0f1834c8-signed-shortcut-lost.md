---
id: opmev-0f1834c8-signed-shortcut-lost
format: 2
title: OpMev token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f1834c84d63edf604363847ec420bf866391f08'
  name: OpMev
  code: verified
  code_url: https://etherscan.io/address/0x0f1834c84d63edf604363847ec420bf866391f08#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-check
  source: '0x0f1834c84d63edf604363847ec420bf866391f08'
  file: lib/superopevm/contracts/token/ERC20/extensions/ERC20PermitWithSignatureChecker.sol
  lines:
  - 46
  - 50
  has: 'require(SignatureChecker.isValidSignatureNow(owner, hash, v, r, s), "ERC20Permit: invalid signature");'
  says: permit sets the allowance only when the signature checks against the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0f1834c84d63edf604363847ec420bf866391f08'
  file: lib/superopevm/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 27
  - 28
  has: return (error == ECDSA.RecoverError.NoError && recovered == signer);
  says: the check is an ECDSA recovery compared with the owner, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0f1834c84d63edf604363847ec420bf866391f08'
  file: lib/superopevm/contracts/token/ERC20/ERC20.sol
  lines:
  - 52
  - 55
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0f1834c84d63edf604363847ec420bf866391f08'
  has: 1626ba7e
  absent: true
  says: the runtime holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: name
  call: '0x0f1834c84d63edf604363847ec420bf866391f08'
  fn: name()(string)
  is: Op Mev
  says: the token's name is Op Mev
  for:
  - what
- id: symbol
  call: '0x0f1834c84d63edf604363847ec420bf866391f08'
  fn: symbol()(string)
  is: OV
  says: the token's symbol is OV
  for:
  - what
- id: supply
  call: '0x0f1834c84d63edf604363847ec420bf866391f08'
  fn: totalSupply()(uint256)
  is: '33333333000000000000000000'
  says: 33,333,333 OV exist
  for:
  - what
- id: mint-log
  logs: '0x0f1834c84d63edf604363847ec420bf866391f08'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 23420877
  to: 23420877
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000005f42de46c7d4ee7603c67d0050f8f5aa62e3df3d'
  count: 1
  has: 1b929b9a4d1cb514340000
  says: the whole supply was minted to 0x5f42...df3d at block 23,420,877
  for:
  - what
- id: deployer-balance
  call: '0x0f1834c84d63edf604363847ec420bf866391f08'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5f42de46c7d4ee7603c67d0050f8f5aa62e3df3d'
  is: '32690499591726989936413508'
  says: that account holds 32,690,499.59 OV, about 98% of the supply
  for:
  - what
- id: deployer-code
  code: '0x5f42de46c7d4ee7603c67d0050f8f5aa62e3df3d'
  is: empty
  says: the main holder's account has no code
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
- who: r-0f1834c8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpMev (OV) token 0x0f1834c8: permit checks the EIP-712 signature through a SignatureChecker library
    that only runs ECDSA recovery against the owner and has no ERC-1271 branch. If a holder''s account gets real
    code, ecrecover returns zero, the comparison fails, and permit reverts. Calling approve directly still sets
    the same allowance. No account can change this: the contract has no owner, no proxy and no upgrade or admin
    function. Permit is live at block 26438999 and has no pause switch. The contract holds $0 (no ETH, no priced
    tokens, own OV balance 0), so whose is null. The account that received the whole mint (0x5f42...df3d, at block
    23420877) holds about 98% of the 33,333,333 OV supply. Rated INFORMATIONAL, PQ-19 signed-shortcut-lost, confirmed:
    a notice to check before migrating. A refuter objected; the author corrected the card, and the refuter then
    agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source confirms live ECDSA-only permit beside direct approve (PQ-19); pinned checks confirm supply, mint and holder facts, and no duplicate is listed."
  claims: "6321ebea613a9aeafd3a527153a7999833fe42ff0927a7320d776f7f4d617010"
related: []
---

## What happens

OpMev (OV) is a token whose holders can approve a spender by calling approve or by an ECDSA-signed permit. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The account that received the whole mint holds about 98% of the supply.

## Evidence

- [permit](https://etherscan.io/address/0x0f1834c84d63edf604363847ec420bf866391f08#code) sets an allowance only when ecrecover returns the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitWithSignatureChecker, lines 24-51) builds the EIP-712 digest and calls SignatureChecker.isValidSignatureNow (lines 20-29), which recovers it through ECDSA.recover and tryRecover (lines 38-65) with a plain ecrecover over the digest wrapped in the eth_sign prefix, and returns true only when the recovered address equals owner. On a match permit bumps the owner's nonce and sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code, the comparison fails and permit reverts with 'ERC20Permit: invalid signature'. approve (ERC20, lines 52-55) sets the same allowance for the caller without a signature. The library has no ERC-1271 branch. The token has no owner, mint or upgrade function beyond the constructor's single mint to the deployer. At the block the total supply is 33,333,333 OV; 0x5f42…df3d, which received the whole mint at block 23,420,877, holds 32,690,499.59 OV, and its account has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: SignatureChecker compares the ecrecover result only (lines 20-29), and the runtime holds no isValidSignature selector.
- Ruled out: a rated issue: ecrecover gets all gas, and no party holds a signature that the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has no pause or switch; it accepts a valid signature whenever the deadline has not passed.
- Ruled out: an upgrade or admin path: the scaffold read no proxy slots and no owner; the source has no owner or upgrade function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
