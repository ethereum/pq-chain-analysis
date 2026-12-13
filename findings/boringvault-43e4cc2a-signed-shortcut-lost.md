---
id: boringvault-43e4cc2a-signed-shortcut-lost
format: 2
title: Reah USDG Treasury share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43e4cc2a958147c88e2eee7ddc165b567229ff82'
  name: BoringVault
  code: verified
  code_url: https://etherscan.io/address/0x43e4cc2a958147c88e2eee7ddc165b567229ff82#code
  copies: 41
  family: f9a8003e45dd3a95242006e5b02551d2
  upgradeable: 'no'
  admin: '0x0000000000417626ef34d62c4dc189b021603f2f'
value:
  usd: 7
  basis: held
activity: {}
impact: liveness
action: Tell reahUSDGt holders that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: source
checks:
- id: name
  call: '0x43e4cc2a958147c88e2eee7ddc165b567229ff82'
  fn: name()(string)
  is: Reah USDG Treasury
  says: the share token's name is Reah USDG Treasury
  for:
  - what
- id: symbol
  call: '0x43e4cc2a958147c88e2eee7ddc165b567229ff82'
  fn: symbol()(string)
  is: reahUSDGt
  says: the share token's symbol is reahUSDGt
  for:
  - what
- id: permit-body
  source: '0x43e4cc2a958147c88e2eee7ddc165b567229ff82'
  file: lib/solmate/src/tokens/ERC20.sol
  has: function permit(
  says: permit is defined here
  line: 116
  for:
  - evidence-1
  - what
- id: recover
  source: '0x43e4cc2a958147c88e2eee7ddc165b567229ff82'
  file: lib/solmate/src/tokens/ERC20.sol
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  line: 130
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x43e4cc2a958147c88e2eee7ddc165b567229ff82'
  file: lib/solmate/src/tokens/ERC20.sol
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the non-zero holder named in the call
  line: 154
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x43e4cc2a958147c88e2eee7ddc165b567229ff82'
  file: lib/solmate/src/tokens/ERC20.sol
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  line: 69
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x43e4cc2a958147c88e2eee7ddc165b567229ff82'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x43e4cc2a958147c88e2eee7ddc165b567229ff82'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner match (ERC20.sol:130,154); approve (line 69) stays open; no ERC-1271 selector; fits PQ-19."
  claims: "087c83973d0ee61f9d3d6264e0580da24df132f1d8f69f57ac9ce1b106d14910"
related: []
---

## What happens

The Reah USDG Treasury share token (reahUSDGt) lets a holder approve a spender by ECDSA-signed permit or by approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x43e4cc2a958147c88e2eee7ddc165b567229ff82#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x43e4cc2a958147c88e2eee7ddc165b567229ff82#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, lines 116-160) builds the EIP-712 Permit digest with the owner's nonce, recovers the signer with ecrecover (line 130) and requires a non-zero recovered address equal to the owner named in the call (line 154) before setting the allowance. approve (line 69) sets the caller's own allowance with no signature, so the same act stays open by a direct call. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. Same solmate permit as the parent card boringvault-cba69e0d.

### Checks

- Header facts: this address alone, at block 26,438,999; 41 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: permit calls only ecrecover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity 0.8's ecrecover forwards all gas.
- Ruled out: an unused copy: totalSupply is above zero at the block, unlike the parent's.
- Ruled out: the parent's name, supply and hook differ: this vault is a different product from the parent's Scheduled Order Vault, so only the permit code is shared.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
