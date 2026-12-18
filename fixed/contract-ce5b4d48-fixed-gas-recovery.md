---
id: contract-ce5b4d48-fixed-gas-recovery
format: 2
title: A Teambrella-style wallet's fixed-gas recovery stops payouts after EIP-8151
status: candidate
severity: CRITICAL
justification: The runtime code calls the precompile with a literal 3,000 gas, and the wallet has no proxy or upgrade
  path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  code: decompiled
  code_url: code/0x05552c3852a4b6cca3e1f3113cacd24b5f2bc23844a4d533379f7a26e4ea93ad.sol
  copies: 84
  family: 2804e3b9ef22ec4c7e0fd883066d94c4
  upgradeable: 'no'
value:
  usd: 426
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pay out with transfer before EIP-8151; afterwards only a disband (three cosigners approve, the owner calls
  disbandTo) moves the ETH.
evidence_level: bytecode
checks:
- id: gasbytes
  bytecode: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a literal 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: s-transfer
  selector: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  fn: transfer(uint256,address[],uint256[],uint256[3],bytes,bytes,bytes)
  says: the wallet has transfer, its cosigner-signed payout
  for:
  - action
  - evidence-2
  - what
- id: s-change
  selector: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  fn: changeAllCosigners(uint256,address[],uint256[3],bytes,bytes,bytes)
  says: the wallet has changeAllCosigners, its cosigner-signed key change
  for:
  - evidence-2
  - what
- id: s-approve
  selector: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  fn: approveDisband()
  says: approveDisband takes no argument, so it checks no signature
  for:
  - action
  - evidence-2
  - what
- id: s-disband
  selector: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  fn: disbandTo(address)
  says: disbandTo takes only the destination, so it checks no signature
  for:
  - action
  - evidence-2
  - what
- id: no-upgrade
  selector: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
  - what
- id: no-proxy
  storage: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: owner
  storage: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  slot: '0x2'
  is: '0x0000000000000000000000003450167f5309e67d26557ddde864f9fa43ce54ae'
  says: the wallet's owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x3450167f5309e67d26557ddde864f9fa43ce54ae'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: ncos
  storage: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: the wallet stores 8 cosigners
  for:
  - action
  - what
- id: nappr
  storage: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  slot: '0x4'
  is: 0
  says: no cosigner has approved a disband yet
  for:
  - what
- id: cos0
  code: '0xff8ce3af944da618fbbaf54b08cb01c30dbade3e'
  is: empty
  says: the first stored cosigner is an account with no code
  for:
  - notes
- id: appr-ok
  call: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  data: '0x3bf2b4cd'
  from: '0xff8ce3af944da618fbbaf54b08cb01c30dbade3e'
  is: 0x
  says: a cosigner's direct approveDisband call succeeds
  for:
  - action
  - what
- id: disband-needs
  call: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  fn: disbandTo(address)
  args:
  - '0x3450167f5309e67d26557ddde864f9fa43ce54ae'
  from: '0x3450167f5309e67d26557ddde864f9fa43ce54ae'
  reverts: true
  says: the owner's disbandTo reverts while too few cosigners have approved
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  is: '235825254499520901'
  says: the wallet holds 0.236 ETH
  for:
  - what
- id: opnum
  storage: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000009'
  says: the wallet's operation counter at the block
  for:
  - notes
- id: ownernonce
  nonce: '0x3450167f5309e67d26557ddde864f9fa43ce54ae'
  is: 24
  says: the owner has sent 24 transactions
  for:
  - notes
- id: no-tr2
  selector: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  fn: transfer2(uint256,address[],uint256[],bytes,bytes,bytes,bytes)
  absent: true
  says: this older code has no transfer2
  for:
  - what
- id: no-resc
  selector: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  fn: rescue(address)
  absent: true
  says: this code has no rescue
  for:
  - notes
- id: onecall
  bytecode: '0xce5b4d4883d3886b38853d4942984a1a6870392b'
  has: 60208160808360006001610bb8f1
  says: 'the call to the precompile: 32-byte output, 128-byte input, address 1, 3,000 gas'
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-ce5b4d48, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified older Teambrella-style wallet: its only recovery call has a literal 3,000 gas and
    there is no upgrade path, so transfer and changeAllCosigners revert under EIP-8151; the 0.236 ETH still leaves
    by the signature-free disband. Re-rated MEDIUM to CRITICAL by the PQ-14 rule. Refuter agreed.'
related: []
---

## What happens

This unverified Teambrella-style wallet pays out and changes cosigners only on cosigner signatures recovered with 3,000 gas. Under EIP-8151 every recovery fails, so both revert. Its 0.236 ETH can still leave: three of eight cosigners approve a disband by direct call, then the owner sends it.

## Evidence

- [Bytecode](https://etherscan.io/address/0xce5b4d4883d3886b38853d4942984a1a6870392b#code) calls address 1 at a single site with a literal 3,000 gas (0x0bb8).
- [Bytecode](https://etherscan.io/address/0xce5b4d4883d3886b38853d4942984a1a6870392b#code) has transfer and changeAllCosigners, which take cosigner signatures, beside approveDisband and disbandTo, which take none.

## Reviewer notes

### Mechanism

Unverified code (3,700 bytes) with the selectors of TeambrellaWallet's transfer (0x91f34dbd), changeAllCosigners (0xa0175b96), approveDisband, disbandTo and assignOwner, and the same storage layout (slot 0 operation counter 9, slot 1 team id 2020, slot 2 owner, slot 3 eight cosigners, slot 4 disband approvals); it lacks transfer2, changeAllCosigners2 and rescue. The runtime has one call to address 1 (offset 0xd3e), PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL: a literal 3,000 gas. The decompiler reads transfer and changeAllCosigners as owner-only functions that recover cosigner signatures, check the call's result and the address against the stored cosigner, then pay or replace the cosigner list. Under EIP-8151 a recovery costs up to 6,100 gas, so both revert for every signature. disbandTo (decompiled: owner only, enough approvals, then transfer of the whole balance) takes no signature, and approveDisband records a calling cosigner; a cosigner's approveDisband call succeeds at the block and the owner's disbandTo reverts with no approvals. Owner 0x3450...54ae has no code and 24 transactions; the eight cosigners have no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Ruled out: an update path for the gas: the EIP-1967 slot is empty, the code has no upgradeTo, and the 3,000 is a literal operand of the only call to address 1.
- Ruled out: funds locked: approveDisband and disbandTo take no signature, so the owner and three of the eight cosigners can still empty the wallet.
- Ruled out: the verified TeambrellaWallet code: a newer variant with transfer2 and rescue; this card is about this address's own older code.

### Questions

- Whose is the 0.236 ETH: the team's pooled cover or one member's deposit? Which addresses sent ETH to 0xce5b4d4883d3886b38853d4942984a1a6870392b, and who is owner 0x3450167f5309e67d26557ddde864f9fa43ce54ae (Teambrella's service or the team member)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
