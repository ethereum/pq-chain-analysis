---
id: inference-ee965f25-signed-shortcut-lost
format: 2
title: INFERENCE holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee965f2568b88bc3e85318b658b4ad1b4305ed1e'
  name: Inference
  code: verified
  code_url: https://etherscan.io/address/0x378e9efa7395a502327d4550b4564fa977d02537#code
  proxy_of: '0x378e9efa7395a502327d4550b4564fa977d02537'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x378e9efa7395a502327d4550b4564fa977d02537'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x378e9efa7395a502327d4550b4564fa977d02537'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x378e9efa7395a502327d4550b4564fa977d02537'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x378e9efa7395a502327d4550b4564fa977d02537'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x378e9efa7395a502327d4550b4564fa977d02537'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 56
  - 58
  has: if (block.timestamp > deadline) {
  says: permit's time guard is the deadline the signer picks
  for:
  - what
- id: nonce
  source: '0x378e9efa7395a502327d4550b4564fa977d02537'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 60
  has: _useNonce(owner)
  says: permit uses the owner's next nonce, which a fresh permit meets
  for:
  - what
- id: recover
  source: '0x378e9efa7395a502327d4550b4564fa977d02537'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires the holder and then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x378e9efa7395a502327d4550b4564fa977d02537'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-override
  source: '0x378e9efa7395a502327d4550b4564fa977d02537'
  file: src/Inference.sol
  lines:
  - 50
  - 57
  has: ERC20PermitUpgradeable,
  says: Inference takes permit from the OpenZeppelin extension; its source overrides neither permit nor approve
  for:
  - what
- id: symbol
  call: '0xee965f2568b88bc3e85318b658b4ad1b4305ed1e'
  fn: symbol()(string)
  is: INFERENCE
  says: the token's symbol is INFERENCE
  for:
  - what
- id: decimals
  call: '0xee965f2568b88bc3e85318b658b4ad1b4305ed1e'
  fn: decimals()(uint8)
  is: 6
  says: the token has six decimals
  for:
  - what
- id: supply
  call: '0xee965f2568b88bc3e85318b658b4ad1b4305ed1e'
  fn: totalSupply()(uint256)
  is: 5799068282
  says: 'holders hold 5,799.07 tokens at this address: it is in use'
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ee965f25, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: INFERENCE proxy''s permit is ECDSA only, no ERC-1271 path; approve stays open.
    Live at the block: guards are the deadline, the holder''s nonce and non-zero owner and spender, no pause or
    role. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers by ECDSA, no-1271 and no-1271-legacy; approve-body direct; step 6: live, nothing pauses permit, supply 5,799"
  claims: "9590328527c1166928da3cd9605fda60dacd3a7a53119f80b99c851b8005da7c"
related: []
---

## What happens

The INFERENCE token, with 5,799 tokens in circulation, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Nothing pauses permit: a holder whose account takes real code can no longer use it; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x378e9efa7395a502327d4550b4564fa977d02537#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x378e9efa7395a502327d4550b4564fa977d02537#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy for Inference. permit (ERC20PermitUpgradeable, lines 47-70) checks the deadline the signer chose (line 56), uses the owner's next nonce (line 60), recovers the signer with ECDSA (line 64), requires it to equal the owner (line 65) and calls _approve (line 69). approve (ERC20Upgradeable, lines 143-147) sets the caller's own allowance. Guards on the signed path, read at the block: the deadline and the nonce are the signer's own inputs and a fresh nonce meets them; _approve refuses only a zero owner or spender. Inference (lines 50-57 and the whole file) overrides neither permit, approve, _approve nor _update, adds no pause, flag, window or cap to them, so no setter can close or reopen the path; the path is open at the block. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The proxy holds no value itself; the tokens are the holders' (supply 5,799,068,282 base units, 6 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch (lines 47-70).
- Ruled out: a guard that shuts the signed path: permit's only guards are the signer's deadline, the owner's nonce, and a non-zero owner and spender; Inference adds no pause or flag on permit, approve or transfers.
- Ruled out: an unused address: totalSupply() through the proxy is 5,799,068,282 base units and lastActivationId() is 1 at the block.
- Ruled out: another signed function: Inference.sol recovers nothing itself; permit is the only recovery.
- Ruled out: a project slug: the source names the Deference gateway and Orbio only in token comments, not in an author or copyright line, so project is left empty.
- Ruled out: who holds DEFAULT_ADMIN_ROLE, which can upgrade the implementation (line 314): only logs show it; it does not change the open state of permit at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
