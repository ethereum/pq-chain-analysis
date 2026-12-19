---
id: mone-12169525-signed-shortcut-lost
format: 2
title: Mone holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve and delegate
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  name: Mone
  code: verified
  code_url: https://etherscan.io/address/0x1216952561bdcdeef701f3b1260a4d777e416121#code
  copies: 3
  family: 69ba12b114173f2510fae326e90c039a
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Use approve and delegate by direct call for any holder account that takes real code; permit and delegateBySig
  refuse it.
evidence_level: source
checks:
- id: name
  call: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  fn: name()(string)
  args: []
  is: Mone
  says: the token's name is Mone
  for:
  - what
- id: symbol
  call: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  fn: symbol()(string)
  args: []
  is: MONE
  says: the token's symbol is MONE
  for:
  - what
- id: mint-src
  source: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  file: contracts/Mone.sol
  lines:
  - 14
  - 16
  has: _mint(initRecipient, 999_999_999 ether);
  says: the constructor mints the whole supply of 999,999,999 MONE to one recipient named at creation
  for:
  - whose
- id: permit-recover
  source: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-eq
  source: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 64
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the named holder, then sets the allowance
  for:
  - evidence-1
  - what
- id: dbs-recover
  source: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 154
  - 161
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA, consumes its nonce and delegates the signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is mapped to InvalidSignature, which recover turns into the ECDSAInvalidSignature revert
  for:
  - notes
- id: approve-src
  source: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - justification
  - what
- id: delegate-src
  source: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 135
  - 138
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - justification
  - what
- id: recover-gas
  bytecode: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  has: 600060018888888860405160008152602001604052604051611df594939291906135f5565b6020604051602081039080840390855afa
  says: the recovery calls the precompile at address 1 with all remaining gas (GAS before STATICCALL)
  for:
  - notes
- id: no1271-sel
  bytecode: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-owner
  selector: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  fn: owner()
  absent: true
  says: the token has no owner function
  for:
  - notes
- id: permit-ok
  call: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  data: '0xd505accf0000000000000000000000007a0899fffa79f0c9be5dbbad447ff1b4cd2463e8000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c436a4144207f13201df3271354aeeddaa6625e7d8a31427fce4973040c4118f0024e25bdaa845946dd1a8190edea4d8a8d0c0cb420ed3dfa30410320c5918bda'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is live'
  for:
  - evidence-2
- id: dbs-ok
  call: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001bb562e7d62adba81b00cc8e1a74425a5f6c52c162e98406028ae88ee18d6e6d5743ccc64c168da5ea36a54d607a1ae53818e86e9ac3fbdea6785de43a7533396a'
  is: 0x
  says: 'a delegation signed by the same fresh key is accepted at the block: signed delegation is live'
  for:
  - evidence-2
- id: no1271
  call: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c436a4144207f13201df3271354aeeddaa6625e7d8a31427fce4973040c4118f0024e25bdaa845946dd1a8190edea4d8a8d0c0cb420ed3dfa30410320c5918bda'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46000000000000000000000000f825f1150446633935d19bf2fba90eb126e323ef000000000000000000000000000000000000000000000000000000000000beef'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    it'
  for:
  - action
  - evidence-2
  - what
- id: approve-direct
  call: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x0d8f1b49a8f095cd5e0331079081ef2848929490'
  is: true
  says: the holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: delegate-direct
  call: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0d8f1b49a8f095cd5e0331079081ef2848929490'
  is: 0x
  says: the holder can delegate its votes by a direct call to delegate(address)
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  fn: totalSupply()(uint256)
  args: []
  is: '999999999000000000000000000'
  says: the supply is 999,999,999 MONE
  for:
  - evidence-3
  - what
  - whose
- id: bal-holder
  call: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d8f1b49a8f095cd5e0331079081ef2848929490'
  is: '999999999000000000000000000'
  says: 0x0d8f1b49 holds 999,999,999 MONE, the whole supply
  for:
  - evidence-3
  - what
  - whose
- id: mint-log
  logs: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25641907
  to: 25641907
  count: 1
  has: 0d8f1b49a8f095cd5e0331079081ef2848929490
  says: the deployment block's one Transfer mints the supply to 0x0d8f1b49
  for:
  - evidence-3
  - whose
