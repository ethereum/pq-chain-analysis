---
id: vaultv0-432950f3-signed-shortcut-lost
format: 2
title: DSquared test vault share holders with real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x432950f3d947edb96b0105bda88add8683d9dd74'
  name: VaultV0
  code: verified
  code_url: https://etherscan.io/address/0x432950f3d947edb96b0105bda88add8683d9dd74#code
  copies: 3
  family: 5f1106c182e116e6c662c4060f1b5946
  admin: '0x00aa367b7692be05e47b9c461ff35410208158b0'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders to use approve instead of permit before moving their accounts to real code.
evidence_level: source
checks:
- id: inherit
  source: '0x432950f3d947edb96b0105bda88add8683d9dd74'
  file: contracts/VaultV0.sol
  line: 23
  has: contract VaultV0 is ERC4626, Ownable, OFTCore {
  says: the vault is a solmate ERC4626
  for:
  - what
- id: base
  source: '0x432950f3d947edb96b0105bda88add8683d9dd74'
  file: node_modules/solmate/src/mixins/ERC4626.sol
  line: 10
  has: abstract contract ERC4626 is ERC20 {
  says: ERC4626 shares are a solmate ERC20 with permit
  for:
  - what
- id: permit
  source: '0x432950f3d947edb96b0105bda88add8683d9dd74'
  file: node_modules/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit accepts only an ECDSA signature recovering to the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x432950f3d947edb96b0105bda88add8683d9dd74'
  file: node_modules/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x432950f3d947edb96b0105bda88add8683d9dd74'
  file: contracts/VaultV0.sol
  line: 302
  has: function deposit(uint256 assets, address receiver) public override notCustodied duringFunding onlyWhitelisted
    returns (uint256) {
  says: shares belong to the whitelisted users who deposit
  for:
  - whose
- id: supply
  call: '0x432950f3d947edb96b0105bda88add8683d9dd74'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - evidence-2
  - what
- id: epoch
  call: '0x432950f3d947edb96b0105bda88add8683d9dd74'
  fn: epochs(uint256)(uint256,uint256,uint256)
  is:
  - 1734907715
  - 1734994115
  - 1737499715
  says: epoch 1 ended at 1737499715 (January 2025)
  args:
  - 1
  for:
  - what
- id: current
  call: '0x432950f3d947edb96b0105bda88add8683d9dd74'
  fn: getCurrentEpoch()(uint256)
  is: '1'
  says: the current epoch is epoch 1
  for:
  - what
- id: restart
  source: '0x432950f3d947edb96b0105bda88add8683d9dd74'
  file: contracts/VaultV0.sol
  line: 138
  has: function startEpoch(uint256 _fundingStart, uint256 _epochStart, uint256 _epochEnd) public onlyOwner notDuringEpoch
    {
  says: the owner can start a new epoch once the current one has ended
  for:
  - what
- id: owner
  call: '0x432950f3d947edb96b0105bda88add8683d9dd74'
  fn: owner()(address)
  is: '0x00aa367b7692be05e47b9c461ff35410208158b0'
  says: the vault's owner
  for:
  - what
- id: owner-live
  nonce: '0x00aa367b7692be05e47b9c461ff35410208158b0'
  is: 71
  says: the owner is an account that has sent 71 transactions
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
- who: r-432950f3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VaultV0, a ''dgnDRV TEST'' vault whose shares use solmate''s permit, which accepts only the holder''s
    ECDSA signature with no ERC-1271 path; approve still works. Kept as an INFORMATIONAL PQ-19 migration notice;
    the card states the vault is dormant at the block (no shares, nothing held, epoch 1 ended January 2025) and
    that its live owner can start a new epoch. The refuter agreed; no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers only ECDSA to the holder (ERC20.sol:154) with no ERC-1271 path; approve (ERC20.sol:68) is the direct twin PQ-19 says remains; all node checks confirm state"
  claims: "6357d53255cbd6b2d4b918db81dc047710409178e650ef1ef6c8ae6f280be316"
related: []
---

## What happens

This DSquared vault's shares have a permit that accepts only an ECDSA signature of the holder. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working. No shares exist and the last epoch has ended; the owner can start a new one.

## Evidence

- [permit](https://etherscan.io/address/0x432950f3d947edb96b0105bda88add8683d9dd74#code) requires the ECDSA-recovered address to equal the holder; approve sets the caller's allowance with no signature.
- The [vault](https://etherscan.io/address/0x432950f3d947edb96b0105bda88add8683d9dd74#readContract) reports a share supply of zero.

## Reviewer notes

### Mechanism

VaultV0 (line 23) inherits solmate ERC4626, which inherits solmate ERC20. ERC20.permit (lines 116-160) recovers the EIP-712 Permit digest with ecrecover and requires the result to be non-zero and equal to owner (line 154), then sets allowance[owner][spender]. approve (lines 68-74) sets allowance[msg.sender][spender] with no signature, so a holder keeps the same act by a direct call. No ERC-1271 path. At block 26,438,999 totalSupply is 0, the vault holds nothing, epoch 1 ended at 1737499715 (January 2025), and the owner, an EOA with nonce 71, can open a new epoch with startEpoch (line 138). Shares can also be minted by LayerZero credits (_credit, line 389).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: the runtime code lacks the isValidSignature selector 0x1626ba7e.
- Ruled out: A rated issue: permit forwards all gas to ecrecover and no signature held by another party is rechecked later; nothing breaks unless a holder migrates.
- Ruled out: Path closed for good: the owner is a live EOA (nonce 71) and startEpoch can reopen deposits, so the notice stays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
