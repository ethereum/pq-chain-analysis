---
id: bridgeeth-d55aa36a-own-signature-only-exit
format: 2
title: Meta Shiba bridge cannot credit users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the admin sends mint and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  name: BridgeEth
  code: verified
  code_url: https://etherscan.io/address/0xd55aa36ac81d9b49461c4311f22322b409cf4fd3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xed708471d98d8f005da0c7f83cbb5d628e7ec27b'
value:
  usd: 25
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Credit each user's pending transfers before that user's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: mint-admin
  source: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  file: bridgeETH.sol
  line: 130
  has: require(msg.sender == admin, "only admin");
  says: mint can be sent by the admin alone
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-sig
  source: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  file: bridgeETH.sol
  line: 132
  has: require(recoverSigner(message, signature) == to , 'wrong signature');
  says: the recovered signer must be the user who is credited
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  file: bridgeETH.sol
  line: 172
  has: return ecrecover(message, v, r, s);
  says: the signer is recovered with ecrecover, with no other way to approve
  for:
  - evidence-1
  - what
- id: credit
  source: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  file: bridgeETH.sol
  line: 138
  has: accounts[to].tokens += amount;
  says: mint adds the tokens to the user's credit; no other line of the contract adds to it
  for:
  - action
  - what
- id: withdraw
  source: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  file: bridgeETH.sol
  lines:
  - 109
  - 121
  has: bool succ = token.transfer(msg.sender, accounts[msg.sender].tokens);
  says: withdraw pays the caller its credit and checks no signature
  for:
  - evidence-2
- id: deposit
  source: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  file: bridgeETH.sol
  line: 85
  has: token.transferFrom(msg.sender, address(this), amount);
  says: users' deposits are held by this contract
  for:
  - notes
- id: set-token
  source: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  file: bridgeETH.sol
  lines:
  - 66
  - 69
  has: token = IERC20(_token);
  says: the admin can point the bridge at another token
  for:
  - notes
- id: admin
  call: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  fn: admin()(address)
  args: []
  is: '0xed708471d98d8f005da0c7f83cbb5d628e7ec27b'
  says: the admin at the block
  for:
  - notes
- id: admin-eoa
  code: '0xed708471d98d8f005da0c7f83cbb5d628e7ec27b'
  is: empty
  says: the admin is an ordinary account without code
  for:
  - notes
- id: mint-open
  call: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  data: '0x731133e900000000000000000000000025b17f3ef786ba7a54c0b6f5ad8d6a4c59b9fff10000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000416260bf86b1201b39ecbb7390b3a1426da2cd71a6f0ce2fcf1f175033880bf2a115447262b0df7cf5e849fb2d35d96db51302e1b531cc92bd859439ae7c98bb8f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xed708471d98d8f005da0c7f83cbb5d628e7ec27b'
  is: 0x
  says: a mint sent by the admin with the signature of a fresh test key for its own address passes at the block,
    so the path is open
  for:
  - what
- id: mint-other
  call: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  data: '0x731133e900000000000000000000000025b17f3ef786ba7a54c0b6f5ad8d6a4c59b9fff10000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000416260bf86b1201b39ecbb7390b3a1426da2cd71a6f0ce2fcf1f175033880bf2a115447262b0df7cf5e849fb2d35d96db51302e1b531cc92bd859439ae7c98bb8f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x25b17f3ef786ba7a54c0b6f5ad8d6a4c59b9fff1'
  reverts_with: only admin
  says: the same call sent by the user who signed is refused
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  has: 1626ba7e
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - what
- id: token
  call: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  fn: token()(address)
  args: []
  is: '0x9cf77be84214beb066f26a4ea1c38ddcc2afbcf7'
  says: the bridge pays in this token
  for:
  - what
- id: token-name
  call: '0x9cf77be84214beb066f26a4ea1c38ddcc2afbcf7'
  fn: name()(string)
  args: []
  is: Meta Shiba
  says: the token's name on chain
  for:
  - what
- id: held
  call: '0x9cf77be84214beb066f26a4ea1c38ddcc2afbcf7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  is: '33102078491206977863426618284'
  says: the bridge holds 33.1 billion of the token
  for:
  - notes
