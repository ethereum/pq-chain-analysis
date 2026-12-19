---
id: usdctestx402token-f777a2d7-signed-shortcut-lost
format: 2
title: Test USDC holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Signed permits and authorizations stop only for a holder that moves to real code; direct calls stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  name: USDCTestX402Token
  code: verified
  code_url: https://etherscan.io/address/0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa#code
  copies: 1
  admin: '0x4a666f96fc8764181194447a7dfdb7d471b301c8'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and transfer directly once their accounts take real code, as signed paths stop.
evidence_level: source
checks:
- id: name
  call: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  fn: name()(string)
  is: USDC Test x402 Token
  says: the token names itself USDC Test x402 Token
  for:
  - what
- id: paused
  call: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: permit-ok
  call: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  data: '0xd505accf0000000000000000000000006f42fdd8a907fb28efea9c9bcbb86bd1bea97b0f00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c704ecaefb405486f7e060de6427af3282febf3ff25f686b50675ed11eb3c8f4313366c35fd7972f5b41d2281c45d7e22eaff2ff02e966c45153f95fd0f10437b'
  is: ''
  says: permit with a valid ECDSA signature of the owner key 0x6f42…7b0f succeeds
  for:
  - what
- id: permit-wrong
  call: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  data: '0xd505accf000000000000000000000000333333333333333333333333333333333333333300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c704ecaefb405486f7e060de6427af3282febf3ff25f686b50675ed11eb3c8f4313366c35fd7972f5b41d2281c45d7e22eaff2ff02e966c45153f95fd0f10437b'
  reverts_with: '0x4b800e46'
  says: permit compares the ECDSA-recovered address with owner and reverts ERC2612InvalidSigner when they differ
  for:
  - evidence-1
- id: twa-ok
  call: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  data: '0xe3ee160e0000000000000000000000006f42fdd8a907fb28efea9c9bcbb86bd1bea97b0f000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b743082aa06ef54ddee79c034ed2d16172ccb9141ade37bb33d26d783439641a01c50a24f0459ba07d023161d349c55597fb6c6a7e179f02a2a9615db0f67e1dc'
  is: ''
  says: transferWithAuthorization with a valid ECDSA signature of from succeeds
  for:
  - what
- id: twa-wrong
  call: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  data: '0xe3ee160e0000000000000000000000003333333333333333333333333333333333333333000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b743082aa06ef54ddee79c034ed2d16172ccb9141ade37bb33d26d783439641a01c50a24f0459ba07d023161d349c55597fb6c6a7e179f02a2a9615db0f67e1dc'
  reverts_with: '0x278115d4'
  says: transferWithAuthorization compares the recovered address with from and reverts AuthorizationInvalidSigner
    when they differ
  for:
  - evidence-2
- id: no1271
  selector: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - evidence-3
  - what
- id: approve-direct
  call: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x6f42fdd8a907fb28efea9c9bcbb86bd1bea97b0f'
  is: true
  says: a holder can approve by calling approve itself
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer-direct
  call: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 0
  from: '0x6f42fdd8a907fb28efea9c9bcbb86bd1bea97b0f'
  is: true
  says: a holder can transfer by calling transfer itself
  for:
  - action
  - evidence-3
  - justification
  - what
- id: src-permit
  source: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  file: contracts/tokens/CompliantFiatTokenV2.sol
  lines:
  - 401
  - 402
  has: address signer = ECDSA.recover(digest, v, r, s); if (signer != tokenOwner) revert ERC2612InvalidSigner(signer,
    tokenOwner);
  says: permit accepts only an ECDSA signature by the token owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-auth
  source: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  file: contracts/tokens/CompliantFiatTokenV2.sol
  lines:
  - 590
  - 591
  has: address signer = ECDSA.recover(digest, v, r, s); if (signer != from) revert AuthorizationInvalidSigner(signer,
    from);
  says: transfer and receive authorizations accept only an ECDSA signature by from
  for:
  - evidence-2
  - justification
  - what
- id: src-cancel
  source: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  file: contracts/tokens/CompliantFiatTokenV2.sol
  lines:
  - 511
  - 512
  has: address signer = ECDSA.recover(digest, v, r, s); if (signer != authorizer) revert AuthorizationInvalidSigner(signer,
    authorizer);
  says: cancelAuthorization accepts only an ECDSA signature by the authorizer
  for:
  - evidence-2
  - what
