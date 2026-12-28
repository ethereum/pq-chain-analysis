---
id: contract-2f9e6b57-fixed-signer
format: 2
title: Lost Objects mints stop if its voucher signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f9e6b57fe5a17a21d242e80d8927dfd4794dd37'
  code: bytecode
  code_url: https://etherscan.io/address/0x2f9e6b57fe5a17a21d242e80d8927dfd4794dd37#code
  copies: 1
  upgradeable: 'no'
  admin: '0xab8da4a15424e0a51b31317f3a69f76f1c4033c1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the voucher signer's account free of real code while mints are wanted, or deploy a new contract with
  a replaceable signer.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x2f9e6b57fe5a17a21d242e80d8927dfd4794dd37'
  has: 733caba7105fcf129c02673650be3e0284e087c9d373ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared (EQ) with the constant 0x3caba7105fcf129c02673650be3e0284e087c9d3 pushed
    in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sale-refuses
  call: '0x2f9e6b57fe5a17a21d242e80d8927dfd4794dd37'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xfd0525bc5115f36bb0b871d8bba44443ebb97567b38b9b8b5fd476e8bed2cd707cad7fcc00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000419728faeb2723fb41e68885e309567e1f1dd0dfce24a8cb72c59957bcedb6fec928b3c34bd08b5069acf0abeabf9df54c6a7ac45520a20a300addbcb45f4a99d21c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Direct minting is disallowed
  says: a public-sale mint with a correctly built hash but a voucher signed by another key passes the hash check
    and is refused at the signer check
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x3caba7105fcf129c02673650be3e0284e087c9d3'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
- id: signer-nonce
  nonce: '0x3caba7105fcf129c02673650be3e0284e087c9d3'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - evidence-2
- id: supply
  call: '0x2f9e6b57fe5a17a21d242e80d8927dfd4794dd37'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - evidence-3
  - what
- id: stage
  call: '0x2f9e6b57fe5a17a21d242e80d8927dfd4794dd37'
  fn: getSaleStage()(uint256)
  is: 2
  says: the sale is in its public stage at the block
  for:
  - evidence-3
  - what
- id: name
  call: '0x2f9e6b57fe5a17a21d242e80d8927dfd4794dd37'
  fn: name()(string)
  is: Lost Objects
  says: the token calls itself Lost Objects
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2f9e6b57fe5a17a21d242e80d8927dfd4794dd37'
  is: 0
  says: the contract holds no ETH
  for:
  - justification
- id: no-proxy
  storage: '0x2f9e6b57fe5a17a21d242e80d8927dfd4794dd37'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the code cannot be swapped by a proxy upgrade
  for:
  - action
- id: no-1271
  bytecode: '0x2f9e6b57fe5a17a21d242e80d8927dfd4794dd37'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x2f9e6b57fe5a17a21d242e80d8927dfd4794dd37'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: "who-sends"
  call: "0x2f9e6b57fe5a17a21d242e80d8927dfd4794dd37"
  from: "0x1111111111111111111111111111111111111111"
  data: "0xfd0525bc5115f36bb0b871d8bba44443ebb97567b38b9b8b5fd476e8bed2cd707cad7fcc00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000419728faeb2723fb41e68885e309567e1f1dd0dfce24a8cb72c59957bcedb6fec928b3c34bd08b5069acf0abeabf9df54c6a7ac45520a20a300addbcb45f4a99d21c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Direct minting is disallowed"
  says: "an account with no role gets as far as the signature check: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-2f9e6b57, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Lost Objects NFT: both mints check the voucher against one constant signer 0x3cab...c9d3
    (no code, nonce 0), no setter, proxy or ERC-1271; the claim mint is closed and the public sale mint (all-gas
    recovery) is open, nothing minted. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). Refuter agreed;
    no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified Lost Objects NFT: both mints check the voucher against one constant signer 0x3cab...c9d3 (no code, nonce 0), no setter, proxy or ERC-1271; the claim mint is closed and the public sale mi..."
  claims: "bcce781b34f8410ab601bd639e00a8eb9702e756913824c3eca1a2fa82f9d3d9"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant voucher signer in bytecode, codeless, never sent; no token minted, no ETH held; mint only, buyers can't make it vouch; INFORMATIONAL and third-party hold; all checks ok"
  claims: "78b861884f3e7328d549e0f5be95f271f22c14e04771ade8edf7c08ca74838c2"
related: []
---

## What happens

Lost Objects mints NFTs only with a voucher signed by one key written into its code. No token has been minted yet, and the public sale stage is open. If that key's account takes real code, every mint fails. Minters cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x2f9e6b57fe5a17a21d242e80d8927dfd4794dd37#code) compares the recovered signer with a constant address and refuses any other signer.
- The [signer key](https://etherscan.io/address/0x3caba7105fcf129c02673650be3e0284e087c9d3) has no code and has never sent a transaction.
- On the [contract page](https://etherscan.io/address/0x2f9e6b57fe5a17a21d242e80d8927dfd4794dd37#readContract), totalSupply is 0 and getSaleStage is 2, the public sale.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. saleMint(bytes32,bytes,uint64,uint256) and claimMint(bytes32,bytes,uint256,uint64,uint64) first require the given hash to equal keccak256 of a packed record (an 8-byte salt, the caller, the chain id, the sale stage and the mint arguments), else revert 'Hash comparison failed'. They then recover the signer with OpenZeppelin ECDSA (the precompile is called with all remaining gas) and compare it with the constant 0x3caba7105fcf129c02673650be3e0284e087c9d3 pushed in the code; a mismatch reverts 'Direct minting is disallowed'. getSaleStage depends only on block time: claim from 1661875200, public sale from 1662825600, so at the block the stage is 2 and claimMint reverts 'SPF holders claim stage has not begun yet'. A simulated saleMint from 0x1111..1111 with a correctly built hash and a signature by another key reverts with 'Direct minting is disallowed'. There is no other mint function, no signer setter, no DELEGATECALL and no proxy slot, so only a new deployment changes the signer. withdrawMoney is owner-only and the contract holds no ETH. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the only STATICCALL to the precompile is preceded by GAS, so it forwards all remaining gas; this is not a fixed-gas-recovery path and nothing here breaks at activation by itself.
- Ruled out: a closed path: the public sale stage depends only on time and stays open, totalSupply 0 is below the 1,000 cap, and the signer key has no code and is presumed live (never sent a transaction), so whoever holds it can still sign vouchers.
- Ruled out: a second mint path without a signature: the code has only claimMint and saleMint as mint functions, and both check the same constant signer; claimMint is closed for good by time.
- Ruled out: who holds the signer key: nothing on chain or in verified source names it, so the action is addressed to whoever holds it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
