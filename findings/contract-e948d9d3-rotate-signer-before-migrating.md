---
id: contract-e948d9d3-rotate-signer-before-migrating
format: 2
title: Prize mints stop if the admin signing key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing changes unless the admin key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  code: bytecode
  code_url: https://etherscan.io/address/0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4475f712004d52964644cdf54280d1d9e58ce378'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Set a new signing key with setAdmin before the admin key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all gas
  for:
  - evidence-1
  - what
- id: sigcheck
  bytecode: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  has: 600d549091506001600160a01b0316611d25828561267c565b6001600160a01b03161494
  says: the signature check loads slot 0x0d, recovers the signer of the hash and requires the two to be equal
  for:
  - evidence-1
  - justification
  - what
- id: admin
  call: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  fn: admin()(address)
  is: '0x464b01d24e1542fabf96c22fb6ea4bc84bea96d3'
  says: admin() returns slot 0x0d, the key the signature check trusts
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x464b01d24e1542fabf96c22fb6ea4bc84bea96d3'
  is: empty
  says: the admin key's account has no code at the block, so its signatures recover
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  has: 0b135d3f
  absent: true
  says: the code holds no ERC-1271 selector in its shifted form either
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setadmin-fn
  selector: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  fn: setAdmin(address)
  says: the code has a function with the selector of setAdmin(address)
  for:
  - action
  - evidence-2
- id: setadmin
  bytecode: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  has: 5b61165a611f7756
  says: that function (0x1652) first runs the owner check at 0x1f77, then goes on to write slot 0x0d
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setadmin-store
  bytecode: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  has: 5b600d80546001600160a01b0319166001600160a01b03831690811790915560
  says: it stores its address argument in slot 0x0d, the trusted key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  has: 5b6004546001600160a01b031633146116e657
  says: the owner check at 0x1f77 requires the caller to equal slot 4, the value owner() returns
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  fn: owner()(address)
  is: '0x4475f712004d52964644cdf54280d1d9e58ce378'
  says: the owner at the block, who can call setAdmin, the pause switch and the cap setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pausedguard
  bytecode: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  has: 5b600a5460ff1615610fa957
  says: a signed mint (0x0f86) starts by requiring the pause flag in slot 0x0a to be clear
  for:
  - what
- id: paused
  call: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  fn: paused()(bool)
  is: false
  says: the pause flag is clear at the block
  for:
  - evidence-3
  - what
- id: capguard
  bytecode: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  has: 8152602001908152602001600020546110c09190613a5a565b11155b6110df
  says: a signed mint requires minted plus amount to stay within the cap of each token id
  for:
  - what
- id: cap
  call: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  fn: maxSupplyByType(uint256)(uint256)
  args:
  - 11
  is: 12000
  says: the cap of token id 11 (mapping slot 0x16) is 12,000
  for:
  - evidence-3
  - what
- id: minted
  call: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  fn: totalMintedByType(uint256)(uint256)
  args:
  - 11
  is: 1043
  says: 1,043 of token id 11 are minted (mapping slot 0x15), so supply is left under its cap
  for:
  - evidence-3
  - what
- id: genesis
  call: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  fn: genesisSmartContractAddress()(address)
  is: '0xc6ec80029cd2aa4b0021ceb11248c07b25d2de34'
  says: 'slot 0x0f: the token contract a caller must hold a token of to mint'
  for:
  - what
- id: genesis-code
  code: '0xc6ec80029cd2aa4b0021ceb11248c07b25d2de34'
  is: contract
  says: that token contract has code at the block, so its balanceOf and ownerOf answer
  for:
  - what
- id: mint-to-caller
  bytecode: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  has: 5b506114423384846040518060200160405280600081525061269856
  says: the mint helper (0x1d37) mints the batch to the caller
  for:
  - what
