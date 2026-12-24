---
id: marsgenesismartianscore-9f22b58a-fixed-signer
format: 2
title: 'MarsGenesisMartiansCore: its fixed signer must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f22b58a19b7fa667c6723d558399617729f0c49'
  name: MarsGenesisMartiansCore
  code: verified
  code_url: https://etherscan.io/address/0x9f22b58a19b7fa667c6723d558399617729f0c49#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9bfb5ca57a4fa2f863f22c8a77682e28e125f1c1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 28
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x9f22b58a19b7fa667c6723d558399617729f0c49'
  file: Users/mario/Development/MarsGenesis/Martians/contracts/MarsGenesisMartiansCore.sol
  line: 115
  has: address signer = _recoverSigner(hash, signatures[i]);
  says: mintMartians recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9f22b58a19b7fa667c6723d558399617729f0c49'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9f22b58a19b7fa667c6723d558399617729f0c49'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x9f22b58a19b7fa667c6723d558399617729f0c49'
  file: Users/mario/Development/MarsGenesis/Martians/contracts/MarsGenesisMartiansAuctionBase.sol
  line: 46
  has: _deployerAddress = msg.sender;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9f22b58a19b7fa667c6723d558399617729f0c49'
  fn: owner()(address)
  is: '0x9bfb5ca57a4fa2f863f22c8a77682e28e125f1c1'
  says: A signer fixed at deployment is 0x9bfb5ca57a4fa2f863f22c8a77682e28e125f1c1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9bfb5ca57a4fa2f863f22c8a77682e28e125f1c1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x9f22b58a19b7fa667c6723d558399617729f0c49'
  file: '/Users/mario/Development/MarsGenesis/Martians/contracts/MarsGenesisMartiansCore.sol'
  line: 114
  has: 'bytes32 hash = keccak256(abi.encodePacked(address(this), martianIds[i], msg.sender));'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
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
  claims: "403617d0e1a14927f587c76e663ae5c5b716a3d9421e6d6bf74eb665b74d6cb2"
related: []
---

## What happens

MarsGenesisMartiansCore accepts a call to mintMartians only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. The verified source has no function that replaces the signer. Minters can't make the key vouch.

## Evidence

- [mintMartians](https://etherscan.io/address/0x9f22b58a19b7fa667c6723d558399617729f0c49#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x9f22b58a19b7fa667c6723d558399617729f0c49#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x9bfb…f1c1](https://etherscan.io/address/0x9bfb5ca57a4fa2f863f22c8a77682e28e125f1c1), an account without code.

## Reviewer notes

### Mechanism

mintMartians (Users/mario/Development/MarsGenesis/Martians/contracts/MarsGenesisMartiansCore.sol, line 86) recovers a signer on line 115 and tests it on line 115 against a signer fixed at deployment (owner() returns 0x9bfb5ca57a4fa2f863f22c8a77682e28e125f1c1). Neither isValidSignature selector is in the code, so that account is never asked. _deployerAddress is written on line 46 of Users/mario/Development/MarsGenesis/Martians/contracts/MarsGenesisMartiansAuctionBase.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2022-10-06; 28 transactions called the address in the 90 days before the block. 19 different addresses were recovered on record (a wrong signature recovers a random one).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
