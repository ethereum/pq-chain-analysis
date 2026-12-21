---
id: contract-a8132ddb-signed-shortcut-lost
format: 2
title: Safe owners' ECDSA signatures stop counting once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: An owner with real code loses only its ECDSA signature; it still approves on-chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8132ddba5a50496faaa511086125fe305d183f1'
  code: bytecode
  code_url: https://etherscan.io/address/0xa8132ddba5a50496faaa511086125fe305d183f1#code
  proxy_of: '0xd9a232e0463016a7c947a3d4663a9ae72aa6f7ec'
  copies: 2
  family: 50fbf45f69866bcb5e1fa28aad20f0de
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Swap an owner out with swapOwner, or have it approve on-chain, before that owner's account moves to real
  code.
evidence_level: bytecode
checks:
- id: version
  call: '0xa8132ddba5a50496faaa511086125fe305d183f1'
  fn: VERSION()(string)
  is: 1.4.1
  says: the code that runs here answers Safe version 1.4.1
  for:
  - what
- id: threshold
  call: '0xa8132ddba5a50496faaa511086125fe305d183f1'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owner approvals are needed
  for:
  - what
- id: owners
  call: '0xa8132ddba5a50496faaa511086125fe305d183f1'
  fn: getOwners()(address[])
  is:
  - '0xf725978b29e430294cc1bf3db3c9c821be8b3523'
  - '0xd46c1f7a1a4dd560339a74738c68cbddfb1f664e'
  - '0xc8e194ab9f1efb38fc80eda7b93dc679927eb01c'
  says: the Safe has three owners
  for:
  - what
- id: nonce
  call: '0xa8132ddba5a50496faaa511086125fe305d183f1'
  fn: nonce()(uint256)
  is: '0'
  says: the Safe has never run a transaction
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa8132ddba5a50496faaa511086125fe305d183f1'
  is: '0'
  says: the Safe holds no ETH
  for:
  - what
- id: nomodule
  call: '0xa8132ddba5a50496faaa511086125fe305d183f1'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '10'
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no module is enabled, so no path skips owner approvals
  for:
  - notes
- id: created
  tx: '0x6f2ada7e3160e770c3f76e00c9fbb1a92aacb76249a340ab5604aaeb49738a40'
  to: '0xc273b8ab8b0a882ae5e987341b75085f6a38fa68'
  ok: true
  says: the only call to the Safe in 90 days is its creation by owner 0xf725...3523 through a proxy factory
  for:
  - notes
- id: cns
  selector: '0xd9a232e0463016a7c947a3d4663a9ae72aa6f7ec'
  fn: checkNSignatures(bytes32,bytes,bytes,uint256)
  says: the code behind the proxy has Safe's checkNSignatures
  for:
  - evidence-1
- id: ecrecover
  bytecode: '0xd9a232e0463016a7c947a3d4663a9ae72aa6f7ec'
  has: '0x91909152606081018490526080810183905260019060a0016020604051602081039080840390855afa'
  says: checkNSignatures writes hash, v, r and s to memory and calls the precompile at address 1 (ecrecover) with
    all gas
  for:
  - evidence-1
  - justification
  - what
- id: legacy
  bytecode: '0xd9a232e0463016a7c947a3d4663a9ae72aa6f7ec'
  has: '0x20c13b0b'
  says: a contract owner is asked through the legacy isValidSignature(bytes,bytes), magic 0x20c13b0b
  for:
  - what
- id: no-final
  bytecode: '0xd9a232e0463016a7c947a3d4663a9ae72aa6f7ec'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the code behind the proxy
  for:
  - notes
- id: approve-o1
  call: '0xa8132ddba5a50496faaa511086125fe305d183f1'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0xf725978b29e430294cc1bf3db3c9c821be8b3523'
  is: ''
  says: owner 0xf725...3523 can approve a hash by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-o2
  call: '0xa8132ddba5a50496faaa511086125fe305d183f1'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0xd46c1f7a1a4dd560339a74738c68cbddfb1f664e'
  is: ''
  says: owner 0xd46c...664e can approve a hash by a direct call at the block
  for:
  - action
- id: approve-other
  call: '0xa8132ddba5a50496faaa511086125fe305d183f1'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS030
  says: a non-owner cannot approve
  for:
  - evidence-2
