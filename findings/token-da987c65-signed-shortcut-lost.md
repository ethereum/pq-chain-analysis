---
id: token-da987c65-signed-shortcut-lost
format: 2
title: SYNT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda987c655ebc38c801db64a8608bc1aa56cd9a31'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xda987c655ebc38c801db64a8608bc1aa56cd9a31#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 83
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xda987c655ebc38c801db64a8608bc1aa56cd9a31'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xda987c655ebc38c801db64a8608bc1aa56cd9a31'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-pause
  selector: '0xda987c655ebc38c801db64a8608bc1aa56cd9a31'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: permit-fn
  selector: '0xda987c655ebc38c801db64a8608bc1aa56cd9a31'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xda987c655ebc38c801db64a8608bc1aa56cd9a31'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xda987c655ebc38c801db64a8608bc1aa56cd9a31'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 44
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: deadline
  source: '0xda987c655ebc38c801db64a8608bc1aa56cd9a31'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 53
  has: if (block.timestamp > deadline) {
  says: permit refuses a signature past its own deadline
  for:
  - what
- id: nonce
  source: '0xda987c655ebc38c801db64a8608bc1aa56cd9a31'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 57
  has: _useNonce(owner)
  says: each permit consumes the owner's nonce
  for:
  - what
- id: recover
  source: '0xda987c655ebc38c801db64a8608bc1aa56cd9a31'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xda987c655ebc38c801db64a8608bc1aa56cd9a31'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xda987c655ebc38c801db64a8608bc1aa56cd9a31'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 134
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0xda987c655ebc38c801db64a8608bc1aa56cd9a31'
  fn: totalSupply()(uint256)
  is: '785482469537827442511660064'
  says: 'the token has holders: its supply at this address is not zero'
  for:
  - what
  - whose
- id: symbol
  call: '0xda987c655ebc38c801db64a8608bc1aa56cd9a31'
  fn: symbol()(string)
  is: SYNT
  says: the token's symbol is SYNT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-da987c65, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SYNT (Synternet Token): OpenZeppelin 5 ERC20Permit checks only the deadline, nonce and a plain ecrecover
    equal to the holder, with no ERC-1271 path and no pause; approve still works directly. Confirmed INFORMATIONAL
    PQ-19, live; users'' funds. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:44-62) recovers with ECDSA, no 1271 or pause, live with only deadline/nonce; approve (ERC20.sol:132) stays for holders"
  claims: "e6dba085693b9c3ac1577828de4a1a19648c36e9505399a29d862ca87857a12a"
related: []
---

## What happens

The SYNT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Permit is live: it has no pause, only a per-signature deadline and nonce. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xda987c655ebc38c801db64a8608bc1aa56cd9a31#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xda987c655ebc38c801db64a8608bc1aa56cd9a31#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Token (src/Token.sol) is OpenZeppelin 5 ERC20 with ERC20Permit, ERC20Burnable and AccessControlEnumerable, plus a capped mint for MINTER_ROLE. permit (ERC20Permit.sol, line 44) reverts past its deadline (line 53), consumes the owner's nonce (line 57), recovers the signer with ECDSA (line 61) and requires it to equal the owner (line 62) before setting the allowance. Nothing on this path calls the holder's account, and neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. approve (ERC20.sol, line 132) sets the caller's own allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a pause or switch on permit: the code has no paused() selector and the source of Token and ERC20Permit has no such guard; the only guards are the deadline and the owner's nonce, both per signature.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the code.
- Ruled out: another signed function: only permit calls ECDSA.recover; mint is gated by MINTER_ROLE (3 members at the block), not by a signature.
- Ruled out: an unused address: totalSupply() is 785,482,469,537,827,442,511,660,064 base units at the block.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ecrecover call, which forwards all gas; the dossier lists no replays for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
