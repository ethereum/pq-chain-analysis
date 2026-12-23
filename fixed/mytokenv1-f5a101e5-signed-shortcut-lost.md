---
id: mytokenv1-f5a101e5-signed-shortcut-lost
format: 2
title: TST holders whose accounts take real code lose the token's signed paths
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
  address: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  name: MyTokenV1
  code: verified
  code_url: https://etherscan.io/address/0xf5a101e5407ca6f75bf977662d908218d869194a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that the signed paths stop once their account takes real code; direct approve and transfer
  calls keep working.
evidence_level: source
checks:
- id: code-size
  code: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  is: contract
  bytes: 8225
  says: the address holds 8,225 bytes of contract code at the block
  for:
  - notes
- id: permit-rec
  source: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  file: MyTokenV1.sol
  lines:
  - 338
  - 339
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s); require(signer == owner, "Invalid signature");
  says: permit recovers the signer with ECDSA and requires it to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-transfer
  source: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  file: MyTokenV1.sol
  line: 386
  has: require(_recover(_cachedDomainSeparatorV4, v, r, s, data) == from, "Invalid signature");
  says: the signed transfer requires the recovered signer to equal the holder it moves tokens for
  for:
  - evidence-2
  - justification
  - what
- id: receive-auth
  source: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  file: MyTokenV1.sol
  line: 415
  has: require(_recover(_cachedDomainSeparatorV4, v, r, s, data) == from, "Invalid signature");
  says: the signed receive also requires the recovered signer to equal the sending holder
  for:
  - evidence-2
  - what
- id: cancel-auth
  source: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  file: MyTokenV1.sol
  line: 428
  has: require(_recover(_cachedDomainSeparatorV4, v, r, s, data) == authorizer, "Invalid signature");
  says: the signed cancel requires the recovered signer to equal the authorizer named in the call
  for:
  - evidence-2
  - what
