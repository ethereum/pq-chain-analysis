---
id: contract-45ecd90d-rotate-signer-before-migrating
format: 2
title: Airdrop claims stop if its signer's account moves to real code unrotated
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45ecd90d6181b1e2d8bd874906b7df61d76b86aa'
  code: bytecode
  code_url: https://etherscan.io/address/0x45ecd90d6181b1e2d8bd874906b7df61d76b86aa#code
  proxy_of: '0x4875c8b4413628aa972813a7766f88c9a0544115'
  copies: 2
  family: a5bd3b1df27fcae7202656d35b2b7ea6
  upgradeable: 'yes'
  admin: '0x21887ebd52d793b7d1c43a282865bf290e48fbba'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x4875c8b4413628aa972813a7766f88c9a0544115'
  has: 6000549091506001600160a01b038083169116146105065760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e6174757265
  says: the claim path compares the recovered address with storage slot 0 and reverts with Invalid signature on
    a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  bytecode: '0x4875c8b4413628aa972813a7766f88c9a0544115'
  has: 5b61072f610f1c565b600080546001600160a01b0319166001600160a01b039290921691909117905556
  says: setSigner runs the owner check and writes the new key into slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0x45ecd90d6181b1e2d8bd874906b7df61d76b86aa'
  slot: 0
  is: '0xdf3e18d64bc6a983f673ab319ccae4f1a57c7097'
  says: the stored signer is 0xdf3e…7097
  for:
  - what
- id: signer-code
  code: '0xdf3e18d64bc6a983f673ab319ccae4f1a57c7097'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: the signer is an account with an EIP-7702 delegation, not real code
  for:
  - what
- id: claim-bad
  call: '0x45ecd90d6181b1e2d8bd874906b7df61d76b86aa'
  data: '0x2ada8a32000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041fd04474c313c0843a8944a2043841ce72648dde30c2ca4c81df5507c7f627e8a7afac4b65fb369fc4b74146d1d7d59f54c4df7b8f32e0562fbd61d61598b78991c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Invalid signature
  says: a claim signed by another key is refused with Invalid signature
  for:
  - evidence-1
  - what
- id: domain
  call: '0x45ecd90d6181b1e2d8bd874906b7df61d76b86aa'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - ThundercoreAirdrop
  - '1'
  - 1
  - '0x45ecd90d6181b1e2d8bd874906b7df61d76b86aa'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the signed claims use the EIP-712 domain ThundercoreAirdrop, an airdrop
  for:
  - what
- id: rotate-owner
  call: '0x45ecd90d6181b1e2d8bd874906b7df61d76b86aa'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x21887ebd52d793b7d1c43a282865bf290e48fbba'
  is: 0x
  says: setSigner succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0x45ecd90d6181b1e2d8bd874906b7df61d76b86aa'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: setSigner from another account reverts with OwnableUnauthorizedAccount
  for:
  - evidence-2
- id: owner
  call: '0x45ecd90d6181b1e2d8bd874906b7df61d76b86aa'
  fn: owner()(address)
  is: '0x21887ebd52d793b7d1c43a282865bf290e48fbba'
  says: the owner is 0x2188…fbba
  for:
  - evidence-2
- id: owner-code
  code: '0x21887ebd52d793b7d1c43a282865bf290e48fbba'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x21887ebd52d793b7d1c43a282865bf290e48fbba'
  min: 31
  says: the owner key has sent transactions, so it is live
  for:
  - evidence-2
- id: withdraw-owner
  call: '0x45ecd90d6181b1e2d8bd874906b7df61d76b86aa'
  data: '0x5affbd97000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  from: '0x21887ebd52d793b7d1c43a282865bf290e48fbba'
  is: 0x
  says: the owner can withdraw the WETH the contract holds
  for:
  - whose
- id: withdraw-other
  call: '0x45ecd90d6181b1e2d8bd874906b7df61d76b86aa'
  data: '0x5affbd97000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: nobody but the owner can withdraw the tokens
  for:
  - whose
- id: slot2
  storage: '0x45ecd90d6181b1e2d8bd874906b7df61d76b86aa'
  slot: 2
  is: 0
  says: the key the second claim function compares with is zero
  for:
  - notes
- id: slot2-cmp
  bytecode: '0x4875c8b4413628aa972813a7766f88c9a0544115'
  has: 6002549091506001600160a01b03808316911614610bb157
  says: the second claim function compares the recovered address with slot 2
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-45ecd90d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The ThundercoreAirdrop proxy 0x45ecd90d (implementation 0x4875..4115,
    unverified) pays its live claim only when the recovered ECDSA signer equals the key in slot 0, which the owner
    (no code, 31 transactions) can replace with setSigner; no ERC-1271 and no fixed gas. A second claim compares
    with slot 2, which is zero and never written, so it never pays. PQ-17 migration notice, INFORMATIONAL. The signer
    has an EIP-7702 delegation, which still recovers. It holds 0.00097 WETH. Bytecode evidence only, so it stays
    a candidate. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: claim compares the recovered key with slot 0 (signer 0xdf3e\u2026, 7702-delegated) and reverts; owner-only setSigner writes slot 0 and succeeds from the live EOA owner."
  claims: "58c169e6b09775345ac6ec9e2d34fa906025fd0459de938140eb5b58f88dc88d"
related: []
---

## What happens

This airdrop pays a claim only with an ECDSA signature from one signer key stored in it. If the signer's account takes real code, every claim is refused until the owner sets a new key; an EIP-7702 delegation, which the signer has now, keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x4875c8b4413628aa972813a7766f88c9a0544115#code) compares the recovered address with the stored signer and reverts with "Invalid signature" otherwise.
- setSigner replaces the key; only the [owner](https://etherscan.io/address/0x21887ebd52d793b7d1c43a282865bf290e48fbba), an account without code, can call it.

## Reviewer notes

### Mechanism

Unverified UUPS implementation behind an ERC-1967 proxy, read from its bytecode. claim(address,uint256,uint256,bytes) (selector 0x2ada8a32) checks a claimed flag (mapping at slot 1) and the deadline, builds an EIP-712 digest (domain ThundercoreAirdrop, version 1), recovers it with OpenZeppelin ECDSA (the precompile gets all remaining gas), compares the result with slot 0 and reverts with Invalid signature on a mismatch; on a match it sets the flag and transfers the token to the caller. setSigner (0x6c19e783) passes onlyOwner (Ownable namespaced slot) and writes slot 0; initialize also writes it. A second claim(address,uint256,uint256,uint256,bytes) (0xcf503460) compares the recovered address with slot 2, which is zero at the block and which no function of this code writes, so that path rejects every signature until an upgrade. withdrawRemainingTokens and withdrawNativeTokens are onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for the signer: the only comparison after the recovery is the equality with slot 0 (bytecode at 0x4b3), no isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the recovery staticcall passes GAS, all remaining gas, so nothing breaks at activation with nobody migrating.
- Ruled out: signer already with real code: the signer holds an EIP-7702 delegation, which still recovers under the change.
- Ruled out: a rated rechecked-signature issue: claim vouchers are unpaid airdrop grants that the owner can already void without the signer migrating, by setSigner or by withdrawing the tokens.
- Ruled out: the second claim function: it checks slot 2, zero at the block with no setter, so it is not a live path here; only an upgrade by the owner could open it.
- Ruled out: the other address of this code family is not named in the dossier and was not read; this card covers this proxy only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
