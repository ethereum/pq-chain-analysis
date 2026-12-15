---
id: token-7b5a5c05-signed-shortcut-lost
format: 2
title: Tide token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve() by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b5a5c058d708a33d9bb126a567625826c1bc9bf'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x7b5a5c058d708a33d9bb126a567625826c1bc9bf#code
  copies: 4
  family: c206595b5c24d3abab4a81c899d229b7
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve() call before or after moving their accounts to real
  code.
evidence_level: source
checks:
- id: tokname
  call: '0x7b5a5c058d708a33d9bb126a567625826c1bc9bf'
  fn: name()(string)
  is: Tide
  says: the token's name is Tide
  for:
  - what
- id: name
  call: '0x7b5a5c058d708a33d9bb126a567625826c1bc9bf'
  fn: symbol()(string)
  is: TIDE
  says: the token's symbol is TIDE
  for:
  - what
- id: ecrecover
  source: '0x7b5a5c058d708a33d9bb126a567625826c1bc9bf'
  file: ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
- id: recover
  source: '0x7b5a5c058d708a33d9bb126a567625826c1bc9bf'
  file: ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit accepts only a recovered address equal to the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7b5a5c058d708a33d9bb126a567625826c1bc9bf'
  file: ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x7b5a5c058d708a33d9bb126a567625826c1bc9bf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - notes
- id: no1271
  bytecode: '0x7b5a5c058d708a33d9bb126a567625826c1bc9bf'
  has: 1626ba7e
  absent: true
  says: the runtime code does not hold the ERC-1271 selector
  for:
  - notes
- id: noupgrade
  selector: '0x7b5a5c058d708a33d9bb126a567625826c1bc9bf'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: supply
  call: '0x7b5a5c058d708a33d9bb126a567625826c1bc9bf'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: one billion TIDE exist at the block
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
- who: r-7b5a5c05, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tide (TIDE) token: permit accepts only the owner''s ECDSA signature (no ERC-1271); approve stays
    open. 1e9 supply. LOW to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "e3e6111470f28e3de06b3bdca99bfaba8c3664ad6e184037eafddf4ca829f6f2"
related: []
---

## What happens

The Tide (TIDE) token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve() directly. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve() stays open.

## Evidence

- [permit](https://etherscan.io/address/0x7b5a5c058d708a33d9bb126a567625826c1bc9bf#code) sets an allowance only when the ECDSA-recovered address is the owner named in the call.
- [approve](https://etherscan.io/address/0x7b5a5c058d708a33d9bb126a567625826c1bc9bf#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

Token (Token.sol line 10) is solmate's ERC20 with a one-shot setHook and a constructor that mints 1,000,000,000 TIDE. permit (ERC20.sol lines 116-160) requires deadline >= block.timestamp (line 125), recovers the EIP-712 Permit digest with ecrecover (line 130), requires the result to be non-zero and equal to owner (line 154), and sets allowance[owner][spender]. No pause, role, or other guard sits on this path. There is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the require fails; an EIP-7702 delegation still recovers. approve (lines 68-74) sets allowance[msg.sender][spender] with no signature, so the same act stays open by a direct call. Nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 116-160) and the selector 0x1626ba7e is not in the runtime code.
- Ruled out: a gas amount fixed in the code: permit calls ecrecover through Solidity's builtin, which forwards all gas.
- Ruled out: an upgrade path: no upgradeTo(address) selector and no proxy; the contract cannot change, but nothing needs to change for the direct path.
- Ruled out: a rated signature finding: a permit is consumed when submitted; no signature is kept and checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
