---
id: contract-98dffa3e-fixed-signer
format: 2
title: FunkyLlamas mint stops if its fixed signer account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98dffa3e6af077995c0b594466dca794e377beab'
  code: bytecode
  code_url: https://etherscan.io/address/0x98dffa3e6af077995c0b594466dca794e377beab#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfe0ee4599965e3db0033f287a89c3b2623582575'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the mint signer account free of real code; the signer is fixed in the code, so a change needs a new
  contract.
evidence_level: bytecode
checks:
- id: signer
  bytecode: '0x98dffa3e6af077995c0b594466dca794e377beab'
  has: 734aea7b69abb482e34bdd1d8c7a6b8dca44f65775146106fa
  says: the recovered address is compared with a constant signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x98dffa3e6af077995c0b594466dca794e377beab'
  has: 6020604051602081039080840390855afa
  says: the recovery calls the precompile with all remaining gas (GAS STATICCALL)
  for:
  - justification
  - what
- id: mint
  selector: '0x98dffa3e6af077995c0b594466dca794e377beab'
  fn: mint(address,string[],uint256,uint8,bytes32,bytes32)
  says: the signed mint function is in the code
  for:
  - what
- id: pause
  call: '0x98dffa3e6af077995c0b594466dca794e377beab'
  fn: getPause()(bool)
  is: 'false'
  says: minting is not paused
  for:
  - what
- id: max
  storage: '0x98dffa3e6af077995c0b594466dca794e377beab'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000693'
  says: the maximum supply is 1,683
  for:
  - what
- id: signerempty
  code: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: minted-3
  call: '0x98dffa3e6af077995c0b594466dca794e377beab'
  fn: ownerOf(uint256)(address)
  args:
  - '3'
  is: '0xfe0ee4599965e3db0033f287a89c3b2623582575'
  says: token 3 exists and the owner holds it
  for:
  - what
- id: no-4
  call: '0x98dffa3e6af077995c0b594466dca794e377beab'
  fn: ownerOf(uint256)(address)
  args:
  - '4'
  reverts: true
  says: token 4 was never minted
  for:
  - what
- id: "who-sends"
  call: "0x98dffa3e6af077995c0b594466dca794e377beab"
  data: "0x3f288cb800000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000016100000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "ECDSA: invalid signature"
  says: "any account can send mint: a plain one is stopped by the signature check, not by who it is"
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
- who: r-98dffa3e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card calls minting open but must state the dormancy: only 3 of 1,683 tokens were
    ever minted, all to the owner, and nothing called the contract in 90 days (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified FunkyLlamas NFT: mints only with a signature that recovers to a constant signer in
    the code (0x4aea7b69, plain, never sent), recovery with all gas, no setter. Re-rated from MEDIUM to INFORMATIONAL
    PQ-17. The refuter''s one objection is corrected: the card now says only 3 tokens exist, all the owner''s, and
    nobody called it in 90 days (not paused, 1,683 allowed). Stays a candidate (bytecode only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the recovered signer with PUSH20 0x4aea7b69...; no setter; not paused, max 1,683; slot 7 = 3 and tokens 1-3 are the owner's; the signer account has no code"
  claims: "2b3a0fe37cc29dadffdaf4c38e69eec9df68e638b5a39d4906be9a7aa1e2d524"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "0291e6b69f780c54cb8d05231e542e13b4a75694b79e5511724e4f6066a2f345"
related: []
---

## What happens

FunkyLlamas mints NFTs only on a signature from one key written into its code. If that key's account takes real code, minting stops for good and minters cannot make it vouch; an EIP-7702 delegation keeps working. Minting is not paused, but only 3 tokens exist, all the owner's.

## Evidence

- The [contract code](https://etherscan.io/address/0x98dffa3e6af077995c0b594466dca794e377beab#code) compares the recovered signer with the constant 0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775 before minting.

## Reviewer notes

### Mechanism

mint(address,string[],uint256,uint8,bytes32,bytes32) checks payment, supply (counter slot 7 plus the count against max slot 11) and a non-empty list, recovers the signer (ecrecover via STATICCALL with all remaining gas), and reverts unless it equals the PUSH20 constant 0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775. It then checks the deadline and mints, sending 5% of the payment to 0xd17237307b93b104c50d6f83cf1e2db99f7a348a and the rest to the owner. No function sets the signer. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery is GAS STATICCALL, so all gas is forwarded
- Ruled out: a setter for the signer: no selector of the dispatcher writes it, the address is a PUSH20 constant
- Ruled out: path closed: getPause() is false, 3 counted against a maximum of 1,683, signer has no code and nonce 0 (presumed live)
- Ruled out: ERC-1271: the code has no isValidSignature call

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
