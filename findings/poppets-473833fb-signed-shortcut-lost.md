---
id: poppets-473833fb-signed-shortcut-lost
format: 2
title: Poppets holders whose accounts take real code lose signed accessory swaps
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed swap, and only by moving to real code; swapCurios still moves its
  accessories.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  name: Poppets
  code: verified
  code_url: https://etherscan.io/address/0x473833fbb446cf8efe5f762455f9f17592277e52#code
  copies: 1
  upgradeable: 'no'
  admin: '0x65aa2a3c73f28d0770c465735493a67fc4f70126'
value:
  usd: 54
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to use swapCurios once their accounts take real code; swaps that need their own signature stop
  working.
evidence_level: source
checks:
- id: perm-rec
  source: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  file: lib/PoppetSignatureChecks.sol
  line: 181
  has: if (ECDSA.recover(digest, signature) == wallet) {
  says: verifySwapPermissionKey accepts only when the ECDSA-recovered address equals the wallet it is given
  for:
  - action
  - evidence-1
  - justification
  - what
- id: between-caller
  source: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  file: Poppets.sol
  line: 353
  has: verifySwapPermissionKey(masterKey.signatureA, swapKey, _msgSender());
  says: a swap between one's own poppets requires the caller's own signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: with-owners
  source: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  file: Poppets.sol
  lines:
  - 286
  - 295
  has: ownerOf(swapKeyB.fromPoppet)
  says: a swap between two holders requires each poppet owner's own signature
  for:
  - action
  - evidence-1
  - what
- id: master
  source: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  file: Poppets.sol
  line: 354
  has: verifySwapPermissionMasterKey(masterSignature, masterKey);
  says: the swap also needs a master signature
  for:
  - what
- id: master-signer
  source: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  file: lib/PoppetSignatureChecks.sol
  line: 212
  has: if (ECDSA.recover(digest, signature) == _signer) {
  says: the master signature must recover to the stored signer
  for:
  - what
- id: no-1271
  selector: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: swap-direct
  source: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  file: Poppets.sol
  line: 205
  has: verifySwapKey(signature, swapKey, _msgSender());
  says: swapCurios checks only a SwapKey for the caller, not the caller's own signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swapkey-signer
  source: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  file: lib/PoppetSignatureChecks.sol
  line: 149
  has: if (ECDSA.recover(digest, signature) == _signer) {
  says: a SwapKey must be signed by the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swap-price
  call: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  fn: SWAP_PRICE()(uint80)
  is: 0
  says: the swap price is 0 at the block
  for:
  - what
- id: no-pause
  selector: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: signer-slot
  storage: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  slot: 3
  is: '0x0000000000000000000000001783091457be14521c9c3873ccf749984d338058'
  says: the stored signer is 0x1783...8058
  for:
  - what
- id: signer-code
  code: '0x1783091457be14521c9c3873ccf749984d338058'
  is: empty
  says: the signer's account has no code, so it still signs
  for:
  - what
- id: set-signer
  source: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  file: lib/PoppetBase.sol
  lines:
  - 127
  - 128
  has: function setSigner(address signer_) external payable onlyOwner {
  says: only the owner can replace the signer
  for:
  - what
- id: owner
  call: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  fn: owner()(address)
  is: '0x65aa2a3c73f28d0770c465735493a67fc4f70126'
  says: the owner is 0x65aa...0126
  for:
  - what
- id: owner-code
  code: '0x65aa2a3c73f28d0770c465735493a67fc4f70126'
  is: empty
  says: the owner is an account without code, able to call setSigner
  for:
  - what
- id: withdraw
  source: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  file: lib/PoppetBase.sol
  lines:
  - 616
  - 619
  has: payable(_receiver).call{
  says: the ETH it holds (sale and fee payments) is paid out only to the team's receiver
  for:
  - whose
- id: tx-swap
  tx: '0x7b681b1ee5cf2a2b38097e5906f9e5d7f5b18dbe0a763c6d5d601b29c38e694c'
  to: '0x473833fbb446cf8efe5f762455f9f17592277e52'
  ok: true
  says: a swap between one holder's own poppets succeeded
  for:
  - evidence-3
- id: delegation
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: the change still recovers an account that holds an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-473833fb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Poppets: the two accessory-swap functions need each holder''s own ECDSA signature, no ERC-1271,
    while swapCurios still moves accessories on the operator signer''s key alone; nothing here lets an account enter
    or register, so the issue is signed-shortcut-lost. INFORMATIONAL PQ-19; live. Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed swaps need each holder's ECDSA signature (PoppetSignatureChecks.sol:181, Poppets.sol:353, 286-295); swapCurios needs only the signer (205, 149); live: price 0, no pause"
  claims: "d47d3c96a7750bcf9530462f75e8364028e06660be6d774ff42d9f861dd608da"
related: []
---

## What happens

Poppets swaps accessories between poppets only on each owner's ECDSA signature plus its signer's; no ERC-1271. It is live: the swap costs 0, nothing pauses it; the owner can replace the signer. A holder with real code loses it; swapCurios needs only the signer, and EIP-7702 delegations still sign.

## Evidence

- [verifySwapPermissionKey](https://etherscan.io/address/0x473833fbb446cf8efe5f762455f9f17592277e52#code) accepts only when the ECDSA-recovered address is the poppet's owner or the caller; the code has no ERC-1271 selector.
- [swapCurios](https://etherscan.io/address/0x473833fbb446cf8efe5f762455f9f17592277e52#code) moves accessories between the caller and its poppet on the signer's signature alone.
- [This transaction](https://etherscan.io/tx/0x7b681b1ee5cf2a2b38097e5906f9e5d7f5b18dbe0a763c6d5d601b29c38e694c) is a successful swap between one holder's own poppets.

## Reviewer notes

### Mechanism

swapCuriosBetweenOwnedPoppets (Poppets.sol 338-392) requires the caller to own both unlocked poppets, then verifySwapPermissionKey (PoppetSignatureChecks.sol 156-187) recovers signatureA with ECDSA and requires it to equal the caller (line 353), and verifySwapPermissionMasterKey requires the stored signer's signature over both (lines 354, 212). swapWithPermission (236-336) does the same for a trade between two poppets, requiring each poppet owner's own signature (lines 286-295). Under EIP-8151 a holder whose account has real code recovers to nothing, so both revert with InvalidSignature. swapCurios (196-234) moves accessories between the caller and one of its poppets with only a SwapKey signed by the stored signer (lines 205, 149), so a holder can still move accessories out of one poppet and into another in two calls. Guards at the block: SWAP_PRICE is 0; no pause exists; the signer (slot 3) is 0x1783...8058, an account with no code, and only the owner 0x65aa...0126 (no code) can replace it with setSigner. A poppet locked by its holder is refused by both swaps until the contract owner unlocks it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's old root issue (entry by own signature): nothing here registers or enters; the signature only authorises a swap of accessories, and swapCurios reaches the same accessories without the holder's signature.
- Ruled out: an ERC-1271 path for a holder with code: neither isValidSignature selector is in the runtime code.
- Ruled out: a closed path: the swap price is 0, there is no pause, and the signer is set to an account without code.
- Ruled out: the stored signer that mint, reveal, journal and the master key check: it has its own card on this contract (replace the signer before migrating).
- Ruled out: not read: whether the accessories contract delivers ERC-1155 to an account with real code that lacks the receiver hook; the card does not claim swapCurios succeeds for every such account.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
