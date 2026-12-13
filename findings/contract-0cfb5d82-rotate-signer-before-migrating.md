---
id: contract-0cfb5d82-rotate-signer-before-migrating
format: 2
title: 10KTF token burns stop if their signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0cfb5d82be2b949e8fa73a656df91821e2ad99fd'
  code: bytecode
  code_url: https://etherscan.io/address/0x0cfb5d82be2b949e8fa73a656df91821e2ad99fd#code
  proxy_of: '0x71701805f2f1b04c052c8d4054bb4cd21d57252f'
  copies: 2
  family: 7d1c2d591e94777e3a692744e73bdc00
  upgradeable: 'yes'
  admin: '0x8fda7f45b1427f2d4444f4c6d44d2b5d1cb46b53'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 923
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0cfb5d82be2b949e8fa73a656df91821e2ad99fd'
  fn: name()(string)
  is: 10KTF
  says: the token at this address is named 10KTF
  for:
  - what
- id: entry
  bytecode: '0x71701805f2f1b04c052c8d4054bb4cd21d57252f'
  has: 6316f8f5e4146105b457
  says: selector 0x16f8f5e4 dispatches to the signed function
  for:
  - what
- id: cmp
  bytecode: '0x71701805f2f1b04c052c8d4054bb4cd21d57252f'
  has: 61023c546040516000916001600160a01b0316
  says: the signature check loads the signer from slot 0x23c and compares the recovered address with it
  for:
  - evidence-1
  - justification
  - what
- id: call
  bytecode: '0x71701805f2f1b04c052c8d4054bb4cd21d57252f'
  has: 5b6113af3388888888886129f8565b15156000036113d157
  says: the signed function calls the check with the caller and reverts when it fails
  for:
  - notes
- id: ecr
  bytecode: '0x71701805f2f1b04c052c8d4054bb4cd21d57252f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x71701805f2f1b04c052c8d4054bb4cd21d57252f'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
- id: no1271legacy
  bytecode: '0x71701805f2f1b04c052c8d4054bb4cd21d57252f'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - evidence-1
- id: owns
  bytecode: '0x71701805f2f1b04c052c8d4054bb4cd21d57252f'
  has: 5b612b2082611bab565b6001600160a01b0316336001600160a01b031614612b5157
  says: each token must be owned by the caller
  for:
  - what
  - whose
- id: burn
  bytecode: '0x71701805f2f1b04c052c8d4054bb4cd21d57252f'
  has: 5b60006131a782611bab565b90506131b581600084613d1656
  says: each token goes through a transfer hook from its owner to the zero address, a burn
  for:
  - what
- id: pay
  bytecode: '0x71701805f2f1b04c052c8d4054bb4cd21d57252f'
  has: 5b610236546001600160a01b03166114043361023b5430
  says: the function pulls the token in slot 0x236 from the caller to the contract, by the price in slot 0x23b
  for:
  - what
- id: ape
  storage: '0x0cfb5d82be2b949e8fa73a656df91821e2ad99fd'
  slot: '0x236'
  is: '0x0000000000000000000000004d224452801aced8b2f0aebe155379bb5d594381'
  says: the payment token is the APE token
  for:
  - what
- id: apesym
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: symbol()(string)
  is: APE
  says: the payment token's symbol is APE
  for:
  - notes
- id: start
  bytecode: '0x71701805f2f1b04c052c8d4054bb4cd21d57252f'
  has: 5b61023a5442101561137757
  says: the function runs only once the time in slot 0x23a is reached
  for:
  - what
- id: starttime
  storage: '0x0cfb5d82be2b949e8fa73a656df91821e2ad99fd'
  slot: '0x23a'
  is: '0x0000000000000000000000000000000000000000000000000000000064824f60'
  says: the start time is 1,686,261,600 (2023-06-08), past at the block
  for:
  - what
- id: price
  storage: '0x0cfb5d82be2b949e8fa73a656df91821e2ad99fd'
  slot: '0x23b'
  is: '0x0000000000000000000000000000000000000000000000008ac7230489e80000'
  says: the price is set (10 APE in wei units)
  for:
  - what
- id: signer
  storage: '0x0cfb5d82be2b949e8fa73a656df91821e2ad99fd'
  slot: '0x23c'
  is: '0x00000000000000000000000076a0308aa747d4e70cc68125ce62358b24a9bf72'
  says: the stored signer is 0x76a0…bf72
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x76a0308aa747d4e70cc68125ce62358b24a9bf72'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: paused
  call: '0x0cfb5d82be2b949e8fa73a656df91821e2ad99fd'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: setsigner
  bytecode: '0x71701805f2f1b04c052c8d4054bb4cd21d57252f'
  has: 5b6000611c2e81336128e9565b5061023c80546001600160a01b03191660
  says: setSigner checks role 0 (DEFAULT_ADMIN_ROLE) for the caller and writes slot 0x23c
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincount
  call: '0x0cfb5d82be2b949e8fa73a656df91821e2ad99fd'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: DEFAULT_ADMIN_ROLE has one member
  for:
  - evidence-2
- id: admin
  call: '0x0cfb5d82be2b949e8fa73a656df91821e2ad99fd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x8fda7f45b1427f2d4444f4c6d44d2b5d1cb46b53'
  says: the admin is 0x8fda…6b53
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminlive
  nonce: '0x8fda7f45b1427f2d4444f4c6d44d2b5d1cb46b53'
  min: 1390
  says: the admin account has sent 1,390 transactions
  for:
  - action
