---
id: marsgenesiscore-e6ddbea6-fixed-signer
format: 2
title: 'MarsGenesisCore: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80'
  name: MarsGenesisCore
  code: verified
  code_url: https://etherscan.io/address/0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80'
  file: Users/mario/Development/MarsGenesis/Contract/contracts/MarsGenesisCore.sol
  line: 101
  has: address signer = _recoverSigner(hash, signature);
  says: mintLand recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80'
  file: Users/mario/Development/MarsGenesis/Contract/contracts/MarsGenesisCore.sol
  line: 102
  has: require(signer == _deployerAddress, "INVALID_SIGNATURE");
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80'
  file: '/Users/mario/Development/MarsGenesis/Contract/contracts/MarsGenesisCore.sol'
  line: 71
  has: _deployerAddress = msg.sender;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x9bfb5ca57a4fa2f863f22c8a77682e28e125f1c1'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80'
  file: '/Users/mario/Development/MarsGenesis/Contract/contracts/MarsGenesisCore.sol'
  line: 100
  has: 'bytes32 hash = keccak256(abi.encodePacked(topLeftLatLong, bottomRightLatLong, address(this), cardId, msg.sender));'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80'
  data: '0xef20adbe00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007e57000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000000000000016100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000162000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016d00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 150000000000000000
  reverts_with: "INVALID_SIGNATURE"
  says: "a land mint with a wrong signature stops at the signature"
  for: [notes]
- id: state-1
  call: '0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80'
  fn: paused()(bool)
  is: false
  says: "the pause is off"
  for: [notes]
- id: state-2
  call: '0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80'
  fn: totalSupply()(uint256)
  is: "2125"
  says: "2,125 lands minted"
  for: [notes]
- id: state-3
  call: '0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80'
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x2408edc742858fdb0bbbffcec90c23269601a451"]
  is: true
  says: "0x2408edc7 holds the admin role"
  for: [notes]
- id: state-4
  call: '0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80'
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x9bfb5ca57a4fa2f863f22c8a77682e28e125f1c1"]
  is: true
  says: "0x9bfb5ca5 holds the admin role"
  for: [notes]
- id: guard-1
  source: '0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80'
  file: "/Users/mario/Development/MarsGenesis/Contract/contracts/MarsGenesisCore.sol"
  line: 17
  has: "uint16 private constant MAX_LANDS = 10000;"
  says: "the cap, 10,000 lands"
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
  claims: "f00ab74a9c55f1184d481b398293e813dd53a2c7dd4a4b13da0550fd615fbc19"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "e3d02fa2e76cce6bda4902c5662cdb416f408b42d2917e37754825a65fe3d2c9"
related: []
---

## What happens

MarsGenesisCore accepts a call to mintLand only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [mintLand](https://etherscan.io/address/0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xe6ddbea6749cc793ba12ac22bca03c3f1fcf3a80#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x9bfb…f1c1](https://etherscan.io/address/0x9bfb5ca57a4fa2f863f22c8a77682e28e125f1c1), an account without code.

## Reviewer notes

### Mechanism

mintLand (Users/mario/Development/MarsGenesis/Contract/contracts/MarsGenesisCore.sol, line 91) recovers a signer on line 101 and tests it on line 102 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _deployerAddress is written on line 71 of Users/mario/Development/MarsGenesis/Contract/contracts/MarsGenesisCore.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: mintLand needs the pause off, as it is now. 2,125 of 10,000 lands are minted; the cap is fixed in the code. Two plain accounts hold the admin role that can pause: 0x9bfb5ca5, which is the signer, and 0x2408edc7. With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2022-10-06, recovering 0x9bfb…f1c1; 8 transactions called the address in the 90 days before the block. 4 different addresses were recovered on record (a wrong signature recovers a random one).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
