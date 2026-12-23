---
id: pton-00d1edce-signed-shortcut-lost
format: 2
title: PTON holders whose accounts take real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; transfer still moves
  its tokens.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  name: PTON
  code: verified
  code_url: https://etherscan.io/address/0x00d1edce8e7c617891ff76224dff501c568f1ce0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that signed transfers stop once their account takes real code; a direct transfer keeps working.
evidence_level: source
checks:
- id: wrap
  source: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  file: src/PTON.sol
  lines:
  - 10
  - 12
  has: 'PTON — PayableTON: a 1:1 wrapper over TON that adds EIP-3009.'
  says: PTON is a one-to-one wrapper over TON that adds EIP-3009 signed transfers
  for:
  - what
- id: ton
  call: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: ton()(address)
  is: '0x2be5e8c109e2197D077D13A82dAead6a9b3433C5'
  says: the wrapped token is 0x2be5e8c1
  for:
  - what
- id: ton-name
  call: '0x2be5e8c109e2197d077d13a82daead6a9b3433c5'
  fn: name()(string)
  is: Tokamak Network Token
  says: 0x2be5e8c1 is Tokamak Network Token (TON)
  for:
  - what
- id: deposit-src
  source: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  file: src/PTON.sol
  lines:
  - 57
  - 67
  has: ton.safeTransfer(msg.sender, amount);
  says: deposit takes TON and mints the same amount of PTON; withdraw burns the caller's PTON and returns the same
    amount of TON, with no signature
  for:
  - evidence-2
  - what
- id: backing
  call: '0x2be5e8c109e2197d077d13a82daead6a9b3433c5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  is: 52700369446722054896
  says: PTON holds 52.700369 TON, equal to its supply
  for:
  - what
- id: supply
  call: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: totalSupply()(uint256)
  is: 52700369446722054896
  says: the PTON supply is 52.700369 tokens (18 decimals)
  for:
  - what
  - whose
- id: twa
  source: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  file: src/PTON.sol
  lines:
  - 79
  - 95
  has: _transfer(from, to, value);
  says: transferWithAuthorization checks the window and the authorization, then moves the named holder's tokens
  for:
  - evidence-1
  - what
- id: recover
  source: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  file: src/PTON.sol
  line: 164
  has: address recovered = ECDSA.recover(digest, v, r, s);
  says: the signer of the EIP-712 digest is recovered with OpenZeppelin's ECDSA library
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  file: src/PTON.sol
  line: 165
  has: if (recovered != from) revert InvalidSignature();
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  file: src/PTON.sol
  lines:
  - 116
  - 124
  has: address recovered = ECDSA.recover(digest, v, r, s);
  says: cancelAuthorization recovers the authorizer the same way and marks the nonce used
  for:
  - what
- id: ecdsa-zero
  source: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: the library turns a zero recovery into an InvalidSignature error; ecrecover is called with all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-throw
  source: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  call: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  data: '0xe3ee160e0000000000000000000000007c23a90063f7ea1bbfb96db5b50ec6be758949870000000000000000000000003ec2c9fb15c222aa273f3f2f20a740fa86b4f6180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000008151000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a signed transfer whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - evidence-1
  - what
- id: live
  call: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  data: '0xe3ee160e0000000000000000000000007c23a90063f7ea1bbfb96db5b50ec6be758949870000000000000000000000003ec2c9fb15c222aa273f3f2f20a740fa86b4f6180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000008151000000000000000000000000000000000000000000000000000000000000001b2e74aab3e388c96a136f0cf17b498245f286b42332732a32af90832540390e665685fb289e972ca2697ce63ca31f4c4696c725ee84cbdf30fa71fdb0f35fa200'
  is: 0x
  says: 'a zero-value transferWithAuthorization correctly signed by a fresh key succeeds at the block: the signed
    path is open'
  for:
  - what
