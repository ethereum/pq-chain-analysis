---
id: dominisaurum-3116f6a6-signed-shortcut-lost
format: 2
title: Dominis Aurum permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops, and only for a holder that takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0'
  name: DominisAurum
  code: verified
  code_url: https://etherscan.io/address/0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly, not permit, once their account takes real code.
evidence_level: source
checks:
- id: name
  call: '0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0'
  fn: name()(string)
  is: Dominis Aurum
  says: the token's name at the block
  for:
  - what
- id: permit-recover
  source: '0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0'
  file: DominisAurum.sol
  line: 123
  has: address signer = digest.recover(v, r, s);
  says: permit recovers the signer of the permit digest
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0'
  file: DominisAurum.sol
  line: 124
  has: require(signer == owner, "BAD_SIG");
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0'
  file: DominisAurum.sol
  line: 125
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
- id: ecrecover
  source: '0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0'
  file: DominisAurum.sol
  line: 23
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: ecrecover-zero
  source: '0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0'
  file: DominisAurum.sol
  line: 24
  has: 'require(signer != address(0), "ECDSA: invalid sig");'
  says: a recovery that gives no address back reverts
  for:
  - what
- id: approve-direct
  source: '0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0'
  file: DominisAurum.sol
  lines:
  - 89
  - 91
  has: _approve(msg.sender, sp, amt); return true;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no final ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  selector: '0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code holds no legacy isValidSignature selector either
  for:
  - what
- id: supply
  call: '0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - what
- id: mint-body
  source: '0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0'
  file: DominisAurum.sol
  lines:
  - 158
  - 161
  has: function mint(address to, uint256 amt) external onlyRole(MINTER_ROLE) {
  says: mint needs MINTER_ROLE and an unpaused mint
  for:
  - what
- id: minter
  call: '0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xfab87459846cf6840c1ea20fc087ac15af097cc9'
  is: true
  says: the Safe holds MINTER_ROLE at the block
  for:
  - what
- id: not-paused
  call: '0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0'
  fn: mintPaused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - what
- id: safe-contract
  call: '0xfab87459846cf6840c1ea20fc087ac15af097cc9'
  fn: getThreshold()(uint256)
  is: 1
  says: the minter is a live Safe with a threshold of one at the block
  for:
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0'
  is: 0
  says: the token address holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3116f6a61, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Dominis Aurum: permit is ecrecover only (nonzero, equal to owner), no ERC-1271; approve stays open:
    PQ-19 INFORMATIONAL notice. Supply 0 at the block, but a 1-of-1 Safe holds MINTER_ROLE and minting is not paused.
    Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ecrecover signer == owner (DominisAurum.sol:23,123-124), approve is direct (89-91); card states supply 0 and the minter Safe can mint, mintPaused false"
  claims: "ded6465e6a3ee9bff2f51437425eab4d74723998da2dde61f81d0f773ddc4731"
related: []
---

## What happens

The Dominis Aurum token lets a holder approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working. No tokens exist yet; its minter Safe can still mint, as minting is not paused.

## Evidence

- [permit](https://etherscan.io/address/0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0#code) recovers the signer with ecrecover and requires it to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0x3116f6a6f1d91d2b269be48a28c8f2f24258f9d0#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (DominisAurum.sol, lines 115-126) has no modifier: it checks the deadline, takes the owner's nonce, builds the EIP-712 digest and recovers the signer through the in-file ECDSA library (line 123), which calls ecrecover (line 23) and reverts on a zero result (line 24). It requires the signer to equal the owner (line 124) before setting the allowance (line 125). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (lines 89-91) sets the caller's own allowance with no signature. At the block totalSupply() is 0, so no holder exists yet; mint (lines 158-161) needs MINTER_ROLE and mintPaused false, and the Safe 0xfab87459 holds MINTER_ROLE and mintPaused() is false at the block. The contract has no proxy and no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit has none (lines 115-126), and the runtime code holds neither isValidSignature selector (checks no-1271, no-1271-legacy).
- Ruled out: a closed path: permit has no modifier, and the minter Safe (a 1.4.1 Safe at the block) holds MINTER_ROLE with minting unpaused, so tokens and holders can appear.
- Ruled out: a rated issue beside the notice: the recovery is Solidity's ecrecover builtin with all gas forwarded, no replay is listed for this code, and a permit only sets an allowance the holder can replace with approve.
- Ruled out: an implementation or retired copy: the address is not a proxy target in the study's runs table (0 proxies, 0 copies), and no other function recovers a signature.
- Ruled out: holdings: the address holds 0 ETH at the block (check eth-zero); the token has no supply, so no holder's funds are at stake today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
