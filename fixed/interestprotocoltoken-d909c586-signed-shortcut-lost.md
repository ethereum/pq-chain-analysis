---
id: interestprotocoltoken-d909c586-signed-shortcut-lost
format: 2
title: IPT holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd909c5862cdb164adb949d92622082f0092efc3d'
  name: InterestProtocolToken
  project: interest-protocol
  code: bytecode
  code_url: https://etherscan.io/address/0xd909c5862cdb164adb949d92622082f0092efc3d#code
  proxy_of: '0x2fce76bbdec6c6fdb5681dc503ec086e31693ebc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x266d1020a84b9e8b0ed320831838152075f8c4ca'
value:
  usd: 17
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xd909c5862cdb164adb949d92622082f0092efc3d'
  slot: '0x0'
  is: '0x0000000000000000000000002fce76bbdec6c6fdb5681dc503ec086e31693ebc'
  says: slot 0 (implementation) holds 0x2fce76bb..., the code this address runs
  for:
  - evidence-1
  - proxy_of
  - what
- id: fallback
  source: '0xd909c5862cdb164adb949d92622082f0092efc3d'
  file: contracts/governance/token/TokenDelegator.sol
  line: 71
  has: (bool success, ) = implementation.delegatecall(msg.data);
  says: every other call is delegated to the stored implementation
  for:
  - proxy_of
- id: set-impl
  source: '0xd909c5862cdb164adb949d92622082f0092efc3d'
  file: contracts/governance/token/TokenDelegator.sol
  line: 28
  has: function _setImplementation(address implementation_) external override onlyOwner {
  says: the owner can replace the implementation
  for:
  - upgradeable
- id: owner-slot
  storage: '0xd909c5862cdb164adb949d92622082f0092efc3d'
  slot: '0x4'
  is: '0x000000000000000000000000266d1020a84b9e8b0ed320831838152075f8c4ca'
  says: the owner at the block is 0x266d1020...
  for:
  - upgradeable
- id: owner-code
  code: '0x266d1020a84b9e8b0ed320831838152075f8c4ca'
  is: contract
  says: the owner is a contract, not an empty or dead address
  for:
  - upgradeable
- id: team
  source: '0xd909c5862cdb164adb949d92622082f0092efc3d'
  file: contracts/governance/token/TokenStorage.sol
  line: 12
  has: string public name = "Interest Protocol";
  says: the verified source names the token Interest Protocol
  for:
  - project
- id: symbol
  call: '0xd909c5862cdb164adb949d92622082f0092efc3d'
  fn: symbol()(string)
  is: IPT
  says: the token's symbol is IPT
  for:
  - what
- id: permit-fn
  selector: '0x2fce76bbdec6c6fdb5681dc503ec086e31693ebc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - what
  - whose
- id: dbs-fn
  selector: '0x2fce76bbdec6c6fdb5681dc503ec086e31693ebc'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has delegateBySig
  for:
  - what
- id: approve-fn
  selector: '0x2fce76bbdec6c6fdb5681dc503ec086e31693ebc'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-fn
  selector: '0x2fce76bbdec6c6fdb5681dc503ec086e31693ebc'
  fn: delegate(address)
  says: the implementation has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xd909c5862cdb164adb949d92622082f0092efc3d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: approve succeeds from an account with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover-twice
  bytecode: '0x2fce76bbdec6c6fdb5681dc503ec086e31693ebc'
  has: 60015afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unauthorized
  call: '0xd909c5862cdb164adb949d92622082f0092efc3d'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cc5ae8950969d12120d8b6ecbebbdf228c95229c14ce9097d828c7a59aa95314642e872ee13a84317cea12c497a235c5164f5b6e89e58455e60c319862a80f69b'
  reverts_with: 'permit: unauthorized'
  says: 'a valid signature by another key is refused: permit compares the recovered address with the holder'
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: dbs-invalid
  bytecode: '0x2fce76bbdec6c6fdb5681dc503ec086e31693ebc'
  has: 64656c656761746542795369673a20696e76616c6964207369676e6174757265
  says: 'delegateBySig reverts with ''delegateBySig: invalid signature'' when no address is recovered'
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x2fce76bbdec6c6fdb5681dc503ec086e31693ebc'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2fce76bbdec6c6fdb5681dc503ec086e31693ebc'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: team-ipt
  ref: https://github.com/gfx-labs/ip-contracts/blob/8dfe7a16091e186bdcd3158996a56f1c3f585c88/util/addresser.ts#L61
  says: the Interest Protocol team's deploy list names this address IPT
  for:
  - project
- id: team-gov
  ref: https://github.com/gfx-labs/ip-contracts/blob/8dfe7a16091e186bdcd3158996a56f1c3f585c88/util/addresser.ts#L59
  says: the same list names the owner 0x266d1020... as the protocol's governor (CharlieDelegator)
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r46-d909c586, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Interest Protocol IPT token proxy (copy in use of 0x2fce76bb, unverified): permit and delegateBySig
    are ECDSA-only, approve and delegate direct; owned by the protocol''s governor. PQ-19, INFORMATIONAL; candidate.
    Refuter agreed; project now backed by the team''s repository at a pinned commit, as it suggested.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit and delegateBySig compare ecrecover with the holder; approve and delegate direct; slot 0 implementation; team repo at a commit names it"
  claims: "a4271524200ee40c5c1b5ab99bda86b93cb87ef1f9fabc06b6a82a96874770e6"
related: []
---

## What happens

The Interest Protocol token lets holders approve a spender by signed permit and delegate votes by signed delegateBySig, or do both by direct call. A holder whose account takes real code can no longer use the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x2fce76bbdec6c6fdb5681dc503ec086e31693ebc#code) call the ecrecover precompile; permit reverts unless the result is the holder, and the code never asks the holder's account.
- [approve and delegate](https://etherscan.io/address/0x2fce76bbdec6c6fdb5681dc503ec086e31693ebc#code) are direct calls of the holder; approve returns true from any account without a signature.

## Reviewer notes

### Mechanism

This address is a delegator (verified source, TokenDelegator.sol): its fallback (lines 68-84) delegate-calls the implementation stored in slot 0, 0x2fce76bb..., whose source is not verified. In that bytecode the only two calls to the ecrecover precompile (PUSH1 1, GAS, STATICCALL: all gas forwarded) sit in permit and delegateBySig. permit requires the recovered address to be non-zero ('permit: invalid signature') and equal to the owner argument ('permit: unauthorized'), then sets the allowance. delegateBySig requires a non-zero recovered address, the signer's nonce and the expiry, then delegates the recovered address's votes. approve (0x095ea7b3) and delegate (0x5c19a95c) act for msg.sender without a signature. Under EIP-8151 the recovery returns no address for an account with real code, so permit reverts and delegateBySig cannot act for that holder; a delegated (EIP-7702) account still recovers. The owner in slot 4, 0x266d1020..., is a contract (a governor delegator with verified source) and can replace the implementation through _setImplementation (lines 28-35).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's bytecode.
- Ruled out: a fixed gas amount: both recoveries pass GAS to the precompile, and the bytecode holds exactly two PUSH1 1, GAS, STATICCALL sequences.
- Ruled out: an unused copy: totalSupply() at this address is 100,000,000 IPT and approve answers through the delegate call; the implementation address is a separate row, not opened here.
- Ruled out: a direct path missing: approve and delegate selectors are in the implementation, and approve returns true from 0x...dEaD with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
