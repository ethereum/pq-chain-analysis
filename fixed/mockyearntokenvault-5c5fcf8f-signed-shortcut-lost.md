---
id: mockyearntokenvault-5c5fcf8f-signed-shortcut-lost
format: 2
title: Mock Yearn test token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a'
  name: MockYearnTokenVault
  code: verified
  code_url: https://etherscan.io/address/0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set allowances with approve from any account that will take real code; permit stops working for it.
evidence_level: source
checks:
- id: name
  call: '0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a'
  fn: name()(string)
  is: DO NOT USE - Mock Yearn Token
  says: the token's name marks it as a test token
  for:
  - what
- id: permit
  source: '0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  lines:
  - 51
  - 53
  has: _ensureValidSignature(owner, structHash, _toArraySignature(v, r, s), deadline, Errors.INVALID_SIGNATURE);
  says: permit checks the holder's signature, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  lines:
  - 88
  - 91
  has: return (recoveredAddress != address(0) && recoveredAddress == account);
  says: the signature counts only when ecrecover returns the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  lines:
  - 148
  - 151
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-3
  - what
- id: underlying
  call: '0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a'
  fn: token()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the underlying token is WETH
  for:
  - evidence-3
- id: weth-name
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: name()(string)
  is: Wrapped Ether
  says: the underlying token is Wrapped Ether
  for:
  - evidence-3
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a'
  is: '0'
  says: the contract holds no WETH
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: mint
  source: '0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a'
  file: '@orbcollective/shared-dependencies/contracts/TestToken.sol'
  lines:
  - 30
  - 32
  has: function mint(address recipient, uint256 amount) external {
  says: mint has no access check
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
- who: r-5c5fcf8f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Mock Yearn Token vault (Balancer ERC20Permit) permit ECDSA-only, approve open;
    supply 0, holds nothing. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mockyearntokenvault-5c5fcf8f-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "d3b51a6828a754d0a1f4e7db3960d3eec769f00e970e0e511d567951a2ecdd53"
related: []
---

## What happens

This test token, named DO NOT USE - Mock Yearn Token, sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. No tokens exist.

## Evidence

- [permit](https://etherscan.io/address/0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a#code) sets the allowance only when ecrecover returns the holder named in the call.
- [approve](https://etherscan.io/address/0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x5c5fcf8fbd4cd563ced27e7d066b88ee20e1867a#readContract) has a total supply of zero and holds none of its underlying Wrapped Ether.

## Reviewer notes

### Mechanism

MockYearnTokenVault inherits TestToken, which inherits Balancer's ERC20Permit; neither overrides permit or approve. permit (ERC20Permit.sol, lines 38-54) hashes the EIP-712 permit with the holder's next nonce and calls _ensureValidSignature (EOASignaturesValidator.sol, lines 53-67), which requires _isValidSignature, then the deadline, then advances the nonce. _isValidSignature (lines 74-92) requires a 65-byte signature, calls ecrecover with all remaining gas (line 88) and accepts only a nonzero address equal to the owner argument (line 91). There is no pause, role or ERC-1271 branch on this path. approve (ERC20.sol, lines 148-151) sets the caller's own allowance with no signature. At block 26,438,999 the token's name is DO NOT USE - Mock Yearn Token, totalSupply is 0, its underlying token() is WETH, of which it holds 0, and it holds no ETH. mint (TestToken.sol, lines 30-32) has no access check, so anyone can create these test tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (EOASignaturesValidator.sol lines 74-92) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas, no fixed gas amount.
- Ruled out: implementation code unused on its own: not a proxy (the tool's facts), its own name and state are set at this address.
- Ruled out: a closed signed path: permit has no pause, owner or role check; only the deadline and the holder's nonce apply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
