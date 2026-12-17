---
id: contract-b7fbfba3-signed-shortcut-lost
format: 2
title: VaultCraft LUSD adapter share holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7fbfba3e2d146b849d0b473cd04d53fe88fd704'
  project: vaultcraft
  code: bytecode
  code_url: https://etherscan.io/address/0xb7fbfba3e2d146b849d0b473cd04d53fe88fd704#code
  proxy_of: '0x032f4dbfdf5b0851908a9a85aea2f408753d192d'
  copies: 1
  admin: '0x564fbe59c448743fa9382e691a0320458f6dcde5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: clone
  code: '0xb7fbfba3e2d146b849d0b473cd04d53fe88fd704'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, the size of an EIP-1167 clone
  for:
  - what
- id: clone-target
  bytecode: '0xb7fbfba3e2d146b849d0b473cd04d53fe88fd704'
  has: 363d3d373d3d3d363d73032f4dbfdf5b0851908a9a85aea2f408753d192d5af4
  says: the clone delegates every call to the vault implementation
  for:
  - what
- id: name
  call: '0xb7fbfba3e2d146b849d0b473cd04d53fe88fd704'
  fn: name()(string)
  is: VaultCraft AaveV2 LUSD Stablecoin Adapter
  says: the share token's name on chain names VaultCraft
  for:
  - project
  - what
- id: supply
  call: '0xb7fbfba3e2d146b849d0b473cd04d53fe88fd704'
  fn: totalSupply()(uint256)
  is: 14255290000880884183
  says: the adapter has shares outstanding at the block
  for:
  - evidence-3
  - what
- id: asset
  call: '0xb7fbfba3e2d146b849d0b473cd04d53fe88fd704'
  fn: asset()(address)
  is: '0x5f98805A4E8be255a32880FDeC7F6728C6568bA0'
  says: the adapter's asset is LUSD
  for:
  - evidence-3
- id: paused
  call: '0xb7fbfba3e2d146b849d0b473cd04d53fe88fd704'
  fn: paused()(bool)
  is: false
  says: the adapter is not paused
  for:
  - evidence-3
  - what
- id: typehash
  bytecode: '0x032f4dbfdf5b0851908a9a85aea2f408753d192d'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit typehash
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x032f4dbfdf5b0851908a9a85aea2f408753d192d'
  has: '6000600161139461'
  says: permit pushes precompile address 1 (ecrecover) as the target of its static call
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x032f4dbfdf5b0851908a9a85aea2f408753d192d'
  has: 811615806114d65750876001600160a01b0316816001600160a01b031614155b156114ff5760405163bf18af43
  says: permit reverts unless the recovered address is non-zero and equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x032f4dbfdf5b0851908a9a85aea2f408753d192d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x032f4dbfdf5b0851908a9a85aea2f408753d192d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: approve-sel
  selector: '0x032f4dbfdf5b0851908a9a85aea2f408753d192d'
  fn: approve(address,uint256)
  says: the runtime code has approve
  for:
  - evidence-2
- id: approve-call
  call: '0xb7fbfba3e2d146b849d0b473cd04d53fe88fd704'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: any account sets its own allowance by a direct approve call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b7fbfba3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VaultCraft AaveV2 LUSD adapter clone of 0x032f4dbf, read from bytecode: permit accepts only an ECDSA
    signer equal to the owner, beside a direct approve: PQ-19, INFORMATIONAL. Dust shares outstanding, not paused
    at the block; who holds the shares needs logs (open question). Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only (typehash, ecrec, cmp checks; no 1271 selectors) and approve-call shows the direct path; supply, paused=false show it live"
  claims: "9ec8756ac126d0c2e145560ed55a4fa7bcf73325284c267669cf99342497b890"
related: []
---

## What happens

This VaultCraft LUSD adapter, a clone of unverified code, has shares outstanding and is not paused; a holder approves a spender by signed permit or by approve. Permit checks only an ECDSA signature: a holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x032f4dbfdf5b0851908a9a85aea2f408753d192d#code) in the unverified code it runs recovers the signer with ecrecover and reverts unless it equals the holder.
- [approve](https://etherscan.io/address/0xb7fbfba3e2d146b849d0b473cd04d53fe88fd704#code) sets an allowance for the caller's own shares without a signature.
- [The share token](https://etherscan.io/token/0xb7fbfba3e2d146b849d0b473cd04d53fe88fd704) has shares outstanding over an LUSD asset and is not paused.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of 0x032f4dbfdf5b0851908a9a85aea2f408753d192d; neither has verified source, so this reading is from the runtime bytecode. permit (selector d505accf, entry at 0x1364) reverts with 0x2b9b60b7 when the deadline has passed, increments the holder's nonce (mapping at slot 0x105), hashes the Permit typehash 0x6e71edae... with owner, spender, value, nonce and deadline, prefixes 0x1901 and the domain separator, and staticcalls precompile 1 (ecrecover) with all remaining gas (GAS before STATICCALL at 0x148f). It reverts with 0xbf18af43 unless the recovered address is non-zero and equals the owner argument (0x14b7-0x14e3), then sets the allowance. This is the only 0x1901 digest in the code, and neither ERC-1271 selector (1626ba7e, 20c13b0b) appears, so a holder whose account has real code recovers nothing under EIP-8151 and permit reverts for it; an EIP-7702 delegated account still recovers. approve (095ea7b3) sets the caller's allowance with no signature, as a call from an arbitrary account shows. At the block the clone's name is VaultCraft AaveV2 LUSD Stablecoin Adapter, asset() is LUSD, totalSupply is 14,255,290,000,880,884,183 (27 decimals), totalAssets is 15,542,520,415 wei of LUSD (dust; $0) and paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused implementation: this address is a clone with its own state (shares outstanding, an asset set, an owner read by the tool), so it is in use on its own; the implementation it runs was removed as a separate row.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount to the precompile: the STATICCALL to ecrecover is preceded by GAS, so it forwards all remaining gas.
- Ruled out: a second signed path: the code builds only one EIP-712 digest (one 0x1901 prefix), the Permit one.
- Ruled out: a stored operator key: the recovered address is compared with the owner argument, the holder itself.
- Ruled out: a break with nobody migrating: the dossier lists no replays or recoveries for this code; nothing here fails under the change unless a holder moves to real code.

### Questions

- Which accounts hold this adapter's shares at block 26,438,999 (Transfer logs of the share token): if the only holder is a VaultCraft vault contract, the notice concerns future direct depositors only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
