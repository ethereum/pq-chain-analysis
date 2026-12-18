---
id: fiattokenv2-b0a16535-signed-shortcut-lost
format: 2
title: TNUSD holders whose accounts take real code lose permit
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
  address: '0xb0a16535eb77c6d7f75e9fc201d468a40abda7a1'
  name: FiatTokenV2
  project: trillion
  code: verified
  code_url: https://etherscan.io/address/0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617#code
  proxy_of: '0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xb0a16535eb77c6d7f75e9fc201d468a40abda7a1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617'
  says: the proxy's implementation slot names the FiatTokenV2 code this card reads
  for:
  - notes
- id: name
  call: '0xb0a16535eb77c6d7f75e9fc201d468a40abda7a1'
  fn: name()(string)
  is: Trillion USD
  says: the token behind the proxy is named Trillion USD
  for:
  - what
- id: symbol
  call: '0xb0a16535eb77c6d7f75e9fc201d468a40abda7a1'
  fn: symbol()(string)
  is: TNUSD
  says: the token's symbol is TNUSD
  for:
  - what
- id: version
  call: '0xb0a16535eb77c6d7f75e9fc201d468a40abda7a1'
  fn: version()(string)
  is: '2'
  says: the proxy answers with the implementation's version 2
  for:
  - notes
- id: unpaused
  call: '0xb0a16535eb77c6d7f75e9fc201d468a40abda7a1'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - notes
- id: supply
  call: '0xb0a16535eb77c6d7f75e9fc201d468a40abda7a1'
  fn: totalSupply()(uint256)
  is: '52008970000'
  says: the token has an outstanding supply of 52,008.97 TNUSD (52,008,970,000 base units at six decimals)
  for:
  - notes
- id: permit-fn
  selector: '0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has the EIP-2612 permit
  for:
  - what
- id: approve-fn
  selector: '0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617'
  fn: approve(address,uint256)
  says: the running code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617'
  has: 1626ba7e
  absent: true
  says: the running code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617'
  has: 20c13b0b
  absent: true
  says: the running code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 49
  - 71
  has: function permit(
  says: 'the whole permit function: ECDSA only, no ERC-1271 branch'
  for:
  - evidence-1
  - what
- id: recover
  source: '0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 68
  has: revert ERC2612InvalidSigner(signer, owner);
  says: the recovered address must equal the token holder named in the permit
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - notes
- id: ecrecover
  source: '0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 144
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile and treats a recovery of no address as an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 167
  has: revert ECDSAInvalidSignature();
  says: a recovery that returns no address makes the recover call revert
  for:
  - what
- id: approve-body
  source: '0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 158
  has: address owner = _msgSender();
  says: approve sets the message sender's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617'
  file: src/v1/FiatTokenV1.sol
  lines:
  - 58
  - 59
  has: trusted addresses owned by Trillion
  says: the verified source names Trillion as the owner of the token's trusted deployment addresses
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b0a16535, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-152, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: a check cannot settle it.'
- who: "reader-152"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the proxy runs the cited implementation, permit recovers a plain ECDSA signature matched to the named owner with no ERC-1271 path, and the live-state checks re-ran ok at the block"
  claims: "ce2eda49b170c63f2bea4f364d2f216af8edbff14d289d2a9dfaa09e6666204a"
related: []
---

## What happens

The Trillion USD token (TNUSD) lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x4352a007ccfb28f565b9b9e6ae1e1d5a4bcb8617#code) sets the message sender's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to the FiatTokenV2 implementation (its EIP-1967 slot names that address at the block; the proxy answers with version 2). permit (ERC20PermitUpgradeable, lines 49-71) checks the deadline, builds the EIP-2612 hash with the holder's nonce (line 62), recovers the signer with ECDSA.recover (line 66; ECDSA.sol line 142 calls the ecrecover builtin, which forwards all remaining gas) and reverts unless the signer equals the owner named in the call (lines 67-68); a valid one sets that owner's allowance (line 71). A recovery that returns no address makes recover revert with ECDSAInvalidSignature (ECDSA.sol lines 143-144, 167). There is no ERC-1271 or code-size branch, and no other function in the verified source recovers a signature. approve (ERC20Upgradeable.sol lines 155-158) sets the message sender's own allowance without a signature. At the block the token is live: name Trillion USD, symbol TNUSD, version 2, not paused, supply 52,008,970,000 base units (six decimals, 52,008.97 TNUSD). Under EIP-8151 the recovery returns no address for an owner whose account holds real code, so that holder's permit reverts; an account holding an EIP-7702 delegation still recovers, and the direct approve and transfer calls keep working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the running code, and the whole permit function has no such branch.
- Ruled out: another signed function left out of this card: no function in the verified source recovers a signature except permit and the ECDSA library it calls.
- Ruled out: an unused copy: at the block the proxy answers for the live token (Trillion USD, TNUSD, version 2, not paused, supply outstanding), so this address is in use.
- Ruled out: wrong code: the proxy's EIP-1967 implementation slot names the FiatTokenV2 implementation this card reads, at the block.
- Ruled out: fixed gas: the recovery goes through Solidity's ecrecover builtin (ECDSA.sol line 142), which forwards all remaining gas, and the dossier lists no replay or traced recovery for this family; nothing fails under the change unless a holder's account takes real code.
- Ruled out: signature rechecked later: a permit is consumed once (nonce incremented, ERC20PermitUpgradeable line 62); nothing in the code relies on it afterwards.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
