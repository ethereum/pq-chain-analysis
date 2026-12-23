---
id: contract-af6186b3-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose the signed permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops, and only for a holder that moves its account to real code; direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf6186b3521b60e27396b5d23b48abc34bf585c5'
  code: bytecode
  code_url: https://etherscan.io/address/0xaf6186b3521b60e27396b5d23b48abc34bf585c5#code
  proxy_of: '0xc181faf98a90993bba78af4a9d5dde37d3dbadaf'
  copies: 2
  family: a624b7dbbb2650f613a0253216333d93
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 53
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: proxy-code
  code: '0xaf6186b3521b60e27396b5d23b48abc34bf585c5'
  is: contract
  bytes: 170
  says: the address runs 170 bytes of its own runtime code
  for:
  - evidence-3
- id: impl-slot
  storage: '0xaf6186b3521b60e27396b5d23b48abc34bf585c5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xc181faf98a90993bba78af4a9d5dde37d3dbadaf'
  says: the EIP-1967 implementation slot holds 0xc181faf98a90993bba78af4a9d5dde37d3dbadaf
  for:
  - evidence-3
- id: impl-code
  code: '0xc181faf98a90993bba78af4a9d5dde37d3dbadaf'
  is: contract
  bytes: 10286
  says: the implementation runs 10,286 bytes of code
  for:
  - evidence-3
- id: admin-slot
  storage: '0xaf6186b3521b60e27396b5d23b48abc34bf585c5'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the EIP-1967 admin slot is zero, so no admin contract can upgrade this proxy
  for:
  - notes
- id: beacon-slot
  storage: '0xaf6186b3521b60e27396b5d23b48abc34bf585c5'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0'
  says: the EIP-1967 beacon slot is zero
  for:
  - notes
- id: permit-sel
  selector: '0xc181faf98a90993bba78af4a9d5dde37d3dbadaf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has the EIP-2612 permit entry
  for:
  - evidence-3
  - what
- id: approve-sel
  selector: '0xc181faf98a90993bba78af4a9d5dde37d3dbadaf'
  fn: approve(address,uint256)
  says: the code that runs has a direct approve entry
  for:
  - evidence-2
  - evidence-3
  - what
- id: ec-gas
  bytecode: '0xc181faf98a90993bba78af4a9d5dde37d3dbadaf'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to the ecrecover precompile is given all remaining gas (GAS STATICCALL), not a fixed amount
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xc181faf98a90993bba78af4a9d5dde37d3dbadaf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xc181faf98a90993bba78af4a9d5dde37d3dbadaf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-ok
  call: '0xaf6186b3521b60e27396b5d23b48abc34bf585c5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 1900000000
  - 27
  - '0xd3f06e25b7496811e1945f37ec4897fea6799141ef6463813dccaaecf2b3b44c'
  - '0x34a9e476260b38bb27f29ec0bde3726280a121c2a784fb407357b1f087c5e0a2'
  from: '0x00000000000000000000000000000000000000a1'
  is: 0x
  says: a valid EIP-2612 signature for the holder is accepted at the block, from any submitter
  for:
  - evidence-1
  - justification
  - what
- id: permit-wrong-owner
  call: '0xaf6186b3521b60e27396b5d23b48abc34bf585c5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 1900000000
  - 27
  - '0xd3f06e25b7496811e1945f37ec4897fea6799141ef6463813dccaaecf2b3b44c'
  - '0x34a9e476260b38bb27f29ec0bde3726280a121c2a784fb407357b1f087c5e0a2'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: '0x4b800e46'
  says: the same signature under another holder is refused with the contract's invalid-signer error
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0xaf6186b3521b60e27396b5d23b48abc34bf585c5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: an account approves a spender by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-code
  call: '0xaf6186b3521b60e27396b5d23b48abc34bf585c5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0xcA11bde05977b3631167028862bE2a173976CA11'
  is: true
  says: a caller with real code approves by the same direct call at the block
  for:
  - action
  - evidence-2
  - what
- id: paused
  call: '0xaf6186b3521b60e27396b5d23b48abc34bf585c5'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0xaf6186b3521b60e27396b5d23b48abc34bf585c5'
  fn: totalSupply()(uint256)
  args: []
  is: '320000000000000'
  says: the token has issued 320,000,000,000,000 in its 6-decimal units at the block
  for:
  - what
- id: upgrade-sel
  selector: '0xc181faf98a90993bba78af4a9d5dde37d3dbadaf'
  fn: upgradeToAndCall(address,bytes)
  says: the code that runs has the UUPS upgradeToAndCall entry
  for:
  - notes
- id: upgrader-role
  call: '0xc181faf98a90993bba78af4a9d5dde37d3dbadaf'
  fn: UPGRADER_ROLE()(bytes32)
  args: []
  is: '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  says: the token's UPGRADER_ROLE is 0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3
  for:
  - notes
