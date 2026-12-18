---
id: contract-f4ae64c5-7702-own-key-only
format: 2
title: BatchCallAndSponsor account's funds lock if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xf4ae64c5c4fb632d0e0d77097b957941c399d26e"
  name: BatchCallAndSponsor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x775c8d470cc8d4530b8f233322480649f4fab758#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 1265
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0xf4ae64c5c4fb632d0e0d77097b957941c399d26e'
  is: delegation
  target: '0x775c8d470cc8d4530b8f233322480649f4fab758'
  says: the account's code is an EIP-7702 delegation to BatchCallAndSponsor
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xf4ae64c5c4fb632d0e0d77097b957941c399d26e'
  is: 336
  says: 'the account''s transaction nonce is 336: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf4ae64c5c4fb632d0e0d77097b957941c399d26e'
  is: '874787271958643257'
  says: the account holds 0.875 ETH
  for:
  - evidence-3
- id: name
  source: '0x775c8d470cc8d4530b8f233322480649f4fab758'
  file: eip7702/src/BatchCallAndSponsor.sol
  line: 22
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
- id: own
  source: '0x775c8d470cc8d4530b8f233322480649f4fab758'
  file: eip7702/src/BatchCallAndSponsor.sol
  lines:
  - 59
  - 60
  has: require(recovered == address(this), "Invalid signature");
  says: a signed batch runs only when ECDSA recovers the account itself
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: self
  source: '0x775c8d470cc8d4530b8f233322480649f4fab758'
  file: eip7702/src/BatchCallAndSponsor.sol
  line: 72
  has: require(msg.sender == address(this), "Invalid authority");
  says: an unsigned batch runs only when the account calls itself
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x775c8d470cc8d4530b8f233322480649f4fab758#code) runs a signed batch only when the signature recovers the account itself.
- The [logic](https://etherscan.io/address/0x775c8d470cc8d4530b8f233322480649f4fab758#code) runs an unsigned batch only on the account's own call, and stores no other key, owner or module.
- The [account](https://etherscan.io/address/0xf4ae64c5c4fb632d0e0d77097b957941c399d26e) delegates to this logic, has nonce 336 and holds 0.875 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x775c8d470cc8d4530b8f233322480649f4fab758 (verified on Sourcify/Blockscout/Routescan, not on Etherscan). execute(calls, signature) (selector 0x6171d1c9, lines 48-63) hashes the batch with the stored nonce, recovers the signer with ECDSA and requires it to equal address(this) (lines 59-60). execute(calls) (0x3f707e6b, lines 71-74) runs a batch only when msg.sender is the account itself. The only state is the batch nonce; there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x775c8d470cc8d4530b8f233322480649f4fab758)
- the delegate 0x775c8d470cc8d4530b8f233322480649f4fab758 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xf4ae64c5c4fb632d0e0d77097b957941c399d26e: not verified
- Sourcify/Blockscout/Routescan for 0x775c8d470cc8d4530b8f233322480649f4fab758: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.87 ETH + 4 priced tokens = $1,265
- Source read (eip7702/src/BatchCallAndSponsor.sol): every signed path compares the recovered address with address(this) (lines 59-60); the unsigned path requires msg.sender == address(this) (line 72); the only storage is the nonce.
- Ruled out: another key, owner or module: the contract has no state beside the nonce and no ERC-1271 function.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas to the precompile.
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18; the classification record calls it an unverified variant, byte-identical up to metadata with 0x73e16eff.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The delegate's source is verified on Sourcify/Blockscout/Routescan but not on Etherscan, which the Evidence links; is the Etherscan link the right one for readers?