- id: deploy-tx
  tx: '0xe03ab8c4fee8717419439f6cf31bf155208209dd6932909ae07841e42d4415a3'
  ok: true
  says: the transaction that created the token and minted its supply succeeded at block 25,641,907
  for:
  - notes
- id: holder-eoa
  code: '0x0d8f1b49a8f095cd5e0331079081ef2848929490'
  is: empty
  says: the holder is an account without code
  for:
  - what
- id: nonce-then
  nonce: '0x0d8f1b49a8f095cd5e0331079081ef2848929490'
  at: 25641907
  is: 3
  says: the holder had sent 3 transactions by the deployment block
  for:
  - evidence-3
  - what
- id: nonce-now
  nonce: '0x0d8f1b49a8f095cd5e0331079081ef2848929490'
  is: 3
  says: 'the holder has still sent 3 transactions at the block: none since block 25,641,907'
  for:
  - evidence-3
  - what
- id: holder-permit-nonce
  call: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  fn: nonces(address)(uint256)
  args:
  - '0x0d8f1b49a8f095cd5e0331079081ef2848929490'
  is: '0'
  says: the holder has never used permit or signed delegation here
  for:
  - notes
- id: holder-delegate
  call: '0x1216952561bdcdeef701f3b1260a4d777e416121'
  fn: delegates(address)(address)
  args:
  - '0x0d8f1b49a8f095cd5e0331079081ef2848929490'
  is: '0x0000000000000000000000000000000000000000'
  says: the holder has delegated its votes to nobody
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
- who: r-12169525, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Mone (MONE), OZ 5 token: permit and delegateBySig are ECDSA only (an ERC-1271 stub is refused);
    approve and delegate stay open; no pause or owner, so live (fresh-key permit and delegation pass). One key-held
    account holds all 999,999,999 MONE, minted to it at creation (whose = operator); it never used permit. LOW ->
    INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish live ECDSA-only permit and delegation, surviving direct calls, and the holder's balance and inactivity; no duplicate is listed."
  claims: "4d70846a7a33f3f1b5ca3367a315ce78d63e03eee593d550ed69715656d91511"
related: []
---

## What happens

Mone (MONE) lets a holder approve a spender by permit and delegate votes by signature, both checked with ECDSA only; approve and delegate do the same by direct call. One account, idle since block 25,641,907, holds the whole supply; if it takes real code it loses only the signed way.

## Evidence

- [permit](https://etherscan.io/address/0x1216952561bdcdeef701f3b1260a4d777e416121#code) recovers the signer with ECDSA and reverts unless it is the named holder; delegateBySig delegates the recovered signer's votes.
- [The token](https://etherscan.io/address/0x1216952561bdcdeef701f3b1260a4d777e416121#readContract) accepts a permit and a delegation a fresh key signed; a holder whose code answers ERC-1271 is still refused.
- [The account named at creation](https://etherscan.io/address/0x0d8f1b49a8f095cd5e0331079081ef2848929490) holds all 999,999,999 MONE and has sent nothing since block 25,641,907.

## Reviewer notes

### Mechanism

Mone is a plain OpenZeppelin 5 ERC20 with ERC20Permit and ERC20Votes, no owner and no proxy. permit checks the deadline, hashes the request with the holder's nonce, recovers the signer with ECDSA.recover and reverts ERC2612InvalidSigner unless it equals the named holder, then sets the allowance. delegateBySig checks the expiry, recovers the signer, consumes its nonce and delegates the signer's votes. Under EIP-8151 ecrecover returns zero for a signer whose account has real code; ECDSA.tryRecover maps a zero result to InvalidSignature and recover reverts ECDSAInvalidSignature, so both calls revert for that holder. Neither asks the holder's account through ERC-1271. approve and delegate do the same acts for the caller with no signature. The only guards are the deadline and the nonce, and a permit and a delegation signed by a fresh key are accepted at the block, so the signed path is live. The constructor mints the whole supply to one recipient; that account, an account without code, still holds all of it, has used neither permit nor signed delegation (nonce 0, no delegate) and has sent no transaction since the deployment block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: permit refuses a holder whose code answers every call with the ERC-1271 magic value, and the runtime code holds no isValidSignature selector.
- Ruled out: a fixed gas amount on the recovery: the only STATICCALL in the code goes to address 1 with all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a closed signed path: no pause or owner exists, and a freshly signed permit and delegation are accepted at the block.
- Ruled out: an implementation behind a proxy: the constructor sets everything and the supply is minted at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
