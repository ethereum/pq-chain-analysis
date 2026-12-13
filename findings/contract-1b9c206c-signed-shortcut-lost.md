---
id: contract-1b9c206c-signed-shortcut-lost
format: 2
title: USDC Gluwacoin holders with real code lose signed wrap, unwrap and transfer
status: candidate
severity: INFORMATIONAL
justification: Signed calls stop working once a holder's account takes real code; direct calls still wrap, unwrap
  and transfer.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b9c206cf3df47c3b04941539b07f5784cbdde42'
  code: decompiled
  code_url: code/0xc8eac133fa8255ab0d10e71995ad7cdb6b02aa665de1d7c8c870b0fde176491f.sol
  proxy_of: '0x771ce365ec8afe341c5cecf4344d1cad45769ccb'
  copies: 2
  family: 2cbab4a66757dabefd98210641661b26
  upgradeable: 'yes'
  admin: '0x3a11d7496d4f358ae8e9f529fb229a5e1e90fa83'
value:
  usd: 2379
  whose: mixed
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to wrap, unwrap and transfer by direct calls, not relayed signatures, before moving their accounts
  to real code.
evidence_level: bytecode
checks:
- id: token
  call: '0x1b9c206cf3df47c3b04941539b07f5784cbdde42'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the wrapped token is USDC
  for:
  - what
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1b9c206cf3df47c3b04941539b07f5784cbdde42'
  is: 2379186219
  says: the proxy holds 2,379.19 USDC
  for:
  - what
  - whose
- id: supply
  call: '0x1b9c206cf3df47c3b04941539b07f5784cbdde42'
  fn: totalSupply()(uint256)
  is: 2379186119
  says: 2,379.19 wrapped tokens are outstanding, matching the USDC held
  for:
  - whose
- id: relayer
  call: '0x1b9c206cf3df47c3b04941539b07f5784cbdde42'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  - 0
  is: '0xcfecae0a02c8a01d0e881e2441038b60f3e2e4f6'
  says: the relayer role is held by 0xcfec...e4f6
  for:
  - whose
- id: relayer-code
  code: '0xcfecae0a02c8a01d0e881e2441038b60f3e2e4f6'
  is: empty
  says: the relayer is an account without code
  for:
  - notes
- id: relayer-balance
  call: '0x1b9c206cf3df47c3b04941539b07f5784cbdde42'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcfecae0a02c8a01d0e881e2441038b60f3e2e4f6'
  is: 531673197
  says: the operator's relayer holds 531.67 of the wrapped tokens; other holders hold the rest
  for:
  - whose
- id: sig-mint
  call: '0x1b9c206cf3df47c3b04941539b07f5784cbdde42'
  fn: mint(address,uint256,uint256,uint256,bytes)()
  args:
  - '0x9d6bc9763008ad1f7619a3498effe9ec671b276d'
  - 1000000
  - 0
  - 777
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Validate: invalid signature'
  says: a signed mint by any caller is refused when another key signed for the named holder
  for:
  - evidence-1
  - justification
  - what
- id: sig-burn
  call: '0x1b9c206cf3df47c3b04941539b07f5784cbdde42'
  fn: burn(address,uint256,uint256,uint256,bytes)()
  args:
  - '0x9d6bc9763008ad1f7619a3498effe9ec671b276d'
  - 1000000
  - 0
  - 777
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Validate: invalid signature'
  says: a signed burn is refused unless the named holder signed
  for:
  - evidence-1
  - what
- id: sig-transfer
  call: '0x1b9c206cf3df47c3b04941539b07f5784cbdde42'
  fn: transfer(address,address,uint256,uint256,uint256,bytes)()
  args:
  - '0x9d6bc9763008ad1f7619a3498effe9ec671b276d'
  - '0x0000000000000000000000000000000000000003'
  - 1000000
  - 0
  - 777
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Validate: invalid signature'
  says: a signed transfer is refused unless the named holder signed
  for:
  - evidence-1
  - what
- id: sig-reserve
  call: '0x1b9c206cf3df47c3b04941539b07f5784cbdde42'
  fn: reserve(address,address,address,uint256,uint256,uint256,uint256,bytes)()
  args:
  - '0x9d6bc9763008ad1f7619a3498effe9ec671b276d'
  - '0x0000000000000000000000000000000000000003'
  - '0x0000000000000000000000000000000000000004'
  - 1000000
  - 0
  - 777
  - 99999999
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Validate: invalid signature'
  says: a signed reservation is refused unless the named holder signed
  for:
  - evidence-1
  - what
- id: sig-contract-holder
  call: '0x1b9c206cf3df47c3b04941539b07f5784cbdde42'
  fn: mint(address,uint256,uint256,uint256,bytes)()
  args:
  - '0xad3d190d7b0e8a7486af596133720a6cef1bf12d'
  - 1000000
  - 0
  - 778
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Validate: invalid signature'
  says: a holder that is a contract is checked by ECDSA alone too
  for:
  - action
  - justification
  - what
