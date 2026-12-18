---
id: aufostaking-8eaa8176-signed-shortcut-lost
format: 2
title: AUFO holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  name: AufoStaking
  code: verified
  code_url: https://etherscan.io/address/0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa68fd5e2a52273378dbb48210329f2d8abc0ec7e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve from their own account once it has real code; permit needs a key without real
  code.
evidence_level: source
checks:
- id: inherits
  source: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  file: src/AufoStaking.sol
  line: 12
  has: contract AufoStaking is ERC20, Owned {
  says: the contract is a Solady ERC20 token with a single owner
  for:
  - notes
- id: permit-fn
  source: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  file: lib/solady/src/tokens/ERC20.sol
  line: 303
  has: function permit(
  says: the token has an EIP-2612 permit
  for:
  - evidence-1
  - what
- id: recover
  source: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  file: lib/solady/src/tokens/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  file: lib/solady/src/tokens/ERC20.sol
  line: 357
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  source: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  file: lib/solady/src/tokens/ERC20.sol
  line: 172
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve is a public function with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-caller
  source: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 178
  - 179
  has: mstore(0x00, caller())
  says: approve writes the allowance of the caller itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deadline
  source: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  file: lib/solady/src/tokens/ERC20.sol
  line: 318
  has: if gt(timestamp(), deadline) {
  says: permit's only time guard is the signer's own deadline
  for:
  - notes
- id: code
  code: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  is: contract
  says: the address holds contract code at the block
  for:
  - notes
- id: permit-sel
  selector: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code dispatches permit
  for:
  - notes
- id: no1271
  bytecode: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  has: 0b135d3f
  absent: true
  says: nor the shifted form of that selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no AUFO exists at the block, so no holder can use permit yet
  for:
  - evidence-3
  - what
- id: owner
  call: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  fn: owner()(address)
  args: []
  is: '0xa68fd5e2a52273378dbb48210329f2d8abc0ec7e'
  says: the owner role is held by a set, non-zero address at the block
  for:
  - evidence-3
- id: aftoken
  call: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  fn: afToken()(address)
  args: []
  is: '0x0a1f6e8addc4b700cb6bcb507c7c040039fd6ee9'
  says: the NFT contract this staking contract uses
  for:
  - what
- id: staking-set
  call: '0x0a1f6e8addc4b700cb6bcb507c7c040039fd6ee9'
  fn: stakingContract()(address)
  args: []
  is: '0xf352723eb13b137145dd718d58bb1dd003b35fc0'
  says: the NFT contract names another address as its staking contract
  for:
  - what
- id: member
  call: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  fn: memberToken()(address)
  args: []
  is: '0x49a072ca2084454988bb67c6ade5f68f260b3598'
  says: the member contract allowed to mint 1 AUFO per member
  for:
  - notes
- id: name-aufo
  source: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  file: src/AufoStaking.sol
  line: 91
  has: return "AUFO";
  says: the token's name is AUFO
  for:
  - what
- id: set-aftoken
  source: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  file: src/AufoStaking.sol
  line: 65
  has: function setAFToken(address _AFToken) external onlyOwner {
  says: the owner can replace the NFT contract stake uses
  for:
  - evidence-3
- id: set-member
  source: '0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500'
  file: src/AufoStaking.sol
  line: 72
  has: function setMemberToken(address _memberToken) external onlyOwner {
  says: the owner can replace the member contract that mints AUFO
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8eaa8176, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): AUFO''s Solady permit checks ECDSA only
    against the holder; approve does the same directly. Dormant: no AUFO exists and the NFT names another staking
    contract; the owner can repoint the minting contracts. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit (ERC20.sol 318-357) recovers via ecrecover and compares to owner, approve (172-179) is the direct twin, no 1271 selector; totalSupply 0 and stakingContract elsewhere show dormant"
  claims: "126e6d24c4180c17c153cceeea4f802242b793de32c7d467e69f0c3bbbceec53"
related: []
---

## What happens

AUFO's permit sets an allowance when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation. No AUFO exists at the block, and the NFT contract names another staking contract, so the path is dormant.

## Evidence

- [permit](https://etherscan.io/address/0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500#code) recovers the signer with ecrecover and requires it to be the owner; the code has no ERC-1271 call.
- [approve](https://etherscan.io/address/0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500#code) sets the same allowance for the caller by a direct call, with no signature.
- [totalSupply](https://etherscan.io/address/0x8eaa81760c6070be7ceaadf36c82bc0ab4a72500#code) is 0 at the block; the owner can still change the NFT and member contracts that mint.

## Reviewer notes

### Mechanism

AufoStaking inherits Solady's ERC20 (line 12) and does not override permit. permit (ERC20.sol 303-372) reverts after the deadline (318), recovers with the ecrecover precompile forwarding all gas (351) and reverts unless the result is the owner argument (357), then bumps the nonce and writes the allowance. approve (172-185) writes the same allowance for the caller. The signature is checked in the call that uses it, so signing before migrating does not help. Guards on permit: the signer's own deadline and nonce only. At the block totalSupply is 0, so no holder can use permit; AUFO is minted by stake (needs the NFT contract to accept this address's freeze, but afToken's stakingContract is 0xf352723eb13b137145dd718d58bb1dd003b35fc0) and by membershipTokenRegister from memberToken (0x49a072ca2084454988bb67c6ade5f68f260b3598). The owner (0xa68fd5e2a52273378dbb48210329f2d8abc0ec7e) can change both with setAFToken and setMemberToken, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none, and the code holds neither 1626ba7e nor 0b135d3f.
- Ruled out: a second recovery: AufoStaking.sol has no other signature check.
- Ruled out: a fixed gas amount to the precompile: the staticcall forwards all gas (line 351).
- Ruled out: PQ-17: the recovered address is compared with the owner named in the call, not a stored key; approve is the direct twin.
- Ruled out: not-affected as a retired copy: the owner can still reconfigure minting, so the path is dormant, not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
