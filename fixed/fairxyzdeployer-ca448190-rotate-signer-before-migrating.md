---
id: fairxyzdeployer-ca448190-rotate-signer-before-migrating
format: 2
title: Fair.xyz mint signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the live wallets owner can set a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca44819097bc0d4d385e83e9e0708d92a979b6e6'
  name: FairXYZDeployer
  project: fair-xyz
  code: verified
  code_url: https://etherscan.io/address/0x1bc2697f2efac144e7422c4827ba95e9b8369b77#code
  proxy_of: '0x1bc2697f2efac144e7422c4827ba95e9b8369b77'
  copies: 841
  family: af121be130519feca087249f60c10b19
  upgradeable: 'no'
  admin: '0x0db9890ee128f108c355da7a27e293cd8a9b2d07'
value:
  usd: 520
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the FairXYZWallets owner set a new signer with changeSigner before the signer key's account takes real
  code.
evidence_level: source
checks:
- id: src-signer
  source: '0x1bc2697f2efac144e7422c4827ba95e9b8369b77'
  file: FairXYZDeployer.sol
  lines:
  - 75
  - 77
  has: IFairXYZWallets(interfaceAddress).viewSigner();
  says: the signer is read from the wallets contract at interfaceAddress
  for:
  - evidence-1
  - what
- id: src-mint
  source: '0x1bc2697f2efac144e7422c4827ba95e9b8369b77'
  file: FairXYZDeployer.sol
  lines:
  - 263
  - 267
  has: require(messageHash.recover(signature) == signAdd, "Unrecognizable Hash");
  says: mint requires the recovered address to equal the signer
  for:
  - evidence-1
  - justification
  - what
- id: src-override
  source: '0x1bc2697f2efac144e7422c4827ba95e9b8369b77'
  file: FairXYZDeployer.sol
  lines:
  - 140
  - 143
  has: require(messageHash.recover(signature) == signAdd, "Unrecognizable Hash");
  says: overrideVariables requires the same signer's signature
  for:
  - evidence-1
  - what
- id: src-override-owner
  source: '0x1bc2697f2efac144e7422c4827ba95e9b8369b77'
  file: FairXYZDeployer.sol
  lines:
  - 135
  - 138
  has: onlyOwner
  says: overrideVariables is for the owner only
  for:
  - what
- id: ecdsa-zero
  source: '0x1bc2697f2efac144e7422c4827ba95e9b8369b77'
  file: ECDSA.sol
  lines:
  - 169
  - 171
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature, which recover reverts on
  for:
  - what
- id: src-release
  source: '0x1bc2697f2efac144e7422c4827ba95e9b8369b77'
  file: FairXYZDeployer.sol
  lines:
  - 315
  - 319
  has: mintReleased = true;
  says: the owner can release the mint
  for:
  - what
- id: src-nosig
  source: '0x1bc2697f2efac144e7422c4827ba95e9b8369b77'
  file: FairXYZDeployer.sol
  lines:
  - 322
  - 332
  has: require(mintReleased, "Please use the mint function to buy your token");
  says: once released, buyers mint without a signature
  for:
  - what
- id: src-withdraw
  source: '0x1bc2697f2efac144e7422c4827ba95e9b8369b77'
  file: FairXYZDeployer.sol
  lines:
  - 386
  - 394
  has: payable(owner).transfer(remainingContractBalance);
  says: withdraw pays 6% to Fair.xyz's withdraw address and the rest to the owner, with no signature
  for:
  - whose
- id: src-wl-view
  source: '0x96fc21efc5c030e0012199638992c8a703086866'
  file: FairXYZWallets.sol
  lines:
  - 44
  - 46
  has: return(signerAddress);
  says: viewSigner returns the stored signerAddress
  for:
  - what
