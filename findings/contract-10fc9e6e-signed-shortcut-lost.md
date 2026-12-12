---
id: contract-10fc9e6e-signed-shortcut-lost
format: 2
title: Relayed requests stop for users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A user loses only the relayed way, and only by moving to real code; the direct call to the target
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10fc9e6ed49e648bde6b6214f07d8e63e12349e8'
  code: bytecode
  code_url: https://etherscan.io/address/0x10fc9e6ed49e648bde6b6214f07d8e63e12349e8#code
  proxy_of: '0xdcfd18e6e32e9e85c9fdf2cd3587b212061aa90a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf65071a0bd70c15643e49e8e865710ea85f52379'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 249
impact: liveness
action: Tell users who move their accounts to real code to call the transfer handler directly; the relayed path
  stops for them.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x10fc9e6ed49e648bde6b6214f07d8e63e12349e8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000dcfd18e6e32e9e85c9fdf2cd3587b212061aa90a'
  says: the EIP-1967 implementation slot holds the code address 0xdcfd18e6
  for:
  - notes
- id: admin-slot
  storage: '0x10fc9e6ed49e648bde6b6214f07d8e63e12349e8'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000f65071a0bd70c15643e49e8e865710ea85f52379'
  says: the EIP-1967 admin slot holds the ProxyAdmin at 0xf65071a0
  for:
  - notes
- id: admin-code
  code: '0xf65071a0bd70c15643e49e8e865710ea85f52379'
  is: contract
  says: the admin is a contract, the ProxyAdmin
  for:
  - notes
- id: admin-owner
  call: '0xf65071a0bd70c15643e49e8e865710ea85f52379'
  fn: owner()(address)
  is: '0xeeb0030f133166cf4c586c0fa0913451cdd2f18a'
  says: the ProxyAdmin's owner is the EOA 0xeeB0030f
  for:
  - notes
- id: owner-live
  nonce: '0xeeb0030f133166cf4c586c0fa0913451cdd2f18a'
  is: 75
  says: 'the upgrade controller has sent 75 transactions: a live key'
  for:
  - notes
- id: owner
  call: '0x10fc9e6ed49e648bde6b6214f07d8e63e12349e8'
  fn: owner()(address)
  is: '0xeeb0030f133166cf4c586c0fa0913451cdd2f18a'
  says: the forwarder's owner is the same EOA that owns the ProxyAdmin
  for:
  - notes
- id: target
  call: '0x10fc9e6ed49e648bde6b6214f07d8e63e12349e8'
  fn: transferHandler()(address)
  is: '0xc7e7bd8b458aedd49e8b1a1284588701921a0e9e'
  says: the transfer handler this contract calls is 0xC7e7Bd8b
  for:
  - what
- id: exec-sel
  bytecode: '0xdcfd18e6e32e9e85c9fdf2cd3587b212061aa90a'
  has: 11290d59
  says: the implementation code has the execute selector 0x11290d59
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xdcfd18e6e32e9e85c9fdf2cd3587b212061aa90a'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is not in the code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xdcfd18e6e32e9e85c9fdf2cd3587b212061aa90a'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is not in the code
  for:
  - notes
- id: valid-req
  call: '0x10fc9e6ed49e648bde6b6214f07d8e63e12349e8'
  data: '0x11290d5900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000280000000000000000000000000b12169755d64b3a7e7959f9336391a02783998b1000000000000000000000000c7e7bd8b458aedd49e8b1a1284588701921a0e9e000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026e4c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003f833000000000000000000000000000000000000000000000000000000006aedd5d9000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000e4e4d5e618000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000001bcb09800000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000020ba480e6b19060deb2dbe6b0cb7dba8c468a0143d79165576eb121a73439ad3d80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412cd772992d0be1b770d4096742c83c0adaec6d3ba265b484e8558c7b3f880e486876e64dce39d62b228c04b21f7860844b911a0e868d73697e0dfaa1adf96e9c1c00000000000000000000000000000000000000000000000000000000000000'
  at: 26355511
  is: 0x
  says: a real signed request is accepted at block 26,355,511
  for:
  - what
