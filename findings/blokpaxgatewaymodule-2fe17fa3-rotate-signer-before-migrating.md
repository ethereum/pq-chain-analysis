---
id: blokpaxgatewaymodule-2fe17fa3-rotate-signer-before-migrating
format: 2
title: Gateway requests stop if the authorizer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: This signed path breaks only if the authorizer key's account takes real code, and the owner can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  name: BlokpaxGatewayModule
  code: bytecode
  code_url: https://etherscan.io/address/0x2fe17fa30a933693b3ae13d82d00ef18299c6435#code
  copies: 1
  upgradeable: 'no'
  admin: '0x244a3952adffe12b941bb9dacb4ddedb6527a400'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 60
impact: liveness
action: Have the owner replace the authorizer key with removeAuthorizer and addAuthorizer before its account takes
  real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  is: contract
  bytes: 6891
  says: this address runs 6,891 bytes of its own code
  for:
  - notes
- id: ecrecover
  bytecode: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  has: 6001878386866040515f8152602001604052604051610c4a949392919061193d565b6020604051602081039080840390855afa
  says: the code lays out the input and staticcalls address 0x01 with all gas, the ecrecover precompile
  for:
  - evidence-1
  - what
- id: authmap
  bytecode: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  has: 60015f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff16
  says: after the recovery the code hashes the address with slot 1 and reads that mapping entry's low byte
  for:
  - evidence-1
  - what
- id: name
  call: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  fn: NAME()(string)
  is: Blokpax Gateway Module
  says: NAME() returns the string Blokpax Gateway Module, written here as an identifier
  for:
  - name
- id: isauth
  call: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  fn: isAuthorizer(address)(bool)
  args:
  - '0xb79f855f4124ae420a85b657ef3c7c29287fe570'
  is: true
  says: the stored authorizer set holds the key the requests recover
  for:
  - evidence-3
  - justification
  - what
- id: authslot
  storage: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  slot: '0xc64b2e6e4ab2a740085e6caba7e58debc173720a5bc87c808055bfa4a450a591'
  is: 1
  says: that key's entry in the authorizer mapping holds 1
  for:
  - notes
- id: signercode
  code: '0xb79f855f4124ae420a85b657ef3c7c29287fe570'
  is: empty
  bytes: 0
  says: the authorizer account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0xb79f855f4124ae420a85b657ef3c7c29287fe570'
  is: 0
  says: the authorizer key has never sent a transaction of its own
  for:
  - notes
- id: verify-ok
  call: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  data: '0x6feefc93a268e02c594c15a6d70b3fd609116e6e475d0e98796104b5f12b5b76192759a2000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410aa1c97628309374ac2e84bb6b466dab0e5babfacc5418094511dec6a73c64eb72ebb1c5a8a1cbee0decc07c5819ecba9ba04c6d11b47392d0563ca2d09d649b1b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the contract accepts the authorizer's signature over the digest its request emitted
  for:
  - evidence-1
  - evidence-3
  - what
- id: verify-cleared
  call: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  data: '0x6feefc93a268e02c594c15a6d70b3fd609116e6e475d0e98796104b5f12b5b76192759a2000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410aa1c97628309374ac2e84bb6b466dab0e5babfacc5418094511dec6a73c64eb72ebb1c5a8a1cbee0decc07c5819ecba9ba04c6d11b47392d0563ca2d09d649b1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x2fe17fa30a933693b3ae13d82d00ef18299c6435':
      stateDiff:
        '0xc64b2e6e4ab2a740085e6caba7e58debc173720a5bc87c808055bfa4a450a591': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xcb5b8a6e'
  says: with that key's stored flag cleared, the same signature is refused with UserPermissions
  for:
  - evidence-1
  - what
- id: verify-other
  call: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  data: '0x6feefc930000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410aa1c97628309374ac2e84bb6b466dab0e5babfacc5418094511dec6a73c64eb72ebb1c5a8a1cbee0decc07c5819ecba9ba04c6d11b47392d0563ca2d09d649b1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xcb5b8a6e'
  says: the same signature over another digest is refused with UserPermissions
  for:
  - what
- id: digest-log
  logs: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  topic: '0xb145507a8c914406e782ddef9f4ab6858c6a1409e1ab79f3f8a43dada1782a10'
  from: 26409771
  to: 26409771
  has: a268e02c594c15a6d70b3fd609116e6e475d0e98796104b5f12b5b76192759a2
  says: the request's event carries the digest the signature covers
  for:
  - evidence-3
  - what
- id: tx
  tx: '0x519efd3503ce2a2476246357881d9b629410056c7a97f3d987f996af254bd26b'
  to: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  ok: true
  says: the transaction that ran that request succeeded
  for:
  - evidence-3
  - what
