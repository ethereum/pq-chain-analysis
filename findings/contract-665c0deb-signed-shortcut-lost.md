---
id: contract-665c0deb-signed-shortcut-lost
format: 2
title: SOON permits stop for any signer whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: A signer whose account takes real code loses the gasless permit; the on-chain approve path stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  code: bytecode
  code_url: https://etherscan.io/address/0x665c0deb6daf4141d03edf2f6b12150d03c83fe2#code
  copies: 35
  family: 2f19eaed7b78cc9c6a5156bb4d894b6f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If this token is ever distributed, warn recipients that a permit stops working once their account takes
  real code; approve still sets it.
evidence_level: bytecode
checks:
- id: code
  code: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  is: contract
  bytes: 7338
  says: this address runs its own 7,338 bytes of code, not a proxy
  for:
  - notes
- id: permit-sel
  selector: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has an EIP-2612 permit entry point
  for:
  - what
- id: approve-sel
  selector: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  fn: approve(address,uint256)
  says: the contract has a direct approve entry point
  for:
  - evidence-2
  - what
- id: typehash
  bytecode: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the signed digest covers owner, spender, value, nonce and deadline, as EIP-2612 sets it
  for:
  - evidence-1
  - what
- id: all-gas
  bytecode: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  has: '0x6020604051602081039080840390855afa158015'
  says: the one signature recovery calls the precompile with all remaining gas, not a fixed amount
  for:
  - what
- id: no-1271
  bytecode: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  has: '0x1626ba7e'
  absent: true
  says: no ERC-1271 signature check is in the code
  for:
  - notes
- id: permit-ok
  call: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  data: '0xd505accf000000000000000000000000f92ee8e030c15a897fe06766d002e513aeb4ee80000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cde4a0e459b4b5450c81b176d9a709763cb6b318196795af3fa417f87a0e2e3f705f6c39f74624811648e27bac6be2d407a5219bf05c15852695ddec8968ed4a6'
  is: 0x
  says: a permit signed by the owner for that spender succeeds when an unrelated account sends it
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  call: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cde4a0e459b4b5450c81b176d9a709763cb6b318196795af3fa417f87a0e2e3f705f6c39f74624811648e27bac6be2d407a5219bf05c15852695ddec8968ed4a6'
  reverts_with: '0x4b800e46'
  says: the same signature under another owner reverts with ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 5
  from: '0xf92ee8E030c15A897fe06766D002E513aEB4Ee80'
  is: true
  says: the account sets the same allowance for the same spender by calling approve itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-owner
  call: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner function to call
  for:
  - notes
- id: symbol
  call: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  fn: symbol()(string)
  is: SOON
  says: the token's ticker is SOON
  for:
  - what
- id: token-name
  call: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  fn: name()(string)
  is: Stay Tuned For An Official Announcement Very
  says: this address's own name, not the one the family's row carried
  for:
  - notes
- id: supply
  call: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  fn: totalSupply()(uint256)
  is: 922561555784811365804719453765632
  says: the token's whole supply is still outstanding
  for:
  - evidence-3
  - what
- id: mint
  logs: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 20188316
  to: 20188316
  count: 1
  has: '0x3de2862823b4e71ac88877cdb7a63097e41eddcb'
  says: the whole supply was minted to the deployer in the block that created the token
  for:
  - evidence-3
- id: deployer-empty
  call: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3de2862823b4e71ac88877cdb7a63097e41eddcb'
  is: 0
  says: the deployer holds none of the supply now
  for:
  - evidence-3
- id: burned
  call: '0x665c0deb6daf4141d03edf2f6b12150d03c83fe2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: 922561555784811365804719453765632
  says: the whole supply sits at the burn address, so no account holds any of this token
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x665c0deb-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: path-closed: the whole fixed supply (922,561,555,784,811,365,804,719,453,765,632) sits at 0x…dEaD,
    the code has no mint function, no owner and no proxy, so no account can ever hold SOON and no signer can ever
    lose the permit: the row should be a removal (not affected).; action: it asks the team to warn anyone who receives
    this token, and no account can ever receive or hold it, so the action has no audience. (the card was edited
    after this answer)'