- id: direct-o1
  call: '0xa8132ddba5a50496faaa511086125fe305d183f1'
  fn: checkNSignatures(bytes32,bytes,bytes,uint256)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 0x
  - '0x000000000000000000000000f725978b29e430294cc1bf3db3c9c821be8b3523000000000000000000000000000000000000000000000000000000000000000001'
  - '1'
  from: '0xf725978b29e430294cc1bf3db3c9c821be8b3523'
  is: ''
  says: a v=1 entry naming owner 0xf725...3523 counts when that owner is the caller, with no signature
  for:
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0xa8132ddba5a50496faaa511086125fe305d183f1'
  fn: checkNSignatures(bytes32,bytes,bytes,uint256)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 0x
  - '0x000000000000000000000000f725978b29e430294cc1bf3db3c9c821be8b3523000000000000000000000000000000000000000000000000000000000000000001'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS025
  says: the same entry from another caller is refused
  for:
  - notes
- id: swap-self
  call: '0xa8132ddba5a50496faaa511086125fe305d183f1'
  fn: swapOwner(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0xf725978b29e430294cc1bf3db3c9c821be8b3523'
  - '0x00000000000000000000000000000000000000ab'
  from: '0xa8132ddba5a50496faaa511086125fe305d183f1'
  is: ''
  says: swapOwner succeeds when the Safe itself calls it, as in an executed Safe transaction
  for:
  - action
- id: swap-other
  call: '0xa8132ddba5a50496faaa511086125fe305d183f1'
  fn: swapOwner(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0xf725978b29e430294cc1bf3db3c9c821be8b3523'
  - '0x00000000000000000000000000000000000000ab'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS031
  says: swapOwner is refused to any other caller
  for:
  - action
- id: o1
  code: '0xf725978b29e430294cc1bf3db3c9c821be8b3523'
  is: empty
  says: owner 0xf725...3523 has no code
  for:
  - notes
- id: o2
  code: '0xd46c1f7a1a4dd560339a74738c68cbddfb1f664e'
  is: empty
  says: owner 0xd46c...664e has no code
  for:
  - notes
- id: o3
  code: '0xc8e194ab9f1efb38fc80eda7b93dc679927eb01c'
  is: empty
  says: owner 0xc8e1...b01c has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a8132ddb, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Safe owners'' ECDSA signatures stop counting once their accounts take real code. This 2-of-3 Safe
    holds no ETH and has never run a transaction. Its owners approve by ECDSA signature, by approving on-chain,
    or through legacy isValidSignature(bytes,bytes). An owner whose account takes real code no longer counts by
    signature; an EIP-7702 delegation keeps working. Swap an owner out with swapOwner, or have it approve on-chain,
    before that owner''s account moves to real INFORMATIONAL PQ-19 (candidate), moved from the old entry. Refuter
    agree.'
related: []
---

## What happens

This 2-of-3 Safe holds no ETH and has never run a transaction. Its owners approve by ECDSA signature, by approving on-chain, or through legacy isValidSignature(bytes,bytes). An owner whose account takes real code no longer counts by signature; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9a232e0463016a7c947a3d4663a9ae72aa6f7ec#code) in the unverified singleton recovers each signer with the ecrecover precompile.
- [approveHash](https://etherscan.io/address/0xd9a232e0463016a7c947a3d4663a9ae72aa6f7ec#code) lets an owner approve with no signature; a call from an owner succeeds at the block.

## Reviewer notes

### Mechanism

The 169-byte proxy delegates to the singleton in slot 0 (0xd9a232e0463016a7c947a3d4663a9ae72aa6f7ec, VERSION 1.4.1, unverified). Read from its bytecode and from calls at the block: checkNSignatures (0x12fb68e0) reads 65-byte entries. v=1 counts the owner named in r when it is the caller (direct-o1 succeeds from an owner, direct-other fails with GS025) or called approveHash. v=0 asks a contract owner through the legacy isValidSignature(bytes,bytes) (0x20c13b0b; 0x1626ba7e absent). Other entries go to ecrecover (call at address 1, all gas). The signer must be a stored owner. swapOwner works only from the Safe itself (GS031 otherwise).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the row's PQ-17 key-rotation issue: an owner with real code is not refused, it still approves on-chain (approveHash, or sending the transaction), so the loss is a signed shortcut.
- Ruled out: a module path around owner approvals: getModulesPaginated returns none.
- Ruled out: owners already with real code: all three have empty code at the block.
- Ruled out: a failure under the change with nobody migrating: no replay in the dossier; the one call to this Safe is its creation.
- Ruled out: the other address with the same code in the family: its state is not read here.
- Ruled out: the owners' quantum exposure (forgeable owner keys): a separate wallet-owner-keys issue, not judged here.

### Questions

- The singleton 0xd9a232e0...f7ec is unverified, 14,707 bytes, and its code hash differs from the official Safe 1.4.1 (0x41675C09...461a, 23,579 bytes) and 1.4.1 L2 (0x29fcB43b...C762) singletons although VERSION answers 1.4.1; its source is needed to confirm the logic read from bytecode.
- Whether an empty Safe that has run no transaction counts as in use: the only call to it is its creation (nonce 0, no ETH).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