- id: ecrecover-raw
  source: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  file: MyTokenV1.sol
  lines:
  - 494
  - 495
  has: address recovered = ecrecover(digest, v, r, s); require(recovered != address(0), "Invalid signature");
  says: the shared recovery of the three signed transfers calls the ecrecover precompile and refuses only the zero
    address
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
- id: approve-direct
  source: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  file: MyTokenV1.sol
  lines:
  - 299
  - 303
  has: function approve(address spender, uint256 amount) external override AreValidAccounts(msg.sender, spender)
    returns (bool) { _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - justification
  - what
- id: transfer-direct
  source: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  file: MyTokenV1.sol
  lines:
  - 292
  - 296
  has: function transfer(address to, uint256 amount) external override AreValidAccounts(msg.sender, to) returns
    (bool) { _transfer(msg.sender, to, amount);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - justification
  - what
- id: allowlist
  source: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  file: MyTokenV1.sol
  lines:
  - 237
  - 238
  has: require(isRegulatedAccount(from) && isRegulatedAccount(to), "Address not in allowlist");
  says: the token's transfer modifier requires both sides of a transfer to be allowlisted
  for:
  - what
- id: supply
  call: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  fn: totalSupply()(uint256)
  is: 100000000
  says: 'the token was set up here: it has a supply at this address'
  for:
  - evidence-3
- id: symbol
  call: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  fn: symbol()(string)
  is: TST
  says: the token's symbol is TST
  for:
  - evidence-3
- id: owner-holds-all
  call: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d'
  is: 100000000
  says: the token's owner account holds the whole supply
  for:
  - evidence-3
- id: owner-eoa
  code: '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d'
  is: empty
  says: the owner account is an ordinary externally owned account, still able to sign
  for:
  - evidence-3
- id: owner-allowlisted
  call: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  fn: isRegulatedAccount(address)(bool)
  args:
  - '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d'
  is: true
  says: the owner account is allowlisted, so it can call approve and transfer
  for:
  - action
  - what
- id: owner-nonce
  call: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  fn: nonces(address)(uint256)
  args:
  - '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d'
  is: 0
  says: 'the owner account''s permit nonce is 0 at the block: permit has not run for it'
  for:
  - notes
- id: owner-active
  nonce: '0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d'
  is: 94
  says: the owner account has sent 94 transactions by the block
  for:
  - notes
- id: quiet
  logs: '0xf5a101e5407ca6f75bf977662d908218d869194a'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: no Transfer event from this token in the 2,000 blocks to the finding's block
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
- who: r-0xf5a101e5, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A small allowlisted token (MyTokenV1, TST): its four signed paths - permit, transferWithAuthorization,
    receiveWithAuthorization and cancelAuthorization - all recover with raw ecrecover and require the recovered
    address to equal the holder named in the call, with no ERC-1271 fallback, so a holder whose account takes real
    code loses the signed shortcuts while direct approve and transfer do the same acts; an EIP-7702 delegation still
    recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice. At the block the
    whole 100 TST supply sits in the owner, an allowlisted EOA, with permit nonce 0 and no call in the study''s
    90-day window; nothing is held by the contract, so whose stays empty. As the reader''s correction at settle
    I removed the draft''s two open questions from the card: whether anyone besides the owner joined the allowlist
    and whether any signed path was ever used are log-only history that backs no card sentence; both stay noted
    on the task, and project stays unset (no check names a team). Author and refuter agree.'
- who: "reader-123"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and the three EIP-3009 paths recover with the precompile and require the named holder; direct approve/transfer remain; no 1271, no pause; checks ok; no other card filed."
  claims: "ec6307b1ddc5b8888aa2fafc7c54ead6192e95d68aa2be35065037b823df02f9"
related: []
---

## What happens

This allowlist token lets a holder approve or move tokens by an ECDSA signature another account submits, or by direct approve and transfer calls. A holder whose account takes real code loses the signed paths; the direct calls still work, and an EIP-7702 delegation keeps signing.

## Evidence

- [permit](https://etherscan.io/address/0xf5a101e5407ca6f75bf977662d908218d869194a#code) recovers the signer with ECDSA and requires it to equal the holder named in the call.
- [transferWithAuthorization, receiveWithAuthorization and cancelAuthorization](https://etherscan.io/address/0xf5a101e5407ca6f75bf977662d908218d869194a#code) also compare the recovered signer with the holder named in the call; the code has no ERC-1271 path.
- Its whole 100 TST supply sits in the [owner account](https://etherscan.io/address/0xa12f7e404a02c9bd82c2ee5a64b35ad7428e716d), an externally owned account that can still sign.

## Reviewer notes

### Mechanism

permit (MyTokenV1.sol, lines 323-341) rebuilds the EIP-712 domain separator, hashes the Permit struct with it, recovers the signer with ECDSAUpgradeable.recover (line 338; the library calls the ecrecover precompile at line 160) and requires the recovered address to equal the owner named in the call (line 339) before setting the allowance. transferWithAuthorization (lines 362-389), receiveWithAuthorization (lines 390-418) and cancelAuthorization (lines 419-431) recover through _recover (line 494) and require the recovered address to equal the from or authorizer named in the call (lines 386, 415, 428). None of the four asks the holder's account: the source's only ecrecover call sites are lines 160 and 494, and the code holds neither ERC-1271 isValidSignature selector. approve (lines 299-305) and transfer (lines 292-298) act on the caller without a signature, so the same acts stay open to a holder whose account takes real code. Every transfer of this token, direct or signed, runs only between accounts its regulators allowlist (modifier AreValidAccounts, lines 237-240). Under EIP-8151 the precompile returns nothing for an account with real code, so the recovery yields the zero address (lines 161-163 and 495) and the require reverts; an account holding an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-testing path for holders with code: neither isValidSignature selector is in the code, and the source's only signature recoveries are the two ecrecover calls (lines 160 and 494).
- Ruled out: An unused implementation behind this address: none. This address is the token itself, set up with name Test, symbol TST and a supply of 100 TST, all in the owner account.
- Ruled out: A closed signed path: nothing pauses the token, the owner account is allowlisted and is a regulator, and its permit nonce is 0 (unused, not closed).
- Ruled out: A fixed gas amount on the recovery: both recoveries call the ecrecover precompile plainly, so nothing fails for everyone at activation.
- Ruled out: A rechecked signature (a third party acting on one earlier): each signed path is checked inside the same call that uses it.
- Ruled out: A rated exit or registration finding instead: the acts the signed paths serve, approving a spender and moving tokens, stay open by direct approve and transfer calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
