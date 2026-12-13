---
id: contract-c4c70d6f-rotate-signer-before-migrating
format: 2
title: Token claims stop if the claim signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: One stored key signs every claim; once its account has real code, claims fail until the owner replaces
  that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  code: bytecode
  code_url: https://etherscan.io/address/0xc4c70d6f74437d153416f7fb68173e4cd2235e39#code
  copies: 33
  family: 9797f0d510422dbb238709cf6155047b
  upgradeable: 'no'
  admin: '0xaa6b4c118d193e8ac5a82b05488ea3dc3b871488'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the claim signer with setClaimSigner before the account holding that key takes real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  fn: claimSigner()(address)
  is: '0x039a8df29012d218396695830fe2875ee8a09647'
  says: the claim signer is one address kept in storage
  for:
  - action
  - evidence-1
  - justification
  - what
- id: slot1
  storage: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  slot: 1
  is: '0x0000000000000000000000039a8df29012d218396695830fe2875ee8a0964701'
  says: the signer sits in slot 1 beside the claim switch in the low byte
  for:
  - evidence-2
- id: owner
  call: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  fn: owner()(address)
  is: '0xaa6b4c118d193e8ac5a82b05488ea3dc3b871488'
  says: the owner that can install another signer
  for:
  - notes
- id: owner-live
  nonce: '0xaa6b4c118d193e8ac5a82b05488ea3dc3b871488'
  min: 1
  says: the owner is a live account that has sent transactions
  for:
  - action
- id: setter
  call: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  fn: setClaimSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xaa6b4c118d193e8ac5a82b05488ea3dc3b871488'
  is: 0x
  says: the owner can install another claim signer at any time
  for:
  - action
  - justification
  - what
- id: setter-no
  call: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  fn: setClaimSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x82b42900'
  says: nobody but the owner can replace the signer
  for:
  - notes
- id: ec
  bytecode: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  has: 60015afa
  says: the claim path calls the recovery precompile with all the gas it has
  for:
  - evidence-2
  - what
- id: cmp
  bytecode: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  has: '6001546008'
  says: the recovered address is compared with the address in slot 1
  for:
  - evidence-2
  - justification
  - what
- id: zero
  bytecode: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  has: 5f516001600160a01b03811615
  says: an empty recovery result is rejected before the comparison
  for:
  - what
- id: refuse
  call: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  data: '0x5ed253f200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001bfe1033113857075c3eafebe2ea072450cf4c0ded332cc57fab39cf52af9134bd7d3fb4e39ea0733132bbc94daafda41ebba8203d3968421d8e9bd6e6683ff453000000000000000000000000000000000000000000000000000000000000002437663865326635632d653233362d346432662d613363622d61306666323163353864343700000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: a well-formed signature over another recipient is refused as InvalidSignature
  for:
  - what
- id: no1271
  selector: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check for a signer with real code
  for:
  - notes
- id: status
  call: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  fn: claimStatus()(uint8)
  is: 1
  says: the claim switch is on
  for:
  - notes
- id: active
  call: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  fn: isClaimActive()(bool)
  is: true
  says: the claim is open at this block
  for:
  - notes
- id: start
  call: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  fn: claimStartTime()(uint256)
  is: 1766876400
  says: the claim window opened on 27 December 2025
  for:
  - notes
- id: end
  call: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  fn: claimEndTime()(uint256)
  is: 1798671600
  says: the claim window closes on 30 December 2026
  for:
  - notes
- id: signer-code
  code: '0x039a8df29012d218396695830fe2875ee8a09647'
  is: empty
  says: the signer account is still a plain account with no code
  for:
  - notes
- id: claim-tx
  tx: '0xc322063ef523b4954730b6277f04669b1be72ed4f5eb5c38a96764acf4818cac'
  to: '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  ok: true
  says: a claim reached this contract and succeeded
  for:
  - evidence-1
  - what
  - whose
- id: holdings
  call: '0xdab7ce8741f0c89ff8fe79a4c4ac9188edc37ee8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc4c70d6f74437d153416f7fb68173e4cd2235e39'
  is: 999999999999999999
  says: the contract holds all but one wei of the token supply
  for:
  - evidence-3
  - what
  - whose
- id: token
  call: '0xdab7ce8741f0c89ff8fe79a4c4ac9188edc37ee8'
  fn: symbol()(string)
  is: DSY
  says: the token it pays out is DSY
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xc4c70d6f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: the claim transaction paid 1 wei of DSY, not 1 DSY; DSY has 18 decimals and its whole
    supply is 1e18 wei, so the bullet should say one wei (as evidence-3 does), and as written the two bullets contradict
    each other. (the card was edited after this answer)'
