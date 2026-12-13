---
id: boringvault-6c6494fd-signed-shortcut-lost
format: 2
title: PAXGy vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c6494fd9962eb98b94ffa48f6679058f820700e'
  name: BoringVault
  code: verified
  code_url: https://etherscan.io/address/0x6c6494fd9962eb98b94ffa48f6679058f820700e#code
  copies: 41
  family: f9a8003e45dd3a95242006e5b02551d2
  upgradeable: 'no'
  admin: '0x0dcc87bc40e775a8207eb2e65b68cf51964cdf08'
value:
  usd: 1410079
  basis: held
activity: {}
impact: liveness
action: Tell PAXGy holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x6c6494fd9962eb98b94ffa48f6679058f820700e'
  fn: name()(string)
  is: PAXGy
  says: the share token is named PAXGy
  for:
  - what
- id: supply
  call: '0x6c6494fd9962eb98b94ffa48f6679058f820700e'
  fn: totalSupply()(uint256)
  is: '1314942650944941200221'
  says: shares exist at the block
  for:
  - what
- id: permit-body
  source: '0x6c6494fd9962eb98b94ffa48f6679058f820700e'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x6c6494fd9962eb98b94ffa48f6679058f820700e'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6c6494fd9962eb98b94ffa48f6679058f820700e'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the non-zero holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x6c6494fd9962eb98b94ffa48f6679058f820700e'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x6c6494fd9962eb98b94ffa48f6679058f820700e'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6c6494fd9962eb98b94ffa48f6679058f820700e'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - what
- id: no-fallback
  call: '0x6c6494fd9962eb98b94ffa48f6679058f820700e'
  fn: fallbackHook()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no fallback hook is set
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires signer == owner (ERC20.sol:130,154); approve (line 68) stays open; no ERC-1271 selector, no other card."
  claims: "bfb72d8ea6c2f56a6007dfa537026e89692fa49434e40b7a1d700a34424a6d61"
related: []
---

## What happens

PAXGy is a vault share token whose holders approve spenders by ECDSA-signed permit or by approve. Permit requires the ECDSA-recovered signer to equal the holder. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x6c6494fd9962eb98b94ffa48f6679058f820700e#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x6c6494fd9962eb98b94ffa48f6679058f820700e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, lines 116-160) recovers the signer with ecrecover (line 130) and requires a non-zero recovered address equal to the owner named in the call (line 154) before setting the allowance. approve (line 68) sets the caller's own allowance with no signature. BoringVault does not override permit or approve. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so permit reverts for that holder; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 41 addresses run this code.
- Ruled out: an ERC-1271 path: permit calls only ecrecover, neither ERC-1271 selector is in the runtime code and the fallback hook is unset, so the fallback reverts.
- Ruled out: a fixed gas amount on the recovery: Solidity 0.8 ecrecover forwards all gas.
- Ruled out: an idle copy: the supply is 1.3149e21 at the block and was 4.499e16 at block 26,000,000, so the vault is in use.
- Ruled out: same product as the parent card (0xcba69e0d...): the parent is Scheduled Order Vault with no shares and different code; this one is PAXGy, runs different code (hash differs), and has a before-transfer hook set, which applies to transfer and transferFrom only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