- id: callsite
  bytecode: '0x71701805f2f1b04c052c8d4054bb4cd21d57252f'
  has: 6302694e1360e41b
  says: the signed function calls 0x2694e130 on the contract kept in slot 0x22e
  for:
  - what
- id: target
  storage: '0x0cfb5d82be2b949e8fa73a656df91821e2ad99fd'
  slot: '0x22e'
  is: '0x0000000000000000000000007daec605e9e2a1717326eedfd660601e2753a057'
  says: the called contract is 0x7daec605…a057
  for:
  - what
- id: tproxy
  storage: '0x7daec605e9e2a1717326eedfd660601e2753a057'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d9067c95b48ea2f463bec93ec7d1633e3ec1adea'
  says: the called contract is a proxy of 0xd9067c95…adea
  for:
  - what
- id: tentry
  bytecode: '0xd9067c95b48ea2f463bec93ec7d1633e3ec1adea'
  has: 632694e130146103a857
  says: the called contract dispatches 0x2694e130
  for:
  - what
- id: tallowcheck
  bytecode: '0xd9067c95b48ea2f463bec93ec7d1633e3ec1adea'
  has: 5b3360009081526101ca602052604090205460ff161515600114610c8e57
  says: 0x2694e130 requires the caller to be true in the mapping at slot 0x1ca, the allow list
  for:
  - what
- id: tallowed
  storage: '0x7daec605e9e2a1717326eedfd660601e2753a057'
  slot: '0x03e16de1a9dab1b6e42e248b1c9480ba9ccfd237c5d5a618ed496c4da9135519'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'keccak256(this address, 0x1ca): this contract is on the allow list'
  for:
  - what
- id: tsanct
  call: '0x40c57923924b5c5c5455c48d93317139addac8fb'
  fn: isSanctioned(address)(bool)
  args:
  - '0x0cfb5d82be2b949e8fa73a656df91821e2ad99fd'
  is: false
  says: the oracle the called contract checks does not list this contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0cfb5d82, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 10KTF token proxy (unverified implementation): the signed burn-and-pay-APE function needs the
    stored signer; the sole admin (live EOA) can setSigner. Path live at the block (guards open, on the target''s
    allow list per a storage read). PQ-17 INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show the signed burn-and-pay function requires the slot-0x23c signer, no 1271; the sole role-0 holder (live EOA) can setSigner; guards read open, including the target allow list (storage check). Candidate on bytecode; PQ-17 INFORMATIONAL fits."
  claims: "0459b5a3a10c6950444bfdce4f45ddf9ae46dbebb8ccaab26a14bb012db2d8dd"
related: []
---

## What happens

Holders of this 10KTF token burn tokens and pay APE through a function that needs a signature from one stored signer key. If that key moves to real code, every request fails until the admin sets a new key. The path is live: started, priced, not paused, and allowed by the contract it calls.

## Evidence

- The [contract's code](https://etherscan.io/address/0x71701805f2f1b04c052c8d4054bb4cd21d57252f#code) recovers the signature with ECDSA and compares it with the stored signer; it has no ERC-1271 path.
- The [signer](https://etherscan.io/address/0x76a0308aa747d4e70cc68125ce62358b24a9bf72) has no code; setSigner, open to the single [admin](https://etherscan.io/address/0x8fda7f45b1427f2d4444f4c6d44d2b5d1cb46b53), replaces it.

## Reviewer notes

### Mechanism

Unverified implementation, read from its runtime bytecode. Selector 0x16f8f5e4 jumps to 0x117e: reentrancy lock; a Chainalysis oracle (slot 0x238) must be set and must not list the caller; 1 to 100 ids with arrays of equal length; price (slot 0x23b) and start time (slot 0x23a) non-zero and the start time reached; signer (slot 0x23c) non-zero. It then calls 0x29f8, which hashes the caller and the arguments, applies the Ethereum signed-message prefix, recovers with OpenZeppelin ECDSA (STATICCALL to precompile 1 with all gas at 0x4a2b) and requires the result to equal slot 0x23c, else reverts 0x0510cc45. It then pulls APE (token in slot 0x236) from the caller with transferFrom and, for each id, requires the caller to own it, burns it (0x319c), reads 0x7d207c77 from the contract in slot 0x22e (0x7daec605…, an EIP-1967 proxy of 0xd9067c95…) and calls its 0x2694e130, which requires the caller to be marked true in the mapping at slot 0x1ca (else 'Function caller not on the allow list') and the Chainalysis oracle in its slot 0x1cb not to list it, then mints ERC-1155 tokens. setSigner (0x6c19e783) checks DEFAULT_ADMIN_ROLE (role 0) against the caller and writes slot 0x23c. The role has one member at the block, an account with no code that has sent 1,390 transactions; it is also the proxy admin.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a gas amount fixed in the code: the recovery forwards all gas (GAS before STATICCALL), so no rated finding for a gas limit here.
- Ruled out: a closed path: the start time (2023-06-08) has passed, price, signer and oracle are set, the contract is not paused, and the called contract's allow list (mapping slot 0x1ca) holds this address as true at the block; no end time is read on this path.
- Ruled out: the dossier's study table records 5,684 recoveries of this signer up to block 19,498,576; the three latest traced calls were other functions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
