---
id: pharagoddess-147aa9ad-rotate-signer-before-migrating
format: 2
title: 'PharaGoddess: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The sale is paused. If the owner unpauses it, a signer with real code breaks presale mints; it can be replaced first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x147aa9ada01b70c4c8c8b89b06afe767908aced7'
  name: PharaGoddess
  code: verified
  code_url: https://etherscan.io/address/0x147aa9ada01b70c4c8c8b89b06afe767908aced7#code
  copies: 3
  family: d1d8280de275670fce00b7ef8fa888a3
  upgradeable: 'no'
  admin: '0xd4744e4b59f4a1576255d652f7286eb121003768'
value:
  usd: 27298
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Replace the signer with changeDummy before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x147aa9ada01b70c4c8c8b89b06afe767908aced7'
  file: PharaGoddess.sol
  line: 1974
  has: return dummy == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), _v, _r,
    _s);
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x147aa9ada01b70c4c8c8b89b06afe767908aced7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x147aa9ada01b70c4c8c8b89b06afe767908aced7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x147aa9ada01b70c4c8c8b89b06afe767908aced7'
  file: PharaGoddess.sol
  line: 2058
  has: function changeDummy
  says: changeDummy changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x80e4929c869102140e69550bbecc20bed61b080c'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pause-condition
  source: '0x147aa9ada01b70c4c8c8b89b06afe767908aced7'
  file: PharaGoddess.sol
  line: 1979
  has: require(!paused, "Sale is paused!");
  says: presaleMint, which checks isValidAccessMessage, runs only while unpaused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: pause-storage
  storage: '0x147aa9ada01b70c4c8c8b89b06afe767908aced7'
  slot: 24
  is: '0x00000000000000000001000180e4929c869102140e69550bbecc20bed61b080c'
  says: paused packs true into slot 24 alongside the dummy signer address
  for:
  - what
  - evidence-3
  - notes
- id: sale-state
  call: '0x147aa9ada01b70c4c8c8b89b06afe767908aced7'
  fn: saleState()(uint8)
  is: 2
  says: saleState is PreSale2, so only paused blocks presaleMint
  for:
  - notes
- id: pause-setter
  source: '0x147aa9ada01b70c4c8c8b89b06afe767908aced7'
  file: PharaGoddess.sol
  line: 2116
  has: function toggleSalePause() public onlyOwner {
  says: The owner can unpause the sale
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x147aa9ada01b70c4c8c8b89b06afe767908aced7'
  fn: owner()(address)
  is: '0xd4744e4b59f4a1576255d652f7286eb121003768'
  says: The owner is an account without code that can unpause the sale and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xd4744e4b59f4a1576255d652f7286eb121003768'
  is: empty
  says: The owner is an account without code
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xd4744e4b59f4a1576255d652f7286eb121003768'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint checks ecrecover==dummy (PharaGoddess.sol:1974) behind !paused; slot 24 paused=true; owner EOA can toggleSalePause/changeDummy"
  claims: "f095a852da58024db4f66bf0d982fe37c4f75ddb587848440c072c0b99c42ca6"
related: []
---

## What happens

PharaGoddess's signed presale mint is closed: the sale is paused. The owner can unpause it; presaleMint then needs the stored dummy signer's ECDSA signature and fails if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [presaleMint](https://etherscan.io/address/0x147aa9ada01b70c4c8c8b89b06afe767908aced7#code) requires !paused and recovers the signature with ECDSA against the stored dummy signer.
- [changeDummy and toggleSalePause](https://etherscan.io/address/0x147aa9ada01b70c4c8c8b89b06afe767908aced7#code) replace the signer and unpause the sale; only the owner can call them.
- paused is true (slot 24); the owner is [0xD474…3768](https://etherscan.io/address/0xd4744e4b59f4a1576255d652f7286eb121003768), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (PharaGoddess.sol, line 1972) recovers a signer on line 1974 and tests it on line 1974 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeDummy (PharaGoddess.sol, line 2058) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: slot 24 packs paused true, and presaleMint (line 1979) needs !paused; saleState() is 2 (PreSale2), so pause is the only block. The owner, an account without code that has sent transactions, can unpause with toggleSalePause (line 2116); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused sale and the owner's way to unpause it; migration notice and rating stand.
