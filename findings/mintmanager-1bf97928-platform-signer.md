---
id: mintmanager-1bf97928-platform-signer
format: 2
title: Highlight's MintManager mints any signed claim on one forgeable platform key
status: confirmed
severity: MEDIUM
justification: A forged platform key mints tokens at any price on collections that use it; only an upgrade changes the scheme.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26640000
contract:
  address: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  name: "MintManager"
  project: highlight
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1bf979282181f2b7a640d17ab5d2e25125f2de5e#code
  proxy_of: "0xf97379eca4f9e58626ea108a88f50448bc0411db"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe637e568e1e12a45528aa4069fe200e4276c8ae5"
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade MintManager to verify mint claims with a post-quantum scheme; another ECDSA executor key does not help.
evidence_level: executed
checks:
- id: recover-num
  source: "0xf97379eca4f9e58626ea108a88f50448bc0411db"
  file: contracts/mint/MintManager.sol
  lines: [1476, 1479]
  has: ").recover(signature);"
  says: gatedNumMint claims are recovered with ECDSA over the EIP-712 hash
  for: [what, evidence-1]
- id: check-num
  source: "0xf97379eca4f9e58626ea108a88f50448bc0411db"
  file: contracts/mint/MintManager.sol
  line: 1265
  has: "!_platformExecutors.contains(signer) ||"
  says: the recovered signer must be in the platform executor set
  for: [what, evidence-1, justification]
- id: recover-series
  source: "0xf97379eca4f9e58626ea108a88f50448bc0411db"
  file: contracts/mint/MintManager.sol
  line: 1488
  has: "return _hashTypedDataV4(keccak256(_seriesClaimABIEncoded(claim))).recover(signature);"
  says: series claims for gatedSeriesMintChooseToken are recovered the same way
  for: [what, notes]
- id: check-series
  source: "0xf97379eca4f9e58626ea108a88f50448bc0411db"
  file: contracts/mint/MintManager.sol
  line: 1301
  has: "!_platformExecutors.contains(signer) ||"
  says: series claims also need a signer from the executor set
  for: [notes]
- id: claim-fields
  source: "0xf97379eca4f9e58626ea108a88f50448bc0411db"
  file: contracts/mint/MintManager.sol
  lines: [1030, 1039]
  has: "claim.pricePerToken,"
  says: the sale price, payment recipient and collection come from the signed claim
  for: [what, notes]
- id: executor
  call: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  fn: isPlatformExecutor(address)(bool)
  args: ["0x308c9392223c1e283de54558e99344437ff623d2"]
  is: true
  says: this account is a platform executor at the block
  for: [what, evidence-2, notes]
- id: executor-count
  storage: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  slot: 164
  is: 1
  says: the executor set holds one account
  for: [what, evidence-2, notes]
- id: executor-member
  storage: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  slot: "0xe434dc35da084cf8d7e8186688ea2dacb53db7003d427af3abf351bd9d0a4e8d"
  is: "0x000000000000000000000000308c9392223c1e283de54558e99344437ff623d2"
  says: the one member of the executor set is that account
  for: [evidence-2, notes]
- id: executor-key
  code: "0x308c9392223c1e283de54558e99344437ff623d2"
  is: empty
  says: the executor is a key with no code
  for: [what, evidence-2, justification]
- id: executor-signed
  nonce: "0x308c9392223c1e283de54558e99344437ff623d2"
  min: 1
  says: the executor key has sent a transaction, so its public key is on chain
  for: [evidence-2, notes]
- id: forged-mint
  call: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  data: "0x7ced595c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d427804a5a8d788c898a3a163ce6ea1139bb13c3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b49d2001111111111111111111111111111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041219f99cd3e85eebf4a6bd7c18d8be92e3455ddced7db535418473e044bb48034205c9f0427cd0d24c372b86e5444bb828e10e59a7552736fbb4579cfee17bf1b1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override:
    "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e":
      stateDiff:
        "0x54a484523fed5e007a25dfc61bbe7865c08bb4cb99706c4a17aa4fbbd49afe6e": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0x31bfd198bc59ec2379a5fb57f26b5ef3ad126848":
      code: "0x60406000f3"
  is: "0x"
  says: with a test key in the executor set and the fee oracle stubbed to zero, its claim mints 5 tokens for free
  for: [what, evidence-3, notes]
