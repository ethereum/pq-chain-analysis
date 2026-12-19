---
id: gateway-5e0218f6-rotate-signer-before-migrating
format: 2
title: Gateway signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code; the owner can replace that signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e0218f60e81e1e5d1626769befab4ea7d8235dd'
  name: Gateway
  code: verified
  code_url: https://etherscan.io/address/0x5e0218f60e81e1e5d1626769befab4ea7d8235dd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace a signer with addSigners and removeSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5e0218f60e81e1e5d1626769befab4ea7d8235dd'
  file: src/Gateway.sol
  line: 529
  has: address recovered = digest.recover(sigs[i].signature);
  says: each contribution is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5e0218f60e81e1e5d1626769befab4ea7d8235dd'
  file: src/Gateway.sol
  lines:
  - 531
  - 534
  has: if (recovered == signers[j] && !seen[j]) {
  says: a recovered address counts once if it is a stored signer
  for:
  - evidence-1
  - what
- id: threshold
  source: '0x5e0218f60e81e1e5d1626769befab4ea7d8235dd'
  file: src/Gateway.sol
  line: 540
  has: return valid >= signatureThreshold;
  says: the call passes only when signatureThreshold signers have signed
  for:
  - evidence-1
  - what
- id: k
  call: '0x5e0218f60e81e1e5d1626769befab4ea7d8235dd'
  fn: signatureThreshold()(uint256)
  is: '2'
  says: the threshold is 2 at the block
  for:
  - evidence-1
  - what
- id: signers
  call: '0x5e0218f60e81e1e5d1626769befab4ea7d8235dd'
  fn: getSignerCount()(uint256)
  is: '3'
  says: three signers are stored at the block
  for:
  - what
- id: ozrecover
  source: '0x5e0218f60e81e1e5d1626769befab4ea7d8235dd'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty ecrecover result is an invalid signature
  for:
  - what
- id: ozthrow
  source: '0x5e0218f60e81e1e5d1626769befab4ea7d8235dd'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 124
  - 126
  has: _throwError(err, errorArg);
  says: recover reverts on an invalid signature instead of returning
  for:
  - what
- id: add
  source: '0x5e0218f60e81e1e5d1626769befab4ea7d8235dd'
  file: src/Gateway.sol
  line: 169
  has: function addSigners(address[] calldata newSigners) external onlyOwner {
  says: the owner can add signers
  for:
  - action
  - evidence-3
  - justification
- id: remove
  source: '0x5e0218f60e81e1e5d1626769befab4ea7d8235dd'
  file: src/Gateway.sol
  line: 181
  has: function removeSigner(address signer) external onlyOwner {
  says: the owner can remove a signer
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0x5e0218f60e81e1e5d1626769befab4ea7d8235dd'
  fn: owner()(address)
  is: '0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
- id: ownernonce
  nonce: '0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d'
  is: 60
  says: the owner key has sent 60 transactions and is live
  for:
  - evidence-3
  - justification
- id: usetx
  tx: '0x3079392e136c726a8f14272f264fa187e64997d4e85e07bb9e6f338c36e0ed69'
  to: '0x5e0218f60e81e1e5d1626769befab4ea7d8235dd'
  ok: true
  says: a call to this gateway that succeeded
  for:
  - evidence-2
- id: mintsel
  selector: '0x5e0218f60e81e1e5d1626769befab4ea7d8235dd'
  fn: mintNft((string,uint32,uint64,address,bytes32,uint16,(bytes,uint256)[]))
  says: 0xe57cc35b, the selector of that transaction, is mintNft
  for:
  - evidence-2
- id: mintuser
  source: '0x5e0218f60e81e1e5d1626769befab4ea7d8235dd'
  file: src/Gateway.sol
  line: 105
  has: address ethereumUserAddress; // receives the collateral claim
  says: the collateral records are minted to users
  for:
  - whose
- id: res-gw
  call: '0x9cf3254393551437238c75255af876b6fe4c6dc1'
  fn: gateway()(address)
  is: '0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d'
  says: the Reserve's gateway at the block is the owner EOA, not this contract
  for:
  - what
- id: res-refuses
  call: '0x9cf3254393551437238c75255af876b6fe4c6dc1'
  fn: consumeAttestedMint(uint256)()
  args:
  - 1
  from: '0x5e0218f60e81e1e5d1626769befab4ea7d8235dd'
  reverts_with: 'Reserve: caller is not gateway'
  says: the Reserve refuses calls from this gateway
  for:
  - what
- id: res-setgw
  selector: '0x9cf3254393551437238c75255af876b6fe4c6dc1'
  fn: setGateway(address)
  says: the Reserve has a setGateway function
  for:
  - what
- id: res-owner
  call: '0x9cf3254393551437238c75255af876b6fe4c6dc1'
  fn: owner()(address)
  is: '0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d'
  says: the Reserve's owner is the same live key
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5e0218f6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the gateway does not mint or settle at the block; the Reserve''s gateway is the owner
    EOA and it refuses this address (''caller is not gateway''). The card should say the signed paths are dormant
    until the owner points the Reserve back with setGateway (the card was edited after this answer)'
- who: reader-83, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gateway: mints and settles Bitcoin collateral records when 2 of 3 stored signers sign with ECDSA
    (OpenZeppelin recover, no ERC-1271); the owner (live key) replaces signers with addSigners and removeSigner.
    Migration notice, PQ-17, INFORMATIONAL (from LOW). Refuter objected that the paths are idle; reader''s correction:
    What happens now says the Reserve names the owner''s key as its gateway (it refuses this address) and that key
    can switch it back with setGateway, with the refuter''s four checks; sentence 2 shortened.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gateway.sol 529-537 counts ECDSA-recovered stored signers up to 2; res-gw and res-refuses show the Reserve names another gateway, which its owner can reset (res-setgw)"
  claims: "30aecf3851345c406cf441b6c949832197dd1bd7489739cbb9f7b10cf2797435"
related: []
---

## What happens

This gateway mints and settles Bitcoin collateral records when 2 of its 3 stored signers sign with ECDSA. A signer whose account takes real code makes the call revert; an EIP-7702 delegation keeps working. It is idle: its Reserve names the owner's key as gateway, and that key can switch it back.

## Evidence

- [_verifyContributions](https://etherscan.io/address/0x5e0218f60e81e1e5d1626769befab4ea7d8235dd#code) recovers each signature with ECDSA and counts it only if it matches a stored signer, up to the threshold of 2.
- [A mintNft transaction](https://etherscan.io/tx/0x3079392e136c726a8f14272f264fa187e64997d4e85e07bb9e6f338c36e0ed69) went through this signed path successfully.
- The [owner](https://etherscan.io/address/0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d), a key that has sent 60 transactions, can add and remove signers.

## Reviewer notes

### Mechanism

mintNft, claimCollateralForRefresh and mintAndBurnNfts each call _verifyContributions (Gateway.sol, lines 514-541). It rebuilds an EIP-191 digest per contribution, recovers it with OpenZeppelin ECDSA.recover (line 529), and counts the recovered address once if it is in the stored signers array (lines 531-537), until signatureThreshold is reached. At the block the array holds three plain keys with no code and the threshold is 2. ECDSA.recover reverts with ECDSAInvalidSignature when ecrecover gives address(0) (ECDSA.sol lines 124-126 and 190-192), so under EIP-8151 a contribution from a signer with real code reverts the whole call instead of being skipped; the submitter has to leave it out, and the two other signers still reach 2. The owner, an EOA, adds signers with addSigners (lines 169-179), removes them with removeSigner (lines 181-192) and sets the threshold (lines 194-199), all onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: _verifyContributions has none (lines 514-541).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover through Solidity's ecrecover, which forwards all gas; the dossier lists no replays.
- Ruled out: a closed path: attestedMintEnabled is true at the block, the threshold is 2 and three signers are set; mintAndBurnNfts and claimCollateralForRefresh do not read attestedMintEnabled.
- Ruled out: a direct path that replaces the signed one: spvFinalize mints without signatures but only for spvAdapter, which is the zero address at the block; claimCollateralForWithdrawal and claimCollateralForLiquidation are direct calls for other acts.
- Ruled out: signers already with code: the three signers hold no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
