---
id: forwardproxy-cccd1ba9-signed-shortcut-lost
format: 2
title: 0xgone token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcccd1ba9f7acd6117834e0d28f25645decb1736a'
  name: ForwardProxy
  code: verified
  code_url: https://etherscan.io/address/0x5fa9e6b4fdb53b431dc4804510b4b2c53e808619#code
  proxy_of: '0x5fa9e6b4fdb53b431dc4804510b4b2c53e808619'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8c02d4cc62f79aceb652321a9f8988c0f6e71e68'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: recover
  source: '0x5fa9e6b4fdb53b431dc4804510b4b2c53e808619'
  file: lib/currency-1.5/contracts/currency/ERC20Permit.sol
  line: 70
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5fa9e6b4fdb53b431dc4804510b4b2c53e808619'
  file: lib/currency-1.5/contracts/currency/ERC20Permit.sol
  lines:
  - 71
  - 73
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: deadline
  source: '0x5fa9e6b4fdb53b431dc4804510b4b2c53e808619'
  file: lib/currency-1.5/contracts/currency/ERC20Permit.sol
  line: 55
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: the only condition before recovery is the signature's own deadline; no pause or phase guards permit
  for:
  - what
- id: approve
  source: '0x5fa9e6b4fdb53b431dc4804510b4b2c53e808619'
  file: lib/currency-1.5/contracts/currency/ERC20.sol
  lines:
  - 157
  - 163
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: pause-scope
  source: '0x5fa9e6b4fdb53b431dc4804510b4b2c53e808619'
  file: lib/currency-1.5/contracts/currency/ERC20Pausable.sol
  line: 60
  has: ) internal virtual override whenNotPaused returns (uint256) {
  says: the pause guards only the transfer hook, not permit or approve
  for:
  - what
- id: set-impl
  source: '0x5fa9e6b4fdb53b431dc4804510b4b2c53e808619'
  file: lib/currency-1.5/contracts/policy/PolicedUpgradeable.sol
  lines:
  - 15
  - 16
  has: function setImplementation(address _impl) public onlyPolicy {
  says: the policy contract can replace the code the proxy runs
  for:
  - admin
  - upgradeable
- id: minters
  source: '0x5fa9e6b4fdb53b431dc4804510b4b2c53e808619'
  file: lib/currency-1.5/contracts/currency/ERC20MintAndBurn.sol
  lines:
  - 100
  - 101
  has: function updateMinters(address _key, bool _value) public onlyPolicy {
  says: the policy contract decides who may mint
  for:
  - admin
- id: name-line
  source: '0x5fa9e6b4fdb53b431dc4804510b4b2c53e808619'
  file: src/migration/upgrades/ECOxZero.sol
  line: 65
  has: ) TotalSupplySnapshots(_policy, "0xgone", "0xgone", _pauser) {}
  says: the ECOxZero code fixes its name and symbol as 0xgone
  for:
  - evidence-3
- id: delegate
  source: '0xcccd1ba9f7acd6117834e0d28f25645decb1736a'
  file: contracts/proxy/ForwardProxy.sol
  lines:
  - 53
  - 55
  has: sload(IMPLEMENTATION_SLOT),
  says: the proxy delegates every call to the address stored in its implementation slot
  for:
  - evidence-3
  - proxy_of
  - what
- id: impl-slot
  storage: '0xcccd1ba9f7acd6117834e0d28f25645decb1736a'
  slot: '0xf86c915dad5894faca0dfa067c58fdf4307406d255ed0a65db394f82b77f53d4'
  is: '0x0000000000000000000000005fa9e6b4fdb53b431dc4804510b4b2c53e808619'
  says: the proxy's implementation slot points to the ECOxZero code
  for:
  - evidence-3
  - proxy_of
  - what
- id: name
  call: '0xcccd1ba9f7acd6117834e0d28f25645decb1736a'
  fn: name()(string)
  is: 0xgone
  says: the proxy answers with the ECOxZero name
  for:
  - evidence-3
- id: supply
  call: '0xcccd1ba9f7acd6117834e0d28f25645decb1736a'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's total supply is zero at the block
  for:
  - evidence-3
  - what
- id: policy
  call: '0xcccd1ba9f7acd6117834e0d28f25645decb1736a'
  fn: policy()(address)
  is: '0x8c02d4cc62f79aceb652321a9f8988c0f6e71e68'
  says: the policy contract that can upgrade the code and grant minting is 0x8c02d4cc62f79aceb652321a9f8988c0f6e71e68
  for:
  - admin
  - upgradeable
- id: policy-code
  code: '0x8c02d4cc62f79aceb652321a9f8988c0f6e71e68'
  is: contract
  says: the policy is a live contract
  for:
  - admin
- id: governor
  call: '0x8c02d4cc62f79aceb652321a9f8988c0f6e71e68'
  fn: governor()(address)
  is: '0xcf2a6b4bc14a1fef0862c9583b61b1beede980c2'
  says: the policy contract answers governor() with 0xcf2a6b4bc14a1fef0862c9583b61b1beede980c2
  for:
  - admin
- id: no-1271
  selector: '0x5fa9e6b4fdb53b431dc4804510b4b2c53e808619'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x5fa9e6b4fdb53b431dc4804510b4b2c53e808619'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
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
- who: r-cccd1ba9, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ECOxZero token proxy (non-standard implementation slot names 0x5fa9e6b4, stated with a check for
    proxy_of since the tool''s header shows no proxy): permit accepts only an ECDSA signature from the named holder,
    approve sets the same allowance directly: PQ-19 INFORMATIONAL. The token is named 0xgone with zero supply at
    block 26438999; the refuter judged it the address in use (its own snapshot state is set), not a retired copy,
    and permit stays live since the policy can still grant minting. Card check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (ERC20Permit.sol:70-73); approve sets the same allowance (ERC20.sol:157-163); proxy slot, name and supply read as claimed"
  claims: "9d0bb37fffe163540c7fc4f99d7c95c747fe850c8ee430b0026f860245b4664e"
related: []
---

## What happens

This token's permit sets a holder's allowance when an ECDSA signature recovers to that holder; it never asks the account. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. Permit is live at the block, and the total supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0x5fa9e6b4fdb53b431dc4804510b4b2c53e808619#code) recovers the signer with ECDSA and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x5fa9e6b4fdb53b431dc4804510b4b2c53e808619#code) sets the caller's own allowance with no signature.
- The [proxy](https://etherscan.io/address/0xcccd1ba9f7acd6117834e0d28f25645decb1736a#code) runs this code, its name() is 0xgone and its totalSupply() is 0 at the block.

## Reviewer notes

### Mechanism

The proxy delegates every call to the address in its own implementation slot (ForwardProxy fallback), which points to the ECOxZero code. permit (ERC20Permit.sol 46-74) checks the deadline, builds the EIP-712 hash with the holder's nonce, recovers the signer with ECDSA.recover and requires it to equal owner, then calls _approve. No pause, phase or cap sits on this path: whenNotPaused guards only _beforeTokenTransfer (ERC20Pausable.sol 56-62), which permit and approve never reach. approve (ERC20.sol 157-163) sets the same allowance for msg.sender. The policy contract can upgrade the code (setImplementation, onlyPolicy) and grant minting (updateMinters, onlyPolicy); the policy answers governor() with 0xcf2a6b4bc14a1fef0862c9583b61b1beede980c2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit calls only ECDSA.recover (ERC20Permit.sol line 70).
- Ruled out: PQ-17: the recovered address is compared with the holder named in the call, not a stored key, and approve does the same act by a direct call.
- Ruled out: not in use: the proxy itself is the token address users call; its implementation slot points to the ECOxZero code, whose own row was removed as an implementation not used alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
