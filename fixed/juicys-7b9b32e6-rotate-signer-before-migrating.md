---
id: juicys-7b9b32e6-rotate-signer-before-migrating
format: 2
title: JuicyS mint approvals stop if a future signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant mint that fails only if the signer the owner sets takes real code; the owner can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b9b32e650b27cc705e9563d9c00beeb9d433e01'
  name: JuicyS
  code: verified
  code_url: https://etherscan.io/address/0x7b9b32e650b27cc705e9563d9c00beeb9d433e01#code
  copies: 1
  upgradeable: 'no'
  admin: '0x086aa508bfdd468868b8e77f8db37fae72e353b5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Before reopening a mint, set a signer without real code, and replace it with setMintRoundConfig before its
  account takes real code.
evidence_level: source
checks:
- id: cmp
  source: '0x7b9b32e650b27cc705e9563d9c00beeb9d433e01'
  file: src/MintRound.sol
  line: 96
  has: return ECDSA.recover(digest, signature) == mintConfig.approvalSigner;
  says: the approval is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: wl-gate
  source: '0x7b9b32e650b27cc705e9563d9c00beeb9d433e01'
  file: src/MintRound.sol
  lines:
  - 45
  - 47
  has: require(verifyWhitelistMintSignature(quantity, signature), "Invalid approval signature");
  says: whitelistMint requires the signed approval
  for:
  - evidence-1
  - what
