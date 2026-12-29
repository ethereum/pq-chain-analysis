---
id: deviumbridgegovernance-e6a8f8e2-rotate-signer-before-migrating
format: 2
title: Bridge governance multisig refuses signers who move to real code unrotated
status: candidate
severity: INFORMATIONAL
justification: Breaks only if signers move to real code; two signers can replace a key with setSigners first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2'
  name: DeviumBridgeGovernance
  code: bytecode
  code_url: https://etherscan.io/address/0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2#code
  copies: 3
  family: 6823943ad611d9dfdd952e86a5b3a4d6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace a signer's key with setSigners, signed by two signers, before that signer's account moves to real
  code.
evidence_level: bytecode
checks:
- id: execsel
  selector: '0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2'
  fn: execute(address,uint256,bytes,uint256,bytes[])
  says: the code has the signed execute entry point
  for:
  - action
  - what
- id: ecrecover
  bytecode: '0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to precompile 0x01 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: member
  bytecode: '0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2'
  has: 5f9081526006602052604090205490915060ff166108bd57
  says: the recovered address is looked up in the signer mapping (slot 6) and the call reverts if it is not a signer
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  call: '0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2'
  fn: SIGNATURE_THRESHOLD()(uint256)
  is: 2
  says: two signatures are needed
  for:
  - action
  - what
- id: signers
  call: '0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2'
  fn: signers()(address[3])
  is:
  - '0x52a47a79a50497de18354a40ece89c90a865a5d3'
  - '0xa99048eebc5a6a84abf97d7aabb27c5f4936098e'
  - '0x16f983db9f39466f710b9f1ddcb3cde8dccf019b'
  says: the three stored signers
  for:
  - what
- id: s1code
  code: '0x52a47a79a50497de18354a40ece89c90a865a5d3'
  is: empty
  says: signer 1 has no code
  for:
  - justification
- id: s2code
  code: '0xa99048eebc5a6a84abf97d7aabb27c5f4936098e'
  is: empty
  says: signer 2 has no code
  for:
  - justification
- id: s3code
  code: '0x16f983db9f39466f710b9f1ddcb3cde8dccf019b'
  is: empty
  says: signer 3 has no code
  for:
  - justification
- id: setsel
  selector: '0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2'
  fn: setSigners(address[3])
  says: the code has a function that replaces the three signers
  for:
  - action
  - justification
- id: selfonly
  bytecode: '0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2'
  has: '33301461035857'
  says: setSigners continues only when the caller is the multisig itself (CALLER ADDRESS EQ), that is through a
    signed execute
  for:
  - action
  - justification
- id: no1271
  bytecode: '0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: gov
  call: '0xc6dbe9224e3baaaf9e47c50440d48e8fa957f3e5'
  fn: governance()(address)
  is: '0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2'
  says: the bridge contract names this multisig as its governance
  for:
  - evidence-2
  - what
- id: tx1
  tx: '0x36cac9c15cf38db3d8620d6c9ef6ffd1561d61404e9004b73d463c96cb547398'
  to: '0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2'
  ok: true
  says: a signed execute that called setTokenEnabled on the bridge succeeded
  for:
  - evidence-2
- id: domain
  call: '0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - DeviumBridgeGovernance
  - '1'
  - 1
  - '0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's EIP-712 domain names it DeviumBridgeGovernance
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e6a8f8e2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DeviumBridgeGovernance (unverified): a 2-of-3 ECDSA multisig with no ERC-1271; setSigners runs
    only through an execute two signers sign. A signer moving to code before rotation stops counting; two moving
    freezes it. PQ-17, INFORMATIONAL (re-rated from LOW), candidate on bytecode. Refuter agreed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers via 0x01 and requires isSigner (all 3 signers true, threshold 2, no 1271); setSigners is self-only; tx input calls setTokenEnabled (0xfeaef9bd) on the bridge"
  claims: "d17e08193a913194d29530b539729eab67d712108b988a0ee3c8d3954dade7dd"
related: []
---

## What happens

This 2-of-3 multisig governs a bridge and runs a call only on ECDSA signatures from two of its three stored signers. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. If two signers move unrotated, the multisig can act no more.

## Evidence

- The [contract's code](https://etherscan.io/address/0xe6a8f8e2cf9a39afef992d4edb44ed6b45aeb5a2#code) recovers each signature with ecrecover and requires a stored signer; it has no contract-signature path.
- [A signed call](https://etherscan.io/tx/0x36cac9c15cf38db3d8620d6c9ef6ffd1561d61404e9004b73d463c96cb547398) from this multisig set a token on the bridge it governs.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. execute(address,uint256,bytes,uint256,bytes[]) (0xdbac0f6c) is nonReentrant, requires a nonzero target, a deadline not passed and at least SIGNATURE_THRESHOLD (constant 2) signatures. It builds an EIP-712 digest (domain DeviumBridgeGovernance, version 1) over the call and the nonce (slot 7), and for each signature recovers the signer with ecrecover through precompile 0x01 with all gas, requires isSigner (mapping slot 6) and the recovered addresses in ascending order. It then increments the nonce, calls the target with value and data, and reverts if the call fails. setSigners(address[3]) (0xa5d4afbc) starts with require(msg.sender == address(this)), so only a call made through execute, signed by two signers, replaces the set; it rejects zero and repeated addresses, clears the old mapping, stores the new three and bumps slot 8. At the block the three signers have no code and are all isSigner; the bridge 0xc6dbe922...f3e5 returns this address from governance().

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: neither 0x1626ba7e nor the legacy 0x20c13b0b is in the bytecode, and the recovered address is only looked up in the isSigner mapping.
- Ruled out: a path without signatures: setSigners requires the caller to be the multisig itself; the only other non-view entry is execute; the empty-calldata fallback only accepts ETH.
- Ruled out: a key already with code: the three signers have empty code at the block.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas (GAS before STATICCALL), and the dossier lists no replays for this code.
- Ruled out: the other two addresses running this code are not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: setSigners' self-call-only (via signed execute) gate re-confirmed. Holds.
