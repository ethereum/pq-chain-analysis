---
id: contract-77c51ea2-rotate-signer-before-migrating
format: 2
title: Listing signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Listings stop working if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77c51ea2a10acfc75fe4f08198afacc95dae7fd3'
  code: bytecode
  code_url: https://etherscan.io/address/0x77c51ea2a10acfc75fe4f08198afacc95dae7fd3#code
  proxy_of: '0xb33b27c0461415eca0465dc8965fa84f7f67f06b'
  copies: 2
  family: b260452c0dd5ee279201fba6fab375d3
  upgradeable: 'yes'
  admin: '0xe596c8421a227eed8d913951e6057b034d87c620'
value:
  usd: 1188
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call updatePublicKey with a new key before the current key's account takes real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0xb33b27c0461415eca0465dc8965fa84f7f67f06b'
  has: 665f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16612eae8286613307565b73ffffffffffffffffffffffffffffffffffffffff161492
  says: the verify routine loads the address in storage slot 0x66 and compares it with the recovered address
  for:
  - justification
  - what
- id: ecrecover
  bytecode: '0xb33b27c0461415eca0465dc8965fa84f7f67f06b'
  has: 5b5f805f80613314856134cb565b9250925092506001868285856040515f815260200160405260405161333c949392919061525d565b6020604051602081039080840390855afa15801561335c573d5f803e3d5ffd5b
  says: the recovery helper calls precompile address 1 (ecrecover) with all gas
  for:
  - justification
  - what
- id: key-slot
  storage: '0x77c51ea2a10acfc75fe4f08198afacc95dae7fd3'
  slot: '0x66'
  is: '0x000000000000000000000000e6d523847db95b82f049f20748447800852088ed'
  says: storage slot 0x66 holds the key
  for:
  - what
- id: key-call
  call: '0x77c51ea2a10acfc75fe4f08198afacc95dae7fd3'
  fn: publicKey()(address)
  is: '0xe6d523847db95b82f049f20748447800852088ed'
  says: publicKey() returns the stored key
  for:
  - notes
- id: key-eoa
  code: '0xe6d523847db95b82f049f20748447800852088ed'
  is: empty
  says: the key's account has no code, not even an EIP-7702 delegation
  for:
  - justification
  - what
- id: owner-call
  call: '0x77c51ea2a10acfc75fe4f08198afacc95dae7fd3'
  fn: owner()(address)
  is: '0xe596c8421a227eed8d913951e6057b034d87c620'
  says: the contract's owner
  for:
  - notes
- id: owner-eoa
  code: '0xe596c8421a227eed8d913951e6057b034d87c620'
  is: empty
  says: the owner's account has no code, not even an EIP-7702 delegation
  for:
  - action
  - what
- id: setter-gate
  call: '0x77c51ea2a10acfc75fe4f08198afacc95dae7fd3'
  fn: updatePublicKey(address)
  args:
  - '0xe6d523847db95b82f049f20748447800852088ed'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller that is not the owner cannot replace the key
  for:
  - action
  - justification
  - what
- id: setter-owner
  call: '0x77c51ea2a10acfc75fe4f08198afacc95dae7fd3'
  from: '0xe596c8421a227eed8d913951e6057b034d87c620'
  is: 0x
  says: the owner's call to updatePublicKey goes through
  data: '0x5b015a42000000000000000000000000e6d523847db95b82f049f20748447800852088ed'
  for:
  - action
  - justification
  - what
- id: list-revert
  call: '0x77c51ea2a10acfc75fe4f08198afacc95dae7fd3'
  data: '0x1fb3ccfe5e97f7757235943364c40a556b14604a78c54f5d4787674616bad1e04fb322b60000000000000000000000000000000000000000000000000001c6bf526340000000000000000000000000008f2a92529c76030afe037144a31493d6b692261e000000000000000000000000000000000000000000000000000000000000c350000000000000000000000000000000000000000000000000000000000000000bfa2f5443c5162620a75653c3715645203733476b53f20f277072022ebb01c40a00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041e65b8b78bb293368551de5c3e1e3bb2f753d63273fc8fe31e809c3dedff80670760657850b2216ede76d8b2bfdb8ac984fd5aaeba31865191c6c0b072d150dff1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8F2A92529C76030Afe037144a31493d6B692261E'
  reverts_with: Invalid signature
  says: listEths with the January 2024 seller's old signature and the current nonce is refused as an invalid signature
  for:
  - evidence-2
  - what
