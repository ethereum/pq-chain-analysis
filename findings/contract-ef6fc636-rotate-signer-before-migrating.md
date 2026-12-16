---
id: contract-ef6fc636-rotate-signer-before-migrating
format: 2
title: Trade fee signer must be replaced before its key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can store a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef6fc636a63859e08ad3479fe456262eed2e5042'
  code: bytecode
  code_url: https://etherscan.io/address/0xef6fc636a63859e08ad3479fe456262eed2e5042#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Store a new fee signer with the owner's setter before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: owner-slot
  storage: '0xef6fc636a63859e08ad3479fe456262eed2e5042'
  slot: 0
  is: '0x0000000000000000000000010bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  says: slot 0 holds the owner 0x0bc6e9f2... and the trading flag set to 1
  for:
  - action
  - evidence-2
  - justification
- id: signer-slot
  storage: '0xef6fc636a63859e08ad3479fe456262eed2e5042'
  slot: 2
  is: '0x00000000000000000000000057ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  says: slot 2 holds the stored fee signer 0x57ed531a...
  for:
  - what
- id: signer-code
  code: '0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  is: empty
  says: the stored signer has no code at the block
  for:
  - notes
- id: owner-code
  code: '0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  min: 1
  says: the owner has sent transactions
  for:
  - action
  - evidence-2
- id: recover
  bytecode: '0xef6fc636a63859e08ad3479fe456262eed2e5042'
  has: 82805260015afa
  says: the code calls the ecrecover precompile (0x01) with all remaining gas
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0xef6fc636a63859e08ad3479fe456262eed2e5042'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash uses the Ethereum Signed Message prefix
  for:
  - notes
- id: cmp
  bytecode: '0xef6fc636a63859e08ad3479fe456262eed2e5042'
  has: 73ffffffffffffffffffffffffffffffffffffffff6002541692831561010957
  says: the signature check loads the signer from slot 2 and refuses an unset one before comparing
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0xef6fc636a63859e08ad3479fe456262eed2e5042'
  has: 7fffffffffffffffffffffffff00000000000000000000000000000000000000006002541617600255
  says: the setter writes a new address into slot 2
  for:
  - action
  - evidence-2
  - justification
- id: set-other
  call: '0xef6fc636a63859e08ad3479fe456262eed2e5042'
  data: '0xfffac7ed000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: '0x5fc483c5'
  says: setting the signer from another account reverts OnlyOwner
  for:
  - action
  - evidence-2
- id: set-owner
  call: '0xef6fc636a63859e08ad3479fe456262eed2e5042'
  from: '0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  data: '0xfffac7ed000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: the owner's call to set a new signer succeeds
  for:
  - action
  - evidence-2
  - justification
- id: badsig
  call: '0xef6fc636a63859e08ad3479fe456262eed2e5042'
  data: '0x39ecce4900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000bb8000000000000000000000000000000000000000000000000000000000000003c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x7f023c72'
  says: a trade with integrator fees and a signature from another key reverts InvalidAuthSignature
  for:
  - evidence-1
  - what
- id: nofee
  call: '0xef6fc636a63859e08ad3479fe456262eed2e5042'
  data: '0x39ecce4900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000bb8000000000000000000000000000000000000000000000000000000000000003c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x471475c4'
  says: the same trade with no fees passes the signature step and fails later on another check
  for:
  - what
- id: no1271
  selector: '0xef6fc636a63859e08ad3479fe456262eed2e5042'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call to ask a signer with code
  for:
  - what
- id: no1271-legacy
  selector: '0xef6fc636a63859e08ad3479fe456262eed2e5042'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 call either
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xef6fc636a63859e08ad3479fe456262eed2e5042'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ef6fc636, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified trading contract (judged from bytecode): a trade that carries integrator fees needs
    an ECDSA signature from the signer stored in slot 2, with no ERC-1271 path and no fixed gas; zero-fee trades
    need no signature. The live owner (slot 0, an account without code) can store a new signer with selector 0xfffac7ed.
    PQ-17 migration notice, re-rated from LOW to INFORMATIONAL. The author corrected the old note, which called
    it a sale. Stays a candidate on bytecode evidence and the open questions of team and use. The refuter agreed;
    no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed fee path settled by node: badsig reverts InvalidAuthSignature vs slot-2 signer, no 1271 selectors, owner-only setter 0xfffac7ed succeeds from live owner; trading on."
  claims: "c5b801fedeb325d78432039be3d6813ad2475c651a4141ff4dcb368f7c0be8ae"
related: []
---

## What happens

This trading contract applies integrator fees to a trade only with an ECDSA signature from a signer its owner stores; trades without these fees need none. If that signer's account takes real code, fee-bearing trades revert; an EIP-7702 delegation keeps working.

## Evidence

- [Contract code](https://etherscan.io/address/0xef6fc636a63859e08ad3479fe456262eed2e5042#code): a trade with an integrator fee and a signature from another key reverts with InvalidAuthSignature.
- [Contract code](https://etherscan.io/address/0xef6fc636a63859e08ad3479fe456262eed2e5042#code): the owner, an account without code that has sent transactions, can store a new signer; others cannot.

## Reviewer notes

### Mechanism

Unverified code; its custom errors read OnlyOwner, InvalidAuthSigner, InvalidAuthSignature, InvalidIntegratorRecipient, TradingAlreadyDisabled. The payable trade function 0x39ecce49 takes pool keys and a settings tuple ending in a signature. After a reentrancy lock and the trading flag in slot 0 (set at the block), it calls an internal check (0x1818): when the three integrator fee fields are zero it returns false and no signature is read; otherwise it requires an integrator recipient, a non-zero stored signer (slot 2), hashes the caller, the fee settings, the chain id and the contract address under the Ethereum Signed Message prefix, recovers with ecrecover (STATICCALL to 0x01 with all remaining gas) and reverts InvalidAuthSignature unless the result equals the stored signer. Selector 0xfffac7ed lets only the owner (slot 0) store a new non-zero signer in slot 2. At the block: owner 0x0bc6e9f2..., an account without code with 192 transactions; signer 0x57ed531a..., an account without code that has sent none (it signs off chain); trading on; no ETH held. A trade with fees and a foreign signature reverts InvalidAuthSignature; the same trade without fees passes that step and fails later on an unrelated check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and the recovery result is only compared with the stored signer.
- Ruled out: a fixed gas amount: the only call to the precompile passes GAS, so the recovery gets all remaining gas.
- Ruled out: the earlier note calling this a Legion sale: the code's selectors and errors are a trading contract with an integrator-fee signer, not a Legion sale.
- Ruled out: an unused implementation: there is no DELEGATECALL or CREATE in the code, and this address holds its own owner, signer and trading flag in storage.
- Ruled out: a closed path: trading is on (slot 0 flag) and the signer is set; the owner, a live account, can disable trading or change the signer.
- Ruled out: a direct path to fees without a signature: any non-zero fee field leads to the signature check, and the owner has no function that applies fees for a caller.

### Questions

- Which team runs this contract? No verified source or on-chain name identifies it.
- Is the contract in use? No study data lists its transactions; a read of its recent calls would settle it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