- id: from-changed
  call: '0x10fc9e6ed49e648bde6b6214f07d8e63e12349e8'
  data: '0x11290d5900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000c7e7bd8b458aedd49e8b1a1284588701921a0e9e000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026e4c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003f833000000000000000000000000000000000000000000000000000000006aedd5d9000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000e4e4d5e618000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000001bcb09800000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000020ba480e6b19060deb2dbe6b0cb7dba8c468a0143d79165576eb121a73439ad3d80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412cd772992d0be1b770d4096742c83c0adaec6d3ba265b484e8558c7b3f880e486876e64dce39d62b228c04b21f7860844b911a0e868d73697e0dfaa1adf96e9c1c00000000000000000000000000000000000000000000000000000000000000'
  at: 26355511
  reverts_with: '0xc845a05600000000000000000000000058f1cbb71cc49cf814a29d3ea20d3d442cd4947d000000000000000000000000000000000000000000000000000000000000dead'
  says: changing only the request's from makes it revert with InvalidSigner(recovered, from)
  for:
  - evidence-1
  - what
- id: forged
  call: '0x10fc9e6ed49e648bde6b6214f07d8e63e12349e8'
  data: '0x11290d5900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000280000000000000000000000000afa8905fc37f7a87989763cec4f9d78cb3cec73c000000000000000000000000c7e7bd8b458aedd49e8b1a1284588701921a0e9e000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026e4c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003f833000000000000000000000000000000000000000000000000000000006afd86c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000e4e4d5e618000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000001bcb09800000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000020ba480e6b19060deb2dbe6b0cb7dba8c468a0143d79165576eb121a73439ad3d80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418b92cf9306482505724134318120aaaa1d94e074aa9bafa22624b84f8ad1fb224105a484353820aef08ed0be51b9322a3a95c568be78bdcbfe9ca1bb998ebbf11c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'SafeERC20: low-level call failed'
  says: a fresh address's own signature passes the signer check and fails only at the token transfer
  for:
  - what
- id: replay-today
  replay: '0xaaf341c63257712495a8139c7566805877ecf0d438f95d0df87356aeb29b98be'
  run: today
  ok: true
  says: the real transaction succeeds unchanged
  for:
  - notes
- id: replay-eip8151
  replay: '0xaaf341c63257712495a8139c7566805877ecf0d438f95d0df87356aeb29b98be'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the same transaction still succeeds
  for:
  - notes
- id: replay-code
  replay: '0xaaf341c63257712495a8139c7566805877ecf0d438f95d0df87356aeb29b98be'
  run: eip8151_signer_code
  ok: false
  says: with code at the signer, the same transaction reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: replay-delegated
  replay: '0xaaf341c63257712495a8139c7566805877ecf0d438f95d0df87356aeb29b98be'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer it still succeeds
  for:
  - justification
  - what
- id: tx-ok
  tx: '0xaaf341c63257712495a8139c7566805877ecf0d438f95d0df87356aeb29b98be'
  to: '0x10fc9e6ed49e648bde6b6214f07d8e63e12349e8'
  ok: true
  says: the relayed request was executed in a real transaction at block 26,355,512
  for:
  - evidence-2
- id: nonce-used
  call: '0x10fc9e6ed49e648bde6b6214f07d8e63e12349e8'
  fn: nonces(address)(uint256)
  args:
  - '0xb12169755d64b3a7e7959f9336391a02783998b1'
  is: 10
  says: the contract has consumed 10 requests from this signer
  for:
  - notes
- id: direct
  call: '0xc7e7bd8b458aedd49e8b1a1284588701921a0e9e'
  data: '0xe4d5e618000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000001bcb09800000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000020ba480e6b19060deb2dbe6b0cb7dba8c468a0143d79165576eb121a73439ad3d8'
  from: '0xb12169755d64b3a7e7959f9336391a02783998b1'
  at: 26355511
  is: 0x
  says: the signer's direct call to the target with the same data succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-other
  call: '0xc7e7bd8b458aedd49e8b1a1284588701921a0e9e'
  data: '0xe4d5e618000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000001bcb09800000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000020ba480e6b19060deb2dbe6b0cb7dba8c468a0143d79165576eb121a73439ad3d8'
  from: '0x000000000000000000000000000000000000dead'
  at: 26355511
  reverts_with: 'SafeERC20: low-level call failed'
  says: 'another account''s call fails: the function acts for the caller''s own funds'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-10fc9e6e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signer-upgrade-only to signed-shortcut-lost, PQ-19, INFORMATIONAL, a candidate from unverified
    code: the old claim of a stored signer replaced only by an upgrade is false. The recovered address is the request''s
    own from field (a fresh EOA''s own signature passes, and changing only that field reverts ERC2771ForwarderInvalidSigner(recovered,
    from)), there is no stored signer anywhere, and the relayed path stops only for a user whose account takes real
    code while the direct call to the target does the same act (a call from the signer to transferHandler 0xC7e7...
    with the same data succeeds at block 26,355,511, while another account''s call reverts). The signed path is
    live (tx 0xaaf341... at block 26,355,512, owner nonce 75, 249 tx in 90 days), and the EIP-8151 replay succeeds
    today and reverts only with code at the signer. The refuter agreed with no objection and re-ran the from-changed
    test, the direct call and the live path itself.'