- id: contract-holder-code
  code: '0xad3d190d7b0e8a7486af596133720a6cef1bf12d'
  is: contract
  says: that holder has real code
  for:
  - notes
- id: no-1271
  selector: '0x771ce365ec8afe341c5cecf4344d1cad45769ccb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a holder's code through ERC-1271
  for:
  - evidence-3
  - what
- id: direct-burn
  call: '0x1b9c206cf3df47c3b04941539b07f5784cbdde42'
  data: '0x42966c6800000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x9d6bc9763008ad1f7619a3498effe9ec671b276d'
  is: 0x
  says: burn(uint256) called directly by a holder unwraps 1 token without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-transfer
  call: '0x1b9c206cf3df47c3b04941539b07f5784cbdde42'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000003'
  - 1000000
  from: '0x9d6bc9763008ad1f7619a3498effe9ec671b276d'
  is: true
  says: a holder transfers directly without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-mint
  call: '0x1b9c206cf3df47c3b04941539b07f5784cbdde42'
  fn: mint(uint256)()
  args:
  - 1000000
  from: '0x9d6bc9763008ad1f7619a3498effe9ec671b276d'
  reverts_with: transfer amount exceeds allowance
  says: mint(uint256) pulls USDC from the caller itself, with no signature (it needs only a USDC allowance)
  for:
  - action
  - what
- id: relayed-tx
  tx: '0xe82e49e85b754f09bb963ee95cd6fe20510168aee50fbe79156e1ef1c72c02e0'
  to: '0x1b9c206cf3df47c3b04941539b07f5784cbdde42'
  ok: true
  says: a signed transfer (selector 0x0982d5b0) sent by a relayer succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1b9c206c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: USDC Gluwacoin behind a proxy (unverified implementation): relayed mint, burn, transfer and reserve
    are refused unless the ECDSA signer is the named holder, no ERC-1271 path; direct mint, burn and transfer still
    work, so the issue is signed-shortcut-lost (PQ-19), not entry-by-own-signature-only: migration notice, INFORMATIONAL,
    down from the study''s LOW; funds mixed. Bytecode evidence plus calls, a candidate; the refuter agreed. Reader:
    no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: eth_calls show signed mint/burn/transfer/reserve revert unless the named holder signed, also for a contract holder; direct burn, transfer and mint(uint256) need no signature"
  claims: "f3bf8b25b9c48dbf3e5665d338a5358792f779bb8f663096e96874d398845f23"
related: []
---

## What happens

USDC Gluwacoin wraps USDC and lets anyone relay a holder's signed mint, burn, transfer or reservation; the ECDSA signer must be the holder named in the call. A holder whose account takes real code loses them; an EIP-7702 delegation keeps working, and direct calls still wrap, unwrap and transfer.

## Evidence

- Signed [mint, burn, transfer and reserve](https://etherscan.io/address/0x1b9c206cf3df47c3b04941539b07f5784cbdde42#code) revert with "Validate: invalid signature" unless the named holder signed.
- A relayer moved a holder's tokens by signature in [this transaction](https://etherscan.io/tx/0xe82e49e85b754f09bb963ee95cd6fe20510168aee50fbe79156e1ef1c72c02e0).
- The [implementation](https://etherscan.io/address/0x771ce365ec8afe341c5cecf4344d1cad45769ccb#code) has no ERC-1271 check; a holder's direct burn and transfer succeed.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified code that wraps USDC (token() is USDC). The signed functions mint(address,uint256,uint256,uint256,bytes), burn(address,...), transfer(address,address,uint256,uint256,uint256,bytes) and reserve(address,address,address,uint256,uint256,uint256,uint256,bytes) mark the nonce used, hash the request, recover the signer with OpenZeppelin ECDSA and require it to equal the holder named first in the call ('Validate: invalid signature'); the fee goes to a holder of a role. A call from an address without any role reaches that check, so the signer is the only gate. A valid signature from another key reverts with that reason for all four, also when the named holder is a contract. The code has no isValidSignature call, so an account with real code cannot use these paths. The same holder still wraps with mint(uint256) (pulls USDC from the caller), unwraps with burn(uint256) and transfers with transfer(address,uint256), all keyed on msg.sender. Existing reservations are executed by their executor and reclaimed by a direct call (decompiled reading), with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 or a code-size branch: isValidSignature(bytes32,bytes) is absent from the implementation, and a signature by another key for a holder that is a contract reverts like for an EOA.
- Ruled out: Entry-only (the row's old issue): the signed functions move the holder's own tokens and USDC, and the same acts stay open by direct calls, so this is a lost signed shortcut, not a lost entry.
- Ruled out: Path closed: anyone can relay (a call from 0x...01 reaches the signature check), and the relayer role holder is an account without code at the block.
- Ruled out: A gas amount fixed in the code: the scan found no constant gas on the recovery, and no replay is listed for this family.
- Ruled out: Rechecked later: each signature is used in the same call that checks it; executing or reclaiming a reservation takes no signature (decompiled reading).
- Ruled out: The family has one more address with this code; this card covers this proxy only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
