---
id: token-67d3b094-signed-shortcut-lost
format: 2
title: BaCi Coin holders whose accounts take real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed transfer by moving to real code; a direct transfer still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67d3b094d160be78258603a0ce7702823c60756f'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x67d3b094d160be78258603a0ce7702823c60756f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb75339822848d25830bc3681c1215a7ae301e8e6'
value:
  usd: 243
  whose: users
  basis: held
activity:
  txs_90d: 50
impact: liveness
action: Tell holders to send transfers directly, not by signed authorization, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x67d3b094d160be78258603a0ce7702823c60756f'
  fn: name()(string)
  is: BaCi Coin
  says: the token's name on chain is BaCi Coin
  for:
  - what
- id: twa
  source: '0x67d3b094d160be78258603a0ce7702823c60756f'
  file: src/modules/Authorization.sol
  line: 50
  has: _validateSignature(from, structHash, v, r, s);
  says: transferWithAuthorization checks a signature for the holder named as from before moving its tokens
  for:
  - evidence-1
  - what
- id: recover
  source: '0x67d3b094d160be78258603a0ce7702823c60756f'
  file: src/modules/Authorization.sol
  line: 126
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x67d3b094d160be78258603a0ce7702823c60756f'
  file: src/modules/Authorization.sol
  line: 127
  has: if (signer != expectedSigner) revert AuthorizationInvalid();
  says: the recovered address must equal the holder, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x67d3b094d160be78258603a0ce7702823c60756f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x67d3b094d160be78258603a0ce7702823c60756f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: direct
  source: '0x67d3b094d160be78258603a0ce7702823c60756f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 99
  - 101
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: same-path
  source: '0x67d3b094d160be78258603a0ce7702823c60756f'
  file: src/Token.sol
  lines:
  - 190
  - 193
  has: _update(from, to, value);
  says: a signed transfer goes through the same _update as a direct transfer
  for:
  - evidence-2
- id: mint
  source: '0x67d3b094d160be78258603a0ce7702823c60756f'
  file: src/Token.sol
  lines:
  - 75
  - 76
  has: _mint(msg.sender, usdtAmount);
  says: mint takes the caller's USDT and mints the same amount of tokens to the caller
  for:
  - whose
- id: reserve
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x67d3b094d160be78258603a0ce7702823c60756f'
  is: '243443000'
  says: the token holds 243.443 USDT
  for:
  - whose
- id: supply
  call: '0x67d3b094d160be78258603a0ce7702823c60756f'
  fn: totalSupply()(uint256)
  is: '243443000'
  says: the token supply equals the USDT it holds, so the reserve backs holders' tokens
  for:
  - whose
- id: not-paused
  call: '0x67d3b094d160be78258603a0ce7702823c60756f'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: not-migrated
  call: '0x67d3b094d160be78258603a0ce7702823c60756f'
  fn: totalMigrated()(uint256)
  is: '0'
  says: no reserve has been migrated out
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-67d3b094, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BaCi Coin: transferWithAuthorization and its batch version accept only an ECDSA signature from
    the holder named as from (valid at most 15 minutes), with no ERC-1271 path; a plain transfer reaches the same
    Token._update. Re-rated from LOW to INFORMATIONAL PQ-19 on the same root issue: a holder whose account takes
    real code loses only signed transfers. Not paused, untaxed, nothing migrated; the 243.443 USDT reserve equals
    the supply, so it is the holders'' money. The refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferWithAuthorization requires ECDSA.recover == from (Authorization.sol:126-127), no 1271 selector in code, and transfer (ERC20.sol:99-101) stays open: PQ-19 holds"
  claims: "dd0bc3539a8402d97aa86327ae6f07bf30fc54c4bd9a7640464d67d971705947"
related: []
---

## What happens

BaCi Coin lets a holder move tokens by an ECDSA-signed authorization that anyone can submit, or by calling transfer itself. A holder whose account takes real code no longer passes the signature check; an EIP-7702 delegation keeps working, and direct transfers stay open.

## Evidence

- [transferWithAuthorization](https://etherscan.io/address/0x67d3b094d160be78258603a0ce7702823c60756f#code) recovers the signer with ECDSA and requires it to be the holder; no ERC-1271 path exists.
- [transfer](https://etherscan.io/address/0x67d3b094d160be78258603a0ce7702823c60756f#code) moves the caller's own tokens without a signature, through the same update path as signed transfers.

## Reviewer notes

### Mechanism

transferWithAuthorization and batchTransferWithAuthorization check the time window and the unused nonce, build an EIP-712 digest, and call _validateSignature, which recovers the signer with OpenZeppelin ECDSA.recover (Solidity's built-in ecrecover, no gas amount in the code) and reverts unless it equals the holder named as from. The transfer then goes through _authorizationTransfer, which calls the same _update (pause and flat tax) as a direct transfer. The code holds neither ERC-1271 selector, so a holder whose account has real code cannot authorise a signed transfer; it can still call transfer, approve and cancelAuthorization directly. At the block the token is not paused, nothing has been migrated out, and its USDT reserve equals the token supply, so the reserve backs the holders' tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a failure with nobody migrating: the recovery is Solidity's built-in ecrecover, with no gas amount fixed in the code, and the dossier lists no replay of this address.
- Ruled out: a dormant or closed path: paused() is false and totalMigrated() is 0 at the block.
- Ruled out: other copies: the dossier lists none; this address was called in 50 transactions in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
