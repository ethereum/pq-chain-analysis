---
id: contract-cca6bc70-signed-shortcut-lost
format: 2
title: SVG token holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only the signed shortcuts stop, for a holder whose account takes real code; approve and delegate
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcca6bc7014a6f3de18449a359d52bc5ca64f95a1'
  code: bytecode
  code_url: https://etherscan.io/address/0xcca6bc7014a6f3de18449a359d52bc5ca64f95a1#code
  proxy_of: '0x02057e26cc35644ef68d00bece17093bfe4c2a7a'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call approve and delegate directly instead of signing.
evidence_level: bytecode
checks:
- id: name
  call: '0xcca6bc7014a6f3de18449a359d52bc5ca64f95a1'
  fn: symbol()(string)
  is: SVG
  says: the proxy is the initialized SVG token
  for:
  - what
- id: supply
  call: '0xcca6bc7014a6f3de18449a359d52bc5ca64f95a1'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens are minted at the block
  for:
  - what
- id: sel-permit
  selector: '0x02057e26cc35644ef68d00bece17093bfe4c2a7a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - what
- id: sel-dbs
  selector: '0x02057e26cc35644ef68d00bece17093bfe4c2a7a'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has delegateBySig
  for:
  - what
- id: recover
  bytecode: '0x02057e26cc35644ef68d00bece17093bfe4c2a7a'
  has: 82805260015afa
  says: the implementation calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x02057e26cc35644ef68d00bece17093bfe4c2a7a'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  call: '0xcca6bc7014a6f3de18449a359d52bc5ca64f95a1'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001be56d68f4bb078a311b125c66715792c49096015f2d0e558c735a99e4ce736f39496c5c575649123ac249368753d268874bdefb6eb33447d12b077c9907732c6d'
  is: 0x
  says: a permit signed by the key of 0x7e5f... for its own address is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-other
  call: '0xcca6bc7014a6f3de18449a359d52bc5ca64f95a1'
  data: '0xd505accf00000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001b95d43ca457b2823713e36c11443a8fa7d05040a14c6315604cf1587cc29963c60860ae7c6543a206108fadea7e880963cd74d28c1b4e9ec094f1d02235656238'
  reverts_with: '0x4b800e460000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000001111111111111111111111111111111111111111'
  says: 'the same key signing for another owner reverts with ERC2612InvalidSigner(recovered, owner): the recovered
    address must equal the owner'
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xcca6bc7014a6f3de18449a359d52bc5ca64f95a1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 5
  from: '0x2222222222222222222222222222222222222222'
  is: true
  says: a holder can approve by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  call: '0xcca6bc7014a6f3de18449a359d52bc5ca64f95a1'
  data: '0x5c19a95c0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  is: 0x
  says: a holder can delegate by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrader
  call: '0xcca6bc7014a6f3de18449a359d52bc5ca64f95a1'
  data: '0xedf76708'
  is: '0x00000000000000000000000087a50065cd37c4a92bed11cd46afe44d8278acc9'
  says: the address the decompiled upgrade function checks
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-cca6bc70, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SVG governance token proxy (unverified implementation 0x02057e26). There is no stored signer key:
    permit and delegateBySig accept only the holder''s own ECDSA signature, and direct approve and delegate still
    work, so holders whose accounts take real code lose only the signed shortcuts: signed-shortcut-lost, INFORMATIONAL
    PQ-19, not signer-upgrade-only HIGH. Supply is 0 at the block, but the token is set up and its airdrop contract
    0x0229c005 can still mint, so the address is in use. Refuter agrees.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks pass: permit recovers with ecrecover and reverts unless the signer is the named holder, there is no ERC-1271, and the holder's direct approve and delegate succeed; supply is 0. No other card covers this address."
  claims: "1a8fbfd254baa6c5c73f1bd5c4979914c323411f8633b8b60253de718c722656"
related: []
---

## What happens

This SVG governance token lets a holder approve a spender or delegate votes with an ECDSA signature, or by a direct call. A holder whose account takes real code loses the signed path and keeps the direct calls; an EIP-7702 delegation keeps working. No tokens are minted at this block.

## Evidence

- [permit](https://etherscan.io/address/0xcca6bc7014a6f3de18449a359d52bc5ca64f95a1#code) recovers the signer with ecrecover and reverts unless it is the named holder; the code has no ERC-1271 check.
- [approve and delegate](https://etherscan.io/address/0xcca6bc7014a6f3de18449a359d52bc5ca64f95a1#code) succeed when the holder calls them directly from its own address.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0x02057e26 (OpenZeppelin ERC20Permit and ERC20Votes, judged from its error selectors and a decompilation). permit recovers the signer with a staticcall to the ecrecover precompile forwarding all gas, and reverts with ERC2612InvalidSigner(signer, owner) unless the recovered address equals the owner argument; a test call signed by one key for another owner reverts that way, and the same signature for its own address succeeds. delegateBySig recovers the delegator from its signature the same way (VotesExpiredSignature selector present). approve and delegate act for msg.sender with no signature; test calls from an arbitrary address succeed. The code is UUPS-upgradeable; the decompilation gates the upgrade on the address stored at getter 0xedf76708, which reads 0x87a50065cd37c4a92bed11cd46afe44d8278acc9 (a contract). totalSupply is 0 at the block: tokens are minted only through mintForClaim by the airdrop address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old claim of a stored signer set that only an upgrade replaces: the recovered address is compared with the owner named in the call, not with any stored key (permit test calls).
- Ruled out: an ERC-1271 path for holders with code: selector 0x1626ba7e is absent from the implementation's bytecode.
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards GAS (bytes 0x82805260015afa).
- Ruled out: the implementation used alone: this row is the initialized proxy (name, eip712Domain verifying contract and airdrop address set), not the implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
