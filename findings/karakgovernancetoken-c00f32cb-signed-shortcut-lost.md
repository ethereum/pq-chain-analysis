---
id: karakgovernancetoken-c00f32cb-signed-shortcut-lost
format: 2
title: GDP holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc00f32cb0f9e74e5534880e7c2d7661669b97c9f'
  name: KarakGovernanceToken
  code: verified
  code_url: https://etherscan.io/address/0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652#code
  proxy_of: '0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; a direct approve and
  delegate call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-3
  - what
- id: permit-body
  source: '0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 155
  has: function approve(address spender, uint256 value)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-fn
  selector: '0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - evidence-3
  - what
- id: bysig-body
  source: '0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 165
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 176
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 183
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 157
  has: function delegate(address delegatee)
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0xc00f32cb0f9e74e5534880e7c2d7661669b97c9f'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - notes
- id: symbol
  call: '0xc00f32cb0f9e74e5534880e7c2d7661669b97c9f'
  fn: symbol()(string)
  is: GDP
  says: the token's symbol is GDP
  for:
  - notes
- id: name
  call: '0xc00f32cb0f9e74e5534880e7c2d7661669b97c9f'
  fn: name()(string)
  is: Karak GDP Token
  says: the token's name is Karak GDP Token
  for:
  - notes
- id: permit-works
  call: '0xc00f32cb0f9e74e5534880e7c2d7661669b97c9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  - '0x000000000000000000000000000000000000beef'
  - '1000'
  - '2000000000'
  - 27
  - '0xeaed2008a6da5a05272d3ec5cf8f420d2ddf35999acf722a685f5d2f494e572e'
  - '0x78813f41bea5a683bf79532c92db52bb2d32bbb178be9760346b2662d309d3d8'
  is: null
  says: 'a valid permit signature for a fresh key returns without reverting: the signed path is live'
  for:
  - notes
- id: bysig-works
  call: '0xc00f32cb0f9e74e5534880e7c2d7661669b97c9f'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0'
  - '2000000000'
  - 28
  - '0x2ae4ac934db5b897522f20ddee3b4ba45927c2e44be23e6c43be574e81b82440'
  - '0x0432fce1a916a39a83c92fb41674e1d7c7f4fb9d381c93451d7f018a5a7cb9cd'
  is: null
  says: 'a valid delegateBySig signature for a fresh key returns without reverting: the signed path is live'
  for:
  - notes
- id: approve-works
  call: '0xc00f32cb0f9e74e5534880e7c2d7661669b97c9f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - '1'
  from: '0x000000000000000000000000000000000000cafe'
  is: true
  says: a direct approve call from any address returns true without a signature
  for:
  - notes
- id: delegate-works
  call: '0xc00f32cb0f9e74e5534880e7c2d7661669b97c9f'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000cafe'
  is: null
  says: a direct delegate call from any address returns without a signature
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
- who: r-c00f32cb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: Karak GDP Token proxy (EIP-1967 slot names implementation 0x0831b4cc)
    permit and delegateBySig use ECDSA with no ERC-1271, direct approve and delegate stay open; supply 10 billion'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; GDP proxy slot names implementation 0x0831b4cc, permit and delegateBySig use ECDSA against signer with no ERC-1271 selectors, direct approve and delegate stay open; supply 10 billion."
  claims: "7b80ad9d95a594406393ccfe2115b6e81873ce630c9510a9366daa188d82efec"
related: []
---

## What happens

The GDP token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit or delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol, line 49) builds its digest and recovers the signer on line 66; the recovered address must equal the holder (line 67) before the allowance is set. approve (lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol, line 155) sets the caller's own allowance. delegateBySig (lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol, line 165) recovers the signer on line 176 and delegates that signer's votes on line 183. delegate (line 157) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation's code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and delegateBySig and the ECDSA library they call.
- Ruled out: an unused address: totalSupply() through the proxy is 10,000,000,000,000,000,000,000,000,000 base units and symbol() is GDP; the EIP-1967 implementation slot names 0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652.
- Ruled out: a signed path closed by state: a valid permit and a valid delegateBySig signature for a fresh key both return without reverting at the block.
- Ruled out: a different implementation: the EIP-1967 slot names 0x0831b4ccf7331b08c61af4ce92ccd6cd16efa652, whose verified source is KarakGovernanceToken with ERC20PermitUpgradeable and ERC20VotesUpgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
