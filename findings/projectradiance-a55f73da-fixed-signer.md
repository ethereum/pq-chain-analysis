---
id: projectradiance-a55f73da-fixed-signer
format: 2
title: 'ProjectRadiance: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa55f73da180c176ab769e124a74933c5824c3615'
  name: ProjectRadiance
  code: verified
  code_url: https://etherscan.io/address/0xa55f73da180c176ab769e124a74933c5824c3615#code
  copies: 1
  upgradeable: 'no'
  admin: '0xab8da4a15424e0a51b31317f3a69f76f1c4033c1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xa55f73da180c176ab769e124a74933c5824c3615'
  file: ProjectRadiance.sol
  line: 135
  has: return _signerAddress == ECDSA.recover(hash, signature);
  says: _isTrustedSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa55f73da180c176ab769e124a74933c5824c3615'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa55f73da180c176ab769e124a74933c5824c3615'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xa55f73da180c176ab769e124a74933c5824c3615'
  file: ProjectRadiance.sol
  line: 48
  has: address private _signerAddress = 0x47C3CdBEA980199C677f8bbfa1AB3098C060CEC3;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x47c3cdbea980199c677f8bbfa1ab3098c060cec3'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0xa55f73da180c176ab769e124a74933c5824c3615'
  file: 'ProjectRadiance.sol'
  line: 66
  has: 'require(_operationHash(msg.sender, quantity, maxTokens, nonce) == hash, "Hash comparison failed");'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0xa55f73da180c176ab769e124a74933c5824c3615'
  data: '0xb66753c37088fa571313ef51d83c081908b08dba2fda1305a2bca5b0023e3115f20114aa0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  value: 90000000000000000
  reverts_with: "Direct minting is disallowed"
  says: "a sale mint with a wrong signature passes the window, the cap and the price and stops at the signature"
  for: [notes]
- id: stops-1
  call: '0xa55f73da180c176ab769e124a74933c5824c3615'
  data: '0x3a933b0c010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  reverts_with: "Holders claim stage is already over"
  says: "the holders' claim is closed"
  for: [notes]
- id: state-1
  call: '0xa55f73da180c176ab769e124a74933c5824c3615'
  fn: isSaleOn()(bool)
  is: true
  says: "the sale is on"
  for: [notes]
- id: state-2
  call: '0xa55f73da180c176ab769e124a74933c5824c3615'
  fn: totalSupply()(uint256)
  is: "661"
  says: "661 tokens minted"
  for: [notes]
- id: state-3
  call: '0xa55f73da180c176ab769e124a74933c5824c3615'
  fn: collectionSize()(uint256)
  is: "999"
  says: "the cap, 999 tokens"
  for: [notes]
- id: guard-1
  source: '0xa55f73da180c176ab769e124a74933c5824c3615'
  file: "ProjectRadiance.sol"
  line: 159
  has: "function setSaleStartTime(uint32 unixTime) public onlyOwner {"
  says: "the owner sets the start of the sale"
  for: [notes]
- id: guard-2
  source: '0xa55f73da180c176ab769e124a74933c5824c3615'
  file: "ProjectRadiance.sol"
  line: 179
  has: "function setCollectionSize(uint16 newSize) external onlyOwner {"
  says: "the owner sets the cap"
  for: [notes]
- id: owner-now
  call: '0xa55f73da180c176ab769e124a74933c5824c3615'
  fn: owner()(address)
  is: '0xab8da4a15424e0a51b31317f3a69f76f1c4033c1'
  says: "the owner at the block"
  for: [notes]
- id: owner-key
  code: '0xab8da4a15424e0a51b31317f3a69f76f1c4033c1'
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
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "4e71038e39eba6c755cb26f15aeadcaa67ab3a97ff59c350483bdd5b2285e0a5"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the full run of runs.json at 445367fc passes on a fork of the block with ecrecover answered as the signer, and the same call without that stops at the signature; the guards named match the source"
  claims: "d63d078ec70eebc9d65bc944ff96a41a61364e7479ac3295f066669a9f7d9caf"
related: []
---

## What happens

ProjectRadiance checks an ECDSA signature in _isTrustedSigner and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [_isTrustedSigner](https://etherscan.io/address/0xa55f73da180c176ab769e124a74933c5824c3615#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xa55f73da180c176ab769e124a74933c5824c3615#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x47c3…cec3](https://etherscan.io/address/0x47c3cdbea980199c677f8bbfa1ab3098c060cec3), an account without code.

## Reviewer notes

### Mechanism

_isTrustedSigner (ProjectRadiance.sol, line 134) recovers a signer on line 135 and tests it on line 135 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signerAddress is written on line 48 of ProjectRadiance.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: saleMint needs isSaleOn, true since the start time the owner set, and room under the cap: 661 of 999 are minted. claimMint, the other signed function, is closed while the sale is on. Only the owner, the plain account 0xab8da4a1, can change that (setSaleStartTime, setCollectionSize). With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2022-04-28, recovering 0x47c3…cec3; 7 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
