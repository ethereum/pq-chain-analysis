---
id: cryptoartnft-7553a5ce-rotate-signer-before-migrating
format: 2
title: Cryptoart NFT vouchers stop working if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The voucher signer's key only stops counting if its account takes real code, and the owner can rotate
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7553a5ced41c29fa4833ebe65ec9da6e2a9efdf0'
  name: CryptoartNFT
  project: cryptoart
  code: verified
  code_url: https://etherscan.io/address/0x153294a5deb1f5bbdb05dd39f7b84fec6fd3927b#code
  proxy_of: '0x153294a5deb1f5bbdb05dd39f7b84fec6fd3927b'
  copies: 2
  family: 065db75090c563ccacdddf715717c8cd
  upgradeable: 'yes'
  admin: '0x3870d30c3d961a544143743fa02976b891018754'
value:
  usd: 20
  whose: operator
  basis: held
activity:
  txs_90d: 54
impact: liveness
action: Replace the voucher signer with updateAuthoritySigner before that signer's account takes real code.
evidence_level: source
checks:
- id: mint-claim
  source: '0x153294a5deb1f5bbdb05dd39f7b84fec6fd3927b'
  file: src/CryptoartNFT.sol
  lines:
  - 257
  - 283
  has: _coreMint(data, tokenUriSet);
  says: mint and claim both mint through _coreMint
  for:
  - what
- id: core
  source: '0x153294a5deb1f5bbdb05dd39f7b84fec6fd3927b'
  file: src/CryptoartNFT.sol
  lines:
  - 683
  - 705
  has: _validateSignature(data, uriParams);
  says: every mint validates the voucher signature before minting
  for:
  - what
- id: recover
  source: '0x153294a5deb1f5bbdb05dd39f7b84fec6fd3927b'
  file: src/CryptoartNFT.sol
  lines:
  - 757
  - 766
  has: return signer == authoritySigner;
  says: the voucher is recovered with ECDSA and must equal the stored authority signer
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x153294a5deb1f5bbdb05dd39f7b84fec6fd3927b'
  file: dependencies/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery calls the ecrecover precompile that EIP-8151 changes
  for:
  - evidence-1
  - what