- id: pay-fails
  call: '0x9cf77be84214beb066f26a4ea1c38ddcc2afbcf7'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x25b17f3ef786ba7a54c0b6f5ad8d6a4c59b9fff1'
  - '1000000000000000000'
  from: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  reverts_with: INSUFFICIENT_OUTPUT_AMOUNT
  says: a token transfer out of the bridge reverts at the block, inside the token's own swap
  for:
  - evidence-3
  - what
- id: token-swap
  source: '0x9cf77be84214beb066f26a4ea1c38ddcc2afbcf7'
  file: MSHIBA.sol
  lines:
  - 1054
  - 1062
  has: swapAndLiquify(contractTokenBalance);
  says: a transfer that does not come from the pool first sells the token's collected fees
  for:
  - evidence-3
  - what
- id: pool
  call: '0x847e0b52589c9e6fa2dcc42b8ffb34ec924d4cf8'
  fn: getReserves()(uint112,uint112,uint32)
  args: []
  is:
  - '23924288757'
  - '1'
  - '1773917099'
  says: the token's trading pool holds 1 wei of WETH, so that sale returns nothing
  for:
  - evidence-3
  - what
- id: repair
  call: '0x9cf77be84214beb066f26a4ea1c38ddcc2afbcf7'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x25b17f3ef786ba7a54c0b6f5ad8d6a4c59b9fff1'
  - '1000000000000000000'
  from: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x5de5ef7c5962ec6309657f2f9117d2589d3b6c434e4b43c2f044b199d8a6754b': '0x0000000000000000000000000000000000000000000000000000000000000002'
    '0x847e0b52589c9e6fa2dcc42b8ffb34ec924d4cf8':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x69bbd3ab00000000000000000000000000020000000000000000000591ffacf5'
  is: true
  says: the same transfer passes when the pool holds and records 2 wei of WETH instead of 1 (a hypothetical state)
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code unless that account vouched in the same transaction; an EIP-7702
    delegation still recovers
  for:
  - action
  - justification
  - what
- id: msg-free
  source: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  file: bridgeETH.sol
  line: 131
  has: keccak256(abi.encodePacked(to, amount, nonce ))
  says: the signed message names the account, an amount and a number, and no deposit; the admin chooses which account
    it credits
  for:
  - what
- id: other-account
  call: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  data: '0x731133e900000000000000000000000025b17f3ef786ba7a54c0b6f5ad8d6a4c59b9fff10000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000416260bf86b1201b39ecbb7390b3a1426da2cd71a6f0ce2fcf1f175033880bf2a115447262b0df7cf5e849fb2d35d96db51302e1b531cc92bd859439ae7c98bb8f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xed708471d98d8f005da0c7f83cbb5d628e7ec27b'
  is: 0x
  says: the admin's mint passes for a fresh account that never used the bridge, once that account signs
  for:
  - what
- id: fee-line
  source: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  file: bridgeETH.sol
  line: 112
  has: require(msg.value >= accounts[msg.sender].gas, "insufficient fees");
  says: the ETH a user sends with withdraw is a fee
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  is: '14000487633292432'
  says: the bridge's ETH, the whole $25
  for:
  - whose
- id: withdraw-tx
  tx: '0xc326b5edf4ad8d3d64a5a2766d49d44ac668332982108b8b7fb16a28758e9930'
  to: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  ok: true
  says: the transaction that brought the ETH is a call to the bridge that succeeded
  for:
  - whose
- id: withdraw-today
  call: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  data: '0x3ccfd60b'
  from: '0x25b17f3ef786ba7a54c0b6f5ad8d6a4c59b9fff1'
  override:
    '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3':
      stateDiff:
        '0x7359f77b09933cec45f2d020c6d0edfdc1a904f92781e433390cad877326851f': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  reverts_with: INSUFFICIENT_OUTPUT_AMOUNT
  says: with a credit of one token written in, withdraw reverts at the block in the token's own swap
  for:
  - notes
