---
id: giraffles-eab0992b-fixed-signer
format: 2
title: 'Giraffles: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  name: Giraffles
  code: verified
  code_url: https://etherscan.io/address/0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1c90081cd1c161a3e9de8e2c9d4c1754a49143c0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  file: Giraffles.sol
  line: 178
  has: return recoverSigner(ethSignedMessageHash, signature) == WHITELIST_SIGNER;
  says: isWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  file: Giraffles.sol
  line: 46
  has: address public constant WHITELIST_SIGNER = 0x8430e0B7be3315735C303b82E4471D59AC152Aa5;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  fn: WHITELIST_SIGNER()(address)
  is: '0x8430e0b7be3315735c303b82e4471d59ac152aa5'
  says: A signer fixed at deployment is 0x8430e0b7be3315735c303b82e4471d59ac152aa5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8430e0b7be3315735c303b82e4471d59ac152aa5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  file: 'Giraffles.sol'
  line: 207
  has: 'require(isWhitelisted(msg.sender, signature), "Address not whitelisted");'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  data: '0x28cfab110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 20000000000000000
  reverts_with: "Address not whitelisted"
  says: "a whitelist mint with a wrong signature passes the pause and the caps and stops at the signature"
  for: [notes]
- id: state-1
  call: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  fn: salePaused()(bool)
  is: false
  says: "the pause is off"
  for: [notes]
- id: state-2
  call: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  fn: whitelistMinted()(uint256)
  is: "882"
  says: "882 whitelist tokens minted"
  for: [notes]
- id: state-3
  call: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  fn: whitelistMaxSupply()(uint256)
  is: "1200"
  says: "the whitelist cap, 1,200 tokens"
  for: [notes]
- id: state-4
  call: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  fn: totalSupply()(uint256)
  is: "1519"
  says: "1,519 tokens minted"
  for: [notes]
- id: state-5
  call: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  fn: maxSupply()(uint256)
  is: "5000"
  says: "the cap, 5,000 tokens"
  for: [notes]
- id: guard-1
  source: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  file: "Giraffles.sol"
  line: 293
  has: "function setSalePaused(bool _salePaused) public onlyOwner {"
  says: "the owner sets the pause"
  for: [notes]
- id: guard-2
  source: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  file: "Giraffles.sol"
  line: 281
  has: "function setWhitelistMaxSupply(uint256 _newMaxSupply) public onlyOwner {"
  says: "the owner sets the whitelist cap"
  for: [notes]
- id: guard-3
  source: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  file: "Giraffles.sol"
  line: 277
  has: "function setMaxSupply(uint256 _newMaxSupply) public onlyOwner {"
  says: "the owner sets the cap"
  for: [notes]
- id: owner-now
  call: '0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2'
  fn: owner()(address)
  is: '0x1c90081cd1c161a3e9de8e2c9d4c1754a49143c0'
  says: "the owner at the block"
  for: [notes]
- id: owner-key
  code: '0x1c90081cd1c161a3e9de8e2c9d4c1754a49143c0'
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
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "346705bc59b2493e8d58e4b87d0b69c1db9fde0bf39bbae279142084f36dd1e9"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "02ad901ffda24dd5945c8c49813ded363ed648889fdfb0e28b2a2412d658b397"
related: [rwtransferv2-b1fbe620-fixed-signer]
---

## What happens

Giraffles checks an ECDSA signature in isWhitelisted and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xeab0992b3d82b136e0eb3df5bb0d80b62a300cb2#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x8430…2aa5](https://etherscan.io/address/0x8430e0b7be3315735c303b82e4471d59ac152aa5), an account without code.

## Reviewer notes

### Mechanism

isWhitelisted (Giraffles.sol, line 175) recovers a signer on line 178 and tests it on line 178 against a signer fixed at deployment (WHITELIST_SIGNER() returns 0x8430e0b7be3315735c303b82e4471d59ac152aa5). Neither isValidSignature selector is in the code, so that account is never asked. WHITELIST_SIGNER is written on line 46 of Giraffles.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: a whitelist mint needs salePaused off, as it is now. 882 of 1,200 whitelist tokens and 1,519 of 5,000 tokens are minted. Only the owner, the plain account 0x1c90081c, can change that (setSalePaused, setWhitelistMaxSupply, setMaxSupply). With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2022-03-11, recovering 0x8430…2aa5; 3 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
