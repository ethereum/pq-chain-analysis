---
id: holiday-8sian-cards-432cf10e-fixed-signer
format: 2
title: 'Holiday_8SIAN_Cards: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x432cf10ea2014443103e1690fdefc639f11b6762'
  name: Holiday_8SIAN_Cards
  code: verified
  code_url: https://etherscan.io/address/0x432cf10ea2014443103e1690fdefc639f11b6762#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x432cf10ea2014443103e1690fdefc639f11b6762'
  file: contract8.sol
  line: 1412
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x432cf10ea2014443103e1690fdefc639f11b6762'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x432cf10ea2014443103e1690fdefc639f11b6762'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x432cf10ea2014443103e1690fdefc639f11b6762'
  file: contract8.sol
  line: 1399
  has: address private _signerAddress = 0xc5Fd6244D817534a2E2b503296d6187092327cA3;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xc5fd6244d817534a2e2b503296d6187092327ca3'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x432cf10ea2014443103e1690fdefc639f11b6762'
  file: 'contract8.sol'
  line: 1410
  has: 'keccak256(abi.encodePacked(msg.sender, _sigWord)))'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x432cf10ea2014443103e1690fdefc639f11b6762'
  data: '0xfd3d3ad2000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: "DIRECT_MINT_DISALLOWED"
  says: "a private mint with a wrong signature passes the flag and stops at the signature"
  for: [notes]
- id: state-1
  call: '0x432cf10ea2014443103e1690fdefc639f11b6762'
  fn: privateLive()(bool)
  is: true
  says: "the private mint flag is on"
  for: [notes]
- id: state-2
  call: '0x432cf10ea2014443103e1690fdefc639f11b6762'
  fn: totalSupply()(uint256)
  is: "341"
  says: "341 tokens minted"
  for: [notes]
- id: state-3
  call: '0x432cf10ea2014443103e1690fdefc639f11b6762'
  fn: H8C_MAX()(uint256)
  is: "2664"
  says: "the cap, 2,664 tokens"
  for: [notes]
- id: state-4
  call: '0x432cf10ea2014443103e1690fdefc639f11b6762'
  fn: H8C_PER_WALLET()(uint256)
  is: "3"
  says: "3 tokens per account"
  for: [notes]
- id: guard-1
  source: '0x432cf10ea2014443103e1690fdefc639f11b6762'
  file: "contract8.sol"
  line: 1468
  has: "function togglePrivateMintStatus() external onlyOwner {"
  says: "the owner switches the private mint"
  for: [notes]
- id: guard-2
  source: '0x432cf10ea2014443103e1690fdefc639f11b6762'
  file: "contract8.sol"
  line: 1484
  has: "function setMax(uint256 count) external onlyOwner {"
  says: "the owner sets the cap"
  for: [notes]
- id: owner-now
  call: '0x432cf10ea2014443103e1690fdefc639f11b6762'
  fn: owner()(address)
  is: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  says: "the owner at the block"
  for: [notes]
- id: owner-key
  code: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  is: empty
  says: "the owner is a plain account"
  for: [notes]
- id: full-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/445367fc9a05aeaf906524e9c6e9f3e32e71f928/signed-path-runs/README.md'
  says: "the run of the whole signed function at the block, with the signature test answered as the signer would"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "1c9c2adf730208752e66550c39d6d5ae3f3bf363d83f133bce0f69e73765b5c7"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "6fbaa31d94d69b3645401766ea31dd04edc0221ea37174605b61e1dcabb53d03"
related: []
---

## What happens

Holiday_8SIAN_Cards checks an ECDSA signature in matchAddresSigner and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. The verified source has no function that replaces the signer. Minters can't make the key vouch.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x432cf10ea2014443103e1690fdefc639f11b6762#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x432cf10ea2014443103e1690fdefc639f11b6762#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0xc5fd…7ca3](https://etherscan.io/address/0xc5fd6244d817534a2e2b503296d6187092327ca3), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (contract8.sol, line 1407) recovers a signer on line 1412 and tests it on line 1412 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signerAddress is written on line 1399 of contract8.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: privateMint needs privateLive on, as it is now. 341 of 2,664 tokens are minted, and an account can mint 3. Only the owner, the plain account 0x99834733, can change that (togglePrivateMintStatus, setMax). With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2022-03-09, recovering 0xc5fd…7ca3; 1 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
