---
id: contract-64e59630-signed-shortcut-lost
format: 2
title: AIR token holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and it can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  code: bytecode
  code_url: https://etherscan.io/address/0x64e5963032113e82622f88868a85a7955cbcab7f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf0f1e5b1b1d897aafc56577703eef4d47f1efd00'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Approve spenders by calling approve directly, not by a signed permit, once a holder's account takes real
  code.
evidence_level: bytecode
checks:
- id: code
  code: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  is: contract
  bytes: 2430
  says: the address runs 2,430 bytes of code, the size of the code the dossier hashed
  for:
  - notes
- id: permit-sel
  selector: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - action
  - what
- id: recover
  bytecode: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  has: 9060019060a0016020604051602081039080840390855afa
  says: permit staticcalls the ECDSA precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  has: 6001600160a01b038116158015906105905750896001600160a01b0316816001600160a01b031614
  says: the recovered address must be non-zero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'a failed comparison reverts with ERC20Permit: invalid signature'
  for:
  - evidence-1
- id: no1271
  bytecode: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  bytecode: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  bytecode: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  has: 5f61032e3384846105f3
  says: approve passes msg.sender as owner to the same allowance setter permit uses, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: domain
  call: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x71626e022b5a0184c8a30bb3281e011844882261d842b92255e702763aefae4e'
  says: the domain separator permit signatures are made over
  for:
  - notes
- id: supply
  call: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the supply is 1,000,000 AIR
  for:
  - what
- id: bal-owner
  call: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf0f1e5b1b1d897aafc56577703eef4d47f1efd00'
  is: '952500000000000000000000'
  says: the deployer account holds 952,500 AIR
  for:
  - what
- id: bal-d083
  call: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd083bdfeb0f290b4de5bf6a1d472b0bb23ef148b'
  is: '47500000000000000000000'
  says: a second holder holds the other 47,500 AIR, so these two hold the whole supply
  for:
  - what
- id: nonce-owner
  call: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  fn: nonces(address)(uint256)
  args:
  - '0xf0f1e5b1b1d897aafc56577703eef4d47f1efd00'
  is: '0'
  says: the deployer account has never used permit
  for:
  - what
- id: nonce-d083
  call: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  fn: nonces(address)(uint256)
  args:
  - '0xd083bdfeb0f290b4de5bf6a1d472b0bb23ef148b'
  is: '0'
  says: the second holder has never used permit
  for:
  - what
- id: approvals
  logs: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 26134679
  to: 26135800
  count: 0
  says: no approval, by permit or approve, in the blocks after deployment
  for:
  - what
- id: transfers
  logs: '0x64e5963032113e82622f88868a85a7955cbcab7f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26134679
  to: 26135800
  count: 4
  says: the mint and three transfers after deployment, the last in block 26,134,800
  for:
  - notes
- id: deploy
  tx: '0xea9b0c35fec51dc48e437e41c497dbe18b41fa5db4caf0e8d5ee7d33efb4ef72'
  ok: true
  says: the transaction that deployed the token
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x64e5963032113e82622f88868a85a7955cbcab7f'
  is: '0'
  says: the address holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64e59630, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "701959a348e1e9ce3463f2455e566c4405bc709ec8ad0dda006859d1a20cb66a"
related: []
---

## What happens

This AIR token lets a holder approve a spender with an ECDSA permit signature or by calling approve directly. A holder whose account takes real code can no longer sign permits; an EIP-7702 delegation keeps working. Permit is open but unused: both holders' permit nonces are zero.

## Evidence

- [permit](https://etherscan.io/address/0x64e5963032113e82622f88868a85a7955cbcab7f#code) recovers the signer with ECDSA, requires it to be non-zero and the owner, and never asks the owner through ERC-1271.
- [approve](https://etherscan.io/address/0x64e5963032113e82622f88868a85a7955cbcab7f#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code of 2,430 bytes, read from the bytecode. permit (0xd505accf) checks the deadline against the block time, increments nonces[owner] (slot 6), hashes the standard permit type hash with a constant domain separator, and staticcalls the ECDSA precompile at address 1 with all remaining gas. It then requires the recovered address to be non-zero and equal to the owner argument, else reverts with ERC20Permit: invalid signature, and sets allowance[owner][spender] (slot 5). approve (0x095ea7b3) writes the same allowance for msg.sender with no signature. The constant domain separator equals the EIP-712 hash of name Airdrop AIR, version 1, chain 1 and this address, so permits signed by standard wallets verify. owner() returns a constant, 0xf0f1...fd00, an account with no code; the code has no owner-only function, no pause and no upgrade path. Supply is 1,000,000 AIR: 952,500 held by 0xf0f1...fd00 and 47,500 by the contract 0xd083...148b; both permit nonces are zero. The token was deployed on 2026-10-06 (block 26,134,679); its three calls since are plain transfers that day, the last in block 26,134,800.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a gas amount fixed in the code: the staticcall to the precompile forwards all remaining gas (GAS before STATICCALL).
- Ruled out: a signature that another party already holds and acts on later: permit takes effect at once, and approve gives the holder the same act.
- Ruled out: value at stake in the address itself: it holds no ETH; AIR is not a priced token.

### Questions

- Whose tokens permit moves: the deployer account holds 952,500 of the 1,000,000 AIR and a contract it funded, 0xd083bdfeb0f290b4de5bf6a1d472b0bb23ef148b, holds the rest; whether that contract is the deployer's own is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
