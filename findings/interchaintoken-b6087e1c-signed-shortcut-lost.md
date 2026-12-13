---
id: interchaintoken-b6087e1c-signed-shortcut-lost
format: 2
title: TestToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6087e1c21b62c72a94a7dbf2163dd446e86b4f3'
  name: InterchainToken
  code: verified
  code_url: https://etherscan.io/address/0x7f9f70da4af54671a6abac58e705b5634cac8819#code
  proxy_of: '0x7f9f70da4af54671a6abac58e705b5634cac8819'
  copies: 263
  family: 64129a7f035f93ed7236889af06abf9f
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call from the holder's own account once that account takes real code.
evidence_level: source
checks:
- id: permit-src
  source: '0x7f9f70da4af54671a6abac58e705b5634cac8819'
  file: contracts/interchain-token/ERC20Permit.sol
  line: 71
  has: function permit(address issuer, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s) external {
  says: permit takes the holder, spender, value and an ECDSA signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7f9f70da4af54671a6abac58e705b5634cac8819'
  file: contracts/interchain-token/ERC20Permit.sol
  line: 86
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x7f9f70da4af54671a6abac58e705b5634cac8819'
  file: contracts/interchain-token/ERC20Permit.sol
  line: 88
  has: if (recoveredAddress != issuer) revert InvalidSignature();
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x7f9f70da4af54671a6abac58e705b5634cac8819'
  file: contracts/interchain-token/ERC20.sol
  lines:
  - 62
  - 63
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve-fn
  selector: '0x7f9f70da4af54671a6abac58e705b5634cac8819'
  fn: approve(address,uint256)
  says: the implementation this clone runs has approve
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x7f9f70da4af54671a6abac58e705b5634cac8819'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x7f9f70da4af54671a6abac58e705b5634cac8819'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - justification
  - what
- id: supply
  call: '0xb6087e1c21b62c72a94a7dbf2163dd446e86b4f3'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-3
  - what
  - whose
- id: init
  storage: '0xb6087e1c21b62c72a94a7dbf2163dd446e86b4f3'
  slot: '0xc778385ecb3e8cecb82223fa1f343ec6865b2d64c65b0c15c7e8aef225d9e214'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: this clone is initialized
  for:
  - notes
- id: name
  call: '0xb6087e1c21b62c72a94a7dbf2163dd446e86b4f3'
  fn: name()(string)
  is: TestToken
  says: the token's name on chain is TestToken
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6087e1c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This 45-byte clone of Axelar''s InterchainToken (on-chain
    name TestToken) accepts permit only when ecrecover returns the named holder, with no ERC-1271 selector, while
    approve sets the caller''s allowance with no signature; the family replay passes under EIP-8151 alone and fails
    only with code at the signer. It breaks only if a holder moves its own account to code, so the old LOW becomes
    an INFORMATIONAL migration notice. The author left out the explorer label, which does not match the on-chain
    name, and left project empty; supply is 0 and the row''s activity counts the 263-address family. The refuter
    agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers to the named issuer (ERC20Permit.sol:86,88) with no ERC-1271 path, and approve sets msg.sender's allowance (ERC20.sol:62-63); all checks ok at block 26438999"
  claims: "bad197e86bd2e94bab5876868aadbc90e0d7ede646993dc06e4184347337114f"
related: []
---

## What happens

This token's permit sets an allowance when the holder signs with ECDSA. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve still works. No tokens exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x7f9f70da4af54671a6abac58e705b5634cac8819#code) recovers the signer with ecrecover and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x7f9f70da4af54671a6abac58e705b5634cac8819#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0xb6087e1c21b62c72a94a7dbf2163dd446e86b4f3#readProxyContract) is zero.

## Reviewer notes

### Mechanism

The address is a minimal clone of the InterchainToken implementation 0x7f9f70da…8819, initialized as TestToken (TTT). permit (ERC20Permit.sol, lines 71-92) builds the EIP-712 digest, calls ecrecover (line 86) and reverts unless the recovered address equals the issuer argument (line 88), then calls _approve. There is no ERC-1271 path. Under EIP-8151 ecrecover returns nothing for an issuer with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve (ERC20.sol, lines 62-65) sets msg.sender's allowance directly, so the holder keeps the same act by calling it. totalSupply is 0 at the block, so no holder has tokens today.

### Checks

- Header facts: this address alone, at block 26,438,999; 263 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a gas limit fixed in the code: permit calls ecrecover through Solidity's built-in with all gas.
- Ruled out: the family replay 0x68c5e688…af7d (block 26,369,479) is another address's transaction (root selector 0x669a7d5e), not cited; it succeeds under EIP-8151 alone.
- Ruled out: an unused implementation: this address is an initialized clone (initialized slot set, name TestToken), not the implementation.
- Ruled out: the explorer label 'Any Inu: AI Token' does not match the on-chain name TestToken, so no label is given.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
