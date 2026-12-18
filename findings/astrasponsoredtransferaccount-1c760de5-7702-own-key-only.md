---
id: astrasponsoredtransferaccount-1c760de5-7702-own-key-only
format: 2
title: Sponsored token transfers in this account logic need the account's own key
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an account takes this logic as real code; its holder can keep the EIP-7702 delegation.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c760de50c09686232c71e1dfc5ce8557608b53b'
  name: AstraSponsoredTransferAccount
  code: verified
  code_url: https://etherscan.io/address/0x1c760de50c09686232c71e1dfc5ce8557608b53b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to keep the EIP-7702 delegation to this logic instead of giving the account real code.
evidence_level: source
checks:
- id: name
  source: '0x1c760de50c09686232c71e1dfc5ce8557608b53b'
  file: src/AstraSponsoredTransferAccount.sol
  line: 4
  has: contract AstraSponsoredTransferAccount {
  says: the verified source names the contract AstraSponsoredTransferAccount
  for:
  - notes
- id: self
  source: '0x1c760de50c09686232c71e1dfc5ce8557608b53b'
  file: src/AstraSponsoredTransferAccount.sol
  line: 70
  has: if (op.account != address(this)) revert NotThisAccount();
  says: the signed transfer must name the account running the code
  for:
  - evidence-1
  - what
- id: rec
  source: '0x1c760de50c09686232c71e1dfc5ce8557608b53b'
  file: src/AstraSponsoredTransferAccount.sol
  line: 198
  has: address recovered = ecrecover(digest, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
- id: cmp
  source: '0x1c760de50c09686232c71e1dfc5ce8557608b53b'
  file: src/AstraSponsoredTransferAccount.sol
  line: 82
  has: if (_recover(_digest(op), signature) != address(this)) revert InvalidSignature();
  says: the recovered signer must equal the account running the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x1c760de50c09686232c71e1dfc5ce8557608b53b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature
  for:
  - notes
- id: own
  call: '0xfc888bd3c689851e38b641ddb895415eb9f7f7d5'
  data: '0xd18d3f05000000000000000000000000fc888bd3c689851e38b641ddb895415eb9f7f7d5000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000041363ce5d7017543c04254a902adf6ec1942266f61f8c6d220045062c89c9af66338af218cfe3b70ce8365d3eef55ff06fc38dc2e1010e3304c392a20b927aadd81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0xfc888bd3c689851e38b641ddb895415eb9f7f7d5':
      code: '0xef01001c760de50c09686232c71e1dfc5ce8557608b53b'
  is: 0x
  says: with the delegation code, a transfer signed by the account's own key runs
  for:
  - evidence-2
  - what
- id: other
  call: '0xfc888bd3c689851e38b641ddb895415eb9f7f7d5'
  data: '0xd18d3f05000000000000000000000000fc888bd3c689851e38b641ddb895415eb9f7f7d5000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000004133c037b9500cc9c825eb6138800cd6365dad6d76490e1d67fade77e6f69ad0bc57be315986ba4c1c7d520ee20605927a143359a9de280e0309459223379977011c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0xfc888bd3c689851e38b641ddb895415eb9f7f7d5':
      code: '0xef01001c760de50c09686232c71e1dfc5ce8557608b53b'
  reverts_with: '0x8baa579f'
  says: the same transfer signed by another key reverts InvalidSignature
  for:
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1c760de50c09686232c71e1dfc5ce8557608b53b'
  is: '0'
  says: this address holds no ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-1c760de5, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-165, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AstraSponsoredTransferAccount EIP-7702 logic: sponsoredTransfer moves tokens only when op.account
    (line 70) and the recovered signer (line 82) are the account running the code; no ERC-1271, no stored key. INFORMATIONAL
    PQ-20 migration notice on the logic, impact liveness, candidate with delegating accounts open. Correction: I
    dropped a sentence about what the signature would do as real code, as no check built one. Refuter agreed.'
- who: "reader-165"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sponsoredTransfer accepts only a signature recovering to address(this) (src/AstraSponsoredTransferAccount.sol:70,82,198), no 1271; own/other delegated calls pass/revert"
  claims: "d64e4c8f1cdb6e8741e2286d5acc94fa234315e09fa144cfaa16b7777dbd2507"
related: []
---

## What happens

An account given this code by an EIP-7702 delegation sends its tokens by a signed sponsored transfer only when the signature recovers to the account itself; another key reverts.

## Evidence

- [sponsoredTransfer](https://etherscan.io/address/0x1c760de50c09686232c71e1dfc5ce8557608b53b#code) recovers the signer with ECDSA and reverts unless it is the account running the code.
- On a test account delegated to [this code](https://etherscan.io/address/0x1c760de50c09686232c71e1dfc5ce8557608b53b#code), a transfer signed by the account's key runs and the same one signed by another key reverts.

## Reviewer notes

### Mechanism

sponsoredTransfer (lines 64-108) requires op.account to be address(this) (line 70), then recovers the EIP-712 digest with the ecrecover precompile (lines 183-201, 65-byte signatures, low s) and reverts InvalidSignature unless the result is address(this) (line 82). It then checks the nonce and moves op.token to the recipient and the fee recipient. The code has no stored key and no isValidSignature; supportsInterface names ERC-165, ERC-721 and ERC-1155 receivers only. Calls own and other run the entry on a throwaway account given a delegation to this address: signed by that account's key it returns, signed by another key it reverts InvalidSignature. This address itself holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second-key path: the runtime code has no isValidSignature selector and the source has no stored signer.
- Ruled out: breaks-by-itself: the recovery calls the precompile with all gas (Solidity ecrecover), and a delegated account still recovers under EIP-8151.
- Ruled out: a fault usable today: the digest binds the chain id, the account address and a nonce.

### Questions

- Which accounts delegate to this logic at the block is not established; the study's tables list none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
