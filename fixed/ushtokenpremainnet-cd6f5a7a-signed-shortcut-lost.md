---
id: ushtokenpremainnet-cd6f5a7a-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit, but can still approve
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is locked: a holder who moves to real code loses only the signed approval path and can still
  approve directly.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd6f5a7abb4101635f5f5d2b70af2cd54eadabf6'
  name: USHTokenPremainnet
  project: manifest-finance
  code: verified
  code_url: https://etherscan.io/address/0x203f32e3c3d370b3be3f963083fc64f662e0cf23#code
  proxy_of: '0x203f32e3c3d370b3be3f963083fc64f662e0cf23'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve directly for allowances; permit stops working once their account takes real
  code.
evidence_level: source
checks:
- id: permit
  source: '0x203f32e3c3d370b3be3f963083fc64f662e0cf23'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 175
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s)
  says: the token has an EIP-2612 permit function that approves by signature
  for:
  - evidence-1
  - what
- id: permit-selector
  selector: '0x203f32e3c3d370b3be3f963083fc64f662e0cf23'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the permit selector is present in the implementation's runtime code
  for:
  - evidence-1
- id: typehash
  source: '0x203f32e3c3d370b3be3f963083fc64f662e0cf23'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 189
  has: keccak256("Permit(address owner,address spender,uint256 value,uint256 nonce,uint256 deadline)")
  says: the permit digest uses the EIP-2612 Permit typehash
  for:
  - evidence-1
  - what
- id: recover
  source: '0x203f32e3c3d370b3be3f963083fc64f662e0cf23'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  lines:
  - 206
  - 207
  has: address recoveredAddress = ecrecover(digest, v, r, s); if (recoveredAddress == address(0) || recoveredAddress
    != owner) revert InvalidPermitSignature();
  says: permit recovers the signer with ecrecover and requires the result to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x203f32e3c3d370b3be3f963083fc64f662e0cf23'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the runtime code
  for:
  - what
- id: approve
  source: '0x203f32e3c3d370b3be3f963083fc64f662e0cf23'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  lines:
  - 91
  - 93
  has: function approve(address spender, uint256 amount) public virtual returns (bool) { SolmateERC20StorageLib.ERC20Storage
    storage $ = SolmateERC20StorageLib.get(); $.allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance directly without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegation
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns the recovered address only for empty code or an EIP-7702 delegation
  for:
  - what
- id: name
  call: '0xcd6f5a7abb4101635f5f5d2b70af2cd54eadabf6'
  fn: name()(string)
  is: Test XYH Token
  says: the token is initialized with the name Test XYH Token
  for:
  - evidence-3
- id: supply
  call: '0xcd6f5a7abb4101635f5f5d2b70af2cd54eadabf6'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000
  says: the token has 1,000 tokens in supply at the block
  for:
  - evidence-3
- id: unpaused
  call: '0xcd6f5a7abb4101635f5f5d2b70af2cd54eadabf6'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
- id: team
  source: '0x203f32e3c3d370b3be3f963083fc64f662e0cf23'
  file: contracts/ush/premainnet/USHTokenPremainnet.sol
  line: 9
  has: '@author Manifest Finance'
  says: the verified source names Manifest Finance as the token's author
  for:
  - project
- id: proxy-impl
  storage: '0xcd6f5a7abb4101635f5f5d2b70af2cd54eadabf6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000203f32e3c3d370b3be3f963083fc64f662e0cf23'
  says: the proxy's EIP-1967 implementation slot points at USHTokenPremainnet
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
- who: r-cd6f5a7a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USHTokenPremainnet proxy at 0xcd6f5a7abb4101635f5f5d2b70af2cd54eadabf6 (EIP-1967 implementation
    0x203f32e3c3d370b3be3f963083fc64f662e0cf23, project manifest-finance) has an EIP-2612 permit recovered with
    ecrecover and required to equal the owner, with no ERC-1271 path, beside a direct approve call. A holder whose
    account takes real code loses only the signed path, so this is INFORMATIONAL PQ-19 (liveness). The proxy is
    initialized as Test XYH Token with 1,000 supply and unpaused at the block; it is upgradeable. Refuter agreed
    with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ecrecover and requires signer == owner, approve is the direct path, no ERC-1271 selector exists, and the proxy is initialized, unpaused with 1,000 supply; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "d20d6b4b6b79e9739f7a62a15d542b91164347ffc98755d37fc6c248fc51f089"
related: []
---

## What happens

This token's EIP-2612 permit recovers the owner from the signature with ecrecover and requires it to equal the owner. An owner whose account takes real code can no longer use permit; an EIP-7702 delegation still works. The owner can still call approve directly for the same allowance.

## Evidence

- The [token code](https://etherscan.io/address/0x203f32e3c3d370b3be3f963083fc64f662e0cf23#code) recovers permit signatures with ecrecover and requires the result to equal the owner.
- The [same code](https://etherscan.io/address/0x203f32e3c3d370b3be3f963083fc64f662e0cf23#code) lets an owner set the same allowance by calling approve directly, with no signature.
- At the block the [token](https://etherscan.io/address/0xcd6f5a7abb4101635f5f5d2b70af2cd54eadabf6#readContract) is initialized as Test XYH Token, with 1,000 tokens in supply, and is not paused.

## Reviewer notes

### Mechanism

USHTokenPremainnet is a USHToken, which is a USHTokenBase and so a SolmateERC20Upgradeable. SolmateERC20Upgradeable.permit (lines 175-211) checks the deadline, builds the EIP-712 Permit digest with nonces[owner]++ (lines 183-199), rejects a high s (lines 202-204), calls ecrecover(digest, v, r, s) (line 206) and reverts InvalidPermitSignature if the result is address(0) or differs from owner (line 207); otherwise it sets allowance[owner][spender] = value (line 209). No ERC-1271 call or code-size check is on the path, and the runtime code has no 0x1626ba7e selector. Under EIP-8151 ecrecover returns empty output for an account with real code (a 7702 delegation still recovers), so permit reverts for that owner. SolmateERC20Upgradeable.approve (lines 91-97) sets allowance[msg.sender][spender] directly and has no signature or pause guard; USHTokenBase does not override approve or permit. The proxy 0xcd6f5a7abb4101635f5f5d2b70af2cd54eadabf6 delegates to implementation 0x203f32e3c3d370b3be3f963083fc64f662e0cf23 through its EIP-1967 slot. At block 26,438,999 name() is Test XYH Token, totalSupply() is 1,000e18 and paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature call in the implementation source and no 0x1626ba7e selector in its runtime code; permit compares the ecrecover result with owner directly (lines 206-207).
- Ruled out: Another direct path: approve (SolmateERC20Upgradeable.sol lines 91-97) sets the caller's own allowance without a signature, so the loss is the signed shortcut only (PQ-19), not a lock (PQ-16).
- Ruled out: Another recovery site: searched the implementation source for ecrecover, ECDSA, recover and permit; SolmateERC20Upgradeable.permit is the only ecrecover call.
- Ruled out: Unused address: the proxy is initialized (name() = Test XYH Token, totalSupply() = 1,000e18) and unpaused at the block, so it is in use; copies = 1.
- Ruled out: Pause guard: permit and approve carry no whenNotPaused modifier and paused() is false at the block, so the path is live.
- Ruled out: No replay: the dossier's scan and use blocks are empty; no transaction of this address is listed for replay, so the evidence is source and calls at the block.
- Ruled out: Upgrade: the implementation has _authorizeUpgrade onlyRole(UPGRADER_ROLE) (USHTokenBase.sol line 261); the card does not rely on an upgrade path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
