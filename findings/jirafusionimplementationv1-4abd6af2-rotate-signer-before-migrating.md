---
id: jirafusionimplementationv1-4abd6af2-rotate-signer-before-migrating
format: 2
title: Jira Fusion mints stop if its signer key moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key moves to real code; the owner can replace it first with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4abd6af27422e63a279ac2b7c45a67c753144c10'
  name: JiraFusionImplementationV1
  code: verified
  code_url: https://etherscan.io/address/0x17ae35cc70d5632c047bb0db22815ca586cca434#code
  proxy_of: '0x17ae35cc70d5632c047bb0db22815ca586cca434'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb48037ad0376d1cdd38d6d39dab22a63096d02d3'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the signer key's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x17ae35cc70d5632c047bb0db22815ca586cca434'
  file: src/JiraFusionImplementationV1.sol
  line: 61
  has: contract JiraFusionImplementationV1 is
  says: the verified implementation's contract name
  for:
  - name
- id: ecdsa
  source: '0x17ae35cc70d5632c047bb0db22815ca586cca434'
  file: src/JiraFusionImplementationV1.sol
  line: 157
  has: if (ECDSA.recover(hash, signature_) != JiraFusionV1Storage.layout()._signer) revert ErrInvalidSignature();
  says: burnAndMint reverts unless the ECDSA recovery equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa2
  source: '0x17ae35cc70d5632c047bb0db22815ca586cca434'
  file: src/JiraFusionImplementationV1.sol
  line: 264
  has: if (ECDSA.recover(hash, signature_) != JiraFusionV1Storage.layout()._signer) revert ErrInvalidSignature();
  says: reroll reverts unless the ECDSA recovery equals the stored signer
  for:
  - evidence-1
  - what
- id: ecdsalib
  source: '0x17ae35cc70d5632c047bb0db22815ca586cca434'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with ecrecover only
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x4abd6af27422e63a279ac2b7c45a67c753144c10'
  slot: '0x9a976b24251b09b6538115b095337d0f0a8d9a29f56ededdc2a26688612ac324'
  is: '0x000000000000000000000000c79b099e83f6ecc8242f93d35782562b42c459f3'
  says: the stored signer is 0xc79b...59f3
  for:
  - action
  - evidence-2
  - what
- id: signercode
  code: '0xc79b099e83f6ecc8242f93d35782562b42c459f3'
  is: empty
  says: the signer and owner account has no code
  for:
  - evidence-2
- id: owner
  call: '0x4abd6af27422e63a279ac2b7c45a67c753144c10'
  fn: owner()(address)
  is: '0xc79b099e83f6ecc8242f93d35782562b42c459f3'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter
  source: '0x17ae35cc70d5632c047bb0db22815ca586cca434'
  file: src/JiraFusionImplementationV1.sol
  lines:
  - 302
  - 304
  has: JiraFusionV1Storage.layout()._signer = signer_;
  says: setSigner, onlyOwner, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x4abd6af27422e63a279ac2b7c45a67c753144c10'
  file: lib/openzeppelin-contracts/contracts/proxy/transparent/TransparentUpgradeableProxy.sol
  line: 95
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy admin can replace the implementation
  for:
  - evidence-2
  - what
- id: admin
  storage: '0x4abd6af27422e63a279ac2b7c45a67c753144c10'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000b48037ad0376d1cdd38d6d39dab22a63096d02d3'
  says: the proxy admin is 0xb480...02d3
  for:
  - evidence-2
  - what
- id: admincode
  code: '0xb48037ad0376d1cdd38d6d39dab22a63096d02d3'
  is: empty
  says: the proxy admin is an account without code
  for:
  - evidence-2
- id: caps
  source: '0x17ae35cc70d5632c047bb0db22815ca586cca434'
  file: src/JiraFusionImplementationV1.sol
  lines:
  - 91
  - 95
  has: uint256 private constant TOTAL_SUPPLY = 999;
  says: supply 999 with 160 team, 11 legendary and 52 rare reserved, leaving 776 normal mints
  for:
  - what
- id: normal
  call: '0x4abd6af27422e63a279ac2b7c45a67c753144c10'
  fn: normalMintCounter()(uint256)
  is: '702'
  says: 702 of 776 normal mints used
  for:
  - what
- id: rare
  call: '0x4abd6af27422e63a279ac2b7c45a67c753144c10'
  fn: rareMintCounter()(uint256)
  is: '36'
  says: 36 of 52 rare mints used
  for:
  - what
- id: legendary
  call: '0x4abd6af27422e63a279ac2b7c45a67c753144c10'
  fn: legendaryMintCounter()(uint256)
  is: '9'
  says: 9 of 11 legendary claims used
  for:
  - what
- id: open
  call: '0x4abd6af27422e63a279ac2b7c45a67c753144c10'
  fn: publicOpen()(bool)
  is: 'true'
  says: public minting is open
  for:
  - what
