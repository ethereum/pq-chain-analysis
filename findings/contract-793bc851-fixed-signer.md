---
id: contract-793bc851-fixed-signer
format: 2
title: Payment contract stops accepting purchases if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x793bc85136e2faa2d85914e39532398cf987e699'
  code: bytecode
  code_url: https://etherscan.io/address/0x793bc85136e2faa2d85914e39532398cf987e699#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a contract whose signer can be replaced and move buyers to it before key 0x3ab9…a04f moves to real
  code.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x793bc85136e2faa2d85914e39532398cf987e699'
  has: 733ab9e9c755476e6b560330e732fd3457a295a04f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610438
  says: the recovered address is compared with the constant 0x3ab9…a04f and the call reverts unless they match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-all-gas
  bytecode: '0x793bc85136e2faa2d85914e39532398cf987e699'
  has: 855afa15
  says: the signature recovery is a static call that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: bad-signer
  bytecode: '0x793bc85136e2faa2d85914e39532398cf987e699'
  has: 6261642d7369676e6572
  says: the code carries the revert reason bad-signer
  for:
  - evidence-1
- id: dispatcher
  bytecode: '0x793bc85136e2faa2d85914e39532398cf987e699'
  has: 60003560e01c8063152424631461005a578063715018a614610085578063886f24c71461009c5780638da5cb5b146100d9578063da12ea8c14610104578063f2fde38b14610120575b600080fd
  says: the dispatcher knows six selectors (feep, renounceOwnership, usedid, owner, purchase, transferOwnership)
    and reverts on any other
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x793bc85136e2faa2d85914e39532398cf987e699'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: fee-calc
  bytecode: '0x793bc85136e2faa2d85914e39532398cf987e699'
  has: 6002546104ac60643461080a
  says: the fee is computed from msg.value, 100 and the fee rate in storage slot 2
  for:
  - what
  - whose
- id: feep
  call: '0x793bc85136e2faa2d85914e39532398cf987e699'
  fn: feep()(uint256)
  is: '10'
  says: the fee rate is 10 at the block
  for:
  - what
  - whose
- id: fee-to-signer
  bytecode: '0x793bc85136e2faa2d85914e39532398cf987e699'
  has: 733ab9e9c755476e6b560330e732fd3457a295a04f73ffffffffffffffffffffffffffffffffffffffff16826040516105b290610b6a56
  says: the fee is sent to the same constant address 0x3ab9…a04f
  for:
  - what
  - whose
- id: owner
  call: '0x793bc85136e2faa2d85914e39532398cf987e699'
  fn: owner()(address)
  is: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  says: the owner at the block is the signing key's own address
  for:
  - action
- id: signer-eoa
  code: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - justification
- id: signer-nonce
  nonce: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  is: 49
  says: the signing key has sent 49 transactions, so it is live
  for:
  - justification
- id: "who-sends"
  tx: "0x340373aceb5ffd0ddbd069756e314f24aabd57db374b57cb3707232141bfb6b9"
  to: "0x793bc85136e2faa2d85914e39532398cf987e699"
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
- who: r-793bc851, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified sale: purchase accepts only a signature from the constant key 0x3ab9..a04f, which
    is also the owner and fee recipient, and no function replaces it. PQ-17 notice, INFORMATIONAL from MEDIUM: breaks
    only if that key moves to real code. Refuter agrees. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase requires recovery to constant 0x3ab9..a04f, also owner and fee receiver; no setter"
  claims: "bf046d66206d4fac4509b2bd64cb89f3a1174eeb48a9c9d0d602246795d9c439"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Purchase forwards the buyer's ETH in the same call, nothing is held; signer and fee address are one bytecode constant with no setter; 12 checks ok."
  claims: "ae11689cfe945a1f18addd68026a58b1bc883d3c83abbcaf0bc41e0042f94200"
related: []
---

## What happens

A buyer pays with a signature from one key written into the code; the contract forwards the payment and sends a 10 percent fee to that key. If that key's account takes real code, every purchase reverts and no function can change the key. Buyers cannot make it vouch; a 7702 delegation still works.

## Evidence

- The [contract's code](https://etherscan.io/address/0x793bc85136e2faa2d85914e39532398cf987e699#code) recovers the signer and requires it to equal the fixed address 0x3ab9…a04f, else it reverts.
- The [contract's code](https://etherscan.io/address/0x793bc85136e2faa2d85914e39532398cf987e699#code) has six functions: purchase, two getters, owner, transferOwnership and renounceOwnership; none sets the signer.

## Reviewer notes

### Mechanism

purchase(uint256 id, address recipient, uint256 deadline, bytes32 r, bytes32 s, uint8 v), selector 0xda12ea8c, payable: requires deadline not passed ('signature-expired') and id unused ('bad-offer-id'), hashes abi.encodePacked(recipient, id, msg.value), calls the ecrecover precompile with all remaining gas (0x0328 GAS STATICCALL), requires a non-zero result and then that it equals the constant 0x3ab9e9c755476e6b560330e732fd3457a295a04f (PUSH20 at 0x03b7, 'bad-signer'). It marks the id used, emits an event, computes fee = msg.value / 100 * feep (slot 2, 10 at the block), sends msg.value - fee to the recipient and the fee to the same constant address (PUSH20 at 0x057b). The only other functions are feep(), usedid(uint256), owner(), transferOwnership and renounceOwnership (Ownable); the owner at the block is the same address. The signer appears only as a code constant, so nothing but a new deployment replaces it. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector 0x1626ba7e and a single recovery.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (GAS STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a stored or settable signer: the address is a PUSH20 constant at the comparison and no function writes it; the owner can only transfer or renounce ownership.
- Ruled out: a direct path for buyers: purchase is the only payable function and always needs the signature; the key holder has no call that makes the same payment for a buyer.
- Ruled out: an unset or retired key: 0x3ab9…a04f has no code and has sent 49 transactions at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
