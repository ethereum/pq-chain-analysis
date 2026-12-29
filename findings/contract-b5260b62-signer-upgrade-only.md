---
id: contract-b5260b62-signer-upgrade-only
format: 2
title: "Buyers who paid can't get their token if the sale's one signer takes real code"
status: confirmed
severity: HIGH
justification: "If the key takes real code, buyers who paid can't get their token; only an upgrade by the live owner prevents it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5260b62a407406e60963635efca3b25d4626193'
  code: bytecode
  code_url: https://etherscan.io/address/0xb5260b62a407406e60963635efca3b25d4626193#code
  proxy_of: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x117972bce574ec4df255075affb837dcfa5a7600'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Upgrade the contract to trust another signer before the signer key's account, also the owner, moves to real code."
evidence_level: bytecode
checks:
- id: actor
  code: '0x117972bce574ec4df255075affb837dcfa5a7600'
  is: empty
  says: "the owner that can upgrade is a plain key"
  for: [justification, action, notes]
- id: ecdsa
  bytecode: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the implementation hashes the signed values with the Ethereum signed-message prefix
  for:
  - evidence-2
  - what
- id: recover
  bytecode: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-2
  - what
- id: compare
  bytecode: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  has: 806001600160a01b0316846001600160a01b03161415
  says: verifySignature compares the recovered address with the expected signer
  for:
  - evidence-2
  - justification
  - what
- id: claimsigner
  bytecode: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  has: 610163546108c7908390839086906001600160a01b0316610f0e56
  says: the claim passes the signer stored in slot 0x163 to the signature check
  for:
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb5260b62a407406e60963635efca3b25d4626193'
  fn: signer()(address)
  is: '0x117972bce574ec4df255075affb837dcfa5a7600'
  says: the trusted signer key
  for:
  - action
  - evidence-1
- id: owner
  call: '0xb5260b62a407406e60963635efca3b25d4626193'
  fn: owner()(address)
  is: '0x117972bce574ec4df255075affb837dcfa5a7600'
  says: the owner is the same key as the signer
  for:
  - action
  - evidence-1
  - what
- id: eoa
  code: '0x117972bce574ec4df255075affb837dcfa5a7600'
  is: empty
  says: the signer key's account has no code today
  for:
  - what
- id: live
  nonce: '0x117972bce574ec4df255075affb837dcfa5a7600'
  is: 69
  says: the owner and signer key has sent transactions
  for:
  - what
- id: upgrade
  call: '0xb5260b62a407406e60963635efca3b25d4626193'
  fn: upgradeTo(address)()
  args:
  - '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can upgrade the contract
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init
  call: '0xb5260b62a407406e60963635efca3b25d4626193'
  data: '0xca800d49000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x117972bce574ec4df255075affb837dcfa5a7600'
  reverts_with: 'Initializable: contract is already initialized'
  says: the initializer, the one place that sets the signer, cannot run again
  for:
  - evidence-1
  - justification
  - what
- id: minted
  call: '0xb5260b62a407406e60963635efca3b25d4626193'
  fn: totalMinted()(uint256)
  is: 0
  says: nobody has bought a mint, so no claim is pending
  for:
  - evidence-3
  - what
- id: tokens
  call: '0xb5260b62a407406e60963635efca3b25d4626193'
  fn: tokens()(address)
  is: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  says: the token address the claim transfers from is the contract's own implementation
  for:
  - evidence-3
  - what
- id: notransfer
  call: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  data: '0xf242432a000000000000000000000000117972bce574ec4df255075affb837dcfa5a7600000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb5260b62a407406e60963635efca3b25d4626193'
  reverts: true
  says: the implementation reverts an ERC-1155 safeTransferFrom
  for:
  - evidence-3
  - what
- id: no1271
  selector: '0xdd6cdad79d610132d6e1a138017651e127719f9d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - notes
- id: impl
  storage: '0xb5260b62a407406e60963635efca3b25d4626193'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000dd6cdad79d610132d6e1a138017651e127719f9d'
  says: the proxy runs the implementation 0xdd6c...9f9d
  for:
  - notes
