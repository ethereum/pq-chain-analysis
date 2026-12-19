---
id: pendleerc20sy-54264c1b-signed-shortcut-lost
format: 2
title: SY-REZtake holders lose permit when their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; a direct approve still sets the same approval.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  name: PendleERC20SY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x54264c1b0355c71a678d5a171ca796429ddcb4f4#code
  copies: 3
  family: 88e5ffac5584af928df4d3c9cfbbe00a
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Approve spenders by calling the token directly before moving your account to real code; permit will stop
  working.
evidence_level: source
checks:
- id: code
  code: '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  is: contract
  says: the address runs contract code at the block
  for:
  - notes
- id: sel
  selector: '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed runtime code exposes the same permit function as the verified source
  for:
  - notes
- id: permit
  source: '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 34
  - 52
  has: function permit(
  says: permit takes the owner, spender, value and a signature, and sets that approval
  for:
  - evidence-1
  - what
- id: recover
  source: '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the permit signature is recovered with the ECDSA helper
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 50
  has: require(signer == owner
  says: the approval is set only when the recovered signer is the named owner
  for:
  - evidence-1
  - what
- id: precompile
  source: '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the helper calls the ecrecover precompile, which the change stops answering for accounts with real code
  for:
  - evidence-1
  - what
- id: approve
  source: '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  line: 129
  has: function approve(address spender, uint256 amount) external virtual override returns (bool)
  says: a holder sets the same approval by calling approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sym
  call: '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  fn: symbol()(string)
  is: SY-REZtake
  says: the token at this address is SY-REZtake
  for:
  - what
- id: supply
  call: '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  fn: totalSupply()(uint256)
  is: '10593376251982072026255'
  says: the token has outstanding supply, about 10,593.37 with 18 decimals
  for:
  - whose
- id: selfbal
  call: '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  is: 0
  says: the contract itself holds none of its own token
  for:
  - notes
- id: escrow
  call: '0x3b50805453023a91a8bf641e279401a0b23fa6f9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  is: '10593376251982072026255'
  says: the contract holds the wrapped asset in escrow, one to one with the outstanding supply
  for:
  - whose
- id: yield
  call: '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  fn: yieldToken()(address)
  is: '0x3B50805453023a91a8bf641e279401a0b23FA6F9'
  says: the token wraps a single underlying asset
  for:
  - notes
- id: owner
  call: '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the owner key at the block; its only powers are pause and ownership transfer
  for:
  - notes
- id: pendle
  source: '0x54264c1b0355c71a678d5a171ca796429ddcb4f4'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/PendleERC20SY.sol
  line: 6
  has: contract PendleERC20SY is SYBase {
  says: 'the verified source names Pendle: this is Pendle''s standardised-yield wrapper'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-54264c1b-2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY token (verified source): the permit recovers with the ecrecover precompile (PendleERC20Permit.sol
    line 49) so it fails for holders whose accounts take real code, while the direct approve path (PendleERC20.sol
    line 129) still works — PQ-19, INFORMATIONAL (the row was LOW): the migration-notice shape, every sentence backed
    by re-runnable checks. The header keeps the tool''s value 0 (REZ is not in tokens.json) but the escrow check
    shows the address holds 10,593.37 wrapped REZ, 1:1 with the SY supply — that is users'' money. project pendle
    rests on a source check of the verified contract-name line only; a repo or docs ref would be stronger. The family
    has 3 addresses with this code; this card covers only 0x5426...4f4 (2 calls in 90 days), so the other two copies
    still need their own rows (a copy-hunt item for the lead). Refuters: both agreed with no objections (the first
    re-reading the permit/require and approve paths, the ERC-1271 absence and the escrow read; the second re-checking
    the recovery compare, the signature-free approve, and the escrow-equals-supply whose backing); reader settled
    from the sheet.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via the ecrecover precompile and requires the owner (PendleERC20Permit.sol:49-50), so it reverts for real-code accounts, while approve (PendleERC20.sol:129) keeps the act: PQ-19 as defined."
  claims: "229a1952d740b6e9a731065c2183572ef7faaf2622a16c49cb93ada704ba142d"
related: []
---

## What happens

The SY-REZtake token lets holders set spending approvals with an ECDSA permit signature. After the change, permit fails for a holder whose account takes real code; an EIP-7702 delegation still works. The holder can still approve by calling the token directly, so only a way of signing is lost.

## Evidence

- permit recovers the signer with the precompile and requires it to be the owner before setting the approval: [verified source](https://etherscan.io/address/0x54264c1b0355c71a678d5a171ca796429ddcb4f4#code)
- The same approval is available by calling approve from the holder's own address, with no signature: [verified source](https://etherscan.io/address/0x54264c1b0355c71a678d5a171ca796429ddcb4f4#code)

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 34-53) builds the Permit struct hash with the token's EIP-712 domain and the owner's nonce (line 45), hashes it as typed data (line 47), and recovers the signer with ECDSA.recover(hash, v, r, s) at line 49; OpenZeppelin's ECDSA calls the ecrecover precompile directly (ECDSA.sol line 139). Line 50 requires the recovered signer to equal the owner argument, and line 52 sets the approval through _approve. Under EIP-8151 the precompile returns nothing for an account that holds real code, so the require fails and permit reverts for owners whose accounts take real code; an EIP-7702 delegation still recovers, and a reverted permit consumes no nonce. The same approval needs no signature: approve (PendleERC20.sol lines 129-131) reads msg.sender and calls _approve. The token is deployed directly (no proxy, not upgradeable); the owner's only powers are pause/unpause and transferOwnership (SYBase.sol lines 162-167, BoringOwnableUpgradeable.sol lines 23-49), which never touch approvals, so no key and no upgrade can remove or restore permit. State read at the block: symbol SY-REZtake, total supply 10,593.37 with 18 decimals, the contract holds none of its own token, and it holds 10,593.37 of the wrapped asset 0x3B50805453023a91a8bf641e279401a0b23FA6F9 (symbol REZ, read at the block) in escrow, one to one with the supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: No ERC-1271 path: the verified source set for this address contains no isValidSignature and no 0x1626ba7e handling; the only signature check is permit's recovery.
- Ruled out: Not a fixed-gas row: the recovery passes no gas argument to the precompile, and the scanner recorded no constant gas for the recovery (ec_gas_const null).
- Ruled out: Not a re-checked signature: permit is verified once, in the same call that sets the approval; nothing checks the signature again later, so this is not a voucher, channel proof or fraud proof.
- Ruled out: In use here: the study's read shows 2 calls to this address in the 90 days to the block, and the token has its own live state (symbol, supply, escrow); the family lists 3 addresses with this code, and this card covers only this address.
- Ruled out: No sender-gas-limit row: the dossier lists no replay for this family, and the recovery uses no fixed gas, so no call of this token fails on a 3,000-gas stipend.
- Ruled out: value: the tool read 0 ETH and no priced tokens at this address (the escrowed underlying is not in the study's priced list); no sentence on the card rests on holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
