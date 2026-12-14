---
id: thetentaverse-e7a8d4da-rotate-signer-before-migrating
format: 2
title: Tentaverse mint passes stop working if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks nothing unless the signer takes real code; pass checks are off now and the owner can replace
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7a8d4da81c4069812af1c160556631df5a79c2e'
  name: TheTentaverse
  project: the-tentaverse
  code: verified
  code_url: https://etherscan.io/address/0xe7a8d4da81c4069812af1c160556631df5a79c2e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbd9087bc13ed74994824e927aae5f58de780d3f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Set a new signer with setSigner before turning pass checks back on or before the signer's account takes
  real code.
evidence_level: source
checks:
- id: mint
  source: '0xe7a8d4da81c4069812af1c160556631df5a79c2e'
  file: contracts/TheTentaverse.sol
  lines:
  - 92
  - 93
  has: verifySignature( quantity.toString(), signature );
  says: mint checks a signed pass only when isVerified is true
  for:
  - what
- id: verify
  source: '0xe7a8d4da81c4069812af1c160556631df5a79c2e'
  file: contracts/Blimpie/Signed.sol
  lines:
  - 31
  - 42
  has: return hash.toEthSignedMessageHash().recover( signature );
  says: the pass is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0xe7a8d4da81c4069812af1c160556631df5a79c2e'
  file: contracts/Blimpie/Signed.sol
  line: 22
  has: function setSigner( address signer ) external onlyOwner{
  says: the owner replaces the signer
  for:
  - action
  - evidence-1
  - justification
- id: setactive
  source: '0xe7a8d4da81c4069812af1c160556631df5a79c2e'
  file: contracts/TheTentaverse.sol
  line: 141
  has: function setActive(bool isActive_, bool isVerified_) external onlyDelegates{
  says: a delegate switches the sale and the pass check
  for:
  - action
  - what
- id: setdelegate
  source: '0xe7a8d4da81c4069812af1c160556631df5a79c2e'
  file: contracts/Blimpie/Delegated.sol
  line: 29
  has: function setDelegate( address addr, bool isDelegate_ ) external onlyOwner{
  says: the owner can make any address a delegate
  for:
  - what
- id: withdraw
  source: '0xe7a8d4da81c4069812af1c160556631df5a79c2e'
  file: contracts/TheTentaverse.sol
  lines:
  - 169
  - 172
  has: Address.sendValue(payable(owner()), address(this).balance);
  says: the ETH the contract holds goes only to the owner
  for:
  - whose
- id: price
  call: '0xe7a8d4da81c4069812af1c160556631df5a79c2e'
  fn: PRICE()(uint256)
  is: '80000000000000000'
  says: a token costs 0.08 ETH
  for:
  - what
- id: isactive
  call: '0xe7a8d4da81c4069812af1c160556631df5a79c2e'
  fn: isActive()(bool)
  is: 'true'
  says: the sale is open
  for:
  - evidence-2
  - what
- id: isverified
  call: '0xe7a8d4da81c4069812af1c160556631df5a79c2e'
  fn: isVerified()(bool)
  is: 'false'
  says: the pass check is off
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe7a8d4da81c4069812af1c160556631df5a79c2e'
  fn: owner()(address)
  is: '0xcbd9087bc13ed74994824e927aae5f58de780d3f'
  says: the owner
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0xcbd9087bc13ed74994824e927aae5f58de780d3f'
  is: 114
  says: the owner is a live account that has sent transactions
  for:
  - justification
- id: signer
  storage: '0xe7a8d4da81c4069812af1c160556631df5a79c2e'
  slot: 11
  is: '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: the stored signer (_signer, slot 11) is 0xf39f...2266
  for:
  - what
- id: signercode
  code: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: the signer's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe7a8d4da81c4069812af1c160556631df5a79c2e'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: team
  source: '0xe7a8d4da81c4069812af1c160556631df5a79c2e'
  file: contracts/TheTentaverse.sol
  line: 8
  has: '@team:   The Tentaverse'
  says: the verified source names its team
  for:
  - project
- id: hardhat
  ref: https://github.com/NomicFoundation/hardhat/blob/07ab7809f283d52e6f0ccb3d9c1296a400352edd/packages/hardhat/src/internal/builtin-plugins/network-manager/edr/edr-constants.ts#L49
  says: 'Hardhat publishes the private key of its default account #0, which derives to the stored signer'
  for:
  - notes
- id: pasttx
  tx: '0xeac548974e3c5c9f40b834dbdccbc01333203dd325693009c2cb369f467a20cc'
  to: '0xe7a8d4da81c4069812af1c160556631df5a79c2e'
  ok: true
  says: a mint with a signed pass that succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e7a8d4da, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Tentaverse: mint passes checked against one stored ECDSA signer, no ERC-1271; the live owner
    can setSigner, and the pass check is off at the block. Key-rotation notice: INFORMATIONAL (PQ-17), from LOW.
    Refuter agreed; whose (operator) backed.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "621da4156d146cf6e3019aeacf577137d3a927125372d80ff3e563b5d4dafc5e"
related: []
---

## What happens

This NFT sale mints for 0.08 ETH and, when its verify switch is on, needs a pass one stored key signs with ECDSA. The switch is off and the sale open, so no pass is needed now; the owner can turn it on again. If the key's account takes real code, passes fail; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xe7a8d4da81c4069812af1c160556631df5a79c2e#code) recovers the pass with ECDSA and compares it with one stored signer, which the owner replaces with setSigner.
- At the block the [contract](https://etherscan.io/address/0xe7a8d4da81c4069812af1c160556631df5a79c2e#readContract) reads isActive true and isVerified false: the sale mints without a pass.

## Reviewer notes

### Mechanism

mint (TheTentaverse.sol 84-98) requires isActive, the order and wallet limits and 0.08 ETH per token, and calls verifySignature only when isVerified is true. verifySignature (Signed.sol 39-42) hashes this address, msg.sender, the quantity and a stored secret, recovers with OpenZeppelin ECDSA (no ERC-1271 branch) and requires the result to equal _signer (storage slot 11). setSigner (Signed.sol 22-24) is onlyOwner. setActive (TheTentaverse.sol 141-145) is onlyDelegates; the owner can make itself a delegate with setDelegate (Delegated.sol 74-76). At the block isActive is true and isVerified false, so the signed path is dormant but can be reopened. The ETH from mints sits in the contract until withdraw sends it to owner(); the balance is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: verifySignature uses ECDSA recover only (Signed.sol 31-42).
- Ruled out: path closed for good: the owner 0xcbd9...0d3f is an account without code with 114 transactions and can re-enable checks through setDelegate and setActive.
- Ruled out: a fixed gas amount: the recovery is the OpenZeppelin library, which forwards all gas; the scan found no gas constant.
- Ruled out: the signer is a contract already: 0xf39f...2266 holds only an EIP-7702 delegation, which still recovers. It is the Hardhat default account #0, whose private key is published in Hardhat's source, so anyone can sign passes; a pass only lets a buyer mint at the same price, and checks are off now.
- Ruled out: recoveries seen: 82 mints in December 2021 recovered this same signer, for example tx 0xeac54897...20cc.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
