---
id: bridgeeth-2901f167-own-signature-only-exit
format: 2
title: BridgeEth cannot credit a holder whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a holder with real code; the admin''s side is paid, so it calls that wallet first.'
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2901f167416edac67596065b38a4009c354d1059'
  name: BridgeEth
  code: verified
  code_url: https://etherscan.io/address/0x2901f167416edac67596065b38a4009c354d1059#code
  copies: 1
  upgradeable: 'no'
  admin: '0xed708471d98d8f005da0c7f83cbb5d628e7ec27b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to have their tokens credited to another account before moving to real code; the admin alone
  can send mint.
evidence_level: source
checks:
- id: recover
  source: '0x2901f167416edac67596065b38a4009c354d1059'
  file: bridgeETH.sol
  lines:
  - 162
  - 174
  has: return ecrecover(message, v, r, s);
  says: recoverSigner returns ecrecover of the message and signature; no ERC-1271 or code-size branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2901f167416edac67596065b38a4009c354d1059'
  file: bridgeETH.sol
  line: 133
  has: require(recoverSigner(message, signature) == to , 'wrong signature');
  says: mint requires the recovered address to equal the holder address `to` named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin-gate
  source: '0x2901f167416edac67596065b38a4009c354d1059'
  file: bridgeETH.sol
  line: 131
  has: require(msg.sender == admin, "only admin");
  says: only the admin can call mint; the holder named in the call cannot send it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: credit
  source: '0x2901f167416edac67596065b38a4009c354d1059'
  file: bridgeETH.sol
  line: 139
  has: accounts[to].tokens += amount;
  says: mint credits the holder's account with the bridged amount
  for:
  - evidence-2
  - justification
  - what
