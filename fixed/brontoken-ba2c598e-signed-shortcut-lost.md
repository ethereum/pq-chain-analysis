---
id: brontoken-ba2c598e-signed-shortcut-lost
format: 2
title: Bron (BRON) holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba2c598e11ed093079cc324fca5bbba99f616e83'
  name: BronToken
  code: verified
  code_url: https://etherscan.io/address/0x58c3ba4d00d5d72e3524cdc51bd500289b3dc426#code
  proxy_of: '0x58c3ba4d00d5d72e3524cdc51bd500289b3dc426'
  copies: 1
  upgradeable: 'yes'
  admin: '0x82b3d910e5a5f21e094d5cc2294dae4e5ef3c8c3'
value:
  usd: 151
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xba2c598e11ed093079cc324fca5bbba99f616e83'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000058c3ba4d00d5d72e3524cdc51bd500289b3dc426'
  says: the proxy runs the BronToken implementation
  for:
  - what
- id: symbol
  call: '0xba2c598e11ed093079cc324fca5bbba99f616e83'
  fn: symbol()(string)
  is: BRON
  says: the token's symbol is BRON
  for:
  - what
- id: supply
  call: '0xba2c598e11ed093079cc324fca5bbba99f616e83'
  fn: totalSupply()(uint256)
  is: 9790133032570903000000000000
  says: the token has a live supply at this address
  for:
  - what
- id: paused
  call: '0xba2c598e11ed093079cc324fca5bbba99f616e83'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x58c3ba4d00d5d72e3524cdc51bd500289b3dc426'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x58c3ba4d00d5d72e3524cdc51bd500289b3dc426'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x58c3ba4d00d5d72e3524cdc51bd500289b3dc426'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x58c3ba4d00d5d72e3524cdc51bd500289b3dc426'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x58c3ba4d00d5d72e3524cdc51bd500289b3dc426'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x58c3ba4d00d5d72e3524cdc51bd500289b3dc426'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x58c3ba4d00d5d72e3524cdc51bd500289b3dc426'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x58c3ba4d00d5d72e3524cdc51bd500289b3dc426'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-site
  source: '0x58c3ba4d00d5d72e3524cdc51bd500289b3dc426'
  file: contracts/BronToken.sol
  line: 315
  has: whenNotPaused()
  says: the pause applies to _update (transfers), not to approvals
  for:
  - notes
- id: impl-unused
  call: '0x58c3ba4d00d5d72e3524cdc51bd500289b3dc426'
  fn: totalSupply()(uint256)
  is: 0
  says: the implementation alone was never initialized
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
- who: r-ba2c598e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bron (BRON) proxy running the removed implementation 0x58c3ba4d (verified): OpenZeppelin ECDSA permit,
    not overridden, no ERC-1271; approve needs no signature and the pause covers only transfers; not paused. Holds
    0 ETH and 250 BRON. PQ-19, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bron (BRON) proxy running the removed implementation 0x58c3ba4d (verified): OpenZeppelin ECDSA permit, not overridden, no ERC-1271; approve needs no signature and the pause covers only transfers; n..."
  claims: "7e1711182d82b40b56a63395f7a5fc43ddc5552b5af9c183a36f0b138b4e13dc"
related: []
---

## What happens

The Bron token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x58c3ba4d00d5d72e3524cdc51bd500289b3dc426#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x58c3ba4d00d5d72e3524cdc51bd500289b3dc426#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to BronToken (EIP-1967 implementation slot). BronToken overrides neither permit nor approve, so the ones that run are OpenZeppelin's: permit (ERC20PermitUpgradeable.sol, lines 47-70) recovers the signer with ECDSA.recover on line 64 and requires it to equal the holder on line 65 before _approve; approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's own allowance. Neither isValidSignature selector is in the implementation's code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. Guards on the signed path at the block: the deadline and the per-holder nonce only. The pause (paused() is false at the block) is applied in _update (BronToken.sol line 315), which permit and approve do not reach; it blocks transfers, and is set by pause()/unpause() of the multisig 0xfe9e9efd3a058d486d294b1ad0ca6e30c4a839d4. The path is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with real code: neither selector 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and permit has no such branch.
- Ruled out: a most-derived override of permit or approve: BronToken.sol defines neither; the only approve-named function there is approveTransferLocked (line 160), a treasury-only locked transfer.
- Ruled out: another signed function: BronToken.sol and BronTokenStorage.sol call no ECDSA recovery; only the inherited permit does.
- Ruled out: the implementation 0x58c3ba4d00d5d72e3524cdc51bd500289b3dc426 used alone: its totalSupply() is 0 and multisig() is the zero address at the block, so it was never initialized; this proxy is the copy in use, with a supply of 9,790,133,032.5709 BRON. No other copy of this code was found (the dossier lists none).
- Ruled out: a pause hiding the path: paused() is false at the block, and the pause does not reach permit or approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