- id: "who-sends"
  call: "0xb5260b62a407406e60963635efca3b25d4626193"
  data: "0x27324f3200000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Invalid mint index"
  says: "an account with no role reaches the claim, which stops only because nothing was bought"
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
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-b5260b62, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HIGH to INFORMATIONAL PQ-17 (dormant): claims on this sale proxy need the stored signer''s ECDSA
    signature and only an owner upgrade replaces it; no claim can deliver a token today, and the live owner can
    upgrade. Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show claims compare ECDSA recovery against slot 0x163; the only SSTORE to 0x163 is in the initializer (0x152e), which reverts as already initialized"
  claims: "66678165caabf0313cd0ab36be8859b9778c7775ae83cf98449207ac1e928a63"
- who: "skylenet:T-01a2bf16-6f09-7421-9abd-d8b79264237a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer=owner, onlyOwner upgrade, initializer locked and 0 minted checks match."
  claims: "24f0bfa46913ab5070a630c8ee5502d030c19bb82f6c2b19ed6b2d9dc73303cf"
related: []
---

## What happens

Buyers pay this sale 0.1 ETH first and get their token only on a claim signed by one stored key. If that key's account takes real code, claims fail and buyers can't make it vouch. Only an upgrade by the owner, the same account, replaces the key, so it must come first.

## Evidence

- [signer()](https://etherscan.io/address/0xb5260b62a407406e60963635efca3b25d4626193#readProxyContract) is the same key as owner(), and only the owner can upgrade; the setup cannot run again.
- The [implementation's code](https://etherscan.io/address/0xdd6cdad79d610132d6e1a138017651e127719f9d#code) checks each claim's signature against the stored signer with ECDSA.
- [totalMinted()](https://etherscan.io/address/0xb5260b62a407406e60963635efca3b25d4626193#readProxyContract) is 0, and tokens() names the implementation, which reverts a token transfer.

## Reviewer notes

### Mechanism

UUPS proxy (EIP-1967 slot names 0xdd6c...9f9d, unverified). Claim function 0x27324f32 (bytecode 0x07a5): a window guard that passes after mintingStart (no end check), require(index map slot 0x160[id] != 0) ('Invalid mint index'), a Merkle proof ('Proof not valid'), then verifySignature (0x0f0e) with the signer read from slot 0x163: keccak of two uint256 values, the 'Ethereum Signed Message:\n32' prefix, ECDSA.recover (precompile 1 with all gas, 0x1f48), and recovered == signer. On success it clears the index and calls tokens (slot 0x165).safeTransferFrom(signer, buyer, id, 1, ''). The index map is filled only by mint(uint256) (0.1 ETH each, slot 0x161 counter). Slot 0x163 is written only in the initializer (0x152e), behind Initializable, already initialized. Upgrades (upgradeTo, upgradeToAndCall) are onlyOwner; owner (slot 0x97) is the same EOA as the signer, nonce 69. withdrawEth is gated on msg.sender == signer, a direct call, not a signature. Amended text: buyers need the key's signature and lose the release of what they bought when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

Rated HIGH: buyers pay before the signed claim, and the live owner can upgrade. The owner is the signer, so the upgrade must come before its account moves: an account with code can't send a plain transaction (EIP-3607). Nobody has bought, and the token address can't deliver one today; neither decides the rating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: selector 0x1626ba7e is absent from the implementation.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile passes all remaining gas (GAS before STATICCALL at 0x1f47).
- Ruled out: a setter for the signer: slot 0x163 is stored only in the initializer, and initialize reverts as already initialized.
- Ruled out: a direct path inside this contract: no owner or signer function delivers a bought index without the signature (withdrawEth only sends ETH); the signer could still send its tokens to buyers on the token contract itself, outside this contract.
- Ruled out: a closed path: the claim has no end-of-sale check and the owner, a live key, can upgrade; the card states the dormancy (nothing bought, token address set to the implementation).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH: buyers pay before the signed claim; the owner's upgrade is the update path (the census on #6060).
