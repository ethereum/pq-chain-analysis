---
id: gateway-5e0218f6-signer-quorum
format: 2
title: "Bitcoin collateral gateway settles on two of three ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys mint false Bitcoin records once the reserve names this gateway; three users have collateral in it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5e0218f60e81e1e5d1626769befab4ea7d8235dd"
  name: "Gateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5e0218f60e81e1e5d1626769befab4ea7d8235dd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Don't point the reserve back to this gateway; use one that checks post-quantum signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0x5e0218f60e81e1e5d1626769befab4ea7d8235dd"
  file: "src/Gateway.sol"
  line: 529
  has: "address recovered = digest.recover(sigs[i].signature);"
  says: "each contribution is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x5e0218f60e81e1e5d1626769befab4ea7d8235dd"
  file: "src/Gateway.sol"
  lines: [531, 534]
  has: "if (recovered == signers[j] && !seen[j]) {"
  says: "a recovered address counts once if it is a stored signer"
  for:
  - evidence-1
  - what
- id: "threshold"
  source: "0x5e0218f60e81e1e5d1626769befab4ea7d8235dd"
  file: "src/Gateway.sol"
  line: 540
  has: "return valid >= signatureThreshold;"
  says: "the call passes only when signatureThreshold signers have signed"
  for:
  - evidence-1
- id: "k"
  call: "0x5e0218f60e81e1e5d1626769befab4ea7d8235dd"
  fn: "signatureThreshold()(uint256)"
  is: "2"
  says: "the threshold is 2 at the block"
  for:
  - evidence-1
  - what
- id: "usetx"
  tx: "0x3079392e136c726a8f14272f264fa187e64997d4e85e07bb9e6f338c36e0ed69"
  to: "0x5e0218f60e81e1e5d1626769befab4ea7d8235dd"
  ok: true
  says: "a call to this gateway that succeeded"
  for:
  - evidence-2
- id: "mintsel"
  selector: "0x5e0218f60e81e1e5d1626769befab4ea7d8235dd"
  fn: "mintNft((string,uint32,uint64,address,bytes32,uint16,(bytes,uint256)[]))"
  says: "0xe57cc35b, the selector of that transaction, is mintNft"
  for:
  - evidence-2
- id: "signers"
  call: "0x5e0218f60e81e1e5d1626769befab4ea7d8235dd"
  fn: "getSignerCount()(uint256)"
  is: "3"
  says: "three signers are stored at the block"
  for:
  - what
- id: "res-gw"
  call: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  fn: "gateway()(address)"
  is: "0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d"
  says: "the Reserve's gateway at the block is the owner EOA, not this contract"
  for:
  - what
- id: "res-refuses"
  call: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  fn: "consumeAttestedMint(uint256)()"
  args: [1]
  from: "0x5e0218f60e81e1e5d1626769befab4ea7d8235dd"
  reverts_with: "Reserve: caller is not gateway"
  says: "the Reserve refuses calls from this gateway"
  for:
  - justification
  - action
- id: "res-owner"
  call: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  fn: "owner()(address)"
  is: "0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d"
  says: "the Reserve's owner is the same live key"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x5e0218f60e81e1e5d1626769befab4ea7d8235dd"
  fn: "owner()(address)"
  is: "0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "recorded-1"
  call: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  fn: "getCustomerTotalCollateral(address)(uint64)"
  args: ["0x808b6a19cc7f0a7afaebc79bfc5e9753ec61f3cf"]
  is: 500
  says: "collateral recorded for this account, in satoshis"
  for: [justification, notes]
- id: "recorded-2"
  call: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  fn: "getCustomerTotalCollateral(address)(uint64)"
  args: ["0x958ccaab2dc82b9a4df71070bc4ec5ce1dc8afce"]
  is: 153
  says: "collateral recorded for this account, in satoshis"
  for: [justification, notes]
- id: "recorded-3"
  call: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  fn: "getCustomerTotalCollateral(address)(uint64)"
  args: ["0xaaa9097379c101031381ffdcc23ddf42c6cfabce"]
  is: 500
  says: "collateral recorded for this account, in satoshis"
  for: [justification, notes]
- id: "point-back"
  call: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  data: "0x90646b4a0000000000000000000000005e0218f60e81e1e5d1626769befab4ea7d8235dd"
  from: "0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d"
  is: "0x"
  says: "the Reserve's owner can name this gateway again in one call"
  for: [justification, action, notes]
- id: "point-back-other"
  call: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  data: "0x90646b4a0000000000000000000000005e0218f60e81e1e5d1626769befab4ea7d8235dd"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: "claim-path"
  source: "0x5e0218f60e81e1e5d1626769befab4ea7d8235dd"
  file: "src/Gateway.sol"
  line: 384
  has: "claimId = reserve.createClaim("
  says: "a customer's withdrawal claim also goes through this gateway to the Reserve"
  for: [justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyContributions recovers with ECDSA (529) and counts stored signers to threshold 2 (531-540); the Reserve's gateway is its owner and it refuses this contract"
  claims: "59d03ef9481bfee5eedc9d63d882c6429a91efd1497a1813f8de0700bb044c54"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM as if open: three accounts keep recorded collateral (recorded-1 to -3) whose claims run through this gateway (claim-path); the owner names only ECDSA signers."
  claims: "a7b76811847cc4fd82fdc9fcd63d25ec226ce4db38340155df57cd218a3cb6ca"
related:
- gateway-5e0218f6-rotate-signer-before-migrating
---

## What happens

This gateway mints and settles records of Bitcoin collateral when two of its three signers approve with ECDSA. The reserve it works with now obeys another account, so forged signatures change nothing today. The owner can point the reserve back.

## Evidence

- [_verifyContributions](https://etherscan.io/address/0x5e0218f60e81e1e5d1626769befab4ea7d8235dd#code) recovers each signature with ECDSA and counts it only if it matches a stored signer, up to the threshold of 2.
- [A mintNft transaction](https://etherscan.io/tx/0x3079392e136c726a8f14272f264fa187e64997d4e85e07bb9e6f338c36e0ed69) went through this signed path successfully.

## Reviewer notes

### Mechanism

mintNft, claimCollateralForRefresh and mintAndBurnNfts each call _verifyContributions (Gateway.sol, lines 514-541). It rebuilds an EIP-191 digest per contribution, recovers it with OpenZeppelin ECDSA.recover (line 529), and counts the recovered address once if it is in the stored signers array (lines 531-537), until signatureThreshold is reached. The owner, an EOA, adds signers with addSigners (lines 169-179), removes them with removeSigner (lines 181-192) and sets the threshold (lines 194-199), all onlyOwner. The signed path is dormant: the Reserve names its owner, one live key, as gateway and refuses this contract, and that owner can point it back. Rated MEDIUM (exposure rubric, step 3) as if it were open (the census on #5908): a customer's own withdrawal claim goes through this gateway too (Gateway.sol 354-384), and three accounts still have collateral recorded (500, 153 and 500 satoshis), which they can't claim here while the reserve refuses it. The owner can only name other ECDSA signers; the fix is a gateway with a post-quantum check that the reserve names.

### Checks

- eth_getCode at block 26,700,000: 12,536 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d
- Sourcify for 0x5e0218f60e81e1e5d1626769befab4ea7d8235dd: verified, name Gateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the reopening condition named.
- 2026-12-28: LOW to MEDIUM for #5908 (the census ruling on closed paths, 2026-12-28): three accounts' withdrawal claims go through the same gateway.