- who: reader-63, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The contract pays DSY claims on one signature from a key in storage slot 1, which the live owner
    (an EOA with nonce 67) can replace with setClaimSigner; the recovery is a STATICCALL to the precompile with
    all gas and a mismatch reverts InvalidSignature, and emergencyWithdraw is owner-only, so no signature-free route
    pays a claimant. PQ-17, INFORMATIONAL from LOW: only that key must be rotated before its account takes real
    code. It is in use: not a proxy, the EIP-1967 slot is zero, it holds all but one wei of the DSY supply, and
    a real claim succeeded at block 26,438,935. The code is unverified, so the card is a candidate at bytecode level.
    The refuter''s one objection (evidence-1 said the claim paid 1 DSY; DSY has 18 decimals and it paid one wei)
    is corrected in the draft and the card re-checked. The claim window closes at the constant 1798671600 (30 December
    2026) and cannot be extended.'
- who: "reader-63"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the bytecode recovers with the precompile and compares the result with the address in storage slot 1, setClaimSigner is onlyOwner and the owner is a live EOA, and a real claim by the stored signer succeeded at block 26,438,935"
  claims: "e142704e53118d593a0496155a3d10afdeba48523dbc763a2a3b30d46c92359e"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: behavioral checks re-ran at the block: a real claim succeeded, a wrong-recipient signature reverts InvalidSignature, setClaimSigner is owner-only, the stored signer is a live plain key, and the window is open"
  claims: "e142704e53118d593a0496155a3d10afdeba48523dbc763a2a3b30d46c92359e"
related: []
---

## What happens

It pays Daisy (DSY) tokens for an amount signed by one stored key; it still holds them. The signature is recovered with Ethereum's precompile and must match the stored signer. Once that account takes real code, recovery returns nothing and claims revert until the owner replaces it.

## Evidence

- [A claim transaction](https://etherscan.io/tx/0xc322063ef523b4954730b6277f04669b1be72ed4f5eb5c38a96764acf4818cac) paid one wei of DSY to its caller after this contract accepted a signature from the stored signer.
- [The deployed code](https://etherscan.io/address/0xc4c70d6f74437d153416f7fb68173e4cd2235e39#code) recovers with the precompile and compares the result with the address in storage slot 1.
- [The Daisy token](https://etherscan.io/token/0xdab7ce8741f0c89ff8fe79a4c4ac9188edc37ee8) shows this contract holding all but one wei of the supply it pays out.

## Reviewer notes

### Mechanism

The claim entry point is selector 0x5ed253f2: bytes claim id, address to, uint256 amount, uint8 v, bytes32 r, bytes32 s. It is nonReentrant, requires the claim switch in the low byte of storage slot 1, requires block.timestamp between 0x695064f0 and 0x6b358cf0, rebuilds the EIP-712 digest (domain name ClaimWithSignatureAuthority, version 1, chainid 1, this address; claim id, recipient and amount in the struct), then calls a Solady-style tryRecover: STATICCALL to 0x01 with GAS at 0x0f9b, an empty result becomes error 1, and the recovered address is compared with SLOAD(1) >> 8 & (2^160-1) at 0x0cc5-0x0ccd. A mismatch reverts InvalidSignature (0x8baa579f); there is no ERC-1271 selector. setClaimSigner(address) is onlyOwner and rewrites slot 1 bits 8..168; toggleClaimStatus, also onlyOwner, flips the low byte, and the two window constants have no setter. The owner is the EOA 0xaa6b4c118d193e8ac5a82b05488ea3dc3b871488 (nonce 67); the signer is 0x039a8df29012d218396695830fe2875ee8a09647, a plain account with no code (nonce 18). One claim of 1 DSY ran at block 24,174,927.

### Checks

- Header facts: this address alone, at block 26,438,999; 33 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: no such selector is in the code, and a well-formed signature over another recipient reverts InvalidSignature (checks no1271, refuse).
- Ruled out: a fixed gas amount on the recovery: the precompile is given GAS, all that remains, so the price rise alone does not kill it (check ec).
- Ruled out: a closed path: the claim switch is on, the window opened on 2025-12-27 and closes on 2026-12-30, and isClaimActive is true at the block (checks status, active, start, end).
- Ruled out: a signer account that already has code: it is a plain account with no code at the block, so it can sign today (check signer-code).
- Ruled out: this address being an implementation only proxies use: it is not a proxy, its own storage holds the owner and the signer, it holds the token supply and it has paid a claim (checks slot1, owner, holdings, claim-tx).
- Ruled out: the 32 other addresses that run this code: each is its own card; nothing here reads their state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
