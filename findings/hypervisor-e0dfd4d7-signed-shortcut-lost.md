---
id: hypervisor-e0dfd4d7-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders with real code; a direct approve still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37'
  name: Hypervisor
  code: verified
  code_url: https://etherscan.io/address/0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37#code
  copies: 7
  family: 7b4e6d04b2bc598fc583999a2e4b8abe
  upgradeable: 'no'
  admin: '0x448d9c9f89c434b4b96332286928d303f06681a7'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  line: 40
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s)
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  line: 57
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  line: 58
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 134
  - 135
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: mint
  source: '0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37'
  file: contracts/Hypervisor.sol
  line: 160
  has: _mint(to, shares);
  says: deposit mints share tokens to the depositor's recipient
  for:
  - what
  - whose
- id: withdraw-own
  source: '0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37'
  file: contracts/Hypervisor.sol
  lines:
  - 258
  - 259
  has: require( from == msg.sender, "own");
  says: withdraw burns only the caller's own shares
  for:
  - whose
- id: whitelist-gate
  source: '0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37'
  file: contracts/Hypervisor.sol
  line: 120
  has: require(msg.sender == whitelistedAddress, "WHE");
  says: only the whitelisted address may deposit
  for:
  - notes
- id: whitelisted
  call: '0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37'
  fn: whitelistedAddress()(address)
  is: '0x83dE646A7125aC04950FEA7e322481D4BE66c71d'
  says: a whitelisted depositor is set at the block
  for:
  - notes
- id: owner
  call: '0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37'
  fn: owner()(address)
  is: '0x448D9C9F89c434b4b96332286928D303f06681A7'
  says: the vault's owner is set at the block
  for:
  - notes
- id: set-whitelist
  source: '0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37'
  file: contracts/Hypervisor.sol
  lines:
  - 599
  - 600
  has: whitelistedAddress = _address;
  says: the owner can set the whitelisted depositor
  for:
  - notes
- id: supply
  call: '0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares are outstanding at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e0dfd4d7, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hypervisor vault (shares xEUROC-USDC05): permit recovers with ECDSA and requires the owner, no
    ERC-1271; approve and transferFrom stay open: INFORMATIONAL migration notice (PQ-19), re-rated from LOW. No
    shares exist at the block and the vault holds nothing, but deposit can still mint (owner and whitelisted depositor
    set; deposit caps fixed at the maximum). Reader correction after the pre-filing check: dropped an unchecked
    count of copies from the notes. Author and refuter agree.'
- who: "reader-47"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/match (ERC20Permit.sol:57-58), no-1271 and approve-body settle it; supply 0 with whitelist-gate, whitelisted, owner and set-whitelist state deposits can mint again."
  claims: "634a02de110474f9b79fab336aedd72028cb3d70dbda774520d2036b9064d403"
related: []
---

## What happens

This Uniswap V3 liquidity vault issues share tokens that holders can approve by a signed permit or by a direct approve call. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. No shares are outstanding at this date.

## Evidence

- [permit](https://etherscan.io/address/0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0xe0dfd4d74a7c8064a0f5e233c753c609268d0d37#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

Hypervisor inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol lines 40-62) builds the EIP-712 hash, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 67) and requires signer == owner (line 58) before _approve. ERC20.approve (line 134) sets the same allowance for msg.sender without a signature. Under EIP-8151 a holder whose account has real code recovers to nothing, so its permits revert; approve still works. Shares are minted by deposit (Hypervisor.sol line 160), which only whitelistedAddress may call (line 120); withdraw burns only the caller's own shares (line 258) and takes no signature. At block 26,438,999 totalSupply is 0, so no holder is affected today, but the whitelisted depositor 0x83de646a7125ac04950fea7e322481d4be66c71d is set and the owner 0x448d9c9f89c434b4b96332286928d303f06681a7 can change it (setWhitelist, line 599), so shares can be minted again.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (ERC20Permit.sol lines 40-62).
- Ruled out: a fixed gas amount: ecrecover is a plain Solidity call that forwards all gas (ECDSA.sol line 67).
- Ruled out: a rechecked signature: a permit is consumed when submitted (nonce incremented, line 60); nobody holds it for a later check.
- Ruled out: a retired or unused address: the vault was set up by its constructor at this address (owner, pool and whitelisted depositor are set), and deposit can still mint shares.
- Ruled out: another signed function: no function in the source recovers a signature except permit through the ECDSA library.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
