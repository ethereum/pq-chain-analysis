---
id: palette-817f7723-signed-shortcut-lost
format: 2
title: Palette holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to approve, and only by moving its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  name: Palette
  code: verified
  code_url: https://etherscan.io/address/0x817f772398fe3d804ecfd418b944eab7ce662ca3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbabb6638172865996b1480210d8f2d4ed0fe9a52'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Tell holders that permit stops once their account takes real code; approve and erc20Approve keep working.
evidence_level: source
checks:
- id: name
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/Palette.sol
  line: 26
  has: contract Palette is ERC404U16, Ownable {
  says: the verified contract is named Palette and builds on ERC404U16
  for:
  - what
- id: what-is
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/Palette.sol
  lines:
  - 20
  - 21
  has: An experimental ERC404 token with phased airdrop claims that combines * the best of ERC20 and ERC721 into
    a single contract.
  says: the source describes Palette as an ERC404 token that combines ERC20 and ERC721
  for:
  - what
- id: permit-fn
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/404/ERC404U16.sol
  line: 432
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: permit-guards
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/404/ERC404U16.sol
  lines:
  - 444
  - 454
  has: if (deadline_ < block.timestamp) { revert PermitDeadlineExpired(); } if (value_ > ID_ENCODING_PREFIX && value_
    != type(uint256).max) { revert InvalidApproval(); } if (spender_ == address(0)) { revert InvalidSpender(); }
  says: before the recovery permit checks the deadline, the amount and the spender, all arguments of the call; it
    reads no stored flag
  for:
  - what
- id: permit-range
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/404/ERC404U16.sol
  line: 448
  has: if (value_ > ID_ENCODING_PREFIX && value_ != type(uint256).max) {
  says: permit refuses amounts in the NFT id range, except the maximum value
  for:
  - evidence-2
- id: recover
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/404/ERC404U16.sol
  line: 457
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/404/ERC404U16.sol
  lines:
  - 481
  - 483
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) { revert InvalidSigner(); }
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/404/ERC404U16.sol
  line: 485
  has: allowance[recoveredAddress][spender_] = value_;
  says: permit sets the signing holder's own ERC-20 allowance for the spender
  for:
  - what
  - whose
- id: approve-range
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/404/ERC404U16.sol
  line: 202
  has: if (valueOrId_ > ID_ENCODING_PREFIX && valueOrId_ != type(uint256).max)
  says: approve treats as an NFT approval exactly the amounts permit refuses
  for:
  - evidence-2
- id: approve-routes
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/404/ERC404U16.sol
  lines:
  - 205
  - 207
  has: '} else { return erc20Approve(spender_, valueOrId_); }'
  says: approve sends every other amount to erc20Approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sets
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/404/ERC404U16.sol
  line: 244
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: trading-guard
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/Palette.sol
  lines:
  - 146
  - 150
  has: if (tradingStarted == false) { /// @dev Exempt mints as well as transfers from the owner. if ($from != address(0)
    && $from != owner()) { revert LibPalette.TokenLoading(); }
  says: while tradingStarted is false, transfers revert unless they are mints or sent by the owner
  for:
  - notes
- id: trading-set
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/Palette.sol
  lines:
  - 302
  - 304
  has: function setTradingStarted() public onlyOwner { tradingStarted = true; }
  says: the owner's setTradingStarted can only set the flag to true
  for:
  - what
- id: seed
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/Palette.sol
  line: 174
  has: _mintERC20($owner, SUPPLY_RETAINED);
  says: the constructor mints the creator's supply at this address
  for:
  - notes
- id: trading
  call: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  fn: tradingStarted()(bool)
  is: true
  says: trading has started, so an allowance set by permit can be spent
  for:
  - what
- id: owner
  call: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  fn: owner()(address)
  is: '0xbabb6638172865996b1480210d8f2d4ed0fe9a52'
  says: the owner, the only caller of setTradingStarted, at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  has: 0b135d3f
  absent: true
  says: the code does not hold the ERC-1271 selector in its form shifted by one bit either
  for:
  - evidence-1
  - what
- id: balances
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/404/ERC404U16.sol
  lines:
  - 45
  - 46
  has: /// @dev Balance of user in ERC-20 representation mapping(address => uint256) public balanceOf;
  says: the token's balances belong to its users
  for:
  - whose
- id: cap
  source: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  file: src/Palette.sol
  line: 32
  has: uint256 public constant MAX_TOTAL_SUPPLY = 6969 * 10 ** 18;
  says: the supply cap fixed in the code
  for:
  - notes
- id: supply
  call: '0x817f772398fe3d804ecfd418b944eab7ce662ca3'
  fn: totalSupply()(uint256)
  is: '6969000000000000000000'
  says: the whole supply allowed by the cap exists at the block, so the token is in use at this address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-817f7723, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Palette is a token of the ERC-404 kind. permit is its only function that recovers a signature:
    ecrecover compared with the owner named in the call, no ERC-1271 path; approve (erc20Approve) is the direct
    twin for the same amounts. PQ-19, INFORMATIONAL (was LOW): a holder whose account takes real code loses only
    permit. Live at the block: trading has started and cannot be switched off, and the supply is at its cap of 6,969.
    Another Palette deployment, 0x553afe64, has its own filed card; it is a different address with different code,
    named in ruled_out. No team is named. No correction by the reader; the refuter agreed.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts unless ecrecover == owner_ (ERC404U16.sol 457-483); approve and erc20Approve set msg.sender's allowance for the same amounts (202-207, 244); permit reads no flag, tradingStarted() true."
  claims: "72bc60e1ad7b2d7ac110d1127d904f79fbc4f96ecf15c37a1644f04374c0d082"
related: []
---

## What happens

Palette is an ERC-404 token: ERC-20 and ERC-721 in one. A holder approves a spender by an ECDSA-signed permit or by calling approve. Permit is live: it has no pause, and trading has started. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x817f772398fe3d804ecfd418b944eab7ce662ca3#code) recovers the signer with ecrecover and requires it to equal the owner named in the call; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0x817f772398fe3d804ecfd418b944eab7ce662ca3#code) sets the caller's own allowance without a signature, for the same amounts permit accepts.

## Reviewer notes

### Mechanism

permit (ERC404U16.sol, lines 432-489) reverts on a past deadline (444), an amount in the NFT id range (448) or a zero spender (452), then builds an EIP-712 digest with the holder's nonce, recovers the signer with ecrecover (457) and requires it to equal owner_ (481) before it sets allowance[owner][spender] (485). It reads no stored flag: the state it touches is nonces and allowance. approve (192-210) sends the same amounts to erc20Approve (230-249), which sets allowance[msg.sender][spender] (244) with no signature; both refuse a zero spender. An allowance is spent through erc20TransferFrom (333-363) and Palette's _transferERC20 (Palette.sol, 444-454): while tradingStarted is false its onlyTrading modifier (144-154) lets only mints and the owner send. setTradingStarted (302-304) can only set the flag to true, and it is true at the block. No ERC-1271 selector is in the code. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so its permit reverts with InvalidSigner; an account with an EIP-7702 delegation still recovers. The holder still approves by a direct call, and transfers need no signature. Nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: another function that recovers a signature: ecrecover appears once in the verified source (ERC404U16.sol, line 457); the airdrop mint checks a Merkle proof for msg.sender (Palette.sol, lines 228-250).
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the code, nor the form shifted by one bit (0b135d3f), and permit has no such branch (lines 432-489).
- Ruled out: a missing direct twin: approve and erc20Approve set the caller's own allowance for the amounts permit accepts (lines 202-206 and 244); permit refuses NFT ids (line 448), so no NFT approval depends on it.
- Ruled out: a closed or dormant path: permit reads no flag, pause or phase; tradingStarted(), which gates spending an allowance, is true at the block and no function sets it back (Palette.sol, line 303).
- Ruled out: a fixed gas amount for the recovery: permit uses Solidity's ecrecover, which forwards the gas that is left.
- Ruled out: an address not in use: this is the token itself, not a proxy; totalSupply() equals the cap of Palette.sol line 32 at the block, and the dossier counts 25 transactions in the 90 days to it.
- Ruled out: a duplicate of palette-553afe64-signed-shortcut-lost: that card is for another address, 0x553afe6468949e0685959022217336717df5fbe8, with other code (its contract line builds on ERC404, this one on ERC404U16); each address has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