- id: owner
  call: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  fn: owner()(address)
  is: '0x244a3952adffe12b941bb9dacb4ddedb6527a400'
  says: owner() returns the owner the setters compare with
  for:
  - action
  - evidence-2
- id: ownerslot
  storage: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  slot: '0x00'
  is: '0x000000000000000000000000244a3952adffe12b941bb9dacb4ddedb6527a400'
  says: slot 0 holds that owner and no pause bit
  for:
  - what
- id: ownercode
  code: '0x244a3952adffe12b941bb9dacb4ddedb6527a400'
  is: empty
  bytes: 0
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x244a3952adffe12b941bb9dacb4ddedb6527a400'
  is: 119
  says: the owner has sent 119 transactions
  for:
  - evidence-2
  - justification
- id: add-ok
  call: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  data: '0x4a4666c10000000000000000000000001111111111111111111111111111111111111111'
  from: '0x244a3952adffe12b941bb9dacb4ddedb6527a400'
  is: 0x
  says: addAuthorizer succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-no
  call: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  data: '0x4a4666c10000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xcb5b8a6e'
  says: any other caller of addAuthorizer is refused with UserPermissions
  for:
  - evidence-2
- id: rm-ok
  call: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  data: '0x8b69759d000000000000000000000000b79f855f4124ae420a85b657ef3c7c29287fe570'
  from: '0x244a3952adffe12b941bb9dacb4ddedb6527a400'
  is: 0x
  says: removeAuthorizer succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rm-no
  call: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  data: '0x8b69759d000000000000000000000000b79f855f4124ae420a85b657ef3c7c29287fe570'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xcb5b8a6e'
  says: any other caller of removeAuthorizer is refused with UserPermissions
  for:
  - evidence-2
- id: addsel
  selector: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  fn: addAuthorizer(address)
  says: the dispatcher carries addAuthorizer(address)
  for:
  - notes
- id: rmsel
  selector: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  fn: removeAuthorizer(address)
  says: the dispatcher carries removeAuthorizer(address)
  for:
  - notes
- id: paused
  call: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: pause-gate
  call: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  data: '0x9d0331cb00000000000000000000000002d84092efdb4348a042827369d19f8c1b85b6c3000000000000000000000000313408eb31939a9c33b40afe28dc378845d0992f00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006af7b75cecfc5e4b0d088162fa7aa6a3220091417bb1f46e7bd990271e1454b389e25890000000000000000000000000000000000000000000000000000000000000000e7ecb25cc83b6027ab02d772f606e7b29d00ab2ac6872826ef5e785e96e66b31400000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000b1bc107841af25e2ddc7939218b7cf0f7bc2a7b60000000000000000000000000000000000000000000000000000accdd281e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410aa1c97628309374ac2e84bb6b466dab0e5babfacc5418094511dec6a73c64eb72ebb1c5a8a1cbee0decc07c5819ecba9ba04c6d11b47392d0563ca2d09d649b1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x2fe17fa30a933693b3ae13d82d00ef18299c6435':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000001244a3952adffe12b941bb9dacb4ddedb6527a400'
  reverts_with: '0xab35696f'
  says: with the pause flag set, the same request is refused with ContractPaused
  for:
  - what
- id: no-1271
  selector: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the code
  for:
  - what
- id: no-1271-old
  selector: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  is: 0
  says: the gateway holds no ether at the block
  for:
  - notes
- id: deadline
  call: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  data: '0x9d0331cb00000000000000000000000002d84092efdb4348a042827369d19f8c1b85b6c3000000000000000000000000313408eb31939a9c33b40afe28dc378845d0992f00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006af7b75cecfc5e4b0d088162fa7aa6a3220091417bb1f46e7bd990271e1454b389e25890000000000000000000000000000000000000000000000000000000000000000e7ecb25cc83b6027ab02d772f606e7b29d00ab2ac6872826ef5e785e96e66b31400000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000b1bc107841af25e2ddc7939218b7cf0f7bc2a7b60000000000000000000000000000000000000000000000000000accdd281e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410aa1c97628309374ac2e84bb6b466dab0e5babfacc5418094511dec6a73c64eb72ebb1c5a8a1cbee0decc07c5819ecba9ba04c6d11b47392d0563ca2d09d649b1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8dacee5e'
  says: the request is refused once its deadline has passed, with the deadline and block time in the revert
  for:
  - notes
