---
id: sampleerc865token-fcce13b2-signed-shortcut-lost
format: 2
title: Gravity Cash holders whose accounts take real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder still transfers and approves by direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcce13b2672dea32e6d41d71c222bb0a787dd91a'
  name: SampleERC865Token
  code: verified
  code_url: https://etherscan.io/address/0xfcce13b2672dea32e6d41d71c222bb0a787dd91a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeb4c1fe541e5361340f10b5c712d82aa6e441319'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell holders that signed transfers and approvals stop once their account takes real code; direct calls keep
  working.
evidence_level: source
checks:
- id: presigned
  source: '0xfcce13b2672dea32e6d41d71c222bb0a787dd91a'
  file: SampleERC865Token.sol
  lines:
  - 319
  - 322
  has: address from = recover(hashedTx, _signature);
  says: transferPreSigned recovers the signer of the request and checks its next nonce
  for:
  - action
  - evidence-1
  - what
- id: presigned-move
  source: '0xfcce13b2672dea32e6d41d71c222bb0a787dd91a'
  file: SampleERC865Token.sol
  lines:
  - 327
  - 329
  has: balances[msg.sender] = balances[msg.sender].add(_fee);
  says: the signer's tokens move to the recipient and the fee goes to whoever submits the call
  for:
  - evidence-1
  - what
- id: recover
  source: '0xfcce13b2672dea32e6d41d71c222bb0a787dd91a'
  file: SampleERC865Token.sol
  line: 560
  has: return ecrecover(hash, v, r, s);
  says: the signer comes from ecrecover alone
  for:
  - evidence-1
  - justification
  - what
- id: from-nonzero
  source: '0xfcce13b2672dea32e6d41d71c222bb0a787dd91a'
  file: SampleERC865Token.sol
  line: 321
  has: require(from != address(0));
  says: a recovery that returns nothing makes the signed transfer revert
  for:
  - justification
  - what
- id: transfer
  source: '0xfcce13b2672dea32e6d41d71c222bb0a787dd91a'
  file: SampleERC865Token.sol
  lines:
  - 124
  - 131
  has: balances[msg.sender] = balances[msg.sender].sub(_value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve
  source: '0xfcce13b2672dea32e6d41d71c222bb0a787dd91a'
  file: SampleERC865Token.sol
  lines:
  - 178
  - 182
  has: allowed[msg.sender][_spender] = _value;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: batch
  source: '0xfcce13b2672dea32e6d41d71c222bb0a787dd91a'
  file: SampleERC865Token.sol
  lines:
  - 683
  - 688
  has: address from = ecrecover(digest, v[i], r[i], s[i]);
  says: transferArray is owner-only and recovers each holder with ecrecover
  for:
  - notes
- id: owner
  call: '0xfcce13b2672dea32e6d41d71c222bb0a787dd91a'
  fn: owner()(address)
  is: '0xeb4c1fe541e5361340f10b5c712d82aa6e441319'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0xeb4c1fe541e5361340f10b5c712d82aa6e441319'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0xeb4c1fe541e5361340f10b5c712d82aa6e441319'
  min: 410
  says: the owner has sent transactions
  for:
  - notes
- id: gas
  bytecode: '0xfcce13b2672dea32e6d41d71c222bb0a787dd91a'
  has: 855afa
  says: the recovery's STATICCALL takes the GAS opcode, not a constant
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfcce13b2672dea32e6d41d71c222bb0a787dd91a'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: own-tokens
  call: '0xfcce13b2672dea32e6d41d71c222bb0a787dd91a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfcce13b2672dea32e6d41d71c222bb0a787dd91a'
  is: '0'
  says: the contract holds none of its own tokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fcce13b2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gravity Cash token (SampleERC865Token): signed transfers and approvals recover with ecrecover
    only (no ERC-1271 path, no pause); holders keep direct transfer and approve. Recorded recoveries are owner-only
    transferArray calls from 2019; the owner is a live account. PQ-19 migration notice, INFORMATIONAL (was LOW).
    Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and replay re-runs as stated; the pattern and rating follow from them"
  claims: "a4c191d3e00ec897dbc3cdec718f7418181bd561633003d019eae0f636b3996f"
related: []
---

## What happens

The Gravity Cash token lets a holder transfer or approve by an ECDSA-signed message that anyone submits for a token fee, or by calling transfer and approve directly. A holder whose account takes real code loses the signed path and keeps the direct one; an EIP-7702 delegation keeps working.

## Evidence

- [transferPreSigned](https://etherscan.io/address/0xfcce13b2672dea32e6d41d71c222bb0a787dd91a#code) moves the tokens of whoever ecrecover returns, and pays the fee to the caller.
- [transfer and approve](https://etherscan.io/address/0xfcce13b2672dea32e6d41d71c222bb0a787dd91a#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

transferPreSigned, approvePreSigned, increaseApprovalPreSigned and decreaseApprovalPreSigned (lines 306-463) hash the request with the token address, a function tag, the amount, a fee and the signer's next nonce, recover the signer through recover() (lines 534-562, plain ecrecover, no ERC-1271), require a non-zero result, then move or approve that signer's tokens and pay the fee to msg.sender. Under EIP-8151 a signer with real code recovers to zero and the call reverts; transfer (line 124), approve (178), increaseApproval (204) and decreaseApproval (220) act for msg.sender with no signature. transferArray (lines 680-723) is owner-only (line 683): it recovers signers with ecrecover (line 688) and moves their balances in a batch; a holder with real code no longer recovers there either. The owner at the block is an EOA with 410 transactions sent. No proxy; the contract holds no ETH and none of its own tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount to the precompile: both recoveries in the runtime code pass the GAS opcode to STATICCALL (bytes 855afa), so the gas price change does not break them by itself.
- Ruled out: an ERC-1271 or code-size path for signers with code: recover() (lines 534-562) has none.
- Ruled out: funds locked: nothing needs the signature; balances belong to holders, who move them with transfer, and the contract holds no ETH and none of its tokens at the block.
- Ruled out: rechecked later: each signature is checked in the call that uses it, so no other party holds one it already acted on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
