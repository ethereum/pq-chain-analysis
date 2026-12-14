---
id: btswap-841b79c8-signed-shortcut-lost
format: 2
title: BTswap holders whose accounts take real code lose the signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder's account takes real code; the signed path still executes today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  name: BTswap
  code: verified
  code_url: https://etherscan.io/address/0x841b79c8eb8c7094347d5402e620c5b48b6f0165#code
  copies: 1
  upgradeable: 'no'
  admin: '0x843a4d5f0d9c9abf383c1048efd50563464d441f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell BT holders whose accounts will take real code to delegate by a direct call instead of a signed one.
evidence_level: source
checks:
- id: src-recover
  source: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  file: BTswap.sol
  line: 1199
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signed delegation recovers its signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: src-require
  source: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  file: BTswap.sol
  line: 1200
  has: 'require(signatory != address(0), "Governance::delegateBySig: invalid signature");'
  says: the recovery must come back nonzero or the call reverts with the invalid-signature error
  for:
  - notes
- id: src-signer
  source: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  file: BTswap.sol
  lines:
  - 1199
  - 1203
  has: return _delegate(signatory, delegatee);
  says: 'the recovered account is the delegator: the signature moves that account''s voting weight'
  for:
  - evidence-1
  - what
- id: src-delegate
  source: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  file: BTswap.sol
  lines:
  - 1150
  - 1152
  has: return _delegate(msg.sender, delegatee);
  says: the direct call delegates the caller's own votes with no signature
  for:
  - action
  - evidence-1
  - what
- id: src-domain
  source: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  file: BTswap.sol
  lines:
  - 1173
  - 1180
  has: keccak256(bytes(name())),
  says: the digest is built from the token name, the chain id and this address, as the test signature assumed
  for:
  - notes
- id: no-1271
  bytecode: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  has: 1626ba7e
  absent: true
  says: neither the final nor the shifted form of the ERC-1271 isValidSignature selector is in the code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is absent from the code
  for:
  - notes
- id: recover-here
  bytecode: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  has: 600060018288888860405160008152602001604052604051610ca29493929190611b56565b6020604051602081039080840390855afa
  says: the recovery's staticcall takes its gas from the gas opcode, not a fixed amount
  for:
  - justification
- id: name
  call: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  fn: name()(string)
  is: BTswap Token
  says: the token's name is BTswap Token, the name the signed digest binds
  for:
  - notes
- id: decimals
  call: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals, so the balances on this card read as written
  for:
  - notes
- id: supply
  call: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  fn: totalSupply()(uint256)
  is: '84262108777213622291021668'
  says: the outstanding supply is 84,262,108.7772 BT
  for:
  - what
  - whose
- id: self-balance
  call: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  fn: balanceOf(address)(uint256)
  args:
  - '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  is: '0'
  says: the contract holds none of its own token
  for:
  - what
  - whose
- id: sig-ok
  call: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c7b6bcc7baea160dc34f3649f07ad35393de1278920dd61288fac330dc8bda0ed526aa73d56dbb3fb6d8f7177f6194f00b83b11c6b60ddf696bd8e6b9fc84cc74'
  is: ''
  says: 'a correctly signed delegation call succeeds at the block: the signed path is open here'
  for:
  - evidence-2
  - justification
- id: sig-zero
  call: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'Governance::delegateBySig: invalid signature'
  says: a recovery that comes back empty is refused with the invalid-signature error
  for:
  - action
  - evidence-2
- id: recover-mine
  call: '0x0000000000000000000000000000000000000001'
  data: '0x5518ac159d2c14535047cb132237966f8265c1ca13779bd3eb4e0a25cd7320af000000000000000000000000000000000000000000000000000000000000001c7b6bcc7baea160dc34f3649f07ad35393de1278920dd61288fac330dc8bda0ed526aa73d56dbb3fb6d8f7177f6194f00b83b11c6b60ddf696bd8e6b9fc84cc74'
  is: '0x00000000000000000000000002fcd65a854739b94b3c377c7f73a3fa359ed5ce'
  says: the precompile recovers the test signature's key from the digest this card computed, so the accepted call
    is a correctly signed one
  for:
  - notes
- id: transfers
  logs: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25790999
  to: 26438999
  count: 23
  says: 23 transfers of this token moved in the 90 days to the block
  for:
  - evidence-3
  - what
  - whose