- id: mint-body
  source: '0x2901f167416edac67596065b38a4009c354d1059'
  file: bridgeETH.sol
  lines:
  - 124
  - 153
  has: function mint(
  says: 'the whole mint function: admin gate, recovery, balance writes and event; no call to the holder''s address'
  for:
  - what
- id: withdraw-balance
  source: '0x2901f167416edac67596065b38a4009c354d1059'
  file: bridgeETH.sol
  line: 111
  has: require(accounts[msg.sender].tokens > 0, "invalid amount");
  says: withdraw needs the caller's balance to have been credited
  for:
  - evidence-2
  - what
- id: withdraw-pay
  source: '0x2901f167416edac67596065b38a4009c354d1059'
  file: bridgeETH.sol
  line: 115
  has: bool succ = token.transfer(msg.sender, accounts[msg.sender].tokens);
  says: withdraw sends the caller's credited tokens to the caller without a signature
  for:
  - evidence-2
  - evidence-3
- id: msg-hash
  source: '0x2901f167416edac67596065b38a4009c354d1059'
  file: bridgeETH.sol
  line: 132
  has: bytes32 message = prefixed(keccak256(abi.encodePacked(to, amount, nonce )));
  says: the signed message names only the credited account, amount and nonce, not a deposit or sender
  for:
  - justification
  - what
- id: token-transfer-fails
  call: '0x9cf77be84214beb066f26a4ea1c38ddcc2afbcf7'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000000000000000000'
  from: '0x2901f167416edac67596065b38a4009c354d1059'
  reverts_with: INSUFFICIENT_OUTPUT_AMOUNT
  says: a token transfer out of the bridge reverts at the block inside the token's own swap
  for:
  - evidence-2
  - evidence-3
- id: admin
  call: '0x2901f167416edac67596065b38a4009c354d1059'
  fn: admin()(address)
  is: '0xed708471d98d8f005da0c7f83cbb5d628e7ec27b'
  says: the admin that alone can call mint at the block
  for:
  - what
- id: token
  call: '0x2901f167416edac67596065b38a4009c354d1059'
  fn: token()(address)
  is: '0x9cf77be84214beb066f26a4ea1c38ddcc2afbcf7'
  says: the token the contract credits and pays out
  for:
  - evidence-3
- id: symbol
  call: '0x9cf77be84214beb066f26a4ea1c38ddcc2afbcf7'
  fn: symbol()(string)
  is: MSHIBA
  says: the token's symbol is MSHIBA
  for:
  - evidence-3
- id: balance
  call: '0x9cf77be84214beb066f26a4ea1c38ddcc2afbcf7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2901f167416edac67596065b38a4009c354d1059'
  is: 41544418893151070009030145877
  says: the contract holds 41,544,418,893.15 MSHIBA at the block
  for:
  - evidence-3
- id: setters
  source: '0x2901f167416edac67596065b38a4009c354d1059'
  file: bridgeETH.sol
  lines:
  - 66
  - 79
  has: function setToken (address _token ) external {
  says: the admin setters change only the token, admin and fee; none changes the signature check
  for:
  - notes
- id: "pays"
  source: "0x2901f167416edac67596065b38a4009c354d1059"
  file: "bridgeETH.sol"
  line: 141
  has: "uint256 gasUsed = (startGas - gasleft()) * tx.gasprice*2;"
  says: "mint charges the holder twice the gas the admin spent"
  for:
  - what
  - justification
- id: "pays-admin"
  source: "0x2901f167416edac67596065b38a4009c354d1059"
  file: "bridgeETH.sol"
  line: 113
  has: "payable(admin).transfer(msg.value);"
  says: "the withdrawal pays that charge to the admin"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2901f167, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be liveness, not funds-locked: mint''s signed message names only (to, amount,
    nonce) (bridgeETH.sol line 132), no deposit or sender, so the admin can credit another account the user signs
    with; only the migrated account''s own credit stops.; title: ''Bridged tokens stay locked if a holder moves
    to real code'' is wrong: the bridge cannot credit that account, but the tokens are not locked; the title should
    say the bridge cannot credit a holder whose account takes real code.; what-2: ''th (the card was edited after
    this answer)'
- who: reader-203, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: BridgeEth 0x2901f167 (verified, not a proxy): mint (bridgeETH.sol 124-153) is admin-only (131),
    hashes keccak256(abi.encodePacked(to, amount, nonce)) (132), recovers with ecrecover and requires the result
    to equal to (133), then credits accounts[to].tokens (139). PQ-16 migration notice, INFORMATIONAL, impact liveness,
    unfixed: no-vouch: the holder''s signature gates the credit and the admin alone sends mint, so the holder cannot
    send or vouch. Resolved the refuter''s objections: impact and title changed from funds-locked/stay-locked to
    liveness (the message names only to, amount and nonce, so the admin can credit another account the holder signs
    for); what-2 and justification rewritten to say only that account''s credit stops; evidence-2/evidence-3 and
    mechanism state that a transfer out of the bridge reverts today in the token''s swap (token-transfer-fails)
    until the pool is funded, and the msg-hash and token-transfer-fails checks were added. At the block the admin
    0xed70... is a live EOA and the bridge holds 41,544,418,893.15 MSHIBA ($0 priced).'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Admin-only mint recovers ECDSA==to with no ERC-1271 path; the message names only to, amount and nonce; payouts revert in the token swap until funded; no other card."
  claims: "11e9c4e62ede09dc22b3984188a116ecba29c3faa649968c9b51ff26d2f03c13"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Admin-only mint recovers ECDSA==to with no ERC-1271 path; the message names only to, amount and nonce; payouts revert in the token swap until funded; no other card."
  claims: "11e9c4e62ede09dc22b3984188a116ecba29c3faa649968c9b51ff26d2f03c13"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends the call and is repaid twice its gas on withdrawal, so it calls the holder's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The admin sends the call and is repaid twice its gas on withdrawal, so by the sender ruling it can call the holder's wallet first: covered."
  claims: "564d15c49bf0e0fb0d8c42cd2a5b3f2cae7d1923b4aa804d9e3ffaa664d6af96"
related: []
---

## What happens

BridgeEth credits bridged tokens on the holder's ECDSA signature. The admin sends the call and is repaid twice its gas on withdrawal, so it loses if the signature fails and can call the holder's wallet first, which vouches.

## Evidence

- In the [verified source](https://etherscan.io/address/0x2901f167416edac67596065b38a4009c354d1059#code), `mint` requires `msg.sender == admin` and `ecrecover(...) == to`, the holder named in the call.
- [Source](https://etherscan.io/address/0x2901f167416edac67596065b38a4009c354d1059#code): `withdraw` pays `accounts[msg.sender].tokens` unsigned, but a transfer out reverts today in the token's swap.
- At block 26,438,999 it holds 41,544,418,893.15 [MSHIBA](https://etherscan.io/token/0x9cf77be84214beb066f26a4ea1c38ddcc2afbcf7); `withdraw` pays, but its swap reverts today until the pool is funded.

## Reviewer notes

### Mechanism

`mint(to, amount, nonce, signature)` (lines 124-153) starts with `require(msg.sender == admin, "only admin")`. It builds `keccak256(abi.encodePacked(to, amount, nonce))`, prefixes it, and requires `recoverSigner(message, signature) == to` (lines 132-133). `recoverSigner` splits the 65-byte signature and returns `ecrecover(message, v, r, s)` (lines 162-174). On success it marks `processedNonces[to][nonce]` and adds the amount after a 0.5% burn fee to `accounts[to].tokens` (lines 134-139). `withdraw` (lines 109-122) pays `accounts[msg.sender].tokens` to the caller with `token.transfer` and needs no signature, but requires that balance to be positive (line 111); `mint` is the only function that credits it. Under EIP-8151, `ecrecover` returns empty output when the recovered account has real code, so it returns address(0); the comparison at line 133 fails and the mint reverts. The message names only `to`, `amount` and `nonce` (line 132), so the admin can credit another account the holder signs for; only that account's credit stops (liveness). The admin sends the call and is repaid twice its gas on withdrawal, so it loses by a failure and can call the holder's wallet first, whose code vouches. A transfer out reverts at the block in the token's swap (token-transfer-fails), so withdraw does not pay today until the pool is funded. The admin setters (lines 66-79) change only the token, admin and fee. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: recoverSigner returns ecrecover only (lines 162-174) and mint calls no other contract (lines 124-153); no ERC-1271 path.
- Ruled out: unused-implementation: not a proxy or clone (no DELEGATECALL, no upgrade selectors); this address holds 41,544,418,893.15 MSHIBA at the block.
- Ruled out: key-state: the compared value is the holder `to` named in the call (line 133), not a stored key; the admin is the separate account 0xed708471d98d8f005da0c7f83cbb5d628e7ec27b.
- Ruled out: setter: the admin setters change only token, admin and fee (lines 66-79); none changes the signature check, and there is no upgrade function.
- Ruled out: direct-path: withdraw is a direct call but needs accounts[msg.sender].tokens > 0 (line 111), credited only by mint (line 139), and a transfer out reverts today in the token's swap (token-transfer-fails).
- Ruled out: rechecked-later: the signature is checked in the same mint call that credits the account, not later; the holder is the one who loses, so this is a migration notice, not a rated finding.
- Ruled out: breaks-by-itself: ecrecover is given all gas and the dossier holds no replay; nothing fails with nobody migrating.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