- id: pub-gate
  source: '0x7b9b32e650b27cc705e9563d9c00beeb9d433e01'
  file: src/MintRound.sol
  lines:
  - 61
  - 63
  has: require(verifyPublicMintSignature(quantity, signature), "Invalid approval signature");
  says: publicMint requires the signed approval
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7b9b32e650b27cc705e9563d9c00beeb9d433e01'
  file: src/MintRound.sol
  lines:
  - 40
  - 43
  has: function setMintRoundConfig(MintRoundConfig calldata config) external onlyOwner {
  says: the owner replaces the whole mint config, signer included
  for:
  - action
  - evidence-2
  - justification
  - what
- id: config
  call: '0x7b9b32e650b27cc705e9563d9c00beeb9d433e01'
  fn: mintConfig()(bool,bool,uint64,uint64,uint64,uint64,uint256,uint256,address)
  is:
  - 'false'
  - 'false'
  - '0'
  - '0'
  - '0'
  - '0'
  - '0'
  - '0'
  - '0x0000000000000000000000000000000000000000'
  says: both rounds are closed, every cap and price is zero and no signer is set
  for:
  - evidence-2
  - what
- id: supply
  call: '0x7b9b32e650b27cc705e9563d9c00beeb9d433e01'
  fn: totalSupply()(uint256)
  is: '3999'
  says: 3,999 tokens exist
  for:
  - what
- id: cap
  source: '0x7b9b32e650b27cc705e9563d9c00beeb9d433e01'
  file: src/MintRound.sol
  line: 49
  has: require(totalSupply() + quantity <= maxSupply, "Exceed max supply");
  says: a signed mint cannot exceed the total cap
  for:
  - what
- id: max
  source: '0x7b9b32e650b27cc705e9563d9c00beeb9d433e01'
  file: src/JuicyS.sol
  line: 15
  has: uint256 public constant MAX_SUPPLY = 3999;
  says: the total cap is 3,999
  for:
  - what
- id: burn
  source: '0x7b9b32e650b27cc705e9563d9c00beeb9d433e01'
  file: src/MintRound.sol
  line: 86
  has: function devBurn(uint256[] calldata tokenIds) external onlyOwner {
  says: the owner can burn tokens
  for:
  - what
- id: burned
  source: '0x7b9b32e650b27cc705e9563d9c00beeb9d433e01'
  file: lib/ERC721A/contracts/ERC721A.sol
  line: 174
  has: return _currentIndex - _burnCounter - _startTokenId();
  says: burned tokens no longer count in totalSupply, which frees room under the cap
  for:
  - what
- id: owner
  call: '0x7b9b32e650b27cc705e9563d9c00beeb9d433e01'
  fn: owner()(address)
  is: '0x086aa508bfdd468868b8e77f8db37fae72e353b5'
  says: the owner is set and not the zero address
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x086aa508bfdd468868b8e77f8db37fae72e353b5'
  is: empty
  says: the owner is an account without code, which can call owner functions
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x7b9b32e650b27cc705e9563d9c00beeb9d433e01'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b9b32e6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: JuicyS (verified NFT): whitelistMint and publicMint recover an approval with ECDSA and compare
    it with the stored approvalSigner, with no ERC-1271 path. PQ-17, INFORMATIONAL (was LOW), liveness. Dormant
    at the block: both rounds are closed, no signer is set, the 3,999 cap is reached and the contract is not paused;
    the owner (a live account without code) can reopen with setMintRoundConfig and make room with devBurn. The action
    asks the owner to set a signer without real code when reopening and rotate it before migrating. whose left empty
    (holds nothing). Refuter agreed, no objection; no correction.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both mints compare ECDSA.recover with mintConfig.approvalSigner (MintRound.sol:96,103); config read at block shows rounds closed, signer zero, supply 3,999; owner EOA can reopen: dormant, as stated"
  claims: "f178c786916f722dddfe58b8f003e40b06ad5e3d63831fa6986afb49839c1cb9"
- who: "skylenet:T-01a263f0-012f-7646-b6a4-3f878c728e2b, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both mints compare ECDSA.recover with mintConfig.approvalSigner (MintRound.sol:96,103) and the config read at the block shows both rounds closed with no signer: dormant, as stated"
  claims: "f178c786916f722dddfe58b8f003e40b06ad5e3d63831fa6986afb49839c1cb9"
related: []
---

## What happens

JuicyS lets buyers mint when an approval, recovered with ECDSA, matches the signer in its mint settings. Minting is dormant: both rounds are closed, no signer is set and all 3,999 tokens exist. The owner can reopen it; a signer whose account then takes real code stops counting.

## Evidence

- [whitelistMint and publicMint](https://etherscan.io/address/0x7b9b32e650b27cc705e9563d9c00beeb9d433e01#code) require an ECDSA approval from the stored signer.
- [setMintRoundConfig](https://etherscan.io/address/0x7b9b32e650b27cc705e9563d9c00beeb9d433e01#code) lets the owner set the rounds and the signer; today both rounds are closed and no signer is set.

## Reviewer notes

### Mechanism

whitelistMint and publicMint (MintRound.sol 45-75) require their round flag, then verifyWhitelistMintSignature or verifyPublicMintSignature (92-104), which recover an EIP-712 digest over the caller and quantity with OpenZeppelin ECDSA and compare it with mintConfig.approvalSigner. Then round caps, the 3,999 total cap (maxSupply, set once in the constructor), per-address caps and the price. setMintRoundConfig (40-43, onlyOwner) replaces the whole config, signer included. At the block: both flags false, every cap and price zero, approvalSigner zero (ECDSA.recover reverts on a zero result, so nothing matches), not paused, totalSupply 3,999. Reopening needs the owner to set a config with a signer and to free supply with devBurn (86-90, onlyOwner): ERC721A totalSupply subtracts burned tokens. The owner is an account with no code, so it can act.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the verify functions (MintRound.sol 92-104) have none.
- Ruled out: closed for good: the owner, an account without code, can set a new config and free supply with devBurn.
- Ruled out: a direct twin: devMint (MintRound.sol 81-84) is owner-only, a different act from a buyer's mint.
- Ruled out: a current signer to warn: none is set at the block, so the notice is to the owner who would set one.
- Ruled out: proxies running this code: the dossier lists no proxy or copy pointing here.
- Ruled out: a failure under the change alone: the recovery forwards all gas through Solidity's ecrecover and the dossier lists no replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
