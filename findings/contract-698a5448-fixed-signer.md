---
id: contract-698a5448-fixed-signer
format: 2
title: Signed purchases stop if the contract's fixed signer gets real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x698a54483e82e22d031ad408ad93a68727f925a6'
  code: bytecode
  code_url: https://etherscan.io/address/0x698a54483e82e22d031ad408ad93a68727f925a6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signing account free of real code while signed purchases are wanted, or first deploy a contract
  whose signer can be replaced.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x698a54483e82e22d031ad408ad93a68727f925a6'
  has: 7351d87492c2fef5a0edf6e23208d9a02c61b0d08b14
  says: the recovered address is compared (EQ) with the constant 0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b written
    into the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: all-gas
  bytecode: '0x698a54483e82e22d031ad408ad93a68727f925a6'
  has: 855afa15
  says: the recovery call is a STATICCALL given all remaining gas
  for:
  - notes
- id: no-1271
  bytecode: '0x698a54483e82e22d031ad408ad93a68727f925a6'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: bad-signer
  call: '0x698a54483e82e22d031ad408ad93a68727f925a6'
  fn: purchase(uint256,address,uint256,bytes32,bytes32,uint8)()
  args:
  - 123456789
  - '0x11332672e9b9a4db9fae0de1af984a9bb30d9fdb'
  - 1099511627776
  - '0x5264dbb2cf40a2db9eb474706401900cebc9667ef03732a1fe9a96715b7bd3fc'
  - '0x6aef3639b7845fea4d5b27ec9a69eb349988eb513b95a51a05de7e928d4d873e'
  - 27
  reverts_with: bad-signer
  says: a signature that recovers to any other address is refused with bad-signer
  for:
  - evidence-1
  - what
- id: no-proxy
  storage: '0x698a54483e82e22d031ad408ad93a68727f925a6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address is not a proxy'
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x698a54483e82e22d031ad408ad93a68727f925a6'
  fn: owner()(address)
  is: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  says: the owner is the same account as the fixed signer
  for:
  - action
  - evidence-2
  - what
- id: signer-eoa
  code: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: nonce-before
  nonce: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  is: 64
  at: 15237593
  says: the signer's account had sent 64 transactions before block 15,237,594
  for:
  - evidence-2
- id: nonce-last
  nonce: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  is: 65
  at: 15237594
  says: its 65th and last transaction is in block 15,237,594 (July 2022)
  for:
  - evidence-2
- id: nonce-now
  nonce: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  is: 65
  says: it has sent nothing since
  for:
  - evidence-2
- id: purchase-tx
  tx: '0x90f5a4e464b581cf1b58def1262529fd7932d65729a3a09b4052c35f8cb03093'
  to: '0x698a54483e82e22d031ad408ad93a68727f925a6'
  ok: true
  says: a payable purchase call to this contract succeeded in block 15,237,252
  for:
  - evidence-3
  - what
  - whose
- id: purchase-log
  logs: '0x698a54483e82e22d031ad408ad93a68727f925a6'
  topic: '0x9c0269bf01d106ece63c0152072b7ecd603c35ac499eb4400ce663e686dc4d8e'
  from: 15237252
  to: 15237252
  count: 1
  says: that block holds one OfferPurchased event from this contract
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x698a54483e82e22d031ad408ad93a68727f925a6'
  is: 0
  says: 'the contract holds no ETH: payments pass through to sellers'
  for:
  - whose
- id: "who-sends"
  tx: "0xdd63d260f0631e12b1aeec3ee51318bb97c128146193dfe3d223896e5ede2bc5"
  to: "0x698a54483e82e22d031ad408ad93a68727f925a6"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-698a5448, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified offer contract: purchase accepts an offer only when its ECDSA signature (all gas)
    recovers to 0x51d8...d08b, fixed in the code and also owner(); no setter for it (the only setter is setFee),
    no proxy or upgrade; each offer carries its own deadline, so the sale is not closed. Dormant since July 2022
    but reopenable by a new signed offer. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). Refuter
    agreed; no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified offer contract: purchase accepts an offer only when its ECDSA signature (all gas) recovers to 0x51d8...d08b, fixed in the code and also owner(); no setter for it (the only setter is setF..."
  claims: "01723f976a9f737a76147b480ae8848db227d79adc8a71cd6112da2a3dfe1d7f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the purchase; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "b97dbe0a540fae6683a407b12b1f44827ccae4c0208de14606384e2cc1e9b193"
related: []
---

## What happens

This contract forwards a buyer's ETH to a seller only for an offer signed with ECDSA by one key written into its code, the same account that owns it. If that account takes real code, every purchase fails and nothing can change the key. Buyers cannot make it vouch; a 7702 delegation still works.

## Evidence

- The [code](https://etherscan.io/address/0x698a54483e82e22d031ad408ad93a68727f925a6#code) compares the recovered signer with a constant address and reverts with bad-signer otherwise; it never asks a signer with code.
- The key's [account](https://etherscan.io/address/0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b) owns the contract, has no code and has sent nothing since July 2022; signed purchases stay open to it.
- A [purchase](https://etherscan.io/tx/0x90f5a4e464b581cf1b58def1262529fd7932d65729a3a09b4052c35f8cb03093) with a signature of that key went through in July 2022.

## Reviewer notes

### Mechanism

purchase(uint256,address,uint256,bytes32,bytes32,uint8), selector 0xda12ea8c, is payable. It requires the deadline not to have passed (signature-expired) and the offer id to be unused (bad-offer-id), hashes the seller, an offer field and msg.value, and calls the ecrecover precompile with all remaining gas (GAS STATICCALL). A zero result reverts bad-signature; any result other than the constant 0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b (PUSH20 then EQ) reverts bad-signer. It then marks the id used, emits OfferPurchased, and sends msg.value minus a fee (feep percent, owner-set, below 100) to the seller and the fee to the same constant address, both with all gas. The other functions are owner(), feep(), usedid(uint256), setFee(uint256), transferOwnership and renounceOwnership; none touches the signer, which lives only in the code. owner() at the block is that same address, an EOA with nonce 65; it deployed the contract (tx 0x17fbf379…, block 15,211,334) and its last transaction is at block 15,237,594. The path is dormant in the sense that the key's account has sent nothing since then, but nothing switches purchases off: any new offer it signs works. Amended text: buyers send the key's signature and lose the purchase when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the recovery is a STATICCALL that forwards all remaining gas, so the higher price breaks nothing by itself; there is no fixed-gas-recovery row for this address.
- Ruled out: An ERC-1271 path: the code holds no isValidSignature selector.
- Ruled out: A way to replace the signer: it is a PUSH20 constant; the EIP-1967 slot is empty and the code has no DELEGATECALL or upgrade function, so only a new deployment changes it.
- Ruled out: Locked funds: the contract holds no ETH and passes each payment straight to the seller, so a signer with real code stops purchases but locks nothing.
- Ruled out: Copies: the dossier lists none.
- Ruled out: Read from the disassembly with a decompiler's reading as a guide; the comparison is confirmed by a call that reverts with bad-signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