- id: transfer-src
  source: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 104
  - 108
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-fn
  selector: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: transfer(address,uint256)
  says: transfer is in the runtime code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder's account through the legacy ERC-1271 interface
  for:
  - action
  - evidence-1
  - what
- id: no-owner
  selector: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-pause
  selector: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: paused()
  absent: true
  says: the code has no pause switch
  for:
  - what
- id: faucet-off
  call: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: faucetEnabled()(bool)
  is: false
  says: the faucet is off, so PTON is minted only against deposited TON
  for:
  - what
- id: bal-w
  call: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3ec2c9fb15c222aa273f3f2f20a740fa86b4f618'
  is: 15026629446722054896
  says: wallet 0x3ec2c9fb holds 15.026629 PTON
  for:
  - what
  - whose
- id: bal-v1
  call: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x347eadca53944ccbe1f43ad71bd25677df10ea5f'
  is: 27257245000000000000
  says: vault 0x347eadca holds 27.257245 PTON
  for:
  - what
  - whose
- id: bal-v2
  call: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x091365301a461beefd5e2fe1bd244befce274f5c'
  is: 8416495000000000000
  says: vault 0x09136530 holds 8.416495 PTON
  for:
  - what
  - whose
- id: bal-v3
  call: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1072f70e7c490e460fa72ac4171f7add1ef2d79f'
  is: 2000000000000000000
  says: vault 0x1072f70e holds 2 PTON; the four balances add up to the supply
  for:
  - what
  - whose
- id: w-eoa
  code: '0x3ec2c9fb15c222aa273f3f2f20a740fa86b4f618'
  is: empty
  says: wallet 0x3ec2c9fb has no code at the block
  for:
  - what
  - whose
- id: admin-v1
  call: '0x347eadca53944ccbe1f43ad71bd25677df10ea5f'
  fn: admin()(address)
  is: '0x3ec2c9fb15C222Aa273F3f2F20a740FA86b4F618'
  says: vault 0x347eadca's admin is wallet 0x3ec2c9fb
  for:
  - whose
- id: admin-v2
  call: '0x091365301a461beefd5e2fe1bd244befce274f5c'
  fn: admin()(address)
  is: '0x5b85411Afe4879B3A9DE1De93b5e83c75B6BB0bB'
  says: vault 0x09136530's admin is 0x5b85411a
  for:
  - whose
- id: admin-v3
  call: '0x1072f70e7c490e460fa72ac4171f7add1ef2d79f'
  fn: admin()(address)
  is: '0x5b85411Afe4879B3A9DE1De93b5e83c75B6BB0bB'
  says: vault 0x1072f70e's admin is 0x5b85411a
  for:
  - whose
- id: deploy
  tx: '0x7c6584923f506de07b3e7f4b8732ddab3fb589224e9beebd837204a1caa0a1b5'
  ok: true
  says: PTON's creation transaction, sent by 0x5b85411a at block 25,108,904, succeeded
  for:
  - whose
- id: v1-pton
  bytecode: '0x347eadca53944ccbe1f43ad71bd25677df10ea5f'
  has: 00d1edce8e7c617891ff76224dff501c568f1ce0
  says: vault 0x347eadca's code holds this address
  for:
  - what
- id: v2-pton
  bytecode: '0x091365301a461beefd5e2fe1bd244befce274f5c'
  has: 00d1edce8e7c617891ff76224dff501c568f1ce0
  says: vault 0x09136530's code holds this address
  for:
  - what
- id: v3-pton
  bytecode: '0x1072f70e7c490e460fa72ac4171f7add1ef2d79f'
  has: 00d1edce8e7c617891ff76224dff501c568f1ce0
  says: vault 0x1072f70e's code holds this address
  for:
  - what
- id: v1-twa
  bytecode: '0x347eadca53944ccbe1f43ad71bd25677df10ea5f'
  has: 63e3ee160e
  says: vault 0x347eadca's code calls transferWithAuthorization
  for:
  - what