- who: "reader-63"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The relayed call recovers the request's own from field (changing only it reverts ERC2771ForwarderInvalidSigner), and the same call made directly to the target succeeds, so only the signed shortcut is lost."
  claims: "570491ba7dbb23841e83bcfba0d7e7ca2920def9997ee05731bd9fe6cde07419"
related: []
---

## What happens

This address relays user-signed requests: anyone can submit one, and it calls the named target. The signer must equal the request's own `from`; no stored key is checked. A user whose account takes real code can no longer sign, so relayed requests stop; direct calls to the target still work.

## Evidence

- [execute](https://etherscan.io/address/0x10fc9e6ed49e648bde6b6214f07d8e63e12349e8#code) recovers the signer and requires it to equal the request's `from`; changing that field reverts with InvalidSigner.
- [The relayed request](https://etherscan.io/tx/0xaaf341c63257712495a8139c7566805877ecf0d438f95d0df87356aeb29b98be) went through at block 26,355,512; replayed with code at the signer, it reverts.
- [The target](https://etherscan.io/address/0xC7e7Bd8b458aEdD49E8B1A1284588701921a0E9e#code) takes the same call directly from the user, so the act stays open without the relay.

## Reviewer notes

### Mechanism

The proxy at this address delegates to 0xdcfd18e6e32e9e85c9fdf2cd3587b212061aa90a through the EIP-1967 implementation slot. The implementation's execute function (selector 0x11290d59) takes a request of eight words and a data blob, plus a signature. It builds an EIP-712 digest (typehash 0xa8a1e08b77486e3646e634fcfe1ad117aceba7433021fc80dbded727550a782e) that includes nonces[from], recovers the signer with ecrecover through the ECDSA library, and requires the recovered address to equal the request's from field, the deadline to be in the future and the nonce to be current. It then increments nonces[from], calls request.to with request.data followed by the 20-byte from, and emits ExecutedForwardRequest. The target, transferHandler 0xC7e7Bd8b458aEdD49E8B1A1284588701921a0E9e, reads the appended from when the caller is the forwarder and msg.sender otherwise, so the user's own call to it does the same act. No function stores a signer: the owner-only setters change the transfer handler, the fee receiver, a token allowlist and the owner. The proxy's admin is a ProxyAdmin at 0xf65071a0bd70c15643e49e8e865710ea85f52379, whose owner() is the EOA 0xeeB0030f133166Cf4c586c0fa0913451CdD2f18a (nonce 75).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A stored signer key: changing only the request's from field makes the call revert with ERC2771ForwarderInvalidSigner(recovered, from); a signature from a fresh address (0xafa8905fc37f7a87989763cec4f9d78cb3cec73c, no code, nonce 0) passes the same check and fails later at the token transfer.
- Ruled out: ERC-1271: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: The old claim that only an upgrade can replace a signer key: no function or storage holds a signer, so there is none to replace; the proxy upgrade (the ProxyAdmin's owner EOA, nonce 75) changes the whole code, not a key.
- Ruled out: A dormant signed path: the replay transaction executed at block 26,355,512, and the nonces of four signers are 10, 2, 1 and 1 at the block.
- Ruled out: A sender-gas-limit failure: the same transaction under EIP-8151 alone succeeds (281,830 gas against a 389,244 limit); only code at the signer makes it fail.
- Ruled out: The target refusing a direct call: a direct call from the signer to the transfer handler with the same data succeeds at the same block.
- Ruled out: Another signed function: the other selectors are owner setters (transfer handler, fee receiver, token allowlist, status, ownership) and views; the execute variants share the same check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
