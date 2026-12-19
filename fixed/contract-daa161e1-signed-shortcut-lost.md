---
id: contract-daa161e1-signed-shortcut-lost
format: 2
title: Neural Treasury holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed shortcut, and only by moving its account to real code; the direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  code: bytecode
  code_url: https://etherscan.io/address/0xdaa161e1244edba24e7cc13b2649c69a6e05ad18#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7314e8f81fb62a6a272279183a5b17d66d6168e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  fn: name()(string)
  is: Neural Treasury
  says: the token's name, read from the chain
  for:
  - what
- id: symbol
  call: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  fn: symbol()(string)
  is: NTSY
  says: the token's symbol, read from the chain
  for:
  - what
- id: supply
  call: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: 'the supply is 1,000,000 NTSY at this address: the token is live here'
  for:
  - evidence-3
  - what
- id: permit-selector
  selector: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code carries the permit entry point
  for:
  - what
- id: approve-selector
  selector: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  fn: approve(address,uint256)
  says: the code carries a direct approve entry point
  for:
  - action
  - what
- id: no1271
  selector: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature entry point
  for:
  - evidence-2
- id: no1271-legacy
  bytecode: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector either
  for:
  - evidence-2
- id: typehash
  bytecode: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code builds the EIP-712 permit digest over the holder, spender, value, nonce and deadline
  for:
  - notes
- id: all-gas
  bytecode: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery call gives the precompile address 1 all remaining gas, not a fixed amount
  for:
  - notes
- id: domain
  call: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xb094dbe10722785ba83eadedf5ac18b817a5793ca24618673e636ecfa1a8d563'
  says: the digest's domain separator at the block
  for:
  - notes
- id: permit-live
  call: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  data: '0xd505accf0000000000000000000000005592352283686b7559981017c5b467994eac2e3300000000000000000000000000000000000000000000000000000000000000a1000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c2b3a86043f4dae6169ac500cd5d7fd3ac13f8785dc7ecf9bf36ba49b4811b08c5169ed3c5b5e165ad83cf1a1d732d2fa5d9b5d9b7e500ba3871e0055b137d4cb'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit signed by the holder's key is accepted, called from another address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-wrong
  call: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  data: '0xd505accf0000000000000000000000005592352283686b7559981017c5b467994eac2e3300000000000000000000000000000000000000000000000000000000000000a1000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cf52754529e687b6ed19d70b2f79a389b17a2c7d3d3365463124bc94d051d5c45332741eeeba1b5016c15728466a10af2c014431b9ff53e39a8c6ca2a08e7b432'
  reverts_with: '0x8148aedf'
  says: a permit signed by another key reverts, naming the recovered address and the holder
  for:
  - evidence-1
  - justification
  - what
- id: badstub
  call: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  data: '0xd505accf0000000000000000000000005592352283686b7559981017c5b467994eac2e3300000000000000000000000000000000000000000000000000000000000000a1000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cf52754529e687b6ed19d70b2f79a389b17a2c7d3d3365463124bc94d051d5c45332741eeeba1b5016c15728466a10af2c014431b9ff53e39a8c6ca2a08e7b432'
  reverts: true
  override:
    '0x5592352283686b7559981017c5b467994eac2e33':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same wrong-key permit reverts although the holder's account answers the ERC-1271 magic
  for:
  - evidence-1
- id: stubans
  call: '0x5592352283686b7559981017c5b467994eac2e33'
  data: '0x1626ba7e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0x5592352283686b7559981017c5b467994eac2e33':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub does answer the ERC-1271 magic value
  for:
  - evidence-1
- id: permit-sets
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: aggregate((address,bytes)[])(uint256,bytes[])
  args:
  - - - '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
      - '0xd505accf0000000000000000000000005592352283686b7559981017c5b467994eac2e3300000000000000000000000000000000000000000000000000000000000000a1000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c2b3a86043f4dae6169ac500cd5d7fd3ac13f8785dc7ecf9bf36ba49b4811b08c5169ed3c5b5e165ad83cf1a1d732d2fa5d9b5d9b7e500ba3871e0055b137d4cb'
    - - '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
      - '0xdd62ed3e0000000000000000000000005592352283686b7559981017c5b467994eac2e3300000000000000000000000000000000000000000000000000000000000000a1'
  from: '0x000000000000000000000000000000000000dEaD'
  is:
  - 26438999
  - - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: an accepted permit sets the holder's allowance for the spender in the same call
  for:
  - what