- id: pubcount
  call: '0x4abd6af27422e63a279ac2b7c45a67c753144c10'
  fn: publicMintCounter()(uint256)
  is: '326'
  says: 326 public mints used
  for:
  - what
- id: pubmax
  call: '0x4abd6af27422e63a279ac2b7c45a67c753144c10'
  fn: maxPublicMint()(uint256)
  is: '351'
  says: the public mint cap is 351
  for:
  - what
- id: pay
  source: '0x17ae35cc70d5632c047bb0db22815ca586cca434'
  file: src/JiraFusionImplementationV1.sol
  line: 164
  has: JiraFusionV1Storage.layout()._jiraToken.transferFrom(msg.sender, JiraFusionV1Storage.layout()._tokensReceiver,
    jiraAmount_);
  says: users pay with their own JIRA tokens, sent to the tokens receiver
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4abd6af27422e63a279ac2b7c45a67c753144c10'
  is: '0'
  says: the proxy holds no ETH
  for:
  - whose
- id: jira
  call: '0x517ab044bda9629e785657dbbcae95c40c8f452c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4abd6af27422e63a279ac2b7c45a67c753144c10'
  is: '0'
  says: the proxy holds no JIRA
  for:
  - whose
- id: gen2
  call: '0xedc3ad89f7b0963fe23d714b34185713706b815b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4abd6af27422e63a279ac2b7c45a67c753144c10'
  is: '0'
  says: the proxy holds no Gen2 NFTs
  for:
  - whose
- id: jiracode
  code: '0x517ab044bda9629e785657dbbcae95c40c8f452c'
  is: contract
  says: the JIRA token the signed calls charge has code
  for:
  - notes
- id: gen2code
  code: '0xedc3ad89f7b0963fe23d714b34185713706b815b'
  is: contract
  says: the Gen2 collection the signed calls burn from has code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4abd6af2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Jira Fusion proxy: five signed calls check one stored signer with plain OZ ECDSA; live; the owner
    can setSigner and the proxy admin can upgrade. PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Jira Fusion proxy: five signed calls check one stored signer with plain OZ ECDSA; live; owner can setSigner, admin can upgrade. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "5998a9ef04c8b3de49e090c90981176975ff82840a1747e375e8e0261edb95db"
related: []
---

## What happens

Jira Fusion's fuse, claim and reroll calls need an ECDSA signature from one stored signer key; they are live, with every mint cap below its limit. If that key moves to real code, they fail until the owner, the same key, calls setSigner or the proxy admin upgrades.

## Evidence

- [burnAndMint](https://etherscan.io/address/0x17ae35cc70d5632c047bb0db22815ca586cca434#code) and the other signed calls compare an ECDSA recovery with the stored signer and revert if it differs.
- The [owner](https://etherscan.io/address/0xc79b099e83f6ecc8242f93d35782562b42c459f3), also the signer, can call setSigner; the proxy admin, an account without code, can upgrade.

## Reviewer notes

### Mechanism

burnAndMint, burnAndMintRare, claim, reroll and rerollRare each hash the caller and the arguments, run OpenZeppelin ECDSA.recover (plain ecrecover, no ERC-1271 branch) and revert with ErrInvalidSignature unless the result equals _signer in the storage layout at keccak256('JiraFusionImplV1.storage'), slot 0, which holds 0xc79b...59f3, an account without code. On success the user's Gen2 NFTs and JIRA tokens go by transferFrom to the tokens receiver and a Fusion NFT is minted. Under EIP-8151 a signer key that takes real code recovers nothing, so every signed call reverts; an EIP-7702 delegation still recovers. setSigner (onlyOwner) replaces the key; owner() is the same address 0xc79b...59f3, and a direct call from it still works after migrating. The proxy admin 0xb480...02d3 (EIP-1967 admin slot, no code) can upgrade the implementation through upgradeTo. Guards at block 26,438,999: normalMintCounter 702 of 776 (999 - 160 - 11 - 52), rareMintCounter 36 of 52, legendaryMintCounter 9 of 11, publicOpen true, publicMintCounter 326 of maxPublicMint 351; rerolls have no cap. The JIRA token and the Gen2 collection have code and no paused() function answered.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: ECDSA.sol in the verified source has only ecrecover (line 152), and the five signed functions call ECDSA.recover directly.
- Ruled out: a closed path: every supply counter read at the block is below its cap, public minting is open, and rerolls are uncapped.
- Ruled out: a direct path without a signature: no owner or public function mints Fusion NFTs other than the signed ones and the one-time team mint in initialize.
- Ruled out: funds held: the proxy holds 0 ETH, 0 JIRA and 0 Gen2 NFTs at the block; what users pay goes straight to the tokens receiver.
- Ruled out: a rated issue: nothing here fails under EIP-8151 unless the signer key itself moves to real code; the recovery uses all forwarded gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
