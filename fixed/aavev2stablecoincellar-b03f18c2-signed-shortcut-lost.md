---
id: aavev2stablecoincellar-b03f18c2-signed-shortcut-lost
format: 2
title: Permit recovers signatures with ecrecover; approve is also declared
status: confirmed
severity: INFORMATIONAL
justification: permit sets an allowance from an ecrecover signature; approve sets the sender's allowance directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb03f18c2d28c29fa3811184f028c5bf6f11c2659'
  name: AaveV2StablecoinCellar
  code: verified
  code_url: https://etherscan.io/address/0xb03f18c2d28c29fa3811184f028c5bf6f11c2659#code
  copies: 1
  upgradeable: 'no'
  admin: '0x36d6cbd3882deadb90d33913eaf58f78277851b0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xb03f18c2d28c29fa3811184f028c5bf6f11c2659'
  file: contracts/AaveV2StablecoinCellar.sol
  line: 21
  has: contract AaveV2StablecoinCellar is
  says: the contract's declaration line
  for:
  - name
- id: permit-head
  source: '0xb03f18c2d28c29fa3811184f028c5bf6f11c2659'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  line: 119
  has: function permit(
  says: the signed function's header
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xb03f18c2d28c29fa3811184f028c5bf6f11c2659'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  lines:
  - 119
  - 149
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the whole permit function recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0xb03f18c2d28c29fa3811184f028c5bf6f11c2659'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  line: 143
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address is compared with owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0xb03f18c2d28c29fa3811184f028c5bf6f11c2659'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  line: 145
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets the allowance
  for:
  - justification
  - what
- id: approve-head
  source: '0xb03f18c2d28c29fa3811184f028c5bf6f11c2659'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  line: 71
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: the direct function's header
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0xb03f18c2d28c29fa3811184f028c5bf6f11c2659'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  line: 72
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the sender's allowance
  for:
  - evidence-2
  - justification
  - what
- id: sel-1271
  selector: '0xb03f18c2d28c29fa3811184f028c5bf6f11c2659'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the selector of isValidSignature(bytes32,bytes) is absent from the code
  for:
  - notes
- id: bytecode-1271
  bytecode: '0xb03f18c2d28c29fa3811184f028c5bf6f11c2659'
  has: 1626ba7e
  absent: true
  says: the bytes 1626ba7e are absent from the code
  for:
  - notes
- id: permit-ok
  call: '0xb03f18c2d28c29fa3811184f028c5bf6f11c2659'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x324513264D86d093ec42530FFBf0C84E6C525978'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '4102444800'
  - '28'
  - '0xaaa0fd9fc386c09814230d6c22b312bb484d9702eafb308a4576a6eba3b2212b'
  - '0x4120f02584397a3264fa49181db810eb0038ac57c45390415d6fc0f9c26a1795'
  is: ''
  says: a permit signed by a throwaway key returns
  for:
  - what
- id: permit-bad
  call: '0xb03f18c2d28c29fa3811184f028c5bf6f11c2659'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x324513264D86d093ec42530FFBf0C84E6C525978'
  - '0x00000000000000000000000000000000000000a1'
  - '1001'
  - '4102444800'
  - '28'
  - '0xaaa0fd9fc386c09814230d6c22b312bb484d9702eafb308a4576a6eba3b2212b'
  - '0x4120f02584397a3264fa49181db810eb0038ac57c45390415d6fc0f9c26a1795'
  reverts_with: INVALID_SIGNER
  says: the same call with the value changed reverts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xb03f18c2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit sets an allowance from an ecrecover signature; approve sets the sender''s
    allowance directly.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit header/ecrecover/owner comparison/allowance act and approve header/act are source checks at the cited lines; permit-ok and permit-bad state live (valid call returns, changed value reverts INVALID_SIGNER); no override of permit or approve in the verified source."
  claims: "98e4423e024412626c5ec3ac17d369a814496981c913819c457d01d428a09355"
related: []
---

## What happens

permit recovers the signer with ecrecover and requires it to equal owner before it sets the allowance. At the block a valid permit call returns; the same call with a changed value reverts with INVALID_SIGNER. approve sets the allowance of its sender.

## Evidence

- [permit](https://etherscan.io/address/0xb03f18c2d28c29fa3811184f028c5bf6f11c2659#code) recovers the signer with ecrecover and compares it with owner.
- [approve](https://etherscan.io/address/0xb03f18c2d28c29fa3811184f028c5bf6f11c2659#code) sets the allowance of its sender.

## Reviewer notes

### Mechanism

permit-head and permit-body show the signed function and its ecrecover; permit-cmp the comparison with owner; permit-act the allowance it sets; approve-head and approve-act the direct twin; permit-ok and permit-bad show a valid call returns and a changed value reverts; sel-1271 shows the isValidSignature selector absent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: sel-1271 reads the selector of isValidSignature(bytes32,bytes) absent from the code; bytecode-1271 reads 1626ba7e absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