- id: name
  call: '0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb'
  fn: name()(string)
  is: The Littles Arcade Prize Contract
  says: the token's name on chain
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e948d9d3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ERC-1155 token (its name() is The Littles Arcade Prize Contract), judged from bytecode,
    so a candidate. Its three mint functions all reach one routine that requires an ecrecover result equal to the
    stored admin key; no ERC-1271 selector, no mint without the signature. PQ-17, INFORMATIONAL (was LOW): mints
    stop only if the admin key''s account takes real code, and the owner replaces the key with setAdmin. Live for
    token id 11 at the block (not paused, 1,043 of 12,000 minted); the other ids were not read and the card says
    nothing of them. The old note''s ''the signer is the owner'' is wrong: the signer is the admin key, the owner
    replaces it. No team is named. No correction by the reader. The refuter agreed and noted two things the card
    leaves out: no mint is on record after block 21,524,594, and a minter must be an account without code that holds
    a token of one of two other collections.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover compared with slot 0x0d and an owner-only setAdmin that writes it; paused false and id 11 at 1,043 of 12,000: live as stated; no ERC-1271 selector."
  claims: "0a4ae6e3a65ecb2f8195246b58eea3be35e00dd3caa15f2e3a88601120907d69"
related: []
---

## What happens

This ERC-1155 token, The Littles Arcade Prize Contract, mints to callers who present an ECDSA signature of its admin key. If that key's account takes real code, mints stop until the owner sets a new key; an EIP-7702 delegation keeps working. Minting is live for token id 11: 1,043 of 12,000 minted.

## Evidence

- The [code](https://etherscan.io/address/0xe948d9d3b97606304a8db0538bdd0b6465c9dfcb#code) recovers the signer with ecrecover, compares it with the stored admin key and has no ERC-1271 call.
- Its [owner](https://etherscan.io/address/0x4475f712004d52964644cdf54280d1d9e58ce378) can replace the admin key with setAdmin.
- The [admin key](https://etherscan.io/address/0x464b01d24e1542fabf96c22fb6ea4bc84bea96d3) has no code; minting is not paused, and 1,043 of the 12,000 of token id 11 are minted.

## Reviewer notes

### Mechanism

No verified source: read from the runtime bytecode. Three mint entries: 0x381c5336(genesisIds[], ids[], amounts[], sig) at 0x0f86, 0x81f0dcd9(ids[], amounts[], nonce, sig) at 0x16e8 and payable 0x2d0a7971(ids[], amounts[], price, nonce, sig) at 0x0b56. Each requires the pause flag (slot 0x0a) clear, caller == tx.origin with no code, and per id a cap (mapping slot 0x16) above zero with minted (slot 0x15) plus amount within it. Each hashes the caller with its arguments and calls 0x1cbc, which adds the Ethereum signed-message prefix, recovers with ecrecover (0x2f3f, all gas) and requires the result to equal slot 0x0d, the value admin() returns. 0x81f0dcd9 and 0x2d0a7971 also require the caller to hold a token of the contract in slot 0x0f or slot 0x0e and burn a nonce (slot 0x12); 0x2d0a7971 also needs nonce >= slot 0x13 and msg.value >= price. 0x381c5336 requires the caller to own each genesis id (ownerOf on slot 0x0f) and marks it used (slot 0x14). All three mint to the caller (0x1d37, 0x2698). setAdmin (0x1652) is owner-only (slot 4), rejects zero and writes slot 0x0d. The owner also sets the pause flag (0xda541e09), the caps (0x37da577c, 0xe23d2ffa), slot 0x13 (0xc5ef2f5b) and slots 0x0e and 0x0f (0xe5b125fc, 0xfbcb2cb4).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the code holds none of 0x1626ba7e, 0x0b135d3f (the shifted form) and 0x20c13b0b, and 0x1cbc only compares the recovered address with slot 0x0d.
- Ruled out: a mint without the signature (a direct call by the admin key, or an owner mint): the mint routine at 0x2698 is entered only from 0x1d37, which is entered only from the three signed functions after the signature check. Read from the bytecode; no single check re-runs it.
- Ruled out: a fixed gas amount for the precompile: the ecrecover call forwards all gas.
- Ruled out: code that only proxies use: the address is not a proxy, its constructor wrote the admin key into its own storage, and tokens were minted at this address.
- Ruled out: the caller gate (caller == tx.origin with no code) concerns the caller, not the signer, and is not filed on its own.
- Ruled out: the owner's withdraw() (0x119a) pays the contract's ETH to the partner addresses in slots 0x10 and 0x11 without any signature; it is not part of this notice.
- Ruled out: the state of the other token ids: their caps and minted counts were not read; the card speaks of id 11 only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
