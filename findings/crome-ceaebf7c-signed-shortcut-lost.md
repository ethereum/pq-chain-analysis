---
id: crome-ceaebf7c-signed-shortcut-lost
format: 2
title: Crome holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  name: Crome
  code: verified
  code_url: https://etherscan.io/address/0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe54a66ddff4368dbd0037f4f0e70f1e6a2959b6e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  fn: name()(string)
  is: Crome
  says: the token at this address is named Crome
  for:
  - what
- id: symbol
  call: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  fn: symbol()(string)
  is: CROME
  says: the token's symbol is CROME
  for:
  - what
- id: supply
  call: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - notes
- id: pair-holds
  call: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x69192d177d39d480ac491f22e017c31f5c00dbed'
  is: '23523027477258337245432'
  says: a Uniswap V2 pair holds 23,523 CROME at the block
  for:
  - notes
- id: permit-fn
  selector: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit
  for:
  - what
- id: approve-fn
  selector: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  file: src/Crome.sol
  line: 1818
  has: function permit(
  says: permit is defined here
  for:
  - notes
- id: recover
  source: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  file: src/Crome.sol
  line: 1840
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the built-in ECDSA recovery
  for:
  - evidence-1
  - what
- id: reject
  source: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  file: src/Crome.sol
  lines:
  - 1864
  - 1866
  has: recoveredAddress == address(0) || recoveredAddress != owner_
  says: permit reverts unless the recovered address equals the holder it names
  for:
  - evidence-1
  - justification
  - what
- id: allowance-set
  source: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  file: src/Crome.sol
  line: 1868
  has: allowance[recoveredAddress][spender_] = value_;
  says: a matching signature sets the holder's allowance
  for:
  - notes
- id: approve-body
  source: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  file: src/Crome.sol
  line: 1643
  has: allowance[msg.sender][spender_] = value_;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: permit-ok
  call: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x72859496292c6a91fee3b1779382dd8e7252c566'
  - '0x000000000000000000000000000000000000dead'
  - 0
  - 1900000000
  - 28
  - '0x1a02d86234aafa40c6ba88ee887ad08bb0e607fe7077e37a2ec29914b8858676'
  - '0x7e233e5c35ae9d1c576165ca8530d33d7401b897b822053b6bd4c7afa7c0c23e'
  is: ''
  says: 'permit with a valid signature succeeds at the block: the path is live'
  for:
  - what
- id: permit-code
  call: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x72859496292c6a91fee3b1779382dd8e7252c566'
  - '0x000000000000000000000000000000000000dead'
  - 0
  - 1900000000
  - 28
  - '0x1a02d86234aafa40c6ba88ee887ad08bb0e607fe7077e37a2ec29914b8858676'
  - '0x7e233e5c35ae9d1c576165ca8530d33d7401b897b822053b6bd4c7afa7c0c23e'
  override:
    '0x72859496292c6a91fee3b1779382dd8e7252c566':
      code: '0x00'
  is: ''
  says: 'with code at the holder, permit still succeeds today: the code never asks the holder''s account'
  for:
  - notes
- id: permit-wrong
  call: '0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x72859496292c6a91fee3b1779382dd8e7252c566'
  - '0x000000000000000000000000000000000000dead'
  - 0
  - 1900000000
  - 27
  - '0x1a02d86234aafa40c6ba88ee887ad08bb0e607fe7077e37a2ec29914b8858676'
  - '0x7e233e5c35ae9d1c576165ca8530d33d7401b897b822053b6bd4c7afa7c0c23e'
  reverts_with: '0x815e1d64'
  says: a signature that recovers elsewhere reverts with the InvalidSigner error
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
- who: r-ceaebf7c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Crome, a live ERC-20/721 hybrid (ERC-6551 features): EIP-2612 permit recovers the holder with the
    source''s sole ecrecover (src/Crome.sol 1840, 1864-1866) beside a direct approve; the isValidSignature in the
    bundle belongs to the separate 6551 account contract, not this address. Executed proofs both ways: a valid signature
    succeeds; with stub code placed at the holder permit still succeeds, so the token never asks the holder''s account.
    Live: 1,000,000 CROME with a Uniswap V2 pair at the block. PQ-19 migration notice, INFORMATIONAL, confirmed,
    no open questions. Refuter agreed (18 checks).'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card is clear, complete and factually correct."
  claims: "0f4e45403e2d14fbdb393a40368a00461e16abf1b269bb235b0cba742d4bc0a5"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the Crome token permit recovers the signer with ECDSA and reverts unless it equals the named holder; the direct approve sets the caller own allowance; no ERC-1271 selector in the runtime"
  claims: "0f4e45403e2d14fbdb393a40368a00461e16abf1b269bb235b0cba742d4bc0a5"
related: []
---

## What happens

The Crome token lets a holder set a spender's allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3#code) recovers the signer with ECDSA and reverts unless the recovered address equals the holder it names.
- [approve](https://etherscan.io/address/0xceaebf7cc8b675f1a558dd2f6521b93a7237e6b3#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (src/Crome.sol, line 1818) builds the EIP-712 digest from DOMAIN_SEPARATOR and nonces[owner_] (lines 1840-1862) and recovers the signer with Solidity's built-in ecrecover (line 1840), which hands the precompile the call's remaining gas. Unless the recovered address equals the holder named in the call (line 1864), permit reverts with InvalidSigner; otherwise it sets allowance[recoveredAddress][spender_] (line 1868). Nothing on the path asks the holder's account: neither ERC-1271 selector is in the runtime code, and a call of permit with code placed at the holder still succeeds at the block. approve (line 1586) routes the ERC-20 case to erc20Approve (line 1593), which sets allowance[msg.sender][spender_] from the caller alone (line 1643). The token is live at the block: totalSupply is 1,000,000 CROME and a Uniswap V2 pair holds 23,523 CROME against 0.0566 WETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither ERC-1271 selector is in the runtime code, and a call of permit with code placed at the holder still succeeds at the block; the isValidSignature and SignatureChecker code in the same file belongs to the separate ERC-6551 account implementation, not to this token.
- Ruled out: a rated issue instead of a notice: permit checks the signature in the same call that uses it, and approve is open, so nothing is rechecked and nothing is locked.
- Ruled out: a fixed gas amount: the recovery is Solidity's built-in ecrecover (source line 1840), which forwards the call's remaining gas; no 3,000-gas constant is in the runtime code, and the dossier lists no replay of this address.
- Ruled out: a dead or misnamed contract: the verified source at this address is the Crome token (name Crome, symbol CROME), not a proxy, and permit with a valid signature succeeds at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