- who: reader-63, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified ERC-20 whose permit (0xd505accf) recovers the signer from the EIP-2612 digest and
    requires it to equal the owner argument (error 0x4b800e46 otherwise), while approve writes the caller''s own
    allowance; the single STATICCALL to the precompile is preceded by GAS, so no gas amount is fixed, and neither
    ERC-1271 selector is in the 7,338 bytes. PQ-19, INFORMATIONAL from LOW: only a signer whose account takes real
    code loses the permit, and approve still sets the allowance. The first refuter showed whose: users was false
    (the whole supply sits at the burn address), so whose is now empty and the card states the burn; the second
    read the corrected card and would have removed it, but the permit path is open and the code is in use, so the
    card stays as the owner''s rule of 2026-12-07 keeps a token with no holders (as the TIDE card did), and the
    action now speaks to any future distribution. Its author proved a real permit succeeds from an unrelated sender
    and the same signature under another owner reverts. Code unverified, so the card is a candidate at bytecode
    level.'
- who: "reader-63"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok and permit-owner show the permit recovers the owner and rejects another, approve-direct shows the direct path, and burned with supply shows no holder today, which the card states."
  claims: "4d655ac2f58f4a93603d5fcd1bf0e7fbe0102f36dfcb86f8f69f65d539831843"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: behavioral checks re-ran at the block: an owner-signed permit passes, a wrong-owner one reverts ERC2612InvalidSigner, approve from the holder returns true, and the whole supply sits at the burn address"
  claims: "4d655ac2f58f4a93603d5fcd1bf0e7fbe0102f36dfcb86f8f69f65d539831843"
related: []
---

## What happens

SOON's permit sets an allowance by signature and requires the recovered address to be the owner. An account with real code recovers to nothing, so its permit reverts; approve still sets the allowance. The whole supply sits at the burn address, so no account holds any today.

## Evidence

- [The token's permit](https://etherscan.io/address/0x665c0deb6daf4141d03edf2f6b12150d03c83fe2#code) recovers the signer from the EIP-2612 digest and rejects a signature that does not recover the account named as owner.
- [approve](https://etherscan.io/address/0x665c0deb6daf4141d03edf2f6b12150d03c83fe2#code) sets the same allowance for the same spender directly from the account that holds the tokens.
- [The creation transaction](https://etherscan.io/tx/0xe86e58b2a6ff47e205a70d9231b94247905a05e877e5cd72189a7231e2d3f9b4) minted the whole supply to the deployer, and the whole supply now sits at the burn address, so no account holds it.

## Reviewer notes

### Mechanism

The dispatcher lists 15 selectors and ends in a revert for any other, so 0xd505accf reaches the permit body at 0x2d9 -> 0x605. That body requires block.timestamp <= deadline (error 0x62791302), takes the owner's nonce, hashes the EIP-2612 struct (type hash 0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9) under the EIP-712 domain of the token, and recovers the signer with ECDSA: the only STATICCALL in the code, at 0x11cc, is preceded by GAS, so the precompile gets all remaining gas. It then requires the recovered address to equal the owner argument (error 0x4b800e46) and writes the allowance. approve at 0x115 -> 0x3b5 writes allowance[msg.sender][spender] for the caller. No ERC-1271 branch exists: 0x1626ba7e does not occur in the code and no other selector reaches a recovery.

### Checks

- Header facts: this address alone, at block 26,438,999; 35 addresses run this code.
- Ruled out: a fixed gas amount for the recovery (the gas pattern): the single precompile call forwards GAS, so a recovery that costs up to 3,100 more does not run out of gas here.
- Ruled out: an ERC-1271 path that would still take an account's signature: 0x1626ba7e is absent from the code and permit only compares the precompile's answer with the owner argument.
- Ruled out: a stored or replaceable signer key: the owner is an argument of each permit call, and the contract has no owner function (owner() reverts) and no mint, pause or upgrade entry point among its selectors.
- Ruled out: a gas-limit failure of a real transaction (the sender-gas-limits pattern): the study's replay record holds no transaction for this code, and the address had no calls in the 90 days to the block.
- Ruled out: a second signed path in the contract: permit is the only function that reaches a recovery, and approve is the holder's own call.
- Ruled out: the 34 other addresses with similar code: this card is this address's own state, supply and holders; the header's value and activity are this address's own.
- Ruled out: the name the family's row carried (MeromAI) belongs to another copy: this address's own name() and symbol() are read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
