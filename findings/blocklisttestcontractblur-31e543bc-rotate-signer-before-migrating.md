---
id: blocklisttestcontractblur-31e543bc-rotate-signer-before-migrating
format: 2
title: Presale signer must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31e543bc797dc00897477fe83964abfd4b5082c0'
  name: BlocklistTestContractBlur
  code: verified
  code_url: https://etherscan.io/address/0x31e543bc797dc00897477fe83964abfd4b5082c0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x52ea5f96f004d174470901ba3f1984d349f0d3ef'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the presale signer with setPresaleSignerAddress before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x31e543bc797dc00897477fe83964abfd4b5082c0'
  file: BlocklistTestContractBlur.sol
  lines:
  - 371
  - 373
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the presale signature is recovered with ECDSA and compared with the stored presale signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x31e543bc797dc00897477fe83964abfd4b5082c0'
  file: BlocklistTestContractBlur.sol
  lines:
  - 410
  - 413
  has: verifySignerAddress(messageHash, signature),
  says: presaleMint reverts unless the signature recovers to the presale signer
  for:
  - what
- id: signer
  storage: '0x31e543bc797dc00897477fe83964abfd4b5082c0'
  slot: '0xd'
  is: '0x0000000000000000000000001e2652daad7c9550d6ab5824df4b344aab5be8d2'
  says: the stored presale signer is 0x1e2652daad7c9550d6ab5824df4b344aab5be8d2
  for:
  - what
- id: rotate
  source: '0x31e543bc797dc00897477fe83964abfd4b5082c0'
  file: BlocklistTestContractBlur.sol
  lines:
  - 355
  - 360
  has: presaleSignerAddress = _presaleSignerAddress;
  says: setPresaleSignerAddress, owner-only, replaces the presale signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x31e543bc797dc00897477fe83964abfd4b5082c0'
  fn: owner()(address)
  is: '0x52ea5f96f004d174470901ba3f1984d349f0d3ef'
  says: the owner is 0x52ea5f96f004d174470901ba3f1984d349f0d3ef
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x52ea5f96f004d174470901ba3f1984d349f0d3ef'
  min: 385
  says: the owner account has sent 385 transactions, so it is a live key
  for:
  - action
  - justification
  - what
- id: presale-off
  call: '0x31e543bc797dc00897477fe83964abfd4b5082c0'
  fn: isPresaleActive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - what
- id: presale-state
  source: '0x31e543bc797dc00897477fe83964abfd4b5082c0'
  file: BlocklistTestContractBlur.sol
  lines:
  - 302
  - 307
  has: isPresaleActive = _saleActiveState;
  says: the owner can turn the presale on again with setPresaleState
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
- who: r-31e543bc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL (migration notice): presaleMint trusts one stored ECDSA key the owner replaces
    with setPresaleSignerAddress; presale off but reopenable by the live owner. Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: presaleMint needs verifySignerAddress (BlocklistTestContractBlur.sol:371-373) to match stored signer; owner-only setPresaleSignerAddress (355-361) rotates it; node confirms the presale is off but the owner can reopen it."
  claims: "11bb3d242af6dd3a4f0f2a63adb6a66783104ecac9cc4af265e36cef085ad65b"
related: []
---

## What happens

This test NFT contract lets a buyer mint in the presale only with an allowance one stored key signs with ECDSA. The presale is off at this block; the owner can turn it on again and can replace the key. If the key's account takes real code, presale mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignerAddress](https://etherscan.io/address/0x31e543bc797dc00897477fe83964abfd4b5082c0#code) compares the ECDSA-recovered address with the stored presale signer; the owner replaces it with setPresaleSignerAddress.

## Reviewer notes

### Mechanism

presaleMint (lines 379-420) requires isPresaleActive, per-transaction, per-address and presale supply caps, payment, that messageHash equals keccak256(msg.sender, maximumAllowedMints), and verifySignerAddress (lines 366-374), which compares presaleSignerAddress (storage slot 13, 0x1e26...e8d2, an account with no code and nonce 0) with the ECDSA recovery of the eth-signed hash. OpenZeppelin's recover reverts when recovery fails, so if the signer's account takes real code every presale mint reverts. setPresaleSignerAddress (lines 355-361, onlyOwner) replaces the key; the owner 0x52ea...d3ef is an account with no code and nonce 385. At block 26,438,999 isPresaleActive and isPublicSaleActive are false, totalSupply is 5 of a presale cap of 100; setPresaleState (lines 302-308, onlyOwner) can reopen the presale.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignerAddress compares only the recovered address (lines 366-374).
- Ruled out: path closed for good: the presale is off, but the owner is a live account (nonce 385) and setPresaleState can turn it on again.
- Ruled out: a second signed path: mint (public sale) and gift (owner) need no signature; neither is a presale allowance by signature.
- Ruled out: a proxy: the tool found no proxy slot and no delegatecall; the contract is not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
