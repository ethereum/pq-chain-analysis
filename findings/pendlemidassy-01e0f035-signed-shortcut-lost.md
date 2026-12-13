---
id: pendlemidassy-01e0f035-signed-shortcut-lost
format: 2
title: SY-mMEV holders whose accounts take real code lose permit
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
  address: '0x01e0f0351be9f820f83a6d4175b8e5faa588bb5c'
  name: PendleMidasSY
  code: verified
  code_url: https://etherscan.io/address/0x7bf15d73826107c51bcf829aaeae6c9c0a3b4e8f#code
  proxy_of: '0x7bf15d73826107c51bcf829aaeae6c9c0a3b4e8f'
  copies: 13
  family: 40884ba8927523393c1ffa18f67647ff
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x01e0f0351be9f820f83a6d4175b8e5faa588bb5c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007bf15d73826107c51bcf829aaeae6c9c0a3b4e8f'
  says: the proxy runs the implementation 0x7bf15d73
  for:
  - notes
- id: no-1271
  bytecode: '0x7bf15d73826107c51bcf829aaeae6c9c0a3b4e8f'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-oz
  bytecode: '0x7bf15d73826107c51bcf829aaeae6c9c0a3b4e8f'
  has: 0b135d3f
  absent: true
  says: the implementation holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7bf15d73826107c51bcf829aaeae6c9c0a3b4e8f'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x7bf15d73826107c51bcf829aaeae6c9c0a3b4e8f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x7bf15d73826107c51bcf829aaeae6c9c0a3b4e8f'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x7bf15d73826107c51bcf829aaeae6c9c0a3b4e8f'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 36
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7bf15d73826107c51bcf829aaeae6c9c0a3b4e8f'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7bf15d73826107c51bcf829aaeae6c9c0a3b4e8f'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x7bf15d73826107c51bcf829aaeae6c9c0a3b4e8f'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: address owner = _msgSender();
  says: approve sets the allowance of the caller itself
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x01e0f0351be9f820f83a6d4175b8e5faa588bb5c'
  fn: totalSupply()(uint256)
  is: '97834666418714488'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x01e0f0351be9f820f83a6d4175b8e5faa588bb5c'
  fn: symbol()(string)
  is: SY-mMEV
  says: the token's symbol is SY-mMEV
  for:
  - what
- id: unpaused
  call: '0x01e0f0351be9f820f83a6d4175b8e5faa588bb5c'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01e0f035, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-mMEV proxy (implementation verified): permit (PendleERC20PermitUpg lines 51-52) requires
    plain ecrecover to equal the owner; no ERC-1271 selector in any form; approve (lines 144-146) stays direct and
    unpaused. The explorer tag names another token, so it is left off. Migration notice under PQ-19, INFORMATIONAL
    (re-rated from the study''s LOW). The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Impl permit (PendleERC20PermitUpg.sol:51-52) requires ECDSA.recover == owner; approve (PendleERC20Upg.sol:144-146) direct; no 1271 selectors; proxy in use with supply, not paused."
  claims: "fc3fbec90f0c5c68b00d1511ade487a8b06f28d96b71a537cc5959b5cf2ccd03"
related: []
---

## What happens

The SY-mMEV token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7bf15d73826107c51bcf829aaeae6c9c0a3b4e8f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7bf15d73826107c51bcf829aaeae6c9c0a3b4e8f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation slot holds 0x7bf15d73826107c51bcf829aaeae6c9c0a3b4e8f. permit (PendleERC20PermitUpg.sol, line 36) builds its EIP-712 digest and recovers the signer on line 51; the recovered address must equal the holder (line 52) before the allowance is set. approve (PendleERC20Upg.sol, lines 144-146) sets the allowance of the caller itself. Nothing in the implementation calls the holder's account: neither isValidSignature selector, nor the shifted form 0b135d3f, is in its code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: 1626ba7e, 0b135d3f and 20c13b0b are absent from the implementation's code, and permit has no such branch.
- Ruled out: another signed function: the only recovery in the implementation's source is in permit (line 51).
- Ruled out: an unused address: totalSupply() through the proxy is 97,834,666,418,714,488 base units, and paused() is false, at block 26,438,999.
- Ruled out: the explorer label 'Pendle: SY-mEDGE Token' does not match the symbol the chain returns (SY-mMEV), so it is not used on the card.
- Ruled out: a gas fault: permit uses the ECDSA library, which forwards all gas to the precompile; no replay is listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
