---
id: depositor-2017ec9a-fixed-signer
format: 2
title: 'Depositor: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, depositors lose the batch deposit and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2017ec9ac39c949f3d372ff5202fbac4d99c6e4f'
  name: Depositor
  code: verified
  code_url: https://etherscan.io/address/0x2017ec9ac39c949f3d372ff5202fbac4d99c6e4f#code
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
  source: '0x2017ec9ac39c949f3d372ff5202fbac4d99c6e4f'
  file: contracts/Depositor.sol
  line: 41
  has: authority == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", deposit.depositDataRoot)
  says: batchDeposit recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2017ec9ac39c949f3d372ff5202fbac4d99c6e4f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2017ec9ac39c949f3d372ff5202fbac4d99c6e4f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x2017ec9ac39c949f3d372ff5202fbac4d99c6e4f'
  file: contracts/Depositor.sol
  line: 25
  has: authority = _authority;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2017ec9ac39c949f3d372ff5202fbac4d99c6e4f'
  fn: authority()(address)
  is: '0xe8d7abedfeb71eb166c49751ecad6be2bffd142a'
  says: A signer fixed at deployment is 0xe8d7abedfeb71eb166c49751ecad6be2bffd142a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe8d7abedfeb71eb166c49751ecad6be2bffd142a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0xf0b0c77164e691ec2aad3911a5f1de7ff56e03839d9d090ceec063f070e6a35e'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0x2017ec9ac39c949f3d372ff5202fbac4d99c6e4f'
  file: 'contracts/Depositor.sol'
  line: 29
  has: 'function batchDeposit('
  says: 'batchDeposit does not test its sender: any account can send it with the signature'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x2017ec9ac39c949f3d372ff5202fbac4d99c6e4f'
  data: '0x0eb74773000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0bea4e3b8c44cdfa808a39f7b7b64ec597091043b551e5ae3fcc35bd0b5b3bffc000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000300101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020202020000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 32000000000000000000
  reverts_with: "Invalid outer signature"
  says: "a deposit with a wrong signature stops at the signature"
  for: [notes]
- id: guard-1
  source: '0x2017ec9ac39c949f3d372ff5202fbac4d99c6e4f'
  file: "contracts/Depositor.sol"
  line: 32
  has: "require(msg.value == 32 ether * deposits.length, \"Invalid deposit amount\");"
  says: "the value sent is the only test before the signature"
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
  note: "tools/verify_card.py, another model, from --prepare: depositors need the key's signature and lose the batch deposit; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "c71b9dc995baed87c85cfece9204b754be326e2acefb839a4a7e989927b7c2d7"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "61f95ce803b2d9cf9d9407ecd42491cd054b806fc85821bcaf72175719c8832d"
related: []
---

## What happens

Depositor accepts a call to batchDeposit only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Depositors can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [batchDeposit](https://etherscan.io/address/0x2017ec9ac39c949f3d372ff5202fbac4d99c6e4f#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x2017ec9ac39c949f3d372ff5202fbac4d99c6e4f#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0xe8d7…142a](https://etherscan.io/address/0xe8d7abedfeb71eb166c49751ecad6be2bffd142a), an account without code.

## Reviewer notes

### Mechanism

batchDeposit (contracts/Depositor.sol, line 29) recovers a signer on line 41 and tests it on line 41 against a signer fixed at deployment (authority() returns 0xe8d7abedfeb71eb166c49751ecad6be2bffd142a). Neither isValidSignature selector is in the code, so that account is never asked. authority is written on line 25 of contracts/Depositor.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Depositors lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: batchDeposit has no window, cap, pause, counter or owner. It asks only for 32 ETH per deposit and the signature. With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2026-11-18, recovering 0xe8d7…142a; 8 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