- id: v2-twa
  bytecode: '0x091365301a461beefd5e2fe1bd244befce274f5c'
  has: 63e3ee160e
  says: vault 0x09136530's code calls transferWithAuthorization
  for:
  - what
- id: v3-twa
  bytecode: '0x1072f70e7c490e460fa72ac4171f7add1ef2d79f'
  has: 63e3ee160e
  says: vault 0x1072f70e's code calls transferWithAuthorization
  for:
  - what
- id: v3-dep
  selector: '0x1072f70e7c490e460fa72ac4171f7add1ef2d79f'
  fn: depositX402(address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32,bytes32)
  says: vault 0x1072f70e has a depositX402 function
  for:
  - evidence-3
  - what
- id: v1-unpaused
  call: '0x347eadca53944ccbe1f43ad71bd25677df10ea5f'
  fn: paused()(bool)
  is: false
  says: vault 0x347eadca is not paused
  for:
  - notes
- id: v1-before
  code: '0x347eadca53944ccbe1f43ad71bd25677df10ea5f'
  is: empty
  at: 25279425
  says: vault 0x347eadca did not exist at block 25,279,425
  for:
  - notes
- id: v1-after
  code: '0x347eadca53944ccbe1f43ad71bd25677df10ea5f'
  is: contract
  at: 25279426
  says: vault 0x347eadca exists from block 25,279,426, later than PTON
  for:
  - notes
- id: relay-tx
  tx: '0x1dbffe71ec090bce76c34fdc859f9d56285abf9f1b9bcc7380adf2c54cf1ea8e'
  to: '0x1072f70e7c490e460fa72ac4171f7add1ef2d79f'
  ok: true
  says: a call to depositX402 of vault 0x1072f70e succeeded at block 25,109,532
  for:
  - evidence-3
- id: relay-auth
  logs: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  topic: '0x98de503528ee59b575ef0c0a2576a82497bfc029a5685b209e9ec333479b10a5'
  from: 25109532
  to: 25109532
  count: 1
  has: 3ec2c9fb15c222aa273f3f2f20a740fa86b4f618
  says: PTON logs one AuthorizationUsed by wallet 0x3ec2c9fb in that block
  for:
  - evidence-3
- id: relay-bal-before
  call: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1072f70e7c490e460fa72ac4171f7add1ef2d79f'
  is: 0
  at: 25109531
  says: vault 0x1072f70e held no PTON before block 25,109,532
  for:
  - evidence-3
- id: relay-bal-after
  call: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1072f70e7c490e460fa72ac4171f7add1ef2d79f'
  is: 2000000000000000000
  at: 25109532
  says: vault 0x1072f70e holds 2 PTON after block 25,109,532
  for:
  - evidence-3
- id: relay-w-before
  call: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3ec2c9fb15c222aa273f3f2f20a740fa86b4f618'
  is: 11000000000000000000
  at: 25109531
  says: wallet 0x3ec2c9fb held 11 PTON before block 25,109,532
  for:
  - evidence-3
- id: relay-w-after
  call: '0x00d1edce8e7c617891ff76224dff501c568f1ce0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3ec2c9fb15c222aa273f3f2f20a740fa86b4f618'
  is: 9000000000000000000
  at: 25109532
  says: wallet 0x3ec2c9fb holds 9 PTON after block 25,109,532
  for:
  - evidence-3
- id: relay-nonce-before
  nonce: '0x3ec2c9fb15c222aa273f3f2f20a740fa86b4f618'
  is: 99
  at: 25109531
  says: wallet 0x3ec2c9fb had sent 99 transactions before block 25,109,532
  for:
  - evidence-3
