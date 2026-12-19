---
id: kharma-658d7453-rotate-signer-before-migrating
format: 2
title: 'Kharma: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Sale stage sold out (next id 334, limit 333). If reopened, a signer with real code breaks buy; replace it first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x658d7453c86d9818fcf376ddbb61cb566bcb5235'
  name: Kharma
  code: verified
  code_url: https://etherscan.io/address/0x658d7453c86d9818fcf376ddbb61cb566bcb5235#code
  copies: 1
  upgradeable: 'no'
  admin: '0x40312f18e1e988c25ebe224a2ec0d60c8ff00f6f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigningKey before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x658d7453c86d9818fcf376ddbb61cb566bcb5235'
  file: contracts/Kharma/Kharma.sol
  line: 69
  has: address recovered = ECDSA.recover(keccak256(abi.encodePacked(tokenQuantity, valueSent, mintId, expireAt,
    msg.s
  says: buy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x658d7453c86d9818fcf376ddbb61cb566bcb5235'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x658d7453c86d9818fcf376ddbb61cb566bcb5235'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x658d7453c86d9818fcf376ddbb61cb566bcb5235'
  file: contracts/Kharma/Kharma.sol
  line: 70
  has: 'require(recovered == signingKey, "Kharma.buy: Verification Failed");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x658d7453c86d9818fcf376ddbb61cb566bcb5235'
  file: contracts/Kharma/Kharma.sol
  line: 185
  has: function setSigningKey
  says: setSigningKey changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: d-stage-cond
  source: '0x658d7453c86d9818fcf376ddbb61cb566bcb5235'
  file: contracts/Kharma/Kharma.sol
  line: 73
  has: 'lastTokenId.add(tokenQuantity) <= sellToId'
  says: buy needs the next ids within sellToId
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: d-last
  call: '0x658d7453c86d9818fcf376ddbb61cb566bcb5235'
  fn: lastTokenId()(uint256)
  is: '334'
  says: The next token id is 334
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: d-sellto
  call: '0x658d7453c86d9818fcf376ddbb61cb566bcb5235'
  fn: sellToId()(uint256)
  is: '333'
  says: The stage limit is 333
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: d-setter
  source: '0x658d7453c86d9818fcf376ddbb61cb566bcb5235'
  file: contracts/Kharma/Kharma.sol
  lines:
  - 159
  - 160
  has: 'function setSellToId(uint256 _sellToId) public onlyOwner { sellToId = _sellToId;'
  says: The owner can raise the stage limit
  for:
  - what
  - evidence-2
  - notes
- id: d-max
  source: '0x658d7453c86d9818fcf376ddbb61cb566bcb5235'
  file: contracts/Kharma/Kharma.sol
  line: 12
  has: 'KHARMA_MAX = 3333'
  says: The total cap is 3333
  for:
  - notes
- id: d-owner
  call: '0x658d7453c86d9818fcf376ddbb61cb566bcb5235'
  fn: owner()(address)
  is: '0x40312f18e1e988c25ebe224a2ec0d60c8ff00f6f'
  says: The owner
  for:
  - what
  - evidence-3
  - notes
- id: d-owner-code
  code: '0x40312f18e1e988c25ebe224a2ec0d60c8ff00f6f'
  is: empty
  says: The owner's code at the block
  for:
  - evidence-3
  - notes
- id: d-owner-nonce
  nonce: '0x40312f18e1e988c25ebe224a2ec0d60c8ff00f6f'
  min: 32
  says: The owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: buy recovers with ECDSA and requires the stored signingKey (Kharma.sol:69-70), with no 1271 selector; the live owner can call setSigningKey (line 185)."
  claims: "84b32985ab6f940f8a5cc1ef197e99a58dcdf964211b8afed496bdcfd142f2a7"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy (Kharma.sol:69) is the only recovery; lastTokenId 334 is past sellToId 333; setSellToId and setSigningKey are onlyOwner"
  claims: "bbe1778effd7d129be0f342294bd80245f0f496df5897ffc994f9a5a78f40ae9"
related: []
---

## What happens

Kharma's buy, its only function that recovers a signature, is dormant: the next token id 334 is past the stage limit of 333. The owner can raise the limit; buy then needs the stored signer's ECDSA signature and fails if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [buy](https://etherscan.io/address/0x658d7453c86d9818fcf376ddbb61cb566bcb5235#code) needs the next ids within the stage limit and checks an ECDSA signature against the stored signer.
- [setSellToId and setSigningKey](https://etherscan.io/address/0x658d7453c86d9818fcf376ddbb61cb566bcb5235#code) raise the stage limit and replace the signer; only the owner can call them.
- The next id is 334 and the limit 333; the owner is [0x4031…0f6f](https://etherscan.io/address/0x40312f18e1e988c25ebe224a2ec0d60c8ff00f6f), an account without code.

## Reviewer notes

### Mechanism

buy (contracts/Kharma/Kharma.sol, line 64) recovers a signer on line 69 and tests it on line 70 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigningKey (contracts/Kharma/Kharma.sol, line 185) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: buy (line 72-73) needs lastTokenId plus the quantity within sellToId; lastTokenId is 334 and sellToId 333. The owner, an account without code that has sent transactions, can raise sellToId with setSellToId (line 159); KHARMA_MAX is 3333, so the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the stage limit of 333 that the next id 334 passes, and the owner's setSellToId that reopens it; migration notice and rating stand.