- id: deleg
  logs: '0x841b79c8eb8c7094347d5402e620c5b48b6f0165'
  topic: '0x3134e8a2e6d97e929a7e54011ea5485d7d196dd5f0ba4d4ef95803e8e3fc257f'
  from: 25790999
  to: 26438999
  count: 0
  says: no delegation changed at this token in the 90 days, not even by a direct call
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-841b79c8, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Copy of the BTswap family card in use: the sibling deployment with the same owner and the same BT
    name, byte-identical 8,558-byte verified code except the compiler metadata, 84,262,108.7772 BT supply and 23
    transfers in the 90 days to the block, where the dormant address 0xcc3f2661a91e0f518928b33a0a7a403e9ea6404f
    saw none. This address''s own state is check-backed at the block: delegateBySig recovers its signatory with
    ecrecover against this address''s own EIP-712 domain (a freshly generated signature succeeds and the recovery
    lands on the signer the calldata names, check recover-mine), delegate runs on msg.sender with no signature,
    and no ERC-1271 selector or gas-constant recovery exists in the runtime code in final, OZ-5.6-shifted or legacy
    form. PQ-19, INFORMATIONAL (the row was LOW): a holder whose account takes real code loses the signed path while
    direct delegation keeps working; a delegation keeps verifying. No DelegateChanged log in the 90 days, so the
    signed path is unused here but not closed. Refuter agreed with no objections (0 of 21 attempts, 4 tried-holds
    with re-run checks); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source 1150-1204: delegateBySig ecrecovers (1199), reverts on empty (1200); direct delegate() (1150) unsigned; sig-ok succeeds, sig-zero reverts at block; signed path open, unused."
  claims: "a79d9f0b639fe84bfd9237575f2e9288ceed581e3f42143ef126dd51f5239da3"
related: []
---

## What happens

A holder delegates voting weight by a signature or by a direct call. A holder whose account takes real code loses the signed path and keeps the direct call. In use: 23 transfers moved in the 90 days to the block; 84,262,108.7772 BT are outstanding, none held by the contract itself.

## Evidence

- [delegateBySig in this token's verified source](https://etherscan.io/address/0x841b79c8eb8c7094347d5402e620c5b48b6f0165#code) recovers the signer with ecrecover and delegates that account's votes; the direct call needs no signature.
- On [this token](https://etherscan.io/address/0x841b79c8eb8c7094347d5402e620c5b48b6f0165#code), a correctly signed delegation call succeeds at the block, an empty recovery reverts as invalid, and an EIP-7702 delegation still recovers.
- In use: [23 transfers](https://etherscan.io/token/0x841b79c8eb8c7094347d5402e620c5b48b6f0165) of this token moved in the 90 days to the block, and no delegation changed in that window.

## Reviewer notes

### Mechanism

delegateBySig (lines 1163-1204 of this token's verified source) builds the EIP-712 digest from the token name, the chain id and its own address, recovers the signatory with ecrecover (line 1199), requires a nonzero result ('invalid signature', 1200), the given nonce to equal nonces[signatory]++ (1201) and the expiry to hold (1202), then delegates the signatory's votes (1203). delegate(address) (lines 1150-1152) delegates the caller's own votes with no signature. The recovery's staticcall takes its gas from the gas opcode, not a fixed amount. Under EIP-8151 an account with real code recovers empty and the call reverts 'invalid signature'; an EIP-7702 delegation still recovers. At block 26,438,999 a correctly signed call succeeds and an empty recovery reverts (both re-run here); the precompile recovers the test signature's key from the digest this card computed, so the accepted call is a correctly signed one. 84,262,108.7772 BT are outstanding and the contract holds none of its own token; 23 transfers moved in the 90 days to the block and no delegation changed in that window, by signature or direct call, so the signed shortcut is open but unused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for holders whose accounts have code: neither isValidSignature selector is in the code, in the final, shifted or legacy form.
- Ruled out: A fixed-gas reading: the recovery's staticcall takes its gas from the gas opcode, so no activation-day break rides on this code.
- Ruled out: A not-in-use removal: the token is in use at the block (23 transfers in the 90 days), so the address is filed like any other.
- Ruled out: The dormant sibling this row was added beside: that address carries its own filed card; this card states this address's state only, and the source read here is this address's own verified source, so no byte-identity stand-in is needed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