- id: sel-rwa
  selector: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  fn: receiveWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: receiveWithAuthorization is in the code
  for:
  - what
- id: sel-cancel
  selector: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  fn: cancelAuthorization(address,bytes32,uint8,bytes32,bytes32)
  says: cancelAuthorization is in the code
  for:
  - what
- id: rwa-wrong
  call: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  from: '0x2222222222222222222222222222222222222222'
  data: '0xef55bec60000000000000000000000003333333333333333333333333333333333333333000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b743082aa06ef54ddee79c034ed2d16172ccb9141ade37bb33d26d783439641a01c50a24f0459ba07d023161d349c55597fb6c6a7e179f02a2a9615db0f67e1dc'
  reverts_with: '0x278115d4'
  says: receiveWithAuthorization reverts AuthorizationInvalidSigner when the recovered address is not from
  for:
  - evidence-2
  - what
- id: cancel-wrong
  call: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  data: '0x5a049a7000000000000000000000000033333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b743082aa06ef54ddee79c034ed2d16172ccb9141ade37bb33d26d783439641a01c50a24f0459ba07d023161d349c55597fb6c6a7e179f02a2a9615db0f67e1dc'
  reverts_with: '0x278115d4'
  says: cancelAuthorization reverts AuthorizationInvalidSigner when the recovered address is not the authorizer
  for:
  - evidence-2
  - what
- id: src-name
  source: '0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa'
  file: contracts/tokens/USDCTestX402Token.sol
  line: 12
  has: contract USDCTestX402Token is CompliantFiatTokenV2 {
  says: the verified source declares the contract USDCTestX402Token
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f777a2d7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDCTestX402Token (verified, CompliantFiatTokenV2): permit, transferWithAuthorization, receiveWithAuthorization
    and cancelAuthorization accept ECDSA only, no ERC-1271; approve and transfer stay open. PQ-19, INFORMATIONAL
    (re-rated from LOW), confirmed. Second refuter agreed; name added with a source check after the gate (source
    verified after the dossier was cached).'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and the three authorizations accept only ECDSA.recover signers (CompliantFiatTokenV2.sol:401-402, 511-512, 590-591), no ERC-1271; direct approve and transfer succeed at the block"
  claims: "ff824d16710f22b437b9d12ebb43d1c784e0eb990b6f6691cfc2939e23bc6ec0"
related: []
---

## What happens

This test USDC token accepts ECDSA signatures alone for permit and for transfer, receive and cancel authorizations. A holder whose account takes real code loses all four; an EIP-7702 delegation keeps working, and direct approve and transfer stay open.

## Evidence

- [permit](https://etherscan.io/address/0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa#code) recovers the signer with ECDSA and reverts unless it equals the token owner (CompliantFiatTokenV2, lines 401-402).
- [The authorizations](https://etherscan.io/address/0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa#code) recover with ECDSA and revert unless the signer is from or the authorizer (lines 511-512, 590-591).
- The [contract code](https://etherscan.io/address/0xf777a2d7c32c3695a40371ab53b886ef75ec9cfa#code) has no ERC-1271 call, and direct approve and transfer succeed for a holder at the block.

## Reviewer notes

### Mechanism

CompliantFiatTokenV2 (inherited by USDCTestX402Token). permit (lines 386-405) recovers with OpenZeppelin ECDSA.recover and reverts ERC2612InvalidSigner unless the signer is tokenOwner. transferWithAuthorization (454-478) and receiveWithAuthorization (480-505, which also needs msg.sender == to) call _useAuthorization, which recovers with ECDSA and reverts AuthorizationInvalidSigner unless the signer is from (590-591). cancelAuthorization (507-516) does the same against authorizer (511-512). Simulated at the block with a throwaway key 0x6f42fdd8a907fb28efea9c9bcbb86bd1bea97b0f: valid permit and transferWithAuthorization signatures return; with another owner, from or authorizer, all four functions revert with the recovered address. No ERC-1271 selector is in the code. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts and every signed path fails for that holder, including authorizations it signed earlier; approve and transfer called by the holder itself still work. Not paused at the block; pause() exists for its authority.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and the recover lines call ECDSA.recover only.
- Ruled out: a missing direct path: approve and transfer called from the holder itself succeed at the block.
- Ruled out: a break with nobody migrating: the recovery uses OpenZeppelin ECDSA with no fixed gas, and the dossier lists no replays or recoveries.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