- id: wl-change
  source: '0x96fc21efc5c030e0012199638992c8a703086866'
  file: FairXYZWallets.sol
  lines:
  - 67
  - 69
  has: signerAddress = newAddress;
  says: changeSigner (onlyOwner) replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: iface
  call: '0xca44819097bc0d4d385e83e9e0708d92a979b6e6'
  fn: interfaceAddress()(address)
  args: []
  is: '0x96fc21efc5c030e0012199638992c8a703086866'
  says: this clone reads its signer from 0x96fc...6866
  for:
  - evidence-1
  - what
- id: signer
  call: '0xca44819097bc0d4d385e83e9e0708d92a979b6e6'
  fn: viewSigner()(address)
  args: []
  is: '0xb403d77946b4ac4fc7ca2ee1059e73f1b72d6e93'
  says: the signer is 0xb403...6e93
  for:
  - what
- id: code-signer
  code: '0xb403d77946b4ac4fc7ca2ee1059e73f1b72d6e93'
  is: empty
  says: the signer has no code
  for:
  - evidence-2
- id: wl-owner
  call: '0x96fc21efc5c030e0012199638992c8a703086866'
  fn: owner()(address)
  args: []
  is: '0x1075266c86cd9b1b021af63e09102af3d2dcbdb7'
  says: the wallets contract's owner is 0x1075...dbb7
  for:
  - action
  - evidence-2
- id: nonce-wowner
  nonce: '0x1075266c86cd9b1b021af63e09102af3d2dcbdb7'
  is: 422
  says: the wallets owner has sent 422 transactions, a live key
  for:
  - evidence-2
  - justification
