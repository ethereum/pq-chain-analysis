---
id: automintererc20-c00c7337-rotate-signer-before-migrating
format: 2
title: AMR airdrop signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop only if the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc00c733702248aebdb357340dddda5c47500a35a'
  name: AutoMinterERC20
  label: 'AutoMinter: AMR Token'
  code: verified
  code_url: https://etherscan.io/address/0xed795b78a4481c4db0d865641ae35912b3fb23c8#code
  proxy_of: '0xed795b78a4481c4db0d865641ae35912b3fb23c8'
  copies: 2
  family: c5251f398359f5b9ef8de57c571d52c9
  upgradeable: 'yes'
  admin: '0x334a22a4151881bb2be2cf78839a545dd08abe72'
value:
  usd: 7626
  whose: operator
  basis: held
activity:
  txs_90d: 47
impact: liveness
action: Set a new airdrop signer with updateSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xed795b78a4481c4db0d865641ae35912b3fb23c8'
  file: contracts/AutoMinterERC20.sol
  line: 95
  has: address signer = ECDSA.recover(
  says: claim recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xed795b78a4481c4db0d865641ae35912b3fb23c8'
  file: contracts/AutoMinterERC20.sol
  line: 100
  has: require(signer == owner() || signer == airdropSignerAddress
  says: the recovered address must be the owner or the stored airdrop signer
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xed795b78a4481c4db0d865641ae35912b3fb23c8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xed795b78a4481c4db0d865641ae35912b3fb23c8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xed795b78a4481c4db0d865641ae35912b3fb23c8'
  file: contracts/AutoMinterERC20.sol
  lines:
  - 168
  - 171
  has: function updateSigner(address signer) onlyOwner() public
  says: updateSigner lets the owner replace the airdrop signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xc00c733702248aebdb357340dddda5c47500a35a'
  fn: owner()(address)
  is: '0xe28564784a0f57554d8beec807e8609b40a97241'
  says: the owner at the block is 0xe285…7241
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xe28564784a0f57554d8beec807e8609b40a97241'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is a key-controlled account with an EIP-7702 delegation, which still recovers and can call the
    setter
  for:
  - action
  - justification
- id: signer-slot
  storage: '0xc00c733702248aebdb357340dddda5c47500a35a'
  slot: 152
  is: '0xe7a6f213594399888e99e15686a8b895433cbab0'
  says: airdropSignerAddress holds 0xe7a6…cab0
  for:
  - evidence-3
- id: signer-code
  code: '0xe7a6f213594399888e99e15686a8b895433cbab0'
  is: empty
  says: 'the airdrop signer''s account has no code: an ECDSA key controls it'
  for:
  - evidence-3
- id: withdraw
  source: '0xed795b78a4481c4db0d865641ae35912b3fb23c8'
  file: contracts/AutoMinterERC20.sol
  lines:
  - 157
  - 161
  has: payable(owner()).transfer(balance);
  says: the ETH the contract holds is mint revenue that only the owner withdraws
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c00c7337, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17). The token''s claim accepts only an ECDSA signature
    from the owner or the stored airdrop signer, with no ERC-1271 path; the owner can replace the signer with updateSigner,
    and can already void unused claim signatures that way, so it is not PQ-15. The cap is 20M and nothing counts
    against it, so the path is open. The author''s note on transferFunds paying the owner by a 2,300-gas transfer
    is not an EIP-8151 effect on a signature and is not filed. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers with ECDSA (AutoMinterERC20.sol:95) and accepts only owner or airdropSignerAddress (line 100); owner-only updateSigner (168-171) replaces it; signer slot and code read."
  claims: "37e50af54841820abbc8cc56521d371e2806eed00a0b252481d1ad57c2d27275"
related: []
---

## What happens

The AMR token mints an airdrop claim only with an ECDSA signature of its stored airdrop signer or its owner. If that signer's account takes real code, claims are refused; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [claim](https://etherscan.io/address/0xed795b78a4481c4db0d865641ae35912b3fb23c8#code) recovers the signature with ECDSA and accepts only the owner or the stored airdrop signer.
- [updateSigner](https://etherscan.io/address/0xed795b78a4481c4db0d865641ae35912b3fb23c8#code) lets the owner replace the airdrop signer.
- The airdrop signer at the block is [0xe7a6…cab0](https://etherscan.io/address/0xe7a6f213594399888e99e15686a8b895433cbab0), an account without code.

## Reviewer notes

### Mechanism

The proxy runs AutoMinterERC20. claim(amount, signature, to) (lines 86-108) recovers the signer of the Ethereum-signed hash of (amount, to) with OpenZeppelin ECDSA.recover (line 95) and requires it to equal owner() or airdropSignerAddress (line 100), then mints amount to `to`. Neither ERC-1271 selector is in the code, so an account with real code is never asked. airdropSignerAddress (storage slot 152, after Ownable's _owner at slot 101, which matches owner()) holds 0xe7a6f213594399888e99e15686a8b895433cbab0, an account without code and nonce 0. updateSigner (lines 168-171, onlyOwner) replaces it; the owner 0xe28564784a0f57554d8beec807e8609b40a97241 has sent 575 transactions and holds an EIP-7702 delegation, which still recovers under EIP-8151 and can call the setter. Guards on claim: the cap compares airdropLimit with quantityClaimed, which claim never increments (slot 153 is zero), and a per-recipient flag; neither shuts the path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: path closed: the airdrop cap counter quantityClaimed is zero at the block (claim never increments it), so the cap does not shut claim; nothing pauses it.
- Ruled out: key unset or already a contract: the stored signer is a non-zero address without code; the owner holds an EIP-7702 delegation, which still recovers.
- Ruled out: breaks by itself: claim forwards all gas to the recovery through ECDSA.recover; the dossier lists no replay and no fixed gas amount.
- Ruled out: a separate point for the reader, not this card: transferFunds (line 161) pays the contract's ETH to the owner with a 2,300-gas transfer; the owner also owns the ProxyAdmin 0x334a22a4151881bb2be2cf78839a545dd08abe72 and can upgrade.
- Ruled out: dormancy not settled: the public table shows 3,450 recoveries of the stored signer up to block 20,453,390, and the three latest transactions traced recovered nothing; claims between blocks 24,700,000 and 26,339,000 are not covered.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
