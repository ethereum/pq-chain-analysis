---
id: cryptobabyanimalsmosaic-959ced5c-rotate-signer-before-migrating
format: 2
title: CryptoBabyAnimalsMosaic mint signer must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Minting stops only if the signer account moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x959ced5ca56ac6854323e8eb7bdd8ee0ae4355db'
  name: CryptoBabyAnimalsMosaic
  code: verified
  code_url: https://etherscan.io/address/0x959ced5ca56ac6854323e8eb7bdd8ee0ae4355db#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2dbb039f7abd8bf3dc26fcf7418f4fa4cabb5c22'
value:
  usd: 516
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Set a new mint signer with setToolUser before moving the signer account to real code.
evidence_level: source
checks:
- id: mint
  source: '0x959ced5ca56ac6854323e8eb7bdd8ee0ae4355db'
  file: contracts/CryptoBabyAnimalsMosaic.sol
  lines:
  - 43
  - 52
  has: _verifySigner(
  says: mintCBAMosaic requires the contract unpaused and a valid signature over token id, base URI and sender
  for:
  - evidence-1
  - what
- id: verify
  source: '0x959ced5ca56ac6854323e8eb7bdd8ee0ae4355db'
  file: contracts/CryptoBabyAnimalsMosaic.sol
  line: 152
  has: return RecoverSigner.recoverSignerByMsg(message, signature) == toolUser;
  says: the recovered address must equal the stored toolUser
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x959ced5ca56ac6854323e8eb7bdd8ee0ae4355db'
  file: contracts/lib/RecoverSigner.sol
  line: 21
  has: return ECDSA.recover(messageDigest, signature);
  says: the signature is recovered with ECDSA
  for:
  - what
- id: setter
  source: '0x959ced5ca56ac6854323e8eb7bdd8ee0ae4355db'
  file: contracts/CryptoBabyAnimalsMosaic.sol
  lines:
  - 90
  - 92
  has: function setToolUser(address _toolUser) public onlyOwner {
  says: the owner replaces the mint signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x959ced5ca56ac6854323e8eb7bdd8ee0ae4355db'
  file: contracts/CryptoBabyAnimalsMosaic.sol
  lines:
  - 156
  - 158
  has: 'payable(owner()).call{value: address(this).balance}'
  says: the whole ETH balance goes to the owner
  for:
  - whose
- id: signer-slot
  storage: '0x959ced5ca56ac6854323e8eb7bdd8ee0ae4355db'
  slot: '0x9'
  is: '0x00000000000000000000002dbb039f7abd8bf3dc26fcf7418f4fa4cabb5c2200'
  says: toolUser is 0x2dbb039f7abd8bf3dc26fcf7418f4fa4cabb5c22, packed after paused = false
  for:
  - action
  - what
- id: owner
  call: '0x959ced5ca56ac6854323e8eb7bdd8ee0ae4355db'
  fn: owner()(address)
  args: []
  is: '0x2dbb039f7abd8bf3dc26fcf7418f4fa4cabb5c22'
  says: the owner is the same account as the mint signer
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x2dbb039f7abd8bf3dc26fcf7418f4fa4cabb5c22'
  is: empty
  says: the signer and owner account has no code
  for:
  - what
- id: owner-nonce
  nonce: '0x2dbb039f7abd8bf3dc26fcf7418f4fa4cabb5c22'
  is: 2
  says: the owner account has sent transactions
  for:
  - what
- id: paused
  call: '0x959ced5ca56ac6854323e8eb7bdd8ee0ae4355db'
  fn: paused()(bool)
  args: []
  is: false
  says: minting is not paused
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x959ced5ca56ac6854323e8eb7bdd8ee0ae4355db'
  is: '286000000000000000'
  says: the contract holds 0.286 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-959ced5c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CryptoBabyAnimalsMosaic: every mint needs an ECDSA signature from the stored toolUser key, which
    the owner replaces with setToolUser. PQ-17 migration notice, INFORMATIONAL (re-rated from LOW); funds the operator''s.
    Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintCBAMosaic needs recovery == toolUser (CryptoBabyAnimalsMosaic.sol:152), the only mint path; setToolUser is onlyOwner; node: slot 9 signer = owner EOA, unpaused, token ids unminted"
  claims: "1bf38e51dfd16b970a048f410304324ca0c530d7f9bdb0e6ae62c92a7dbd7e0f"
related: []
---

## What happens

Each mint needs a signature that recovers, with ECDSA, to one stored signer; the owner can replace it. Minting is open, and signer and owner are one account without code. If that account moves to real code, every mint fails; an EIP-7702 delegation keeps working.

## Evidence

- [mintCBAMosaic](https://etherscan.io/address/0x959ced5ca56ac6854323e8eb7bdd8ee0ae4355db#code) requires a signature that recovers to the stored toolUser; setToolUser lets the owner replace it.

## Reviewer notes

### Mechanism

mintCBAMosaic (lines 37-84) requires !paused and _verifySigner(message, signature). _verifySigner (line 152) returns RecoverSigner.recoverSignerByMsg(message, signature) == toolUser; recoverSignerByMsg hashes the message with the Ethereum signed-message prefix and calls OpenZeppelin ECDSA.recover, which uses the ecrecover precompile with no gas cap. toolUser is a private variable in storage slot 9 (packed after paused), set to 0x2dbb039f7abd8bf3dc26fcf7418f4fa4cabb5c22 at the block; owner() is the same address, which has no code and nonce 2. setToolUser (lines 90-92) is onlyOwner and replaces toolUser. No other function mints. The contract holds 0.286 ETH from mint payments; withdraw (lines 156-159) sends the whole balance to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySigner compares the ECDSA result only (line 152).
- Ruled out: a mint without a signature: mintCBAMosaic is the only function that mints, and the owner has no mint function.
- Ruled out: a closed path: paused() is false and the owner is an account without code that has sent transactions (nonce 2), so the path is open and its setter is callable.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls ecrecover with all gas; the dossier lists no replays.
- Ruled out: the one transaction in the last 90 days (0x839e6e43...) is a holder's batch that resets approvals on two tokens of this collection; it does not mint and recovers nothing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
