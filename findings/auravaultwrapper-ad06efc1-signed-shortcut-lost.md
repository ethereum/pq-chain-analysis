---
id: auravaultwrapper-ad06efc1-signed-shortcut-lost
format: 2
title: Wrapper share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; the holder can still call approve directly, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad06efc15638bac0d9d5ba5497dfbe204956a53d'
  name: AuraVaultWrapper
  code: verified
  code_url: https://etherscan.io/address/0xad06efc15638bac0d9d5ba5497dfbe204956a53d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to approve spenders with approve() from their own account after it takes real code.
evidence_level: source
checks:
- id: wrapper-erc4626
  source: '0xad06efc15638bac0d9d5ba5497dfbe204956a53d'
  file: '@sense-finance/v1-core/src/adapters/implementations/aura/AuraVaultWrapper.sol'
  line: 62
  has: contract AuraVaultWrapper is ERC4626, ExtractableReward {
  says: the wrapper is an ERC4626 vault whose shares are a solmate ERC20 token
  for:
  - what
- id: permit-sel
  selector: '0xad06efc15638bac0d9d5ba5497dfbe204956a53d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0xad06efc15638bac0d9d5ba5497dfbe204956a53d'
  fn: approve(address,uint256)
  says: approve is in the deployed code
  for:
  - action
  - evidence-2
  - what
- id: supply
  call: '0xad06efc15638bac0d9d5ba5497dfbe204956a53d'
  fn: totalSupply()(uint256)
  is: '9997032846843598'
  says: shares are outstanding at the block
  for:
  - notes
- id: erc20-import
  source: '0xad06efc15638bac0d9d5ba5497dfbe204956a53d'
  file: '@sense-finance/v1-core/src/adapters/implementations/aura/AuraVaultWrapper.sol'
  line: 4
  has: import { ERC20 } from "solmate/src/tokens/ERC20.sol";
  says: the wrapper's share token is solmate's ERC20, whose permit recovers the signer with ecrecover and compares
    it with the owner
  for:
  - evidence-1
  - what
- id: permit-ecdsa
  call: '0xad06efc15638bac0d9d5ba5497dfbe204956a53d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNER
  says: permit refuses a signature whose recovered address is not the owner, with no other way for the owner to
    be accepted
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xad06efc15638bac0d9d5ba5497dfbe204956a53d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can set an allowance by calling approve itself, with no signature
  for:
  - action
  - evidence-2
  - justification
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
- who: r-ad06efc1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "3515f5d5f774de0f047bf12fb5f41871ce3edd40ee32b6a434aa6ea0f0408840"
related: []
---

## What happens

This vault wrapper's share token lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. Under the change, a holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xad06efc15638bac0d9d5ba5497dfbe204956a53d#code) sets the allowance only if the ECDSA-recovered address equals the owner.
- [approve](https://etherscan.io/address/0xad06efc15638bac0d9d5ba5497dfbe204956a53d#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

AuraVaultWrapper inherits solmate ERC4626, which inherits solmate ERC20. permit (solmate ERC20.sol lines 116-160, imported at AuraVaultWrapper.sol line 4) requires deadline >= block.timestamp, recovers the EIP-712 Permit digest with ecrecover, requires the result to be non-zero and equal to owner, and sets allowance[owner][spender]. There is no pause, role or other guard on this path, and no ERC-1271 fallback. approve (lines 68-74) sets allowance[msg.sender][spender] directly. The allowance is used by transferFrom, redeem/withdraw of ERC4626 and withdrawToBPT (AuraVaultWrapper.sol lines 168-171). The share supply at the block is 9,997,032,846,843,598 (non-zero), so the token is held.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: solmate's permit has none (ERC20.sol lines 130-154); a call with a non-matching signature reverts INVALID_SIGNER.
- Ruled out: a rated issue: no fixed gas is given to the precompile (Solidity ecrecover forwards all gas), and no other party holds a signature that is checked later; a permit is consumed when submitted.
- Ruled out: a proxy or upgrade: the tool read no proxy slots and no upgrade selector; the code is not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
