---
id: main-5879c8aa-fixed-signer
format: 2
title: Index fund sales need its fixed backend key, which also holds nearly every share
status: confirmed
severity: CRITICAL
justification: "If the signing key's account takes real code, other holders' share locks for good: nothing can replace the key."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5879c8aa0cd837b9b39183cc77390c115e6c2899'
  name: Main
  code: verified
  code_url: https://etherscan.io/address/0x5879c8aa0cd837b9b39183cc77390c115e6c2899#code
  copies: 1
  upgradeable: "no"
value:
  usd: 20
  whose: operator
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: 'Sell out, or keep the backend key''s account free of real code; this contract cannot replace the key.'
evidence_level: source
checks:
- id: const
  source: '0x5879c8aa0cd837b9b39183cc77390c115e6c2899'
  file: contracts/extensions/Validate.sol
  line: 13
  has: address private constant BACKEND_ADDRESS = 0xb6C5fc0E67767769Dfa68d961FdC550aF76d5959;
  says: the backend signer is a constant fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: comment
  source: '0x5879c8aa0cd837b9b39183cc77390c115e6c2899'
  file: contracts/extensions/Validate.sol
  line: 12
  has: // The address of the signer's private key
  says: the source names this the address of the team's signer key
  for:
  - action
- id: recover
  source: '0x5879c8aa0cd837b9b39183cc77390c115e6c2899'
  file: contracts/extensions/Validate.sol
  line: 311
  has: return ecrecover(messageHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: cmp-buy
  source: '0x5879c8aa0cd837b9b39183cc77390c115e6c2899'
  file: contracts/extensions/Validate.sol
  line: 179
  has: if (recoveredSigner != BACKEND_ADDRESS)
  says: a buy is refused unless the recovered signer is the backend
  for:
  - justification
  - notes
  - what
- id: cmp-sell
  source: '0x5879c8aa0cd837b9b39183cc77390c115e6c2899'
  file: contracts/extensions/Validate.sol
  line: 220
  has: if (recoveredSigner != BACKEND_ADDRESS)
  says: a sell is refused unless the recovered signer is the backend
  for:
  - evidence-1
  - justification
  - what
- id: sell-sender
  source: '0x5879c8aa0cd837b9b39183cc77390c115e6c2899'
  file: contracts/Main.sol
  lines:
  - 511
  - 514
  has: onlyValidSignatureSellTif(
  says: sell checks the backend signature over the caller's own address
  for:
  - evidence-2
  - justification
  - notes
  - what
- id: burn
  source: '0x5879c8aa0cd837b9b39183cc77390c115e6c2899'
  file: contracts/Main.sol
  line: 601
  has: _tifInstance.burnFrom(msg.sender, burnData.tifToBurn);
  says: sell burns the caller's TIFDAO
  for:
  - evidence-2
  - what
- id: payout
  source: '0x5879c8aa0cd837b9b39183cc77390c115e6c2899'
  file: contracts/extensions/Swap.sol
  line: 124
  has: TransferHelper.safeTransferETH(payable(msg.sender), ((amountOut / 1000) * 985));
  says: sell pays the ETH to the caller
  for:
  - evidence-2
  - what
- id: mint
  source: '0x5879c8aa0cd837b9b39183cc77390c115e6c2899'
  file: contracts/Main.sol
  line: 495
  has: _tifInstance.mint(msg.sender, mintInfo.tifToMint);
  says: buy mints TIFDAO shares to the buyer
  for:
  - notes
- id: minter
  call: '0x358c3804099c67cf1805d67f035f5c5cedd1ce56'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x5879c8aa0cd837b9b39183cc77390c115e6c2899'
  is: 'true'
  says: this contract is the minter of the TIFDAO token
  for:
  - notes
- id: supply
  call: '0x358c3804099c67cf1805d67f035f5c5cedd1ce56'
  fn: totalSupply()(uint256)
  is: '13249369548503729181230'
  says: 13,249 TIFDAO shares are held by users at the block
  for:
  - what
  - whose
- id: bcode
  code: '0xb6c5fc0e67767769dfa68d961fdc550af76d5959'
  is: empty
  says: the backend key's account has no code at the block
  for:
  - evidence-3
  - justification
- id: bnonce
  nonce: '0xb6c5fc0e67767769dfa68d961fdc550af76d5959'
  is: 183
  says: the backend key has sent 183 transactions
  for:
  - evidence-3
- id: backend-bal
  call: '0x358c3804099c67cf1805d67f035f5c5cedd1ce56'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb6c5fc0e67767769dfa68d961fdc550af76d5959'
  is: '13249369544692907804739'
  says: the backend signer key holds all but 0.0000038 of the TIFDAO supply
  for:
  - what
  - whose
- id: no-upgradeto
  selector: '0x5879c8aa0cd837b9b39183cc77390c115e6c2899'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
  - justification
- id: no-upgradetoandcall
  selector: '0x5879c8aa0cd837b9b39183cc77390c115e6c2899'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
  - justification
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5879c8aa, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the backend signer key holds 13,249.3695447 of 13,249.3695485 TIFDAO, so the money is
    the operator''s own, not users''; unfixed: not third-party; the loser is the signer itself, which sends its
    own sell (burns and pays msg.sender) and can vouch in that transaction, so the amended text covers it and the
    card belongs in fixed/; what-2 and title: ''holders cannot make the key vouch'' is false for the only real holder,
    the key itself (the card was edited after this answer)'
- who: reader-193, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TIFDAO index fund Main: buy and sell need a signature from BACKEND_ADDRESS, a constant (Validate.sol
    13, 179, 220; ecrecover only), and sell burns and pays the caller. PQ-17 INFORMATIONAL migration notice. Correction
    by the reader on the refuter''s objection: the backend key itself holds 13,249.3695447 of the 13,249.3695485
    TIFDAO shares at the block, so the money is the operator''s own and the key sends its own sales and can vouch:
    covered under the owner''s PQ-17 ruling of 2026-12-19 (no unfixed), whose operator; title, what-2 and action
    rewritten, the refuter''s backend-bal check added. Users hold 0.0000038 shares.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. TIFDAO index fund Main: buy and sell need a signature from BACKEND_ADDRESS, a constant (Validate.sol 13, 179, 220; ecrecover only), and sell burns and pays the caller. PQ-17 INFORMATIONAL migration notice. Correction by the reader on the refuter's objection: the backend key itself holds 13,249.3695447 of the 13,249.3695485 TIFDAO shares at the block, so the money is the operator's own and the key sends its own sales and can vouch: covered under the owner's PQ-17 ruling of 2026-12-19 (no unfixed), whose operator; title, what-2 and action rewritten, the refuter's backend-bal check added. Users hold 0.0000038 shares."
  claims: "deb3ae8c9815d28440fc50a8119848d2363f8e9d81ab69b264da00a7d2024af8"
- who: "skylenet:T-01a29a1f-06b7-72ef-9659-472d25d024ea, Amazon Ergo"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the backend key holds all but 0.0000038 of the TIFDAO supply, so the money at stake is its own. sell
    is external and checks the backend signature over msg.sender, burns the caller''s TIFDAO and pays the caller
    (sell-sender, burn, payout), so the key sends its own sale and its account can vouch for that signature in the
    same transaction. BACKEND_ADDRESS is a private constant with no setter, so vouching or selling first is the
    only path.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: users send the key's signature and lose the buy or sale; BACKEND_ADDRESS is a constant; they cannot make the key vouch"
  claims: "2465cd26ae831e86f68ff83b36bdf36636ed8afcc67dd5a1774b18c0f173016f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: holders other than the key's own account lose, and nothing replaces the key or the code. The checks were re-read at the card's block."
  claims: "a941e33305b979633bd8613fe631b2de387180759aceff5012c16cb80c6180bd"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: other holders' shares lock for good; the backend key is fixed in code and no upgrade exists."
  claims: "a941e33305b979633bd8613fe631b2de387180759aceff5012c16cb80c6180bd"
related: []
---

## What happens

This index fund mints and redeems its TIFDAO shares only with a signature from one backend key fixed in its code. If that key's account takes real code, users who send a buy or a sale are refused and cannot make it vouch. The key itself holds all but a dust amount of the shares.

## Evidence

- [Validate](https://etherscan.io/address/0x5879c8aa0cd837b9b39183cc77390c115e6c2899#code) compares every recovered signer with the constant BACKEND_ADDRESS.
- [sell](https://etherscan.io/address/0x5879c8aa0cd837b9b39183cc77390c115e6c2899#code) burns the caller's TIFDAO and pays the caller only after the backend signature checks out.
- [The backend key](https://etherscan.io/address/0xb6c5fc0e67767769dfa68d961fdc550af76d5959) is a plain account without code that has sent 183 transactions.

## Reviewer notes

### Mechanism

buy, sell, sellRemovedToken and reinvestFundEther each run a modifier that calls isValidSignature* (Validate.sol). Each hashes the call's inputs with msg.sender, adds the Ethereum Signed Message prefix, recovers the signer with ecrecover (_recoverSigner, line 311) and returns false unless it equals BACKEND_ADDRESS, a private constant (line 13); the modifier then reverts. sell burns the caller's TIFDAO (Main.sol line 601), swaps the fund's largest token for ETH and pays the caller (Swap.sol line 124). Users send these calls themselves with a signature from the team's signing server. Main holds the minter role of the TIFDAO token, whose supply is 13,249 tokens at the block. Amended text: users who buy or sell send the key's signature and lose the trade when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the key: BACKEND_ADDRESS is a compile-time constant (Validate.sol line 13); no function writes it, and the contract is not a proxy.
- Ruled out: an exit without the signature: the governance role can only add or remove index tokens, and selling a removed token also needs the backend signature (sellRemovedToken); no withdraw or sweep function exists in the source.
- Ruled out: the backend already having code: at the block it has no code and nonce 183.
- Ruled out: the fixed 50,000 gas for paused() calls: that is not a call to the recovery precompile.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: sorted to fixed/: the backend key holds nearly the whole TIFDAO supply and sends its own sales,
  so its account can vouch in that transaction.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-25: #5326: INFORMATIONAL to CRITICAL under R3/R4 (the owner, 2026-12-25): holders other than the key's own account lose, and nothing replaces the key or the code.