- id: forged-reaches-payment
  call: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  data: "0x7ced595c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d427804a5a8d788c898a3a163ce6ea1139bb13c3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b49d2001111111111111111111111111111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041219f99cd3e85eebf4a6bd7c18d8be92e3455ddced7db535418473e044bb48034205c9f0427cd0d24c372b86e5444bb828e10e59a7552736fbb4579cfee17bf1b1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override:
    "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e":
      stateDiff:
        "0x54a484523fed5e007a25dfc61bbe7865c08bb4cb99706c4a17aa4fbbd49afe6e": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0xfc512fde"
  says: without the stub the forged claim passes every claim check and stops at the unpaid platform mint fee
  for: [what, notes]
- id: unsigned-refused
  call: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  data: "0x7ced595c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d427804a5a8d788c898a3a163ce6ea1139bb13c3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b49d2001111111111111111111111111111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041219f99cd3e85eebf4a6bd7c18d8be92e3455ddced7db535418473e044bb48034205c9f0427cd0d24c372b86e5444bb828e10e59a7552736fbb4579cfee17bf1b1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xed3c247c"
  says: the same claim from a key outside the executor set is refused as an invalid claim
  for: [what, evidence-3, notes]
- id: fee
  call: "0x31bfd198bc59ec2379a5fb57f26b5ef3ad126848"
  fn: getClassicVectorMintFeeCap(bytes32,uint256,address,address,address)(uint256,bool)
  args: ["0x2222222222222222222222222222222222222222222222222222222222222222", 1, "0x000000000000000000000000000000000000dead", "0x0000000000000000000000000000000000000000", "0xd427804a5a8d788c898a3a163ce6ea1139bb13c3"]
  is: [800000000000000, false]
  says: the platform fee for one token on that collection is 0.0008 ETH, from the fee oracle and not the claim
  for: [notes]
- id: fee-oracle
  storage: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  slot: 170
  is: "0x00000000000000000000000031bfd198bc59ec2379a5fb57f26b5ef3ad126848"
  says: the fee oracle stubbed in the test is the one MintManager uses
  for: [notes]
- id: collection-mints
  logs: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  topic: "0x981414aed4973b05aa301314dc13a5a4077f24490497b98bc270852581c1c578"
  from: 26626037
  to: 26626037
  min: 1
  has: "d427804a5a8d788c898a3a163ce6ea1139bb13c3"
  says: MintManager minted on the tested collection at block 26,626,037
  for: [evidence-3, notes]
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"]
  is: 800000000000000
  says: MintManager holds 0.0008 ETH at the block
  for: [whose, notes]
- id: fee-stays
  source: "0xf97379eca4f9e58626ea108a88f50448bc0411db"
  file: contracts/mint/MintManager.sol
  lines: [800, 804]
  has: "processNumMint{ value: msg.value - _platformFee }("
  says: a mechanic mint forwards only the part of msg.value above the platform fee, so the fee stays in MintManager
  for: [whose, notes]
- id: platform-withdraw
  source: "0xf97379eca4f9e58626ea108a88f50448bc0411db"
  file: contracts/mint/MintManager.sol
  lines: [1110, 1111]
  has: "function withdrawNativeGasToken(uint256 amountToWithdraw) external onlyPlatform {"
  says: the platform address alone withdraws the native balance MintManager holds as owed to the platform
  for: [whose, notes]
- id: set-executor
  source: "0xf97379eca4f9e58626ea108a88f50448bc0411db"
  file: contracts/mint/MintManager.sol
  line: 581
  has: "function addOrDeprecatePlatformExecutor(address _executor) external onlyOwner {"
  says: the owner can add or remove executor addresses, which are still checked with ECDSA
  for: [justification, action, notes]
- id: upgrade
  source: "0xf97379eca4f9e58626ea108a88f50448bc0411db"
  file: contracts/mint/MintManager.sol
  line: 1226
  has: "function _authorizeUpgrade(address) internal override onlyOwner {}"
  says: the owner can upgrade the implementation
  for: [justification, action, notes]
- id: owner
  call: "0x1bf979282181f2b7a640d17ab5d2e25125f2de5e"
  fn: owner()(address)
  is: "0xe637e568e1e12a45528aa4069fe200e4276c8ae5"
  says: the owner is the Highlight Safe
  for: [justification, action, notes]
