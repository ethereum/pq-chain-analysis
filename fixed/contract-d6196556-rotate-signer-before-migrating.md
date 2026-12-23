---
id: contract-d6196556-rotate-signer-before-migrating
format: 2
title: 'Dormant NFT crowdfunding: replace its verifier before it takes real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the verifier key moves to real code; the treasury manager can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd619655607186c4140eb32ac7ca322ecacb2663e'
  code: bytecode
  code_url: https://etherscan.io/address/0xd619655607186c4140eb32ac7ca322ecacb2663e#code
  copies: 3
  family: 9313d4380707d97be421f2fde94d650f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new verifier with setVerifierAddress before the current verifier's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xd619655607186c4140eb32ac7ca322ecacb2663e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) by staticcall with all remaining gas
  for:
  - evidence-1
  - what
- id: verify
  bytecode: '0xd619655607186c4140eb32ac7ca322ecacb2663e'
  has: 5b6002546001600160a01b039081169116146113535760405162461bcd60e51b815260206004820152600b60248201526a696e76616c696420736967
  says: the recovered address is compared with the verifier in storage slot 2, and the call reverts with 'invalid
    sig' when they differ
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: prefix
  bytecode: '0xd619655607186c4140eb32ac7ca322ecacb2663e'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signed hash carries the Ethereum signed-message prefix
  for:
  - what
- id: lot-owner
  bytecode: '0xd619655607186c4140eb32ac7ca322ecacb2663e'
  has: 54919250506001600160a01b03848116911614
  says: batchMint compares each lot's stored owner with the caller
  for:
  - what
- id: mint-call
  bytecode: '0xd619655607186c4140eb32ac7ca322ecacb2663e'
  has: 600154604051634684d7e960e01b81526001600160a01b0390911690634684d7e9
  says: after the signature checks it calls batchMint(address,uint256[]) on the NFT contract stored in slot 1
  for:
  - what
- id: batchmint-sel
  selector: '0xd619655607186c4140eb32ac7ca322ecacb2663e'
  fn: batchMint(uint256[],uint256[],bytes[])
  says: the contract exposes batchMint
  for:
  - notes
- id: signer
  call: '0xd619655607186c4140eb32ac7ca322ecacb2663e'
  fn: getVerifierAddress()(address)
  is: '0x09b9cbc0bf3c2f08fbd1879dafdda9005e604d94'
  says: the stored verifier at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x09b9cbc0bf3c2f08fbd1879dafdda9005e604d94'
  is: empty
  says: the verifier's account has no code today, so its signatures count
  for:
  - notes
- id: setter
  bytecode: '0xd619655607186c4140eb32ac7ca322ecacb2663e'
  has: 5b336001600160a01b037f00000000000000000000000073b84ae7f970a77c3ee6c4c61cdf50bde277d9dd1614610c105760405162461bcd60e51b815260206004820152601e60248201527f63616c6c6572206973206e6f74207472656173757279206d616e6167657200006044820152606401610660565b6001600160a01b038116610c5e5760405162461bcd60e51b81526020600482015260156024820152747a65726f207665726966696572206164647265737360581b6044820152606401610660565b600280546001600160a01b038381166001600160a01b031983168117909355
  says: setVerifierAddress lets only the treasury manager 0x73b8..d9dd write a new nonzero verifier into slot 2
  for:
  - action
  - justification
- id: setter-sel
  selector: '0xd619655607186c4140eb32ac7ca322ecacb2663e'
  fn: setVerifierAddress(address)
  says: the contract exposes setVerifierAddress
  for:
  - notes
- id: tm
  call: '0xd619655607186c4140eb32ac7ca322ecacb2663e'
  fn: getTreasuryManagerAddress()(address)
  is: '0x73b84ae7f970a77c3ee6c4c61cdf50bde277d9dd'
  says: the treasury manager that may replace the verifier
  for:
  - action
  - justification
- id: tm-code
  code: '0x73b84ae7f970a77c3ee6c4c61cdf50bde277d9dd'
  is: empty
  says: the treasury manager is an account without code
  for:
  - action
  - justification
- id: tm-nonce
  nonce: '0x73b84ae7f970a77c3ee6c4c61cdf50bde277d9dd'
  min: 48
  says: the treasury manager has sent transactions, so the key is in use
  for:
  - action
  - justification
- id: nft-max
  call: '0x32fdeee719fa4e1c682cb508ca66c059367244e7'
  fn: getMaxTotalSupply()(uint256)
  is: '5'
  says: the NFT contract caps supply at five
  for:
  - evidence-2
  - what
- id: nft-supply
  call: '0x32fdeee719fa4e1c682cb508ca66c059367244e7'
  fn: totalSupply()(uint256)
  is: '5'
  says: five NFTs are minted
  for:
  - evidence-2
  - what
- id: nft-exceed
  call: '0x32fdeee719fa4e1c682cb508ca66c059367244e7'
  fn: batchMint(address,uint256[])()
  args:
  - '0xcf1505de12c764e5d91cf4dce85320f2f49027da'
  - - 6
  from: '0xd619655607186c4140eb32ac7ca322ecacb2663e'
  reverts_with: exceed max
  says: a mint by this contract of a token id above five reverts
  for:
  - evidence-2
  - what
