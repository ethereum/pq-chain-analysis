---
id: contract-0494f4d4-signed-shortcut-lost
format: 2
title: This wallet's signed offers stop if its owner account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only signed offers stop, and only if the owner moves to real code; the owner's direct calls keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0494f4d4811f76654d45b68dd85d1c85e0126f84'
  code: bytecode
  code_url: https://etherscan.io/address/0x0494f4d4811f76654d45b68dd85d1c85e0126f84#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2705
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving the owner account to real code, plan to act through the wallet's direct calls, since its signed
  offers will stop.
evidence_level: bytecode
checks:
- id: sel1271
  selector: '0x0494f4d4811f76654d45b68dd85d1c85e0126f84'
  fn: isValidSignature(bytes32,bytes)
  says: the wallet answers ERC-1271 signature checks
  for:
  - evidence-1
  - what
- id: sig1271
  bytecode: '0x0494f4d4811f76654d45b68dd85d1c85e0126f84'
  has: 7f0000000000000000000000004abd798bae2c6be9cb2b022677df879c057925d1166101cf8484610558565b6001600160a01b0316145b156101ed5750630b135d3f60e11b
  says: isValidSignature returns 0x1626ba7e only when the recovered signer equals the constant owner key 0x4abd798bae2c6be9cb2b022677df879c057925d1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x0494f4d4811f76654d45b68dd85d1c85e0126f84'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered with a STATICCALL to the ecrecover precompile that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: withdraw
  bytecode: '0x0494f4d4811f76654d45b68dd85d1c85e0126f84'
  has: 336001600160a01b037f0000000000000000000000004abd798bae2c6be9cb2b022677df879c057925d1161461027857
  says: withdraw requires the caller to be the owner key, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: weth-to-caller
  bytecode: '0x0494f4d4811f76654d45b68dd85d1c85e0126f84'
  has: 60405163a9059cbb60e01b8152336004820152602481018290527f000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2
  says: withdraw transfers WETH to the caller, who must be the owner key
  for:
  - whose
- id: nft
  bytecode: '0x0494f4d4811f76654d45b68dd85d1c85e0126f84'
  has: 336001600160a01b037f0000000000000000000000004abd798bae2c6be9cb2b022677df879c057925d116146103d057
  says: transferNFT requires the caller to be the owner key, with no signature
  for:
  - evidence-2
- id: execute
  bytecode: '0x0494f4d4811f76654d45b68dd85d1c85e0126f84'
  has: 5b6060336001600160a01b037f0000000000000000000000004abd798bae2c6be9cb2b022677df879c057925d1161461049c57
  says: execute requires the caller to be the owner key, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-exec
  selector: '0x0494f4d4811f76654d45b68dd85d1c85e0126f84'
  fn: execute(address,uint256,bytes)
  says: the wallet has a direct execute function
  for:
  - evidence-2
- id: sel-withdraw
  selector: '0x0494f4d4811f76654d45b68dd85d1c85e0126f84'
  fn: withdraw(uint256)
  says: the wallet has a direct withdraw function
  for:
  - evidence-2
- id: sel-nft
  selector: '0x0494f4d4811f76654d45b68dd85d1c85e0126f84'
  fn: transferNFT(address,address,uint256)
  says: the wallet has a direct NFT transfer function
  for:
  - evidence-2
- id: owner-code
  code: '0x4abd798bae2c6be9cb2b022677df879c057925d1'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner key's account holds an EIP-7702 delegation, not real code, at the block
  for:
  - what
- id: owner-live
  nonce: '0x4abd798bae2c6be9cb2b022677df879c057925d1'
  is: 554
  says: the owner account has sent 554 transactions
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0494f4d4811f76654d45b68dd85d1c85e0126f84'
  is: '1499240729743909751'
  says: the wallet holds about 1.5 WETH
  for:
  - what
- id: fill-tx
  tx: '0x7509287bcb829f081e95c43d32cf5bb7fd2e533b5cba0ca443246a2052665bef'
  to: '0x0000000000000068f116a894984e2db1123eb395'
  ok: true
  says: a Seaport transaction that succeeded
  for:
  - evidence-3
  - what