- id: unpair
  source: '0x153294a5deb1f5bbdb05dd39f7b84fec6fd3927b'
  file: src/CryptoartNFT.sol
  lines:
  - 471
  - 494
  has: _validateUnpairAuthorization(
  says: marking a token redeemable needs the signer's signature unless the caller is the trusted vault
  for:
  - notes
- id: rotate
  source: '0x153294a5deb1f5bbdb05dd39f7b84fec6fd3927b'
  file: src/CryptoartNFT.sol
  lines:
  - 630
  - 635
  has: function updateAuthoritySigner(
  says: updateAuthoritySigner, owner only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7553a5ced41c29fa4833ebe65ec9da6e2a9efdf0'
  fn: owner()(address)
  is: '0x9E216302cBa270B58B03Cc5Ceab1e9DDD6e64D3A'
  says: the owner who can replace the signer is set at the block
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: signer
  call: '0x7553a5ced41c29fa4833ebe65ec9da6e2a9efdf0'
  fn: authoritySigner()(address)
  is: '0xEce3a6bd62C82324E0221165dd8C0c1e4133FeD1'
  says: the stored voucher signer at the block
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0xece3a6bd62c82324e0221165dd8c0c1e4133fed1'
  is: delegation
  says: the voucher signer holds an EIP-7702 delegation, not real code
  for:
  - evidence-3
  - justification
  - what
- id: replay-code
  replay: '0x6f387976c1ca3fcfcb764fa94dfa45f9bb9f171a079d710f4217f2ec4ef240b5'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer the same claim reverts
  for:
  - what
- id: tx
  tx: '0x6f387976c1ca3fcfcb764fa94dfa45f9bb9f171a079d710f4217f2ec4ef240b5'
  to: '0x7553a5ced41c29fa4833ebe65ec9da6e2a9efdf0'
  ok: true
  says: a real claim to this contract succeeded at block 26,393,394
  for:
  - notes
- id: paused
  call: '0x7553a5ced41c29fa4833ebe65ec9da6e2a9efdf0'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: supply
  call: '0x7553a5ced41c29fa4833ebe65ec9da6e2a9efdf0'
  fn: totalSupply()(uint256)
  is: 1728
  says: 1,728 tokens are minted at the block
  for:
  - notes
- id: cap
  call: '0x7553a5ced41c29fa4833ebe65ec9da6e2a9efdf0'
  fn: maxSupply()(uint256)
  is: 6564
  says: the maximum supply is 6,564, so minting is open
  for:
  - notes
- id: withdraw
  source: '0x153294a5deb1f5bbdb05dd39f7b84fec6fd3927b'
  file: src/CryptoartNFT.sol
  lines:
  - 653
  - 662
  has: 'payable(msg.sender).call{value: balance}'
  says: the owner withdraws the whole ETH balance, so the ETH held is the operator's
  for:
  - whose
- id: team
  source: '0x153294a5deb1f5bbdb05dd39f7b84fec6fd3927b'
  file: src/CryptoartNFT.sol
  line: 23
  has: '@author Cryptoart Team'
  says: the verified source names the Cryptoart team
  for:
  - project
- id: impl
  storage: '0x153294a5deb1f5bbdb05dd39f7b84fec6fd3927b'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x000000000000000000000000000000000000000000000000ffffffffffffffff'
  says: the implementation's initializers are disabled
  for:
  - notes
- id: impl-signer
  call: '0x153294a5deb1f5bbdb05dd39f7b84fec6fd3927b'
  fn: authoritySigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation has no voucher signer of its own
  for:
  - notes
- id: direct
  source: '0x153294a5deb1f5bbdb05dd39f7b84fec6fd3927b'
  file: src/CryptoartNFT.sol
  lines:
  - 240
  - 245
  has: if (msg.sender != authoritySigner)
  says: the signer's other powers check the caller address, not a signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7553a5ce, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CryptoartNFT: a PQ-17 migration notice, kept. The EIP-1967 proxy 0x7553a5ce runs the logic 0x153294a5;
    mint, claim and unpair authorisations recover a voucher''s signer with ECDSA and require it to equal the stored
    authoritySigner 0xece3a6bd, and updateAuthoritySigner is owner-only with the owner 0x9E21…4D3A a live EOA (nonce
    33). The signer today is an EIP-7702 delegation (23 bytes), which EIP-8151 still recovers, so the card speaks
    only of real code; there is no ERC-1271 path. The proxy holds 0.011 ETH of operator revenue. The address''s
    activation-day break (a claim failing on its sender''s gas limit) is the separate confirmed LOW PQ-18 card cryptoartnft-7553a5ce-sender-gas-limits,
    named in ruled_out and not folded in. INFORMATIONAL, PQ-17, liveness. The refuter agreed with no objection.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the proxy runs the logic that recovers each voucher with ECDSA and requires the stored authority signer (recover, ecdsa), updateAuthoritySigner is owner-only and the owner is a live EOA, the signer is an EIP-7702 delegation today (which still recovers, so the card speaks only of real code), there is no ERC-1271 path, and the proxy is in use. The loss is only for the signer's account moving to real code, and the owner can rotate the key first, which is the PQ-17 notice; the address's gas break is its separate confirmed PQ-18 card."
  claims: "1a5fc17895b871ea0d4b43e62c09d2aa6b2821045f0819d277e49c3454c80c6e"
related: []
---

## What happens

Cryptoart NFT mints and claims a token with a voucher from its authority signer, checked with ECDSA. If the signer's account takes real code, the voucher check recovers nothing and minting and claiming fail until the owner replaces the signer.

## Evidence

- [The voucher check](https://etherscan.io/address/0x153294a5deb1f5bbdb05dd39f7b84fec6fd3927b#code) recovers each signature with ECDSA and requires the stored authority signer.
- [updateAuthoritySigner](https://etherscan.io/address/0x153294a5deb1f5bbdb05dd39f7b84fec6fd3927b#code), callable by the owner, replaces that key.
- [The voucher signer](https://etherscan.io/address/0xece3a6bd62c82324e0221165dd8c0c1e4133fed1) holds an EIP-7702 delegation at the block, which still recovers.

## Reviewer notes

### Mechanism

claim (selector 0xd56a9eb3) and mint route through _coreMint -> _validateMintAuthorization -> _validateSignature (CryptoartNFT.sol 683-755), which hashes the voucher and calls _isValidSignature (757-766): ECDSA.recover over the eth-signed hash, compared with the stored authoritySigner. OZ ECDSA calls the ecrecover builtin (ECDSA.sol 148), the precompile EIP-8151 changes. updateAuthoritySigner (630-635, onlyOwner) is the only way a live key can change the signer: initialize also writes it (194), but the proxy's initializer slot is at version 2, so initialize and initializeV2 cannot run again. The owner at the block is 0x9E21...4D3A, an EOA with nonce 33. The stored signer 0xece3...FeD1 holds an EIP-7702 delegation (0xef0100 followed by 0x63c0...e32b), so it still recovers today; the real claim 0x6f38...40b5 at block 26,393,394 recovered exactly that address from its voucher. markAsRedeemable (471-494) needs the same signature unless the caller is the trusted vault (0x6992...E654), which holds 29 of the 1,728 tokens. At the block the contract is not paused and 1,728 of 6,564 tokens are minted.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: _isValidSignature (757-766) only calls ECDSA.recover and compares; the source has no isValidSignature call or code-size branch, so a signer with real code is not asked another way.
- Ruled out: The key unset or already real code: authoritySigner() is 0xece3...FeD1, a 23-byte EIP-7702 delegation, so it recovers today; the notice is about real code only.
- Ruled out: A closed path: not paused, 1,728 of 6,564 tokens minted, 54 transactions in the 90 days to the block, and a real claim at block 26,393,394 succeeded.
- Ruled out: A direct call for the same act: mint, claim, mintWithTrade and burnAndMint all require the voucher; the signer's msg.sender powers (pinTokenURI, triggerMetadataUpdate, stories) are other acts.
- Ruled out: PQ-15: each voucher is checked in the call that uses it, not later, so no other party holds a signature this contract re-checks.
- Ruled out: A separate rated issue on this address: the same claim replayed under EIP-8151 alone reverts on its sender's gas limit; it is filed as cryptoartnft-7553a5ce-sender-gas-limits, not folded in.
- Ruled out: The unpair path: markAsRedeemable (471-494) needs the same signature unless the caller is the trusted vault, which holds 29 of the 1,728 tokens.
- Ruled out: A copy in use: the only other address on this code, 0x1532...927b, is this proxy's implementation, never initialized (initializer slot 2^64-1, owner and signer zero).
- Ruled out: Whose money: 0.011 ETH is mint revenue, and withdraw() sends the whole balance to the owner, so it is the operator's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
