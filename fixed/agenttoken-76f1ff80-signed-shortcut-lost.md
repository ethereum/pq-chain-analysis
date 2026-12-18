---
id: agenttoken-76f1ff80-signed-shortcut-lost
format: 2
title: AgentToken permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only ECDSA; a holder that moves to real code keeps approve, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76f1ff807f5e75b84013c04d7f15e32c43690000'
  name: AgentToken
  code: verified
  code_url: https://etherscan.io/address/0x76f1ff807f5e75b84013c04d7f15e32c43690000#code
  copies: 2
  family: 778de622ee9a66d9560a089afec197d0
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 156
impact: liveness
action: Tell holders that move their accounts to real code to approve spenders with a direct approve call, not a
  permit signature.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x76f1ff807f5e75b84013c04d7f15e32c43690000'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x76f1ff807f5e75b84013c04d7f15e32c43690000'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance on the holder's own tokens
  for:
  - what
  - whose
- id: approve
  source: '0x76f1ff807f5e75b84013c04d7f15e32c43690000'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sell-checker
  source: '0x76f1ff807f5e75b84013c04d7f15e32c43690000'
  file: src/AgentToken.sol
  lines:
  - 141
  - 143
  has: SignatureChecker.isValidSignatureNow(
  says: the signed sale checks the seller through SignatureChecker
  for:
  - what
- id: sigchecker-code-first
  source: '0x76f1ff807f5e75b84013c04d7f15e32c43690000'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 33
  - 37
  has: return isValidERC1271SignatureNow(signer, hash, signature);
  says: SignatureChecker uses ECDSA only for signers without code and asks a signer with code through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-76f1ff80, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AgentToken, Ripples Ethereum Rehearsal RREH (verified, no owner or proxy): permit accepts only
    ECDSA, no ERC-1271; direct approve and transfer stay open. The signed sale (transferWithSellAuthorization) uses
    OpenZeppelin 5.4 SignatureChecker (code first), so it is not affected. PQ-19, INFORMATIONAL (re-rated from LOW),
    confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit uses ECDSA.recover only (ERC20Permit.sol 59-61), approve gives the same allowance directly (ERC20.sol 120-123), sales use SignatureChecker with ERC-1271 (AgentToken.sol 141-143)"
  claims: "0ea0643d2ccf76501b2c08badc253240266cae19f4e77f6a8f5db1455e6bfdd0"
related: []
---

## What happens

This token lets a holder approve a spender with a signed permit, checked with ECDSA only. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The same holder can still call approve directly, and signed sales check such accounts through ERC-1271.

## Evidence

- [permit](https://etherscan.io/address/0x76f1ff807f5e75b84013c04d7f15e32c43690000#code) recovers the signer with ECDSA and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0x76f1ff807f5e75b84013c04d7f15e32c43690000#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin 5.4 ERC20Permit, lines 42-64) hashes the EIP-712 permit, recovers the signer with ECDSA.recover and reverts with ERC2612InvalidSigner unless it equals owner, then calls _approve(owner, spender, value). There is no ERC-1271 branch, so under EIP-8151 a holder whose account has real code gets no recovery and its permits revert. approve (ERC20.sol lines 120-124) gives the same allowance from the holder's own call. transferWithSellAuthorization (AgentToken.sol lines 116-147) uses SignatureChecker.isValidSignatureNow, which in 5.4 checks the signer's code first and asks an account with code through ERC-1271 (SignatureChecker.sol lines 32-39), so that path is not affected. The token has no owner, no proxy and no setter.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271 on permit: ERC20Permit.permit has no ERC-1271 branch (lines 59-62).
- Ruled out: sell authorization: SignatureChecker 5.4 checks the signer's code first and uses ERC-1271 for accounts with code (lines 33-37), so the signed sale keeps working for them.
- Ruled out: breaks by itself: no fixed gas to the precompile; permit and SignatureChecker call ecrecover through Solidity with all gas.
- Ruled out: unused implementation: the address is not a proxy target; it answers name() and totalSupply() and had 156 calls in the 90 days to the block (dossier lead).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