- id: list-tx
  tx: '0x21e350f9d88b84720f2b31ac798699704cc8d29c31582cf92f9026ad87c2a4fa'
  to: '0x77c51ea2a10acfc75fe4f08198afacc95dae7fd3'
  ok: true
  says: a seller's listEths call succeeded on 2024-01-04
  for:
  - evidence-1
  - what
- id: eth-then
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x77c51ea2a10acfc75fe4f08198afacc95dae7fd3'
  is: '658534239960000000'
  says: its ETH balance at block 19,500,000
  at: 19500000
  for:
  - what
- id: eth-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x77c51ea2a10acfc75fe4f08198afacc95dae7fd3'
  is: '658534239960000000'
  says: its ETH balance at the block is the same
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-77c51ea2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Listing signer must be replaced before its account takes real code. Its listEths function needs a
    signature from one stored key; a stale signature is refused at the block. The key and the owner who can replace
    it are accounts without real code. A seller listed this way in January 2024. Its ETH balance is the same at
    block 19,500,000 and at the block. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness,
    whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify routine ecrecovers and compares with slot-0x66 key, no ERC-1271 selector; owner-only updatePublicKey rotates it; key and owner have no code per node checks."
  claims: "c95243bff09e14eb097b69ca6143eaf0c3b9c7928af3fd2fbe375c9924f11948"
related: []
---

## What happens

Its listEths function needs a signature from one stored key; a stale signature is refused at the block. The key and the owner who can replace it are accounts without real code. A seller listed this way in January 2024. Its ETH balance is the same at block 19,500,000 and at the block.

## Evidence

- [A listEths call](https://etherscan.io/tx/0x21e350f9d88b84720f2b31ac798699704cc8d29c31582cf92f9026ad87c2a4fa) with a signature succeeded in January 2024.
- [The contract](https://etherscan.io/address/0x77c51ea2a10acfc75fe4f08198afacc95dae7fd3#code) refuses a stale listEths signature with "Invalid signature" at the block.

## Reviewer notes

### Mechanism

The proxy (ERC-1967, slot read by the tool) runs an unverified UUPS implementation (0xb33b27c0, 21,929 bytes); judged from its bytecode and a decompiler's function names, no source. listEths (selector 0x1fb3ccfe) and withdrawEthsNotList (0x2cd82bf9) both call one verify routine (code offsets 0x9d8 and 0xe87): it hashes the arguments, applies the Ethereum signed-message prefix, recovers with the ecrecover precompile (OpenZeppelin ECDSA style, address 1, all gas) and compares with the address in storage slot 0x66, which is publicKey(). The code has no ERC-1271 selector (0x1626ba7e absent), so a signer with real code is never asked. updatePublicKey (0x5b015a42) is gated by Ownable's owner. Idle at the block: the tool saw no calls in the 90 days before it; the last recovery in its trace table is in January-March 2024. Not claimed in the card.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the code has no 0x1626ba7e and no staticcall to the signer; the only STATICCALLs are the UUPS proxiableUUID read and the ecrecover precompile.
- Ruled out: a direct path for the owner: no owner function lists or withdraws; authorizedAdder is the zero address at the block.
- Ruled out: a fixed gas amount: the precompile call forwards all gas, so no PQ-14 card.
- Ruled out: the signer unset: publicKey is set and its account has no code.
- Ruled out: whose the held ETH is: no check shows it, so whose is empty.
- Ruled out: withdrawEthsNotList: reaches the same verify routine by code reading only; not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