- id: approve-call
  call: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - 1
  from: '0x5592352283686b7559981017c5b467994eac2e33'
  is: true
  says: the holder's direct approve call succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx-last
  tx: '0xe4c63ae4f49252018c0547accc6a56ac3255ab8c35fd68866c6044dd36bac941'
  to: '0xdaa161e1244edba24e7cc13b2649c69a6e05ad18'
  ok: true
  says: the token's one call in the 90 days to the block was this transfer, not a permit
  for:
  - evidence-3
  - what
- id: eip8151-spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns the address only for empty code or a 7702 delegation
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-daa161e1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Neural Treasury (NTSY) token (unverified 16,045-byte bytecode, admin
    set): a holder approves a spender by an EIP-2612 permit that reverts unless ECDSA recovers the permit''s owner,
    or by a direct approve that writes the caller''s allowance; a wrong-key permit reverts 0x8148aedf even with
    an ERC-1271-answering stub at the holder, so there is no 1271 path, and the recovery takes all remaining gas
    (no PQ-14 cliff). INFORMATIONAL PQ-19 migration notice: nothing breaks unless a holder''s own account takes
    real code, approve keeps working, and an EIP-7702 delegation recovers permit (fix: approve directly or keep
    the delegation); the token''s only call in the 90 days to the block was a plain transfer, so no live permit
    flow is disrupted today. Kept a candidate on bytecode evidence; the refuter''s cosmetic note stands (the demo
    owner holds none of the contract''s self-held unpriced NTSY, so value 0 stands).'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the chain reads name Neural Treasury, symbol NTSY, supply 1,000,000; the 16,045-byte code carries permit (0xd505accf) and approve (0x095ea7b3) but neither isValidSignature selector; the permit digest is built over the standard EIP-2612 typehash with the code's own domain separator, and the recovery precompile gets all remaining gas. Executed both ways: a holder-key permit succeeds (and a Multicall3 follow-up reads the allowance it set), a wrong-key permit reverts 0x8148aedf naming the recovered address and the holder, and it still reverts with the same error when code answering the ERC-1271 magic sits at the holder (the stub's answering behavior itself re-run) \u2014 the holder's account is never asked. The holder's direct approve succeeds. The token's one call in the 90 days to the block is the cited transfer (re-ran: to this address, succeeded), not a permit. PQ-19 fits (a signed permit lost for an account with real code beside a direct approve), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. The card is rightly a candidate on bytecode evidence. No other card is filed for this contract."
  claims: "cbc3fba56779f96ad9793059d81d67034827e9fc5474936c26fa3facf28c1073"
related: []
---

## What happens

Neural Treasury (NTSY) lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its one call in the 90 days to the block was a plain transfer, not a permit.

## Evidence

- The [permit](https://etherscan.io/address/0xdaa161e1244edba24e7cc13b2649c69a6e05ad18#code) call takes a signature by the holder's key and reverts for another key, with or without code answering the ERC-1271 magic at the holder.
- [approve](https://etherscan.io/address/0xdaa161e1244edba24e7cc13b2649c69a6e05ad18#code) sets the caller's own allowance without a signature; neither ERC-1271 selector is in the code.
- The token's [transfer](https://etherscan.io/tx/0xe4c63ae4f49252018c0547accc6a56ac3255ab8c35fd68866c6044dd36bac941) on 2026-09-16 is its only call in the 90 days to the block.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) decodes a holder, a spender, a value, a deadline and v, r, s. Past the deadline it reverts with error 0x9e96b26f carrying the deadline. It hashes the EIP-712 Permit struct over the holder, spender, value, the holder's nonce from storage and the deadline (type hash 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9 in the code), combines it with the domain separator the code returns and recovers with one staticcall to the ecrecover precompile given all remaining gas. The recovered address must equal the holder named in the call, or it reverts with error 0x8148aedf carrying the recovered address and the holder. An accepted permit sets the spender's allowance for the holder. approve sets the caller's own allowance with no signature. The code holds no isValidSignature selector, and a wrong-key permit still reverts when code answering the ERC-1271 magic sits at the holder: the holder's account is never asked. The supply is 1,000,000 NTSY; the address's one call in the 90 days to the block was a transfer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and a wrong-key permit still reverts although code answering the ERC-1271 magic sits at the holder.
- Ruled out: Another signed path: the code holds one call of the recovery precompile, inside the permit check; its other calls go to the token itself, to a router address held constant, or to an address argument.
- Ruled out: A fixed gas amount on the recovery: the call gives the precompile all remaining gas, so no recovery fails for gas alone under the change.
- Ruled out: A closed or guarded path: a permit signed by a fresh key and a fresh holder's approve call both succeed at the block.
- Ruled out: An unused copy: the address was called once in the 90 days to the block, a plain transfer, and the token's supply is 1,000,000 NTSY.
- Ruled out: A change that breaks it by itself: the study's trace window and replay table hold no recovery at this address, and the recovery gets all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