- id: fill-log
  logs: '0x0000000000000068f116a894984e2db1123eb395'
  topic: '0x9d9af8e38d66c62e2c12f0225249fd9d721c54b83f48d9352c97c6cacdcb6f31'
  topics:
  - '0x0000000000000000000000000494f4d4811f76654d45b68dd85d1c85e0126f84'
  from: 21025352
  to: 21025352
  count: 1
  says: Seaport filled an order whose offerer is this wallet in that block
  for:
  - evidence-3
  - what
- id: karrat
  bytecode: '0x0494f4d4811f76654d45b68dd85d1c85e0126f84'
  has: 633c052d1d
  says: isValidSignature first calls an outside contract with selector 0x3c052d1d
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0494f4d4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An unverified wallet: isValidSignature accepts ERC-1271 signatures (e.g. Seaport offers) only from
    one owner key fixed in its code, but execute, withdraw and transferNFT check only the caller, so the owner keeps
    every direct path: the issue is signed-shortcut-lost (PQ-19), not fixed-signer: migration notice, INFORMATIONAL,
    down from the study''s LOW. The owner holds an EIP-7702 delegation. Bytecode evidence, a candidate; the refuter
    agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the ecrecover result with constant 0x4abd...25d1 before returning 0x1626ba7e; execute/withdraw/transferNFT check only msg.sender; Seaport fill log names this offerer"
  claims: "f951922f68427f372f87e5e13d939a726f01ea98f861e71ae901c534cec13f92"
related: []
---

## What happens

This wallet holds WETH and answers ERC-1271 signature checks, such as Seaport offers, for one owner key fixed in its code. If that owner account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working, and the owner's direct calls still work.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x0494f4d4811f76654d45b68dd85d1c85e0126f84#code) recovers the signer with ECDSA and accepts only the owner key fixed in the code.
- [execute, withdraw and transferNFT](https://etherscan.io/address/0x0494f4d4811f76654d45b68dd85d1c85e0126f84#code) check only that the caller is that owner key; they take no signature.
- [A Seaport fill](https://etherscan.io/tx/0x7509287bcb829f081e95c43d32cf5bb7fd2e533b5cba0ca443246a2052665bef) took a WETH offer made by this wallet.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. isValidSignature(bytes32,bytes) first asks the contract 0x5ba16591c2b46e1395a13df1a926da87a2d3887d (selector 0x3c052d1d, named hasTheNFTClaimedTheKarratToken in a public selector list) about the low 16 bits of the hash and refuses when it answers true; otherwise it recovers the signer with ECDSA (OpenZeppelin-style, a STATICCALL to the precompile with all remaining gas) and returns 0x1626ba7e only when the recovered address equals the constant 0x4abd798bae2c6be9cb2b022677df879c057925d1. There is no setter: the key is pushed as a constant. execute(address,uint256,bytes), withdraw(uint256) (WETH transfer to the caller) and transferNFT(address,address,uint256) (safeTransferFrom from the wallet) each require msg.sender to be that same constant. The owner account holds an EIP-7702 delegation at the block and has sent 554 transactions, so it is live and still recovers under EIP-8151. If it ever takes real code, ERC-1271 answers turn invalid, so its signed Seaport offers stop filling, while the owner keeps every direct function, including execute, through which it can call any protocol itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (GAS before STATICCALL to address 1).
- Ruled out: an ERC-1271 path for an owner with code: the recovered address is compared only with the constant; no call asks the owner.
- Ruled out: a locked wallet (a fixed-signer notice): withdraw, transferNFT and execute check the caller, not a signature, so an owner with real code still moves everything.
- Ruled out: not-affected: the dossier lists 39 recoveries of the owner key by this address between blocks 21,025,352 and 21,894,529, and the wallet holds WETH at the block.
- Ruled out: a signature checked later on chain after another party acted on it: a Seaport offer is checked in the call that fills it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