- id: owner-threshold
  call: "0xe637e568e1e12a45528aa4069fe200e4276c8ae5"
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two signatures
  for: [notes]
- id: owner-owners
  call: "0xe637e568e1e12a45528aa4069fe200e4276c8ae5"
  fn: getOwners()(address[])
  is: ["0x259025fd2c6db9816dfb3258853aaadd9e3f0821", "0x8cbcbd492eea3de7bdf223cfbee8d417f5e73b50"]
  says: the owner Safe has two owners
  for: [notes]
- id: team
  ref: "https://github.com/highlightxyz/hl-evm-contracts/blob/1141c57475e37ab1ab1bf05948d070ad2df1736f/protocol-addresses.json#L4"
  says: Highlight's repository lists this address as its Ethereum MintManager
  for: [project]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gatedNumMint and series claims recovered with ECDSA and checked against a one-key executor set; 719 vectors on 542 collections; holds 0.0008 ETH platform fee, whose operator; owner Safe threshold 2 can upgrade."
  claims: "4d860ad36c93e7a2711ea446e7f9920977542ddf1ddfcc39b53686a10eb43fbf"
related:
- mintmanager-1bf97928-rotate-signer-before-migrating
---
## What happens

Highlight's MintManager mints a gated claim when the platform's one executor key has signed it, checked with ECDSA. The claim sets the collection, buyer, price and amount. A quantum attacker with the key signs claims that mint any amount for free on collections that let MintManager mint.

## Evidence

- [gatedNumMint](https://etherscan.io/address/0xf97379eca4f9e58626ea108a88f50448bc0411db#code) recovers the claim signer with ECDSA (lines 1476-1479) and requires it to be a platform executor (line 1265).
- The executor set holds one account, [a key with no code](https://etherscan.io/address/0x308c9392223c1e283de54558e99344437ff623d2) that has sent a transaction, so its public key is known.
- With a test key put in that set, a claim it signed mints 5 tokens at no price on a [collection](https://etherscan.io/address/0xd427804a5a8d788c898a3a163ce6ea1139bb13c3) MintManager mints for.

## Reviewer notes

### Mechanism

gatedNumMint (line 1019) and gatedSeriesMintChooseToken (line 980) recover the EIP-712 claim signer (lines 1476-1479, 1488) and require it in the executor set (lines 1265, 1301), with the claim's own nonce, expiry and caps. The price, payment recipient, collection and amount come from the claim (lines 1030-1039); the platform mint fee comes from the fee oracle (0.0008 ETH per token on the tested collection). The executor set holds one account (slot 164 length 1, its member and isPlatformExecutor read at the block), a key with no code that has sent a transaction. addOrDeprecatePlatformExecutor (line 581) changes which addresses are trusted, still under ECDSA; the scheme changes by an upgrade (_authorizeUpgrade onlyOwner, line 1226) by the owner, a Safe with threshold 2 and two owners: a fix by upgrade, MEDIUM. What a forger skips is the creator's sale price on every collection that lets MintManager mint.

### Checks

- Signed-path test at the block: the executor set's index slot for a test key set to 1 and the fee oracle replaced by code returning zero; gatedNumMint with a claim signed by the test key, price 0, 5 tokens, on collection 0xd427804a, succeeds. Without the stub it reverts InvalidPaymentAmount (the fee), past the claim checks; with real state it reverts InvalidClaim. The path is live at the block: nothing else stopped the call.
- That collection received a MintManager mint at block 26,626,037.
- Collections: 719 vectors on 542 collections are registered at MintManager in the explorer's log index: 601 edition and series vectors on 464 collections (EditionVectorCreated, SeriesVectorCreated), whose gated claims check the executor set, and 118 mechanic vectors on 86 collections (MechanicVectorRegistered), where the mechanic decides whether it asks the same set.
- Value: MintManager holds 0.0008 ETH at the block (held, Multicall3 getEthBalance). It is the platform mint fee kept from mechanic mints, which forwards only msg.value above the fee (fee-stays); the platform address alone withdraws it (platform-withdraw): operator.
- Owner, Safe threshold and owners read through calls; the deployment list in Highlight's repository names this address.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3246.
- 2026-12-17: confirmed for #3273 (DeepSeek): whose operator (0.0008 ETH fee owed to the platform); 542 collections carry a MintManager vector.