- id: nft-minted
  call: '0x32fdeee719fa4e1c682cb508ca66c059367244e7'
  fn: batchMint(address,uint256[])()
  args:
  - '0xcf1505de12c764e5d91cf4dce85320f2f49027da'
  - - 5
  from: '0xd619655607186c4140eb32ac7ca322ecacb2663e'
  reverts_with: token already minted
  says: a mint by this contract of an existing token id reverts
  for:
  - evidence-2
  - what
- id: nft-setter
  bytecode: '0xd619655607186c4140eb32ac7ca322ecacb2663e'
  has: 5b336001600160a01b037f000000000000000000000000439f8f79d56d0e00f28063657fd2a7809fab30a2161461167c5760405162461bcd60e51b815260040161066090611c7b565b600180546001600160a01b0319166001600160a01b0392909216919091179055
  says: only the crowdfunding core 0x439f..30a2 can write a new NFT address into slot 1
  for:
  - notes
- id: core-impl
  storage: '0x439f8f79d56d0e00f28063657fd2a7809fab30a2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004b35cf3eb2af7de52ca6ad85a88f32c30d21c49e'
  says: the crowdfunding core is an EIP-1967 proxy
  for:
  - notes
- id: core-admin
  storage: '0x439f8f79d56d0e00f28063657fd2a7809fab30a2'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000a73aae74ceba9ea1efed1dc1373bc7293af827be'
  says: the core's upgrade admin contract
  for:
  - notes
- id: core-admin-owner
  call: '0xa73aae74ceba9ea1efed1dc1373bc7293af827be'
  fn: owner()(address)
  is: '0x73b84ae7f970a77c3ee6c4c61cdf50bde277d9dd'
  says: the treasury manager owns the core's upgrade admin, so it can upgrade the core
  for:
  - notes
- id: mint-tx
  tx: '0xd717848acdf9bf257f479217ff1eaa51ca7c527873389c482566d1345a1be28a'
  to: '0xd619655607186c4140eb32ac7ca322ecacb2663e'
  ok: true
  says: a batchMint call to this contract succeeded in October 2022
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d6196556, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified minter: batchMint accepts only the verifier stored in slot 2 (no code); the treasury
    manager, a live EOA, can replace it with setVerifierAddress: migration notice, INFORMATIONAL (PQ-17), down from
    the study''s LOW. Minting is dormant (all 5 NFTs exist) but the core proxy can point it at a new NFT contract,
    so not closed. Bytecode evidence, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode shows ecrecover vs verifier in slot 2 ('invalid sig') and treasury-manager-only setter; NFT at slot 1 (0x32fd..) is at its cap of 5 and refuses ids 5 and 6"
  claims: "cbd9325febdd31e86302e3c74e4a05509a66fdb91e66b0d24a6ddbb2c7fb622a"
related: []
---

## What happens

This crowdfunding contract mints NFTs to lot owners who show a signature from one stored verifier key. Minting is dormant: all five NFTs exist and the NFT contract refuses more. If the verifier's account takes real code, minting refuses it; an EIP-7702 delegation keeps working.

## Evidence

- [batchMint](https://etherscan.io/address/0xd619655607186c4140eb32ac7ca322ecacb2663e#code) recovers each signature with ecrecover and reverts with "invalid sig" unless it is the stored verifier's.
- [The NFT contract](https://etherscan.io/address/0x32fdeee719fa4e1c682cb508ca66c059367244e7#readContract) has minted its maximum of five tokens and reverts any further mint.
- [A lot owner minted](https://etherscan.io/tx/0xd717848acdf9bf257f479217ff1eaa51ca7c527873389c482566d1345a1be28a) through batchMint in October 2022 with a verifier signature.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. batchMint(uint256[],uint256[],bytes[]) requires the draw done (slot 4 nonzero), checks for each lot that the caller owns it (mapping at slot 8), hashes the token id, the NFT address (slot 1) and the caller, applies the Ethereum signed-message prefix, recovers with the ecrecover precompile (all gas forwarded) and reverts with 'invalid sig' unless the result equals the verifier in slot 2. It then calls batchMint(address,uint256[]) on the NFT contract in slot 1, which caps supply at five. setVerifierAddress(address) (selector 0x17e95526) writes slot 2 and is callable only by the immutable treasury manager 0x73b8..d9dd, an account without code (nonce 48). Selector 0xf3cf25d0 writes slot 1 (the NFT address) and is callable only by the immutable crowdfunding core 0x439f..30a2, an EIP-1967 proxy whose admin contract and core are both owned by the same treasury manager. All five NFT ids exist; minting id 6 or above reverts 'exceed max' and ids 1 to 5 'token already minted', so batchMint cannot succeed today. An upgrade of the core that points this contract at a new NFT contract would reopen it, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a verifier with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile forwards all remaining gas (GAS before STATICCALL), so nothing breaks at activation with nobody migrating.
- Ruled out: a closed path: the NFT cap blocks minting today, but the crowdfunding core, upgradeable by the treasury manager, can repoint the NFT address through 0xf3cf25d0, so a live key could reopen minting.
- Ruled out: an unset or code-holding verifier: slot 2 holds 0x09b9..4d94, an account without code (nonce 3) that the five recorded recoveries in October 2022 returned.
- Ruled out: other signature paths: claim, refund, withdrawFund and emergencyWithdraw check the caller or fixed addresses, not a signature.
- Ruled out: copies: the dossier lists two other addresses with this code but names none; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