- id: mint-pay
  source: '0xd55aa36ac81d9b49461c4311f22322b409cf4fd3'
  file: bridgeETH.sol
  line: 136
  has: uint256 _burn = calculateBurnFee(amount);
  says: mint burns the 0.5% fee and credits the user, paying the admin nothing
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
- who: r-d55aa36a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact should be liveness, not funds-locked: nothing in mint ties a credit to a deposit, so the
    admin can credit another account of the same user once that account signs, and withdraw then pays it as it pays
    anyone. Only the migrated account''s signed credit stops.; whose should be operator, not users: value.usd is
    0.014 ETH that a user paid as the withdraw fee, and no function returns ETH to users. The users'' deposits are
    Meta Shiba, which is not in the $25.; what-3 says the user gets no credit; (the card was edited after this answer)'
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeEth for Meta Shiba: the user signs, only the admin sends mint, which recovers the signature
    and credits the user. A user''s account with real code can''t be credited unless it vouches first. PQ-16, INFORMATIONAL,
    unfixed: no-vouch (15:00 interim); the census said third-party. Payouts fail today because the token''s pool
    holds 1 wei of WETH. The refuter objected on three points, and the reader corrected them: impact is liveness
    (the admin can credit another account of the user), whose is operator (the 0.014 ETH is a withdrawal fee), and
    What happens names the other account.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. BridgeEth for Meta Shiba: the user signs, only the admin sends mint, which recovers the signature and credits the user. A user's account with real code"
  claims: "bd8d6f0d7921702dab7e28aeccc978bc6f4be8f11adb07aee6b2742ba55cc8a6"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the admin sends mint; mint burns the 0.5% fee and credits the user, paying the admin nothing, so the admin is a set party that earns nothing and no-vouch stays"
  claims: "730691d6cae5639b698ce8ab4f1ff5c0b80a902e5a8e84659655ad23ac745b75"
related: []
---

## What happens

This bridge credits a user's Meta Shiba only when its admin submits the user's own signature. The admin is a set party and earns nothing by mint. It is open, but payouts fail today until the token's pool gets WETH; the admin can credit another account the user signs with.

## Evidence

- [mint](https://etherscan.io/address/0xd55aa36ac81d9b49461c4311f22322b409cf4fd3#code), line 130, accepts the admin as sender; line 132 requires the recovered signer to be the credited user.
- [withdraw](https://etherscan.io/address/0xd55aa36ac81d9b49461c4311f22322b409cf4fd3#code), lines 109 to 121, pays the caller tokens already credited and checks no signature.
- [The token](https://etherscan.io/address/0x9cf77be84214beb066f26a4ea1c38ddcc2afbcf7#code) sells its collected fees before a transfer; its pool holds 1 wei of WETH, so the sale fails.

## Reviewer notes

### Mechanism

mint (lines 123-152) is sent by the admin (line 130), recovers the signer of (to, amount, nonce) with ecrecover (lines 131-132, 172) and requires it to equal the credited user. It then adds the amount less a 0.5% fee to accounts[to].tokens (line 138), the one line that adds credit. withdraw (lines 109-121) pays that credit to its caller, without a signature. The signer is the user, the sender is the admin, and the user loses: its wallet can vouch only if the admin's transaction calls it before the recovery. The admin is a set party that earns nothing by mint: mint burns the 0.5% fee and credits the user, paying the admin nothing (check mint-pay), so the admin loses nothing if the check fails and no-vouch stays under the owner's sender ruling. Payouts at the block: the token's transfer first sells the fees it has collected into its trading pool, which holds 1 wei of WETH, so the sale returns nothing and the transfer reverts. Any WETH sent to the pool and recorded there lets the transfer pass (shown with 2 wei); the admin can also point the bridge at another token (lines 66-69). Neither changes the signature check. Impact is liveness: the signed message names no deposit, so the admin can credit another account of the user. The bridge's 0.014 ETH is a fee a user paid with withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code has no isValidSignature selector.
- Ruled out: a direct call by the user: mint sent by the user who signed reverts with 'only admin', and withdraw pays only what mint credited.
- Ruled out: a closed path: a mint from the admin with a valid test signature passes at the block, the admin is set and has no code, and the contract has no pause.
- Ruled out: tokens already credited: withdraw takes no signature, so this change does not stop them; the token's own transfer does today.
- Ruled out: PQ-15: the signer is the one who loses, and nobody else relies on the signature.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the admin sends mint and earns nothing; stays no-vouch.
