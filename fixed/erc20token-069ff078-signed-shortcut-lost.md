---
id: erc20token-069ff078-signed-shortcut-lost
format: 2
title: AfterICO token holders whose accounts take real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Signed transfers stop for a holder whose account takes real code; direct transfers stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x069ff078d554ede73e76f2399f459c9ae5c6186d'
  name: ERC20Token
  code: verified
  code_url: https://etherscan.io/address/0x069ff078d554ede73e76f2399f459c9ae5c6186d#code
  copies: 32
  family: 592b71e05a12234159e71137d9fa23d4
  upgradeable: 'no'
  admin: '0x335fcd9f562590eb4710916d93066df704162250'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move tokens with a direct transfer from the holder's own account once that account takes real code.
evidence_level: source
checks:
- id: signed
  source: '0x069ff078d554ede73e76f2399f459c9ae5c6186d'
  file: ERC20Token.sol
  line: 337
  has: address src = ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash),v,r,s);
  says: transferByThirdParty takes the sender from an ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: debit
  source: '0x069ff078d554ede73e76f2399f459c9ae5c6186d'
  file: ERC20Token.sol
  lines:
  - 343
  - 344
  has: balanceOf[src] = balanceOf[src].sub(amount);
  says: the recovered sender's tokens are moved
  for:
  - evidence-1
  - what
- id: direct
  source: '0x069ff078d554ede73e76f2399f459c9ae5c6186d'
  file: ERC20Token.sol
  lines:
  - 108
  - 115
  has: balanceOf[msg.sender] -= _value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transferable
  call: '0x069ff078d554ede73e76f2399f459c9ae5c6186d'
  fn: isTokenTransferable()(bool)
  args: []
  is: true
  says: direct transfers are switched on at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x069ff078d554ede73e76f2399f459c9ae5c6186d'
  fn: owner()(address)
  args: []
  is: '0x335fcd9f562590eb4710916d93066df704162250'
  says: the owner of the token
  for:
  - evidence-3
  - what
  - whose
- id: owner-bal
  call: '0x069ff078d554ede73e76f2399f459c9ae5c6186d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x335fcd9f562590eb4710916d93066df704162250'
  is: '21000000000000000000000000'
  says: the owner holds 21,000,000 AICO
  for:
  - evidence-3
  - what
  - whose
- id: supply
  call: '0x069ff078d554ede73e76f2399f459c9ae5c6186d'
  fn: totalSupply()(uint256)
  args: []
  is: '21000000000000000000000000'
  says: the whole supply is 21,000,000 AICO
  for:
  - evidence-3
  - what
  - whose
- id: owner-nonce
  nonce: '0x335fcd9f562590eb4710916d93066df704162250'
  is: 0
  says: the owner key has never sent a transaction
  for:
  - evidence-3
- id: zero-bal
  call: '0x069ff078d554ede73e76f2399f459c9ae5c6186d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: the zero address holds no tokens
  for:
  - notes
- id: freeze
  source: '0x069ff078d554ede73e76f2399f459c9ae5c6186d'
  file: ERC20Token.sol
  lines:
  - 276
  - 281
  has: isTokenTransferable = false;
  says: only the owner's initializeCrowdsale can switch direct transfers off
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-069ff078, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AfterICO (AICO) token: transferByThirdParty gets the sender from ecrecover alone (line 337),
    no ERC-1271 path; direct transfer works and transfers are on at the block. A migration notice: re-rated from
    the study''s LOW to INFORMATIONAL (PQ-19). whose operator: the owner holds the whole 21,000,000 supply. Refuter
    agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "08bb5080c2181bba272282387d80ffb18d5af4777deb97cf1305defc934975ef"
related: []
---

## What happens

The AfterICO token lets a holder move tokens by a direct transfer or by an ECDSA-signed transfer that anyone can submit. A holder whose account takes real code loses the signed transfer and keeps the direct one; an EIP-7702 delegation keeps working. The owner holds the whole supply.

## Evidence

- [transferByThirdParty](https://etherscan.io/address/0x069ff078d554ede73e76f2399f459c9ae5c6186d#code) recovers the sender with ECDSA and moves that sender's tokens; it never asks the account itself.
- [transfer](https://etherscan.io/address/0x069ff078d554ede73e76f2399f459c9ae5c6186d#code) moves the caller's own tokens without a signature, and transfers are switched on.
- The [owner](https://etherscan.io/address/0x335fcd9f562590eb4710916d93066df704162250) holds all 21,000,000 AICO and has never sent a transaction.

## Reviewer notes

### Mechanism

transferByThirdParty (lines 332-351) hashes (this, nonce, where, amount) with sha256, recovers src with ecrecover over the eth_sign prefix, requires the next nonce of src and its balance, and moves src's tokens to where. No ERC-1271 path. Under EIP-8151 a src with real code recovers nothing, so its signed transfers fail; transfer (lines 108-115) still moves the caller's own tokens while isTokenTransferable is true. The ecrecover call forwards all remaining gas (GAS CALL), so no fixed gas amount breaks. The owner 0x335f...2250 holds the whole supply of 21,000,000 AICO, has no code and nonce 0, so no token has ever left it.

### Checks

- Header facts: this address alone, at block 26,438,999; 32 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards GAS, nothing breaks with nobody migrating.
- Ruled out: a freeze of direct transfers: only initializeCrowdsale (owner only, line 280) sets isTokenTransferable to false, and at the block transfers are on and crowdsale is unset; if the owner froze them, transfer would wait for unfreezeTokens after the sale ends.
- Ruled out: transferFrom as another path: it needs an allowance set by the holder's own approve call, also a direct call.
- Ruled out: a recovery that returns zero: balanceOf(0) is 0 at the block, so a failed recovery cannot move tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
