---
id: uniwartokenimpl-5b02ac27-signed-shortcut-lost
format: 2
title: UNIWAR holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b02ac27767b9bc8f5379ba7a835094aa81bf26f'
  name: UniwarTokenImpl
  code: verified
  code_url: https://etherscan.io/address/0x336162df3a9480b4cac9ea6b549f97041c7e75c7#code
  proxy_of: '0x336162df3a9480b4cac9ea6b549f97041c7e75c7'
  copies: 1
  upgradeable: 'yes'
  admin: '0xadc0dcbda4734dc4017a2a4a980f3a50a1aaa36e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell UNIWAR holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x5b02ac27767b9bc8f5379ba7a835094aa81bf26f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x336162df3a9480b4cac9ea6b549f97041c7e75c7'
  says: the proxy's EIP-1967 implementation slot holds 0x336162df3a9480b4cac9ea6b549f97041c7e75c7
  for:
  - what
- id: proxy-code
  code: '0x5b02ac27767b9bc8f5379ba7a835094aa81bf26f'
  is: contract
  bytes: 209
  says: the address is a contract with 209 bytes of proxy code
  for:
  - notes
- id: permit-selector
  selector: '0x336162df3a9480b4cac9ea6b549f97041c7e75c7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - evidence-1
  - what
- id: approve-selector
  selector: '0x336162df3a9480b4cac9ea6b549f97041c7e75c7'
  fn: approve(address,uint256)
  says: the implementation has the approve function
  for:
  - action
  - evidence-2
  - what
- id: permit-recover
  source: '0x336162df3a9480b4cac9ea6b549f97041c7e75c7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x336162df3a9480b4cac9ea6b549f97041c7e75c7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0x336162df3a9480b4cac9ea6b549f97041c7e75c7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 74
  has: _approve(owner, spender, value);
  says: permit sets the allowance of the holder named in the call
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x336162df3a9480b4cac9ea6b549f97041c7e75c7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer through the ecrecover precompile
  for:
  - what
- id: approve-body
  source: '0x336162df3a9480b4cac9ea6b549f97041c7e75c7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 144
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x336162df3a9480b4cac9ea6b549f97041c7e75c7'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x336162df3a9480b4cac9ea6b549f97041c7e75c7'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-reverts
  call: '0x5b02ac27767b9bc8f5379ba7a835094aa81bf26f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0xadc0dcbda4734dc4017a2a4a980f3a50a1aaa36e'
  - '0x000000000000000000000000000000000000dead'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: a permit call through the proxy reverts at the ECDSA check on an invalid signature
  for:
  - what
- id: name
  call: '0x5b02ac27767b9bc8f5379ba7a835094aa81bf26f'
  fn: name()(string)
  is: UNIWAR
  says: the token's name is UNIWAR
  for:
  - evidence-3
  - what
- id: supply
  call: '0x5b02ac27767b9bc8f5379ba7a835094aa81bf26f'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: 1,000,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x5b02ac27767b9bc8f5379ba7a835094aa81bf26f'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: owner-balance
  call: '0x5b02ac27767b9bc8f5379ba7a835094aa81bf26f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xadc0dcbda4734dc4017a2a4a980f3a50a1aaa36e'
  is: '622061625928338226799092'
  says: the owner holds about 622,061.6 UNIWAR at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5b02ac27, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UNIWAR proxy at 0x5b02ac27767b9bc8f5379ba7a835094aa81bf26f (EIP-1967 implementation 0x336162df3a9480b4cac9ea6b549f97041c7e75c7)
    has an EIP-2612 permit recovered with ECDSA and required to equal the owner, with no ERC-1271 selector, beside
    a direct approve call. A holder whose account takes real code loses only the signed path, so this is INFORMATIONAL
    PQ-19 (liveness). The proxy is in use with 1,000,000 UNIWAR supply; owner 0xadc0dcbda4734dc4017a2a4a980f3a50a1aaa36e
    is a live EOA with the UUPS upgrade path. Refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires signer == owner, approve is the direct path, no ERC-1271 selector exists, and the proxy has 1,000,000 supply; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "8bc17442f3db5155d1420360a389f453f7779f797349f29a8e51af825f5b9d52"
related: []
---

## What happens

The UNIWAR token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. 1,000,000 tokens are in supply.

## Evidence

- [permit](https://etherscan.io/address/0x336162df3a9480b4cac9ea6b549f97041c7e75c7#code) sets the holder's allowance after ECDSA recovers the holder named in the call; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x336162df3a9480b4cac9ea6b549f97041c7e75c7#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x5b02ac27767b9bc8f5379ba7a835094aa81bf26f#readContract) has 1,000,000 tokens in supply at the block.

## Reviewer notes

### Mechanism

UniwarTokenImpl inherits OpenZeppelin's ERC20PermitUpgradeable and does not override permit or approve; the proxy 0x5b02ac27767b9bc8f5379ba7a835094aa81bf26f runs it through its EIP-1967 implementation slot. permit (ERC20PermitUpgradeable.sol, lines 56-75) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSAUpgradeable.recover (line 71), which calls the ecrecover precompile (ECDSAUpgradeable.sol line 139), requires the signer to equal the owner argument (line 72) and calls _approve(owner, spender, value) (line 74). There is no ERC-1271 branch. approve (ERC20Upgradeable.sol, lines 141-145) sets the caller's own allowance with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20PermitUpgradeable.sol lines 56-75), and the runtime code holds neither isValidSignature selector.
- Ruled out: a fixed gas amount on the way to ecrecover: ECDSAUpgradeable.tryRecover calls ecrecover(hash, v, r, s) with all remaining gas (line 139); no gas operand is set.
- Ruled out: implementation code unused on its own: this address is the ERC-1967 proxy that holds the token state; totalSupply() at it is 1,000,000 tokens and its owner holds about 622,061.6 UNIWAR.
- Ruled out: a second signed path: the implementation source recovers a signer only in permit; the other functions are ERC-20 transfers and owner-only configuration.
- Ruled out: a pause or a closed state: paused() is false at the block, and neither permit nor approve is pause-gated in the source.
- Ruled out: a different implementation behind the proxy: the EIP-1967 slot holds 0x336162df3a9480b4cac9ea6b549f97041c7e75c7, the UniwarTokenImpl source read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