- id: sig-request
  call: '0x2fe17fa30a933693b3ae13d82d00ef18299c6435'
  data: '0x9d0331cb00000000000000000000000002d84092efdb4348a042827369d19f8c1b85b6c300000000000000000000000005f08b01971cf70bcd4e743a8906790cfb9a8fb80000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffc1a27676b319ecadd93d853169130af27654f4503b488bb0deb6963e000f59e90000000000000000000000000000000000000000000000000000000000000000d971e4608ff7320d5b7f50e30d777d44be544c2019bcf33cc8de246333326dcf00000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000006442842e0e00000000000000000000000002d84092efdb4348a042827369d19f8c1b85b6c3000000000000000000000000c38f32cdadcec1897236019fc871e35c97b1b4dc000000000000000000000000000000000000000000000000000000000000150b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004199f903b6a5303417f8ad5705b7bc62351d2bdccb2c384f66cec30bb3b0fefc5936522340443fba3a5b78cc9d8f8f22f931b52b204aa6ce37c21820361a049a2b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc38f32cdadcec1897236019fc871e35c97b1b4dc'
  override:
    '0x2fe17fa30a933693b3ae13d82d00ef18299c6435':
      stateDiff:
        '0x25aeef1a9acaa13a0253f205a064982304599c3a452f7e4054fd1c0f1b1f751c': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xcb5b8a6e'
  says: with its deadline moved and its used-count cleared, the same request is refused with UserPermissions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2fe17fa3b-2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code read from runtime bytecode: the execute path accepts a request only when ecrecover
    over the contract''s own digest recovers to a key in the owner-managed authorizer set, and addAuthorizer and
    removeAuthorizer are owner-only (a stranger gets UserPermissions) while the authorizer''s account holds no code.
    Clearing the stored authorizer flag makes the same signature fail, so the stored key is the gate. PQ-17 migration
    notice, INFORMATIONAL rather than the study''s LOW: a key whose account takes real code stops the signed path
    until the owner replaces it. The first refuter asked for the justification to be scoped to the signer key and
    pointed at the sibling sender-gas row; that row exists and is a question, and the justification is now scoped,
    and a fresh refuter agreed with no objection. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified runtime code gates the execute path on a recovery to a key in the owner-managed authorizer set, and clearing the stored flag makes the same signature fail; the owner-only setters are shown."
  claims: "fa5c28abb9c89b42292d300858d2c652341f0827216591c5e1728c4862a80329"
related: []
---

## What happens

The gateway runs a request when a signature over its digest recovers to a stored key. The path is live; the owner can replace a key. If the authorizer's account takes real code, its signatures stop recovering and requests fail until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x2fe17fa30a933693b3ae13d82d00ef18299c6435#code) recovers the signer with ecrecover and reads the authorizer flag; clearing that flag refuses that signature.
- The [owner](https://etherscan.io/address/0x244a3952adffe12b941bb9dacb4ddedb6527a400) has no code and can call addAuthorizer and removeAuthorizer; any other caller gets UserPermissions.
- [This transaction](https://etherscan.io/tx/0x519efd3503ce2a2476246357881d9b629410056c7a97f3d987f996af254bd26b) ran a request whose digest the stored authorizer key signed.

## Reviewer notes

### Mechanism

The request function 0x9d0331cb takes the account, the target, the call data, a deadline, a request hash, a nonce, a second hash and a 65-byte signature. It refuses a past deadline and a nonce that differs from the stored counter for the request hash, then verifies the signature over the request digest. The verifier 0x6feefc93 requires a 65-byte r||s||v signature, recovers the signer with ecrecover - the code's only STATICCALL, to address 0x01, forwarding all gas - hashes the recovered address with slot 1 and reads that mapping's low byte; a cleared flag or another digest reverts UserPermissions (0xcb5b8a6e). A successful request emits an event carrying the digest the signature covers. addAuthorizer and removeAuthorizer set and clear that flag; both are owner-only (UserPermissions otherwise) and are not pause-gated. The owner is 0x244a3952adffe12b941bb9dacb4ddedb6527a400, an EOA with nonce 119. Under EIP-8151 ecrecover returns nothing for an account with real code: a signer that takes real code recovers as nothing, the flag read fails, and every request it signs is refused until the owner adds a new key and removes the old one. An EIP-7702 delegation still recovers. The gateway holds no ether.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: the code carries neither isValidSignature selector (no-1271, no-1271-old), so a signer that takes real code has no other way in.
- Ruled out: A pause that would explain the state: the contract is not paused (paused, ownerslot), and setting the pause flag alone stops the request (pause-gate).
- Ruled out: A proxy or another copy: this address runs its own 6,891 bytes (code) and the dossier lists one address for this code; the header reads upgradeable: no.
- Ruled out: A signature that is not bound to the request: the same signature is refused for another digest (verify-other).
- Ruled out: A current request to replay: the transaction read is refused once its deadline passes (deadline), so the request path is time-bounded and no live request exists at the block.
- Ruled out: A sender-gas-limits effect on this address: the dossier lists no replay of this code (scan.families.replays is empty), so no gas figure is claimed here.
- Ruled out: Whose funds it moves: the gateway holds no ether (eth) and the tool reads no tokens; whose accounts approve it is not shown, so `whose` is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