- id: relay-nonce-after
  nonce: '0x3ec2c9fb15c222aa273f3f2f20a740fa86b4f618'
  is: 99
  at: 25109532
  says: 'wallet 0x3ec2c9fb sent no transaction in block 25,109,532: its 2 PTON moved by its signature'
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-00d1edce, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PTON (Tokamak TON wrapper): EIP-3009 transferWithAuthorization is ECDSA only, so a holder with
    real code loses it but keeps transfer and withdraw; no owner or pause, so live. The x402 vaults verify nothing
    themselves (they call transferWithAuthorization and credit in the same call), and a holder can already void
    an authorization by cancelAuthorization or a transfer: PQ-19, not PQ-15. All 52.7 PTON is the team''s (operator
    0x3ec2 and its vaults) (whose = operator). LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish live ECDSA-only authorizations, surviving direct transfers, backing, holdings and relayed use; no duplicate covers this PQ-19 issue."
  claims: "bd07643215824e4c6e75ee3a6482a33cfb0fedae02826a32889e37c8038bdbbc"
related: []
---

## What happens

PTON wraps Tokamak Network's TON one to one; a holder moves tokens by a signed authorization or by a direct transfer. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working. The path is open; one wallet and three deposit vaults hold all 52.7 PTON.

## Evidence

- [transferWithAuthorization](https://etherscan.io/address/0x00d1edce8e7c617891ff76224dff501c568f1ce0#code) accepts only an ECDSA signature of the named holder; a zero recovery reverts with ECDSAInvalidSignature().
- [transfer and withdraw](https://etherscan.io/address/0x00d1edce8e7c617891ff76224dff501c568f1ce0#code) move the caller's own tokens, or return its TON, with no signature.
- [A vault deposit](https://etherscan.io/tx/0x1dbffe71ec090bce76c34fdc859f9d56285abf9f1b9bcc7380adf2c54cf1ea8e) moved 2 PTON of wallet 0x3ec2c9fb by its signature; the wallet sent nothing in that block.

## Reviewer notes

### Mechanism

transferWithAuthorization (PTON.sol, lines 79-95) checks the validity window, then _useAuthorization rejects a zero from or to and a used nonce, builds the EIP-712 digest and recovers the signer with OpenZeppelin ECDSA.recover (line 164), requiring it to equal from (line 165); _transfer then moves the tokens. receiveWithAuthorization adds msg.sender == to; cancelAuthorization (lines 116-124) recovers the authorizer the same way. The library turns a zero recovery into ECDSAInvalidSignature() (ECDSA.sol, lines 148-151 and 172-173). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so its signed transfers and cancellations revert with ECDSAInvalidSignature(); an EIP-7702 delegation still recovers. Neither ERC-1271 selector is in the code. transfer (ERC20.sol, lines 104-108) moves the caller's own tokens and withdraw (PTON.sol, lines 63-67) returns its TON, both without a signature. There is no owner or pause and the faucet is off; a zero-value transfer correctly signed by a fresh key succeeds at the block. PTON holds 52.70 TON against a supply of 52.70 PTON, held by wallet 0x3ec2c9fb (no code) and three deposit vaults whose code holds this address and calls transferWithAuthorization: 0x347eadca, administered by 0x3ec2c9fb, and 0x09136530 and 0x1072f70e, administered by 0x5b85411a, which created PTON. At block 25,109,532 a depositX402 call moved 2 PTON of 0x3ec2c9fb into vault 0x1072f70e by its signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and the signed functions recover with ECDSA only (lines 146-169, 116-124).
- Ruled out: a signature another party relies on later: an authorization escrows nothing, and until it is used the holder can void it without migrating, by cancelAuthorization or by moving its balance with transfer.
- Ruled out: a closed path: there is no owner or pause switch, and a correctly signed transfer succeeds in an eth_call at the block.
- Ruled out: a retired copy: vault 0x347eadca, created at block 25,279,426, later than PTON, holds this address in its code and is not paused.
- Ruled out: a break with nobody migrating: ecrecover is called through Solidity with all gas forwarded (ECDSA.sol, line 148); no gas amount is fixed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
