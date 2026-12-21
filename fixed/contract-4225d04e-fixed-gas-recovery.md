---
id: contract-4225d04e-fixed-gas-recovery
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
  address: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  code: decompiled
  code_url: code/0x19dab6434822bfed23b96dc5a73150135f38d2c1fda28a98365f90f1da0f0203.sol
  copies: 180
  family: 8f8e691102c82d666b6650c33f4e0693
  upgradeable: 'no'
value:
  usd: 484
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pay out with transfer before EIP-8151; afterwards only a disband (three cosigners approve, the owner calls
  disbandTo) moves the ETH.
evidence_level: bytecode
checks:
- id: gasbytes
  bytecode: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a literal 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: s-transfer
  selector: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  fn: transfer(uint256,address[],uint256[],uint256[3],bytes,bytes,bytes)
  says: the wallet has transfer, its cosigner-signed payout
  for:
  - action
  - evidence-2
  - what
- id: s-change
  selector: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  fn: changeAllCosigners(uint256,address[],uint256[3],bytes,bytes,bytes)
  says: the wallet has changeAllCosigners, its cosigner-signed key change
  for:
  - evidence-2
  - what
- id: s-approve
  selector: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  fn: approveDisband()
  says: approveDisband takes no argument, so it checks no signature
  for:
  - action
  - evidence-2
  - what
- id: s-disband
  selector: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  fn: disbandTo(address)
  says: disbandTo takes only the destination, so it checks no signature
  for:
  - action
  - evidence-2
  - what
- id: no-upgrade
  selector: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
  - what
- id: no-proxy
  storage: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: owner
  storage: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  slot: '0x2'
  is: '0x000000000000000000000000680f31f03b69b1bc48474458bbd9b043e3ca7d24'
  says: the wallet's owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x680f31f03b69b1bc48474458bbd9b043e3ca7d24'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x680f31f03b69b1bc48474458bbd9b043e3ca7d24'
  is: 2
  says: the owner has sent 2 transactions
  for:
  - notes
- id: ncos
  storage: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: the wallet stores 8 cosigners
  for:
  - action
  - what
- id: nappr
  storage: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  slot: '0x4'
  is: 0
  says: no cosigner has approved a disband yet
  for:
  - what
- id: cos0
  code: '0xe5d404bbab6a2a9122a901f2905ef2b495652ae8'
  is: empty
  says: the first stored cosigner is an account with no code
  for:
  - notes
- id: appr-ok
  call: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  data: '0x3bf2b4cd'
  from: '0xe5d404bbab6a2a9122a901f2905ef2b495652ae8'
  is: 0x
  says: a cosigner's direct approveDisband call succeeds
  for:
  - action
  - what
- id: disband-needs
  call: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  fn: disbandTo(address)
  args:
  - '0x680f31f03b69b1bc48474458bbd9b043e3ca7d24'
  from: '0x680f31f03b69b1bc48474458bbd9b043e3ca7d24'
  reverts: true
  says: the owner's disbandTo reverts while fewer than three cosigners have approved
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  is: '268196806996242401'
  says: the wallet holds 0.268 ETH
  for:
  - what
- id: opnum
  storage: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet's operation counter at the block
  for:
  - notes
- id: no-tr2
  selector: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  fn: transfer2(uint256,address[],uint256[],bytes,bytes,bytes,bytes)
  absent: true
  says: this older code has no transfer2
  for:
  - what
- id: onecall
  bytecode: '0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0'
  has: 60208160808360006001610bb8f1
  says: 'the single call to the precompile: 32-byte output, 128-byte input, address 1, 3,000 gas'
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
- who: r-4225d04e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Teambrella-style wallet: its signed functions give the precompile a literal 3,000
    gas (one call site), no proxy or upgrade; the 0.268 ETH still leaves by approveDisband/disbandTo with no signature.
    Re-rated MEDIUM to CRITICAL by the PQ-14 rule (no update path, whatever it holds or locks). Refuter agreed.'
related: []
---

## What happens

This unverified Teambrella-style wallet pays out and changes cosigners only on cosigner signatures recovered with 3,000 gas. Under EIP-8151 every recovery fails, so both revert. Its 0.268 ETH can still leave: three of eight cosigners approve a disband by direct call, then the owner sends it.

## Evidence

- [Bytecode](https://etherscan.io/address/0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0#code) calls address 1 at a single site with a literal 3,000 gas (0x0bb8).
- [Bytecode](https://etherscan.io/address/0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0#code) has transfer and changeAllCosigners, which take cosigner signatures, beside approveDisband and disbandTo, which take none.

## Reviewer notes

### Mechanism

Unverified code (3,532 bytes) with the selectors of TeambrellaWallet's transfer (0x91f34dbd), changeAllCosigners (0xa0175b96), approveDisband and disbandTo, and the same storage layout (slot 0 operation counter, 1 team id 2020, 2 owner, 3 cosigners, 4 disband approvals); it lacks transfer2, changeAllCosigners2 and assignOwner. The runtime has one call to address 1, PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL: a literal 3,000 gas. The decompiler reads transfer and changeAllCosigners as owner-only functions that recover cosigner signatures, require the call's result, then pay (transfer) or replace the cosigner list. Under EIP-8151 a recovery costs up to 6,100 gas, so both revert for every signature. disbandTo (decompiled: owner only, more than two approvals with eight cosigners, then transfer of the whole balance) and approveDisband take no signature argument. At the block 8 cosigners are stored (one holds an EIP-7702 delegation, which does not matter here), no approval is recorded, the owner 0x680f...7d24 has no code and has sent 2 transactions; a cosigner's approveDisband call succeeds and the owner's disbandTo reverts now. The operation counter is 1: no signed operation has run here.

### Checks

- Header facts: this address alone, at block 26,438,999; 180 addresses run this code.
- Ruled out: an update path for the gas: the EIP-1967 slot is empty, the code has no upgradeTo, and the 3,000 is a literal operand of the only call to address 1.
- Ruled out: funds locked: approveDisband and disbandTo take no signature, so the owner and three of the eight cosigners can still empty the wallet.
- Ruled out: the verified TeambrellaWallet code (0xda3c13ea...): a newer variant with transfer2; this card is about this address's own older code.

### Questions

- Whose is the 0.268 ETH, and is this wallet in use: it has never run a signed operation (counter 1) and nobody called it in 90 days. Which addresses sent ETH to 0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0, and who is owner 0x680f31f03b69b1bc48474458bbd9b043e3ca7d24?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
