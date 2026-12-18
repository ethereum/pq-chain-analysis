---
id: faceterc20bridge-00000000-rotate-signer-before-migrating
format: 2
title: Facet bridge refuses withdrawals if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the admin can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000000001a49e2dac26e7a55efb3f8fc0b6'
  name: FacetERC20Bridge
  project: facet
  code: verified
  code_url: https://etherscan.io/address/0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee#code
  proxy_of: '0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee'
  copies: 2
  family: cbacbb9fd6face5a07bb2ab509dbd970
  upgradeable: 'yes'
  admin: '0xb2b01decb6cd36e7396b78d3744482627f22c525'
value:
  usd: 230
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the current signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee'
  file: src/FacetERC20Bridge.sol
  line: 132
  has: address signer = hashedMessage.recoverCalldata(req.signature);
  says: withdraw recovers the signer of the request with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee'
  file: src/FacetERC20Bridge.sol
  line: 134
  has: require(signer == s().signerAddress, "Invalid signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee'
  file: src/FacetERC20Bridge.sol
  line: 140
  has: req.tokenSmartContract.safeTransfer(req.recipient, req.amount);
  says: a withdrawal that passes sends the bridge's tokens to the recipient
  for:
  - what
  - whose
- id: depositin
  source: '0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee'
  file: src/FacetERC20Bridge.sol
  line: 74
  has: tokenSmartContract.safeTransferFrom(msg.sender, address(this), amount);
  says: the tokens the bridge holds come from users' deposits
  for:
  - whose
- id: setter
  source: '0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee'
  file: src/FacetERC20Bridge.sol
  lines:
  - 172
  - 174
  has: function setSigner(address signer) external onlyAdmin {
  says: setSigner replaces the stored signer, admin only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee'
  file: src/FacetERC20Bridge.sol
  lines:
  - 52
  - 58
  has: require(msg.sender == adminOfProxy(), "Not admin");
  says: onlyAdmin requires the caller to be the proxy's admin in the factory
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee'
  file: src/FacetERC20Bridge.sol
  line: 202
  has: name = "Facet ERC20 Bridge";
  says: the verified source names the bridge Facet ERC20 Bridge
  for:
  - project
  - what
- id: signer
  call: '0x00000000000001a49e2dac26e7a55efb3f8fc0b6'
  fn: getSigner()(address)
  is: '0x314d660b083675f415ccaa9c545feedf377d1006'
  says: the stored signer key
  for:
  - what
- id: signercode
  code: '0x314d660b083675f415ccaa9c545feedf377d1006'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0x314d660b083675f415ccaa9c545feedf377d1006'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: wenabled
  call: '0x00000000000001a49e2dac26e7a55efb3f8fc0b6'
  fn: getWithdrawalEnabled()(bool)
  is: true
  says: withdrawals are enabled
  for:
  - what
- id: deposits
  storage: '0x00000000000001a49e2dac26e7a55efb3f8fc0b6'
  slot: '0xbff2a7c862c2783f9ac585842eecebad2c8066f996e6582444b473e4ddf79b5f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'depositEnabled (keccak256 of BridgeStorage.contract.storage.v1, plus 6) is false: deposits are off'
  for:
  - what
- id: admin
  call: '0x00000000000001a49e2dac26e7a55efb3f8fc0b6'
  fn: adminOfProxy()(address)
  is: '0xb2b01decb6cd36e7396b78d3744482627f22c525'
  says: the proxy's admin, who alone can call setSigner
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: factoryadmin
  call: '0x0000000000006396ff2a80c067f99b3d2ab4df24'
  fn: adminOf(address)(address)
  args:
  - '0x00000000000001a49e2dac26e7a55efb3f8fc0b6'
  is: '0xb2b01decb6cd36e7396b78d3744482627f22c525'
  says: Solady's ERC1967Factory records the Safe as this proxy's admin
  for:
  - admin
  - upgradeable
  - what
- id: factoryupgrade
  source: '0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee'
  file: lib/solady/src/utils/ERC1967Factory.sol
  lines:
  - 103
  - 106
  has: function upgrade(address proxy, address implementation) public payable {
  says: the factory lets a proxy's admin upgrade it
  for:
  - upgradeable
  - what
- id: proxycode
  bytecode: '0x00000000000001a49e2dac26e7a55efb3f8fc0b6'
  has: 6d6396ff2a80c067f99b3d2ab4df2414
  says: the proxy's code takes upgrades from the factory at 0x0000000000006396ff2a80c067f99b3d2ab4df24
  for:
  - upgradeable
  - what
- id: safeversion
  call: '0xb2b01decb6cd36e7396b78d3744482627f22c525'
  fn: VERSION()(string)
  is: 1.3.0
  says: the admin is a Safe 1.3.0
  for:
  - evidence-2
- id: threshold
  call: '0xb2b01decb6cd36e7396b78d3744482627f22c525'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin Safe needs 2 owner signatures
  for:
  - action
  - evidence-2
- id: recgas
  source: '0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee'
  file: lib/solady/src/utils/ECDSA.sol
  line: 123
  has: gas(), // Amount of gas left for the transaction.
  says: the recovery forwards all remaining gas to the precompile
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-000001a4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Facet ERC20 Bridge (proxy to 0xbd03…40ee, Solady ERC1967Factory): a withdrawal pays only on an
    ECDSA signature from the stored signer 0x314d…1006 (no code, never sent a transaction); the admin, a live 2-signature
    Safe, can replace it with setSigner or upgrade the bridge. Re-rated from LOW to INFORMATIONAL PQ-17 on the same
    root issue. Withdrawals on, deposits off; the proxy holds 130.5 USDT. The refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw requires the ECDSA-recovered address to equal the stored signer (src/FacetERC20Bridge.sol:132-134); setSigner (172-174) lets only the admin Safe (threshold 2) replace it; node checks agree"
  claims: "c5869cc7d36d3f51fc805aa38823f053bab1349a31d78347b59cc11b214f63ed"
related: []
---

## What happens

This Facet bridge pays out a withdrawal only against an ECDSA signature from one stored signer key. Withdrawals are on; deposits are off. If the signer's account takes real code, withdrawals are refused until the admin sets a new key or upgrades the bridge. An EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee#code) recovers the signature with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0xbd03b56bfa4b1b4a6e4676672352b4a4284640ee#code) replaces the key; only the proxy's [admin](https://etherscan.io/address/0xb2b01decb6cd36e7396b78d3744482627f22c525), a Safe needing 2 signatures, can call it.

## Reviewer notes

### Mechanism

withdraw (lines 112-152) builds an EIP-712 hash of the request, recovers the signature with Solady's recoverCalldata (line 132) and requires the result to equal signerAddress in the bridge's storage (line 134); it then marks the withdrawal id processed and transfers the tokens to the recipient (lines 138-140). recoverCalldata forwards all gas to the precompile and reverts with InvalidSignature when nothing comes back, so under EIP-8151 a signer whose account has real code makes every withdrawal revert. setSigner (lines 172-174) replaces the key; onlyAdmin (lines 52-58) requires the caller to be the proxy's admin as recorded by Solady's ERC1967Factory. At the block that admin is a Safe 1.3.0 with threshold 2, and the factory lets it upgrade the proxy. The signer 0x314d660b083675f415ccaa9c545feedf377d1006 has no code and has never sent a transaction. Withdrawals are enabled; deposits are disabled (depositEnabled, base slot plus 6, is zero).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: withdraw only recovers and compares (lines 132-134).
- Ruled out: a fixed gas amount for the recovery: recoverCalldata passes gas() to the precompile (ECDSA.sol line 123).
- Ruled out: a signature checked after others relied on it: a recipient holding a signed withdrawal relies on it, but the admin can already void it without the signer migrating (setSigner, setWithdrawEnabled, an upgrade), and a withdrawal id not yet processed can be signed again by a new key (lines 135 and 138).
- Ruled out: an unset or already migrated key: getSigner returns 0x314d660b083675f415ccaa9c545feedf377d1006, which has no code and nonce 0 at the block; the study's table lists it as the only address recovered in 49 earlier calls.
- Ruled out: the msg.sender == tx.origin gate on withdraw and deposit (lines 70 and 115) is not filed on its own.
- Ruled out: the second address of this code family is not named in the dossier; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
