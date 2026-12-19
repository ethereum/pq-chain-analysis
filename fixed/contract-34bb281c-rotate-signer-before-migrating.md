---
id: contract-34bb281c-rotate-signer-before-migrating
format: 2
title: CosmoChamber mint signer must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signing account moves to real code; the owner can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34bb281cfa125446310b2e4aef2b0de625b2c105'
  code: bytecode
  code_url: https://etherscan.io/address/0x34bb281cfa125446310b2e4aef2b0de625b2c105#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf31bcd5855c366d33ab6aa04c6b9dfd638013483'
value:
  usd: 1985
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signing account moves to real code.
evidence_level: bytecode
checks:
- id: wl-gate
  bytecode: '0x34bb281cfa125446310b2e4aef2b0de625b2c105'
  has: 5b60085460ff166106cb57
  says: the whitelist mint first requires the open flag in slot 8
  for:
  - what
- id: verify-slot2
  bytecode: '0x34bb281cfa125446310b2e4aef2b0de625b2c105'
  has: 5b600080610a7083610adb565b6002549091506001600160a01b0316610aca82
  says: the signature verifier loads the signer from slot 2 to compare with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x34bb281cfa125446310b2e4aef2b0de625b2c105'
  has: 80810185905260019060a0016020604051602081039080840390855afa
  says: the code recovers the signer through the ecrecover precompile at address 1
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x34bb281cfa125446310b2e4aef2b0de625b2c105'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x34bb281cfa125446310b2e4aef2b0de625b2c105'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: setsigner-owner
  bytecode: '0x34bb281cfa125446310b2e4aef2b0de625b2c105'
  has: 5b6000546001600160a01b0316331461057f57
  says: setSigner requires the caller to be the owner in slot 0
  for:
  - action
  - evidence-1
  - justification
- id: setsigner-store
  bytecode: '0x34bb281cfa125446310b2e4aef2b0de625b2c105'
  has: 5b600280546001600160a01b0319166001600160a01b039290921691909117905556
  says: setSigner then writes the new address into slot 2
  for:
  - action
  - evidence-1
  - justification
- id: signer
  call: '0x34bb281cfa125446310b2e4aef2b0de625b2c105'
  fn: signer()(address)
  is: '0xCcCCC785510C24747095460530C36a8371297195'
  says: the stored signer at the block
  for:
  - what
- id: owner-live
  call: '0x34bb281cfa125446310b2e4aef2b0de625b2c105'
  fn: owner()(address)
  is: '0xf31bCd5855c366d33ab6aa04C6B9dFD638013483'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0xf31bcd5855c366d33ab6aa04c6b9dfd638013483'
  min: 161
  says: the owner is an account that sends transactions
  for:
  - notes
- id: slot8
  storage: '0x34bb281cfa125446310b2e4aef2b0de625b2c105'
  slot: 8
  is: '0x0000000000000000000000000000000000000000000000000000000000000100'
  says: the whitelist flag (low byte) is off and the public flag is on
  for:
  - what
- id: public-open
  call: '0x34bb281cfa125446310b2e4aef2b0de625b2c105'
  fn: publicMintEnable()(bool)
  is: 'true'
  says: public minting is open at the block
  for:
  - what
- id: nft-name
  call: '0x5ab97a44d024871ba1c0df8c9be97387bbe844c8'
  fn: name()(string)
  is: CosmoChamber
  says: the NFT this minter mints is CosmoChamber
  for:
  - what
- id: withdraw-owner
  bytecode: '0x34bb281cfa125446310b2e4aef2b0de625b2c105'
  has: 6000546001600160a01b031633146104e55760405162461bcd60e51b81526004016103e490611137565b6040514790339082156108fc02
  says: withdraw is owner-only and sends SELFBALANCE to the caller
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x34bb281cfa125446310b2e4aef2b0de625b2c105'
  is: '1100000000000000000'
  says: the minter holds 1.1 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34bb281c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the 1.1 ETH is the owner''s mint proceeds (owner-only withdraw sends the whole balance
    to the owner); the card should say so instead of ''not established'' (the card was edited after this answer)'
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified CosmoChamber minter: whitelist mints need an ECDSA signature recovering to the signer
    in slot 2, which the live owner can replace with setSigner; no ERC-1271. Re-rated LOW -> INFORMATIONAL PQ-17
    (migration notice). Whitelist minting is closed at the block but the owner can reopen it (dormant); public minting
    is open. Candidate on bytecode evidence. Reader correction from the refuter: whose is operator, since the 1.1
    ETH held is mint proceeds that owner-only withdraw sends to the owner (refuter''s checks added).'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelist mint verifier compares recovered address with slot 2 signer (bytecode checks ok); owner-only setSigner writes slot 2; whitelist flag off, owner can reopen"
  claims: "bc9b7d181bc93cb8599fc84dc1fd1a7f12a894a24053edd9779885488b23075c"
related: []
---

## What happens

This CosmoChamber minter accepts whitelist mints only with an ECDSA signature from one stored signer key. If that signer's account takes real code, whitelist mints fail; an EIP-7702 delegation keeps working. Whitelist minting is closed at the block; the owner can reopen it. Public minting is open.

## Evidence

- [Bytecode](https://etherscan.io/address/0x34bb281cfa125446310b2e4aef2b0de625b2c105#code): the whitelist mint recovers a signature and compares it with the signer in slot 2; owner-only setSigner replaces it.

## Reviewer notes

### Mechanism

Unverified bytecode. Selector 0xa0b31763 (whitelist mint) jumps to 0x679, which requires the low byte of slot 8 (whitelist open flag, 0 at the block) and then calls the verifier at 0xa64. The verifier hashes the message, recovers the address through the ecrecover precompile (STATICCALL to address 1 at pc ~4018) and compares it with the address in slot 2 (signer(), 0xccccc785..., an EOA with nonce 0). setSigner (0x6c19e783) checks CALLER against slot 0 (owner, an EOA with nonce 161) and stores the new address into slot 2. PUSH20 constants: 0x283ab13634b19036b4b73a103737ba1037b832b7 (a shifted revert-string constant before the public-mint revert, not an address compare). PUSH32 constants are revert strings, event topics, this contract's own address, the value 1, and the secp256k1 half-order; none is compared with the recovered address. The only key the signature path compares against is slot 2. The minter calls the CosmoChamber NFT at slot 1 (0x5ab97a44...) with marketGenerator(uint256,address).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds neither isValidSignature selector.
- Ruled out: a direct path for the same act by the signer key: the whitelist mint is a buyer's act; the signer only authorises it, so this is a stored-key notice, not a lost shortcut.
- Ruled out: a closed-for-good path: the owner EOA is live (nonce 161) and setWhitelistMint (0x5d56d55e) can reopen the whitelist mint.
- Ruled out: the 1.1 ETH held: withdraw() is owner-only by direct call, no signature involved.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
