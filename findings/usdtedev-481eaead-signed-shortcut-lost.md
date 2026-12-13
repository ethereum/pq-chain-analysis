---
id: usdtedev-481eaead-signed-shortcut-lost
format: 2
title: USDte holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x481eaead0f19b6243919638a9212d2942aa7c085'
  name: USDteDev
  code: verified
  code_url: https://etherscan.io/address/0x1db6092c0db3ddc262888d930e14cbc00f139ce0#code
  proxy_of: '0x1db6092c0db3ddc262888d930e14cbc00f139ce0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x665be2253495d1ad5c254ee353866371486c86ef'
value:
  usd: 2
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x481eaead0f19b6243919638a9212d2942aa7c085'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001db6092c0db3ddc262888d930e14cbc00f139ce0'
  says: the proxy runs the USDteDev implementation
  for:
  - what
- id: sandbox
  source: '0x1db6092c0db3ddc262888d930e14cbc00f139ce0'
  file: src/dev/USDteDev.sol
  line: 8
  has: DEV SANDBOX ONLY
  says: the implementation's source marks it a dev sandbox build of USDte
  for:
  - what
- id: supply
  call: '0x481eaead0f19b6243919638a9212d2942aa7c085'
  fn: totalSupply()(uint256)
  is: 2002000000
  says: 2,002 USDte (6 decimals) are issued at this address
  for:
  - what
- id: symbol
  call: '0x481eaead0f19b6243919638a9212d2942aa7c085'
  fn: symbol()(string)
  is: USDte
  says: the token's symbol is USDte
  for:
  - what
- id: permit-fn
  selector: '0x1db6092c0db3ddc262888d930e14cbc00f139ce0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1db6092c0db3ddc262888d930e14cbc00f139ce0'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x1db6092c0db3ddc262888d930e14cbc00f139ce0'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1db6092c0db3ddc262888d930e14cbc00f139ce0'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x1db6092c0db3ddc262888d930e14cbc00f139ce0'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x1db6092c0db3ddc262888d930e14cbc00f139ce0'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1db6092c0db3ddc262888d930e14cbc00f139ce0'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: not-paused
  call: '0x481eaead0f19b6243919638a9212d2942aa7c085'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-481eaead, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The USDte proxy 0x481eaead (implementation USDteDev 0x1db6092c, whose
    source marks it a DEV SANDBOX build; added as a row in this lane) has 2,002 USDte issued and is not paused;
    its permit requires the ECDSA-recovered signer to be the holder (ERC20PermitUpgradeable lines 64-65) with no
    ERC-1271, while approve works directly (ERC20Upgradeable lines 143-145). A holder whose account takes real code
    loses permit only: PQ-19, INFORMATIONAL, liveness. The ~2 USDC backs redemptions but the owner can withdraw
    it, so whose is empty. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner (ERC20PermitUpgradeable.sol:64-65), no 1271 selector; direct approve (ERC20Upgradeable.sol:143-145) stays; all checks pass"
  claims: "12f732e335482afda83a74c5ead3fba49444790f228e2f2a309edee7f6f97f6d"
- who: "skylenet:T-01a2620f-4d64-73ce-a407-8278e81861d8, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verified source shows permit recovers and requires the holder (recover, match) while approve sets the caller's own allowance (approve-body), no ERC-1271 selector (no-1271, no-1271-legacy), and the token is unpaused"
  claims: "12f732e335482afda83a74c5ead3fba49444790f228e2f2a309edee7f6f97f6d"
related: []
---

## What happens

The USDte token, a sandbox build with 2,002 USDte issued, lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1db6092c0db3ddc262888d930e14cbc00f139ce0#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x1db6092c0db3ddc262888d930e14cbc00f139ce0#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose EIP-1967 implementation slot holds 0x1db6…9ce0 (USDteDev, a USDte build with an owner-only devMint, marked a dev sandbox in its source). permit (ERC20PermitUpgradeable.sol, lines 47-70) builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 64 and requires it to equal the owner argument on line 65 before _approve. approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's own allowance with no signature and no pause guard. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. Nothing is locked: approve, transfer and redeem are direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: USDte.sol and USDteDev.sol have no recovery of their own; permit is the only one, through OpenZeppelin's ECDSA library.
- Ruled out: an unused address: the proxy is initialized and in use, with totalSupply 2,002,000,000 base units and owner 0x2D05…ba92 at the block; the implementation behind it was settled as a separate unused-implementation row.
- Ruled out: a pause that closes the path: paused() is false at the block, and permit and approve carry no pause guard.
- Ruled out: breaks by itself: no fixed gas amount; ECDSA.recover uses the precompile with all gas forwarded (OpenZeppelin).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