- id: upgrade-denied
  call: '0xaf6186b3521b60e27396b5d23b48abc34bf585c5'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0x
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: '0xe2517d3f'
  says: 'an arbitrary caller cannot upgrade: the call reverts AccessControlUnauthorizedAccount'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-af6186b3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GUSD at 0xaf6186b3 (170-byte EIP-1967 proxy to an unverified 10,286-byte ERC-20): the only signed
    path is EIP-2612 permit, which recovers with ECDSA and compares the recovered address with the owner argument,
    not the caller; approve is the direct path and sets the caller''s own allowance, and a Multicall3 aggregate
    shows it works from an account with code; neither ERC-1271 selector is present, and a recovery that returns
    nothing reverts in the ECDSA library before the comparison. Kept PQ-19, INFORMATIONAL: a holder whose account
    takes real code loses only the signed shortcut. Fix: call approve directly after migrating. The header keeps
    the tool''s empty admin although the implementation is UUPS and an account holds UPGRADER_ROLE, which is recorded
    in the notes; no open question, so the card stays a candidate on bytecode evidence. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the 170-byte proxy and its implementation slot, permit and approve on the implementation, a permit accepted for its owner and refused under another, a direct approve and a permit from a code-bearing caller through Multicall3, both ERC-1271 selectors absent, the all-gas ecrecover, the admin and beacon slots zero, the UUPS upgrade refused to a stranger, and the token's supply and paused state. PQ-19 INFORMATIONAL follows: only the signed shortcut is lost, by the holder's own migration."
  claims: "ea6d4fbe9866e310268baf14bbd26695b04805a8861657933f14ba852fac3fcd"
related: []
---

## What happens

The token lets a holder set an allowance with an off-chain ECDSA signature (permit) or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works. The token has issued 320 million units and is not paused at the block.

## Evidence

- [The implementation](https://etherscan.io/address/0xc181faf98a90993bba78af4a9d5dde37d3dbadaf#code) recovers the permit signer with ECDSA and requires the holder; a valid permit passes and another holder's is refused.
- [approve](https://etherscan.io/address/0xc181faf98a90993bba78af4a9d5dde37d3dbadaf#code) sets the caller's allowance with no signature; a direct approve call succeeds at the block, also from a caller with code.
- [The proxy](https://etherscan.io/address/0xaf6186b3521b60e27396b5d23b48abc34bf585c5#code) is 170 bytes and runs 0xc181faf98a90993bba78af4a9d5dde37d3dbadaf, whose code carries permit and approve.

## Reviewer notes

### Mechanism

The address is a 170-byte ERC-1967 proxy; its implementation slot holds 0xc181faf98a90993bba78af4a9d5dde37d3dbadaf, an unverified token. permit (0xd505accf) requires deadline >= block.timestamp, reads and increments nonces[owner] (slot 0x5ab42ced...), builds the EIP-2612 Permit struct with PERMIT_TYPEHASH 0x6e71edae... and the contract's EIP-712 domain separator (0x496bdb88...), and calls ecrecover with all remaining gas (PUSH1 1, GAS, STATICCALL at code offset 0x1ace). It reverts ERC2612InvalidSigner (0x4b800e46) unless the recovered address equals the owner argument, then writes allowance[owner][spender] (slot 0x52c63247...). approve (0x095ea7b3) writes allowance[msg.sender][spender] with no signature. Neither ERC-1271 selector is in the runtime code. The EIP-1967 admin and beacon slots are zero; the only upgrade entry is the implementation's UUPS upgradeToAndCall, which reverts AccessControlUnauthorizedAccount unless the caller holds UPGRADER_ROLE (0x189ab7a9...).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit compares the recovered address only with the owner argument, refusing a signature made for another holder with ERC2612InvalidSigner.
- Ruled out: a fixed or capped gas amount on the recovery: the one ecrecover call is given all remaining gas (PUSH1 1, GAS, STATICCALL), so the higher recovery price cannot make it fail; this is not a gas finding.
- Ruled out: a signature another party already acted on and this contract re-checks: permit uses the recovered address in the same call to write the allowance, so this is a notice, not a signature re-check.
- Ruled out: a direct call for the same act: approve sets the caller's own allowance with no signature and succeeds at the block, including from a caller with code.
- Ruled out: an address not in use, or implementation code used alone: the token's total supply and paused state answer through the proxy, the header records 53 calls in the 90 days before the block, and 0xc181faf9 is reached only through the proxy.
- Ruled out: an EIP-1967 admin that could upgrade: the admin and beacon slots are zero, and the only upgrade entry, the implementation's UUPS upgradeToAndCall, refuses an arbitrary caller with AccessControlUnauthorizedAccount for UPGRADER_ROLE; who holds that role needs logs and is not claimed, and an upgrade could add ERC-1271 later without changing the notice.
- Ruled out: a pause: paused() is false at the block.
- Ruled out: another copy: one other address runs this code; this card is about this address's own state.
- Ruled out: a sender-gas-limits issue: the study's record holds no replay of a transaction of this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