- id: set-signer-owner
  call: '0x96fc21efc5c030e0012199638992c8a703086866'
  fn: changeSigner(address)(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1075266c86cd9b1b021af63e09102af3d2dcbdb7'
  is: '0x1111111111111111111111111111111111111111'
  says: the wallets owner can set a new signer
  for:
  - action
  - evidence-2
  - justification
- id: set-signer-other
  call: '0x96fc21efc5c030e0012199638992c8a703086866'
  fn: changeSigner(address)(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: no other address can
  for:
  - action
- id: owner
  call: '0xca44819097bc0d4d385e83e9e0708d92a979b6e6'
  fn: owner()(address)
  args: []
  is: '0x0db9890ee128f108c355da7a27e293cd8a9b2d07'
  says: the clone's owner is 0x0db9...2d07
  for:
  - what
- id: release-owner
  call: '0xca44819097bc0d4d385e83e9e0708d92a979b6e6'
  fn: releaseMint()()
  args: []
  from: '0x0db9890ee128f108c355da7a27e293cd8a9b2d07'
  is: 0x
  says: the owner can release the mint at the block
  for:
  - what
- id: paused
  call: '0xca44819097bc0d4d385e83e9e0708d92a979b6e6'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the sale is not paused
  for:
  - evidence-3
- id: max
  call: '0xca44819097bc0d4d385e83e9e0708d92a979b6e6'
  fn: maxTokens()(uint256)
  args: []
  is: '500'
  says: 500 tokens can be minted
  for:
  - evidence-3
- id: supply-now
  call: '0xca44819097bc0d4d385e83e9e0708d92a979b6e6'
  fn: totalSupply()(uint256)
  args: []
  is: '32'
  says: 32 tokens exist at the block
  for:
  - evidence-3
  - what
- id: supply-then
  call: '0xca44819097bc0d4d385e83e9e0708d92a979b6e6'
  fn: totalSupply()(uint256)
  args: []
  at: 17510413
  is: '32'
  says: 32 tokens existed after the last mint, on 2023-06-19
  for:
  - evidence-3
  - what
- id: burnable
  call: '0xca44819097bc0d4d385e83e9e0708d92a979b6e6'
  fn: burnable()(bool)
  args: []
  is: 'false'
  says: tokens cannot be burned, so an unchanged supply means no mint since
  for:
  - what
- id: tx-last-mint
  tx: '0x33f88acf3015f5a6d8de55465ef5b8590f5476e7c9ba33f1cb3fd8d51dcd3b6b'
  to: '0xca44819097bc0d4d385e83e9e0708d92a979b6e6'
  ok: true
  says: a signed mint of tokens 23 to 32 succeeded in block 17,510,413
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xca44819097bc0d4d385e83e9e0708d92a979b6e6'
  is: '288000000000000000'
  says: this address holds 0.288 ETH from sales
  for:
  - whose
- id: team
  source: '0x1bc2697f2efac144e7422c4827ba95e9b8369b77'
  file: FairXYZDeployer.sol
  line: 2
  has: '@ Fair.xyz dev'
  says: 'the verified source names the team: @ Fair.xyz dev'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ca448190, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FairXYZ clone UFC Chicken (841 addresses; the family''s richest at 0.288 ETH): buyers'' mints
    and the owner''s overrideVariables need the Fair.xyz signer 0xb403...6e93 (OZ ECDSA, no ERC-1271); the FairXYZWallets
    owner can changeSigner; the owner can releaseMint; no mint since 2023-06-19 (supply unchanged, no burn). Sale
    income split by withdraw (operator). LOW -> INFORMATIONAL PQ-17, liveness. Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team fair-xyz rests on `team`: FairXYZDeployer.sol lines 2-2: // @ Fair.xyz dev"
  claims: "29c8d69ac89a43e1c949d35dbfdb77727237384823f8775211d64fe084c940bc"
related: []
---

## What happens

Buyers mint here only with a signature from the Fair.xyz signer key, and the owner changes price or links only with one too. If that key's account takes real code both stop until the key is replaced; the owner can open minting without a signature. No mint since June 2023.

## Evidence

- [mint and overrideVariables](https://etherscan.io/address/0x1bc2697f2efac144e7422c4827ba95e9b8369b77#code) require the recovered address to equal viewSigner(), read from the FairXYZWallets contract.
- [changeSigner](https://etherscan.io/address/0x96fc21efc5c030e0012199638992c8a703086866#code) lets that contract's owner, a key with 422 transactions, set a new signer; the signer has no code.
- [The last mint](https://etherscan.io/tx/0x33f88acf3015f5a6d8de55465ef5b8590f5476e7c9ba33f1cb3fd8d51dcd3b6b) took supply to 32 of 500; it is still 32 and the sale is not paused.

## Reviewer notes

### Mechanism

This address is a clone of FairXYZDeployer (UFC  Chicken, 32 of 500 minted, not paused, mintReleased false). mint() (lines 256-312) hashes sender, quantity, nonce, phase limit and this address, then requires ECDSA.recover of the signature to equal viewSigner(), which reads signerAddress from the FairXYZWallets contract at interfaceAddress (0x96fc...6866). ECDSA.recover (OpenZeppelin) reverts when ecrecover returns zero, so once the signer's account has real code every signed mint reverts. overrideVariables (lines 135-174, onlyOwner) needs the same signer's signature for price, max mints, URIs and royalty. FairXYZWallets.changeSigner (onlyOwner) replaces the key for every clone that points at it; its owner 0x1075...dbb7 has no code and nonce 422. The clone owner can releaseMint() and buyers then use mintNoSignature, a direct path without the signer. withdraw() (lines 382-395) sends 6% to Fair.xyz's withdraw address and the rest to the owner; it uses no signature. The 0.288 ETH held equals 32 mints at 0.009 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 841 addresses run this code.
- Ruled out: An ERC-1271 route for a signer with code: both checks compare OpenZeppelin ECDSA.recover with viewSigner(); there is none.
- Ruled out: A closed path: the sale is not paused, 468 tokens remain, the signer is set and has no code, and the wallets owner is a live key.
- Ruled out: Unused address: no call in the 90 days, but it holds 0.288 ETH of unwithdrawn sales and 32 NFTs held by buyers; it is the family's richest copy.
- Ruled out: Operator automation: the signer gates buyers' paid mints and the owner's setting changes; the owner has no other way to change price or links, and its airdrop is a different act.
- Ruled out: Locked funds: withdraw() needs no signature, so the ETH stays reachable whatever the signer does.
- Ruled out: A gas fault: OpenZeppelin ECDSA calls ecrecover with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
