---
id: contract-386d6612-rotate-signer-before-migrating
format: 2
title: NFT mints stop if the minter key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a minter key's account takes real code; the admin key can then grant the role to a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  code: bytecode
  code_url: https://etherscan.io/address/0x386d661252e4bebab2fd9683538905e4eb0cd0de#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the minter role to a new key and revoke the old one before moving the minter key's account to real
  code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  has: 600060018686868660405160008152602001604052604051611a49949392919061289b565b6020604051602081039080840390855afa
  says: the recover routine calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: minter-check
  bytecode: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  has: 6119b1565b90506110777f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a682610d3756
  says: the recovered address is passed with MINTER_ROLE to the role lookup
  for:
  - evidence-1
  - justification
  - what
- id: role-lookup
  bytecode: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  has: '60009182526020828152604080842060016001'
  says: the lookup reads the role mapping at storage slot 0 (hasRole)
  for:
  - notes
- id: minter-msg
  bytecode: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  has: 426f75676874546865546f704e46543a206d7573742068617665206d696e7465
  says: 'the revert reason ''BoughtTheTopNFT: must have minte(r role)'' is in the code'
  for:
  - evidence-1
  - justification
  - what
- id: grant-msg
  bytecode: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  has: 416363657373436f6e74726f6c3a2073656e646572206d75737420626520616e
  says: the AccessControl role-admin check on grant and revoke is in the code
  for:
  - action
  - justification
  - what
- id: grant-sel
  selector: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  fn: grantRole(bytes32,address)
  says: grantRole is in the dispatcher
  for:
  - action
- id: revoke-sel
  selector: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  fn: revokeRole(bytes32,address)
  says: revokeRole is in the dispatcher
  for:
  - action
- id: no-1271
  selector: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - notes
- id: role-admin
  call: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role is managed by the default admin role
  for:
  - action
  - justification
  - what
- id: admin-has
  call: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x761496379064d3d49da3b623017cb00421cc8980'
  is: true
  says: 0x76149637… holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-eoa
  nonce: '0x761496379064d3d49da3b623017cb00421cc8980'
  is: 28
  says: the admin is an account that has sent transactions
  for:
  - action
- id: minter-has
  call: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x8ba7498c5fe81cde2f16dcfaa82781a2c7a8d8b3'
  is: true
  says: 0x8ba7498c… holds the minter role
  for:
  - evidence-2
- id: minter-eoa
  code: '0x8ba7498c5fe81cde2f16dcfaa82781a2c7a8d8b3'
  is: empty
  says: the minter key's account has no code
  for:
  - evidence-2
- id: supply
  call: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  fn: totalSupply()(uint256)
  is: 1
  says: one token exists
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  is: 10000000000000000
  says: the contract holds 0.01 ETH
  for:
  - whose
- id: fee
  call: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  fn: getMintFee()(uint256)
  is: 10000000000000000
  says: the mint fee is 0.01 ETH, the amount held
  for:
  - whose
- id: fee-check
  bytecode: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  has: 600c543414
  says: a mint must pay the fee stored at slot 0x0c
  for:
  - whose
- id: mint-tx
  tx: '0x5c4b17423103989a75018bcf6b30e72d79b74b7df0ca9f8c47d4d29be3cad875'
  to: '0x386d661252e4bebab2fd9683538905e4eb0cd0de'
  ok: true
  says: a signed mint paying 0.01 ETH succeeded at block 12,018,538
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-386d6612, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: boughtthe.top NFT (unverified): every mint needs an EIP-712 signature from a minter-role key;
    the live role admin can grant and revoke minters. PQ-17 migration notice, INFORMATIONAL from LOW; bytecode evidence,
    candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode mints require an EIP-712 signature by a MINTER_ROLE key; role admin held by a live EOA can grant it"
  claims: "babc24a00c481cec65a168e9db6cd529226cf6017b8f8365c5c6ce6538473f88"
related: []
---

## What happens

This unverified NFT contract mints only on an EIP-712 message signed with ECDSA by a key holding its minter role. One token exists. A minter key whose account takes real code stops counting and minting stops; an EIP-7702 delegation keeps working. The admin can grant the role to a new key.

## Evidence

- The [bytecode](https://etherscan.io/address/0x386d661252e4bebab2fd9683538905e4eb0cd0de#code) recovers the signer with ECDSA and reverts unless it holds the minter role.
- [0x8ba7498c…](https://etherscan.io/address/0x8ba7498c5fe81cde2f16dcfaa82781a2c7a8d8b3) holds the minter role and has no code; [0x76149637…](https://etherscan.io/address/0x761496379064d3d49da3b623017cb00421cc8980) holds the admin role.

## Reviewer notes

### Mechanism

Both signed mint paths (single mint at 0x134a with type hash 0x7d00f5b4…, and the batch at 0x0f5b with type hash 0xfe9e877d…) build an EIP-712 digest, call the recover routine at 0x19b1 (s-value bound, then a staticcall to precompile 1 with all gas), and pass the recovered address with MINTER_ROLE (0x9f2df0fe…) to hasRole at 0x0d37 (the role mapping at slot 0). A miss reverts with 'BoughtTheTopNFT: must have minter role'. Only after that does a second hasRole(MINTER_ROLE, msg.sender) decide whether the mint fee (slot 0x0c, 0.01 ETH) is charged, so a minter calling directly still needs a signature. MINTER_ROLE's admin role is DEFAULT_ADMIN_ROLE (0x00), held by 0x76149637…, which can grantRole/revokeRole (OpenZeppelin AccessControl, its revert strings are in the code). The contract has no proxy and no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector (0x1626ba7e).
- Ruled out: a direct mint by a minter without a signature: the minter check on the recovered address comes before the caller check, which only waives the fee; no other mint selector is in the dispatcher.
- Ruled out: the key being unset or already a contract: 0x8ba7498c… holds the minter role and has no code at the block.
- Ruled out: a fixed gas amount: the recovery staticcall forwards all gas (GAS before STATICCALL).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
