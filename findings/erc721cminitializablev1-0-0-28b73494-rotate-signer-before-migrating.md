---
id: erc721cminitializablev1-0-0-28b73494-rotate-signer-before-migrating
format: 2
title: Mint stops if the cosigner key moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: The mint needs the cosigner's signature; a cosigner that takes real code stops counting until the
  owner replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  name: ERC721CMInitializableV1_0_0
  code: verified
  code_url: https://etherscan.io/address/0x28b734946e13ce84af3d09e209c28b63467bb215#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb85e653e74060b092ef14c410d5fdf397bec856d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the cosigner with setCosigner before that key's account takes real code; setting the zero address
  turns the check off.
evidence_level: source
checks:
- id: flag
  source: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  file: contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol
  lines:
  - 419
  - 420
  has: if (getCosigner() != address(0)) {
  says: while a cosigner is set, the mint runs the cosigner check
  for:
  - evidence-1
  - justification
  - what
- id: cosigner-check
  source: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  file: contracts/common/Cosignable.sol
  lines:
  - 109
  - 113
  has: $.cosigner, getCosignDigest(minter, qty, true, timestamp, cosignNonce), signature
  says: the signature must come from the stored cosigner, over a digest that names it
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  file: contracts/common/Cosignable.sol
  line: 125
  has: revert InvalidCosignSignature();
  says: a signature matching neither digest reverts the mint
  for:
  - evidence-1
  - what
- id: set-cosigner
  source: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  file: contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol
  lines:
  - 286
  - 288
  has: function setCosigner(address cosigner) external override onlyOwner {
  says: only the owner replaces the cosigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-mint
  source: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  file: contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol
  lines:
  - 340
  - 342
  has: function ownerMint(uint32 qty, address to) external onlyOwner hasSupply(qty) {
  says: the owner mints without the cosigner check
  for:
  - evidence-1
  - what
- id: set-stages
  source: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  file: contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol
  lines:
  - 298
  - 300
  has: function setStages(MintStageInfo[] calldata newStages) external onlyOwner {
  says: only the owner installs mint stages
  for:
  - what
- id: has-supply
  source: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  file: contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol
  lines:
  - 105
  - 107
  has: if (totalSupply() + qty > _maxMintableSupply) revert NoSupplyLeft();
  says: no mint may take the supply above the cap
  for:
  - notes
- id: setup-guard
  source: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  file: contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol
  lines:
  - 244
  - 252
  has: ) external onlyOwner {
  says: setup is owner-only and carries no initializer guard
  for:
  - notes
- id: setup-cap
  source: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  file: contracts/nft/erc721m/ERC721CMInitializableV1_0_0.sol
  line: 257
  has: _maxMintableSupply = maxMintableSupply;
  says: setup overwrites the cap with the value the owner gives
  for:
  - notes
- id: ecdsa-empty
  source: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 68
  - 78
  has: if iszero(or(iszero(returndatasize()), xor(signer, mload(t)))) {
  says: an empty answer from the precompile fails the ECDSA branch
  for:
  - justification
  - what
- id: all-gas
  source: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 69
  - 76
  has: 1, // Address of `ecrecover`.
  says: the precompile gets all remaining gas, not a fixed amount
  for:
  - notes
- id: erc1271
  source: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 88
  - 110
  has: let f := shl(224, 0x1626ba7e)
  says: when ECDSA fails, the signer itself is asked for an ERC-1271 signature
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns empty output when the recovered account has real code
  for:
  - what
- id: owner
  call: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  fn: owner()(address)
  is: '0xb85e653e74060b092ef14c410d5fdf397bec856d'
  says: the owner that can set the cosigner and reopen the sale
  for:
  - action
  - evidence-2
  - what
- id: owner-live
  nonce: '0xb85e653e74060b092ef14c410d5fdf397bec856d'
  min: 1
  says: the owner account has sent transactions, so it is live
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0xb85e653e74060b092ef14c410d5fdf397bec856d'
  is: empty
  says: the owner is an account with no code of its own
  for:
  - evidence-2
  - what
- id: no-cosigner
  call: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  fn: getCosigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no cosigner is set, so the check is off
  for:
  - evidence-2
  - what
- id: cosigner-slot
  storage: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  slot: '0x7a773b7a6a1a56c71d7c444f8c85789ff8084674fcb1b3c236aa236aec141e00'
  is: 0
  says: the clone's own storage holds no cosigner
  for:
  - notes
- id: set-owner-call
  call: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  data: '0x020451380000000000000000000000000000000000000000000000000000000000000001'
  from: '0xb85e653e74060b092ef14c410d5fdf397bec856d'
  is: 0x
  says: the owner can set a cosigner at the block
  for:
  - action
  - what
- id: stranger
  call: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  data: '0x020451380000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x82b42900'
  says: 'another account is refused: only the owner can set the cosigner'
  for:
  - evidence-2
- id: mintable
  call: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  fn: getMintable()(bool)
  is: true
  says: the mint is switched on
  for:
  - notes
- id: supply
  call: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  fn: totalSupply()(uint256)
  is: 9777
  says: 9,777 tokens are minted
  for:
  - what
- id: cap
  call: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  fn: getMaxMintableSupply()(uint256)
  is: 9777
  says: the cap is 9,777, so the supply is at it
  for:
  - what
- id: no-supply
  call: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  fn: mint(uint32,uint32,bytes32[],uint256,bytes)
  args:
  - 1
  - 0
  - []
  - 0
  - 0x
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x800113cb'
  says: a mint of one token reverts with NoSupplyLeft at the cap
  for:
  - notes
- id: cap-up
  call: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  data: '0xac0f3d86000000000000000000000000000000000000000000000000000000000000271000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b85e653e74060b092ef14c410d5fdf397bec856d00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb85e653e74060b092ef14c410d5fdf397bec856d'
  is: 0x
  says: the owner can raise the cap to 10,000 at the block
  for:
  - what
- id: clone-code
  code: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  is: contract
  bytes: 44
  says: the clone runs 44 bytes of its own code
  for:
  - evidence-3
  - upgradeable
- id: clone-target
  bytecode: '0x28b734946e13ce84af3d09e209c28b63467bb215'
  has: 7300000000760644de6b7b40362288e944f41541215af4
  says: the clone delegatecalls one fixed implementation address
  for:
  - evidence-3
  - upgradeable
- id: no-upgrade
  selector: '0x00000000760644de6b7b40362288e944f4154121'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - evidence-3
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-28b73494, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: author a-28b73494 + refuter r-28b73494 agree: InfiniGods clone, cosigner unset and sale at cap but
    owner can reopen, clone not upgradeable, fix is setCosigner'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the clone runs the InfiniGods code, the cosigner slot is unset and the sale is at its cap, but the owner can set a cosigner and reopen, the clone cannot be upgraded, and a cosigner with code would stop the signed mint."
  claims: "5b5284408f60ec6c26061582350a64dfa87c0e462ef74f46883aff1576505460"
related: []
---

## What happens

Every mint but the owner's own needs the cosigner's signature while one is set. No cosigner is set and the supply is at its cap, but the owner can reopen the sale. A cosigner whose account takes real code stops counting, so the mint reverts until the key is replaced or the account answers ERC-1271.

## Evidence

- The [mint](https://etherscan.io/address/0x28b734946e13ce84af3d09e209c28b63467bb215#code) asks for the stored cosigner's signature while a cosigner is set; the owner's own mint skips the check.
- No [cosigner](https://etherscan.io/address/0x28b734946e13ce84af3d09e209c28b63467bb215#readContract) is set, and only the owner can set one; the owner is a live account.
- The [clone](https://etherscan.io/address/0x28b734946e13ce84af3d09e209c28b63467bb215#code) holds 44 bytes that delegate to a fixed implementation, so its owner cannot change the code.

## Reviewer notes

### Mechanism

mint and authorizedMint call _mintInternal (ERC721CMInitializableV1_0_0.sol lines 408-478). While getCosigner() is not zero it calls assertValidCosign (Cosignable.sol lines 100-126), which builds a digest over the clone's address, the minter, the quantity, a waive-fee flag, the stored cosigner, the timestamp, the chain id and the minter's mint count, and calls SignatureCheckerLib.isValidSignatureNow(cosigner, digest, signature). Solady's library recovers with ecrecover, forwarding all gas (lines 65-84), and when that does not return the signer it calls isValidSignature(bytes32,bytes) on the signer (lines 88-111). If neither digest matches, the mint reverts with InvalidCosignSignature (line 125). EIP-8151 makes the precompile return empty output for a recovered account whose raw code is neither empty nor a 7702 delegation, so a cosigner that adopts code falls to the ERC-1271 call; an account that does not answer it leaves both digests unmatched and every mint reverts. The cosigner sits in the clone's storage at slot 0x7a77...1e00; setCosigner (onlyOwner, line 286) replaces it. The clone's 44-byte code fixes the implementation address, so no upgrade can change this.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Cosigner unset at the block: getCosigner() is the zero address and the cosigner slot is zero, so the check is off. setCosigner is onlyOwner, the owner is an EOA with nonce 1,132, the call from the owner succeeds and from another address reverts Unauthorized: dormant, not closed.
- Ruled out: No mint runs at the block: totalSupply equals the 9,777 cap and a mint of one reverts NoSupplyLeft. setup is onlyOwner with no initializer guard and overwrites the cap (a call from the owner with 10,000 succeeds), and setStages is onlyOwner, so the owner can reopen the sale.
- Ruled out: The owner's own mint (ownerMint) skips the cosigner check and is gated only by onlyOwner and the supply; the cosigner check is the only place this contract compares a recovered address.
- Ruled out: The library forwards all remaining gas to the precompile (no fixed 3,000 gas), so this is not the fixed-gas issue and no call fails for gas alone.
- Ruled out: An EIP-7702 delegation at the cosigner still recovers under the change; only real code at that account breaks the check.
- Ruled out: The clone cannot be upgraded: 44 bytes delegatecall a fixed implementation and the implementation has no upgrade function, so the fix is setCosigner, not a code change.
- Ruled out: This row is one address: the header's copies is 1 and the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
