---
id: contract-aea5fa28-rotate-signer-before-migrating
format: 2
title: 'Vault: replace a signer before its account moves to real code'
status: candidate
severity: INFORMATIONAL
justification: Works until a signer moves to real code; the admin can then replace that signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  label: 'deployed by Multibit: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28#code
  copies: 1
  upgradeable: 'no'
  admin: '0x05aec7475e6d82dd1445ce85aa13e71460534523'
value:
  usd: 14643
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Whoever holds a signer key: ask the admin to replace it with addSigner and removeSigner before its account
  moves to real code.'
evidence_level: bytecode
checks:
- id: loop
  bytecode: '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  has: 600454811015610c9c5760006001848b8b8581
  says: a loop runs once per stored signer (slot 4) and sets up a call to address 1
  for:
  - justification
  - what
- id: recover
  bytecode: '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  has: 20604051602081039080840390855afa15
  says: the code makes a STATICCALL with all gas, the call that recovers a signature
  for:
  - evidence-1
  - justification
  - what
- id: count
  bytecode: '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  has: 60045415801590610998575060045485145b80
  says: the signature arrays must be as long as the stored signer count
  for:
  - what
- id: invalid
  bytecode: '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  has: 6d34b73b30b634b21039b4b3b732b9
  says: the code holds the revert text 'invalid signer' for a recovered address that is not authorized
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: sel-withdraw
  selector: '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  fn: withdraw(address,address,uint256,string,uint8[],bytes32[],bytes32[])
  says: the withdraw function that takes the signature arrays is in the code
  for:
  - what
- id: sel-add
  selector: '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  fn: addSigner(address)
  says: addSigner is in the code
  for:
  - action
  - evidence-2
  - justification
- id: sel-remove
  selector: '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  fn: removeSigner(address)
  says: removeSigner is in the code
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  fn: admin()(address)
  is: '0x05aEc7475E6D82dd1445ce85aa13E71460534523'
  says: the admin that calls addSigner and removeSigner
  for:
  - action
  - evidence-2
  - justification
- id: admin-code
  code: '0x05aec7475e6d82dd1445ce85aa13e71460534523'
  is: empty
  says: the admin is an account with no code
  for:
  - action
  - evidence-2
  - justification
- id: signer0
  call: '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x9e19b52caA8c86568b2d2B43E981CAF4bE1dD67E'
  says: first stored signer
  for:
  - what
- id: signer1
  call: '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xb87f548Fe0CfD057605E6c59283c8BD436554006'
  says: second stored signer
  for:
  - what
- id: signer2
  call: '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xa998f18Fb5FE798a8f85574362Eb9cAd9204b43E'
  says: third stored signer
  for:
  - what
- id: signer3
  call: '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth stored signer
  for:
  - what
- id: signer0-code
  code: '0x9e19b52caa8c86568b2d2b43e981caf4be1dd67e'
  is: empty
  says: the first signer is an account with no code
  for:
  - what
- id: signer1-code
  code: '0xb87f548fe0cfd057605e6c59283c8bd436554006'
  is: empty
  says: the second signer is an account with no code
  for:
  - what
- id: signer2-code
  code: '0xa998f18fb5fe798a8f85574362eb9cad9204b43e'
  is: empty
  says: the third signer is an account with no code
  for:
  - what
- id: usdt-then
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  is: 12652147231
  at: 21141319
  says: USDT held at block 21,141,319, the last block of a recorded withdrawal
  for:
  - what
- id: usdt-now
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  is: 12652147231
  says: the same USDT held at the block read
  for:
  - what
- id: eth-then
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  is: 1110000000000000000
  at: 21141319
  says: ETH held at block 21,141,319
  for:
  - what
- id: eth-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28'
  is: 1110000000000000000
  says: the same ETH held at the block read
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aea5fa28, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified vault (bytecode): pays out when each of three stored signers has signed with ECDSA, signers
    rotate with addSigner/removeSigner by the admin (a live plain account, no direct token-withdraw path, so not
    PQ-19); balances unchanged between blocks 21,141,319 and 26,438,999 (stated with checks); whose unestablished.
    Candidate INFORMATIONAL PQ-17; refuter agreed (the 1.11 ETH of fees is the admin''s own and unaffected).'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks ok: STATICCALL ecrecover loop per stored signer, no ERC-1271 selectors, admin EOA with addSigner/removeSigner; three signers read, balances unchanged"
  claims: "976d73a242f73fc4f24713ce040aa13e63e3654a17bae61ff840788841e796f0"
related: []
---

## What happens

It pays out tokens only when each of its three stored signers has signed with ECDSA. A signer that moves to real code stops counting and payouts stop; an EIP-7702 delegation keeps working. Its USDT and ETH balances are the same at blocks 21,141,319 and 26,438,999.

## Evidence

- [Withdraw code](https://etherscan.io/address/0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28#code) recovers each signature with ECDSA and refuses an address that is not a stored signer.
- [Signer list](https://etherscan.io/address/0xaea5fa28cf2b56dea9d1dea2ac8e76e799143a28#code): addSigner and removeSigner change it; the admin is an account with no code.

## Reviewer notes

### Mechanism

The code is not verified; read from its bytecode. withdraw(token, to, amount, receiver, v[], r[], s[]) first requires the three signature arrays to have the stored signer count in length (slot 4, the length of the signers array), then loops once per signer: each signature is recovered with a STATICCALL to address 1 and the recovered address must be flagged in the authorized mapping (revert 'invalid signer'), and must differ from the earlier ones. So every stored signer has to sign. A used-hash mapping stops replay and an allowance per token, set by the admin, caps the amount. The code makes no call to an account to ask for a signature and holds neither ERC-1271 selector. The admin (slot 0, an account with no code, 100 transactions) calls addSigner and removeSigner (swap and pop, refuses to go below one signer), setFee, a per-token allowance setter and withdrawFees (the ETH fees only). To replace a signer the admin adds the new one and removes the old one; during the swap four signatures are needed. Real use: 49 withdraw calls between blocks 17,486,361 and 21,141,319 recovered the same three signers each time (tx 0xf32a2094...c4eecf is the first).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: neither isValidSignature selector is in the code, and the only STATICCALLs are the recovery and token balanceOf reads.
- Ruled out: A fixed gas amount for the recovery: the call forwards all gas, so it is not the fixed-gas issue.
- Ruled out: A direct call that does what the signatures do: no admin function withdraws tokens, only fees in ETH; changing the signers is the admin's, not the signers'.
- Ruled out: Whose money the USDT is, and whether anyone calls it today: no check shows it; the contract has had no call in the last 90 days.
- Ruled out: Copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
