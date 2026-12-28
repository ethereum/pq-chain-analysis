---
id: vault-6a9dea00-fixed-signer
format: 2
title: 'Vault: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, users lose the change of their payout address and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a9dea00465e875ce9fcea70a67432a1d274973e'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x6a9dea00465e875ce9fcea70a67432a1d274973e#code
  copies: 2
  family: e0d779e6726e8712208da0f18041c02c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x6a9dea00465e875ce9fcea70a67432a1d274973e'
  file: contracts/Vault.sol
  line: 75
  has: require(data.toEthSignedMessageHash().recover(_signature) == serverSigner, "Invalid signature. Signature
    sourc
  says: changeRecipientAddress recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6a9dea00465e875ce9fcea70a67432a1d274973e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6a9dea00465e875ce9fcea70a67432a1d274973e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x6a9dea00465e875ce9fcea70a67432a1d274973e'
  file: contracts/Vault.sol
  line: 57
  has: serverSigner = _serverSigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xd06470c8358bc33d4fad5e2657170880b2ad0938'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x6a9dea00465e875ce9fcea70a67432a1d274973e'
  file: 'contracts/Vault.sol'
  line: 74
  has: 'bytes32 data = keccak256(abi.encodePacked(msg.sender, _newRecipientAddress, expiry, getNonce(msg.sender), address(this), block.chainid));'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x6a9dea00465e875ce9fcea70a67432a1d274973e'
  data: '0x6a783cc500000000000000000000000000000000000000000000000000000000000000600000000000000000000000007e57000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: "Invalid signature. Signature source may be incorrect"
  says: "a change with a wrong signature stops at the signature"
  for: [notes]
- id: guard-1
  source: '0x6a9dea00465e875ce9fcea70a67432a1d274973e'
  file: "contracts/Vault.sol"
  lines: [76, 77]
  has: "require(block.timestamp <= expiry, \"Signature expired\");\n        _changeRecipientNonces[msg.sender]++;"
  says: "a deadline and the caller's nonce are the only other tests"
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
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: users need the key's signature and lose the change of their payout address; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "f9d8d77dc52b7d6df266e0023c547c561309b700d48a9e0823859c86ef6f7ad9"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the full run of runs.json at 445367fc passes on a fork of the block with ecrecover answered as the signer, and the same call without that stops at the signature; the guards named match the source"
  claims: "607cae78a4491edb88b705ffe0e776ee019891c3001a76843de2956692882873"
related: []
---

## What happens

Vault accepts a call to changeRecipientAddress only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Users can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [changeRecipientAddress](https://etherscan.io/address/0x6a9dea00465e875ce9fcea70a67432a1d274973e#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x6a9dea00465e875ce9fcea70a67432a1d274973e#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0xd064…0938](https://etherscan.io/address/0xd06470c8358bc33d4fad5e2657170880b2ad0938), an account without code.

## Reviewer notes

### Mechanism

changeRecipientAddress (contracts/Vault.sol, line 69) recovers a signer on line 75 and tests it on line 75 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. serverSigner is written on line 57 of contracts/Vault.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Users lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: changeRecipientAddress has no flag, cap, pause or owner. The signature covers the caller's next nonce and a deadline. With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2022-10-16, recovering 0xd064…0938; 0 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
