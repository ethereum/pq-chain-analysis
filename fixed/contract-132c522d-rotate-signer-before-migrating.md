---
id: contract-132c522d-rotate-signer-before-migrating
format: 2
title: NFT sale refuses mint passes if its signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code, and the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  code: bytecode
  code_url: https://etherscan.io/address/0x132c522dc646f33f04101a2c6d1762aa3bb5bacd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x71761b9d5a97bff5898f0b7d161d3938b2dea359'
value:
  usd: 596
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setRootSigner before moving the signing key's account to real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  has: 600b546000906001600160a01b0316610a0884846113e7565b6001600160a01b031614
  says: the signature check loads the key in slot 11, recovers the signer and compares the two
  for:
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  has: 61070e81836109ef565b61075857
  says: mint hashes its data and calls that signature check, and reverts when it fails
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  slot: 11
  is: '0x000000000000000000000000ee79a16a050ab7733212ffc2692b398b94ef4b0f'
  says: the stored signer key at the block
  for:
  - what
- id: signer-then
  storage: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  slot: 11
  at: 15384554
  is: '0x000000000000000000000000ee79a16a050ab7733212ffc2692b398b94ef4b0f'
  says: the same signer key was stored when the 2022 mint ran
  for:
  - evidence-2
- id: signer-code
  code: '0xee79a16a050ab7733212ffc2692b398b94ef4b0f'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: pass-ok
  call: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  data: '0x002576120000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000419f006c60480b672fffccf0e2cd2b52cf4ee38f0816c8fd6180b6406f8af34a041909e304f075151443b9339b1941755e0e27c1a52602f9589f114069464475b61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x391c223214ec20dc3f63c4fce8747cc50af87848'
  at: 15384554
  is: 0x
  says: the 2022 pass mints for the buyer it was signed for
  for:
  - evidence-2
  - what
- id: pass-other-sender
  call: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  data: '0x002576120000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000419f006c60480b672fffccf0e2cd2b52cf4ee38f0816c8fd6180b6406f8af34a041909e304f075151443b9339b1941755e0e27c1a52602f9589f114069464475b61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  at: 15384554
  reverts_with: Not authorized to mint
  says: the same pass from another sender is refused by the signature check
  for:
  - evidence-1
  - evidence-2
  - what
- id: mint-tx
  tx: '0x76d5332a2bd03a027877eca156fd653f9a0f1a7c33408169a676ce1902329b7f'
  to: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  ok: true
  says: a real mint with a pass succeeded
  for:
  - evidence-2
- id: setter
  selector: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  fn: setRootSigner(address)
  says: the contract has setRootSigner
  for:
  - action
  - justification
  - what
- id: owner-can-set
  call: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  fn: setRootSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x71761b9d5a97bff5898f0b7d161d3938b2dea359'
  is: []
  says: the owner can call setRootSigner at the block
  for:
  - action
  - justification
  - what
- id: setter-owner-only
  call: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  fn: setRootSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody but the owner can set the signer
  for:
  - action
- id: owner
  call: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  fn: owner()(address)
  is: '0x71761b9d5a97bff5898f0b7d161d3938b2dea359'
  says: the owner at the block
  for:
  - action
  - justification
  - what
  - whose
- id: owner-live
  nonce: '0x71761b9d5a97bff5898f0b7d161d3938b2dea359'
  is: 51
  says: the owner is an account that has sent 51 transactions
  for:
  - action
  - justification
- id: withdraw-owner-only
  call: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  fn: withdraw(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can take out the ETH the sale holds
  for:
  - whose
- id: supply-then
  call: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  fn: totalSupply()(uint256)
  at: 16330595
  is: 121
  says: 121 tokens minted by block 16,330,595 (2023-01-04)
  for:
  - what
- id: supply-now
  call: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  fn: totalSupply()(uint256)
  is: 121
  says: still 121 at the block
  for:
  - what
- id: max-supply
  call: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  fn: currentPhaseMaxSupply()(uint256)
  is: 200
  says: the current phase allows 200
  for:
  - what
- id: no-burn
  selector: '0x132c522dc646f33f04101a2c6d1762aa3bb5bacd'
  fn: burn(uint256)
  absent: true
  says: the supply cannot go down, so an unchanged count means no mint in between
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-132c522d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified mint contract (read from the bytecode): buyers mint only with a pass whose ECDSA recovery
    equals one stored key, and the live owner can set a new key with setRootSigner first. A migration notice (PQ-17),
    re-rated from the old LOW to INFORMATIONAL. Dormant: 121 of 200 minted since January 2023, by state reads at
    both ends. The refuter agreed. A candidate: unverified code.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: mint compares the ecrecover result with slot 11 (signer 0xee79\u2026, no code), the 2022 pass fails for another sender, and the live owner can call setRootSigner."
  claims: "89ca1cb996ebbd7dd10f7bf19bee5bfd479af9a6d5fe82e51295b2210c6bc103"
related: []
---

## What happens

This NFT sale mints to a buyer only with a pass signed by one stored signer key, checked with ECDSA. If that key's account takes real code, passes stop working; an EIP-7702 delegation keeps working. The owner can set a new key. Its supply has stayed at 121 of 200 since January 2023.

## Evidence

- The [mint code](https://etherscan.io/address/0x132c522dc646f33f04101a2c6d1762aa3bb5bacd#code) compares the recovered signer with the stored key and reverts with "Not authorized to mint".
- A [2022 mint](https://etherscan.io/tx/0x76d5332a2bd03a027877eca156fd653f9a0f1a7c33408169a676ce1902329b7f) passed the check for its sender; the same pass fails for any other sender.

## Reviewer notes

### Mechanism

mint(bytes,uint256) (selector 0x00257612) hashes data that includes the caller and the sale phase, then jumps to an internal check (also reached by the external isValidSignature(bytes32,bytes)) that loads the signer from slot 11, recovers the signature through OpenZeppelin-style ECDSA (staticcall to the precompile with all gas) and compares the two; on false, mint reverts with 'Not authorized to mint'. setRootSigner(address) (selector 0xcbe8e30c), guarded by onlyOwner, rewrites slot 11. At the block, slot 11 holds 0xee79a16a050ab7733212ffc2692b398b94ef4b0f, an account with no code and nonce 0; the owner 0x71761b9d5a97bff5898f0b7d161d3938b2dea359 has no code and nonce 51, and a call of setRootSigner from it succeeds. The phase is 'Public Mint', price 0.015 ETH, 121 of 200 minted. Withdraw of the 0.33 ETH held is owner-only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the check compares the ecrecover result with slot 11 and asks nothing else (bytecode at 0x09ef-0x0a1f).
- Ruled out: a fixed gas amount: the precompile is called with all remaining gas (GAS STATICCALL).
- Ruled out: a direct path for buyers: the only other mint, mintForAddress, is owner-only, so it is not the same act for a buyer.
- Ruled out: the path closed for good: the owner is a live account that can set the phase and the signer, so sales can resume.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
