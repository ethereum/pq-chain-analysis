---
id: fckdice-0cb4dafc-rotate-signer-before-migrating
format: 2
title: FckDice bets stop if its commit signer moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Bets work until the signer moves to real code; either owner can then replace the signer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0cb4dafca182d16161dd0e131eaf3107e02ed804'
  name: FckDice
  code: verified
  code_url: https://etherscan.io/address/0x0cb4dafca182d16161dd0e131eaf3107e02ed804#code
  copies: 4
  family: 15b8b9d33c433b9eff232917f40957fc
  upgradeable: 'no'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Replace the commit signer with setSecretSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0cb4dafca182d16161dd0e131eaf3107e02ed804'
  file: FckDice.sol
  line: 260
  has: require(secretSigner == ecrecover(signatureHash, 27, r, s), "ECDSA signature is not valid.");
  says: placeBet requires the ECDSA signer of the commit to equal the stored secretSigner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x0cb4dafca182d16161dd0e131eaf3107e02ed804'
  file: FckDice.sol
  lines:
  - 164
  - 166
  has: function setSecretSigner(address newSecretSigner) external onlyOwner {
  says: setSecretSigner replaces the stored signer, callable by an owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x0cb4dafca182d16161dd0e131eaf3107e02ed804'
  file: FckDice.sol
  line: 131
  has: require(msg.sender == owner1 || msg.sender == owner2
  says: onlyOwner admits owner1 or owner2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner1
  call: '0x0cb4dafca182d16161dd0e131eaf3107e02ed804'
  fn: owner1()(address)
  is: '0x04f87645ca7ea324800bff5996361ac9060ecde8'
  says: owner1 is set to a live address
  for:
  - justification
- id: owner2
  call: '0x0cb4dafca182d16161dd0e131eaf3107e02ed804'
  fn: owner2()(address)
  is: '0x3362a2d61ec7a4a90d0c0af9a56def3992f295c8'
  says: owner2 is set to a live address
  for:
  - justification
- id: signer
  call: '0x0cb4dafca182d16161dd0e131eaf3107e02ed804'
  fn: secretSigner()(address)
  is: '0x24cf113f8a3c768085f269bb32c1cb5485a18fda'
  says: the stored commit signer is set
  for:
  - what
- id: signer-eoa
  code: '0x24cf113f8a3c768085f269bb32c1cb5485a18fda'
  is: empty
  says: the commit signer's account has no code at the block, so its signatures recover today
  for:
  - what
- id: killed
  call: '0x0cb4dafca182d16161dd0e131eaf3107e02ed804'
  fn: killed()(bool)
  is: 'false'
  says: the contract is not killed, so placeBet is open
  for:
  - what
- id: kill
  source: '0x0cb4dafca182d16161dd0e131eaf3107e02ed804'
  file: FckDice.sol
  lines:
  - 195
  - 200
  has: function kill() external onlyOwner {
  says: an owner can set killed, which nothing unsets
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0cb4dafca182d16161dd0e131eaf3107e02ed804'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: stake
  source: '0x0cb4dafca182d16161dd0e131eaf3107e02ed804'
  file: FckDice.sol
  line: 318
  has: bet.amount = uint80(msg.value);
  says: bettors' stakes are held by the contract
  for:
  - whose
- id: withdraw
  source: '0x0cb4dafca182d16161dd0e131eaf3107e02ed804'
  file: FckDice.sol
  line: 187
  has: function withdrawFunds(address payable beneficiary, uint withdrawAmount) public onlyOwner {
  says: the rest of the balance is the owners' bankroll, which they withdraw
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r46-0cb4dafc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FckDice: placeBet needs a commit signed by the stored secretSigner; either owner can replace
    it, or kill the contract. PQ-17 migration notice, INFORMATIONAL from LOW. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: placeBet compares ecrecover with secretSigner (line 260); setSecretSigner owner-only; killed false; owners EOAs"
  claims: "0859499fbae2621c45fd328cd5d884ecc874db39b0a6c398a31962825ada5c15"
related: []
---

## What happens

FckDice takes a bet only with a commit signed by one stored key (ECDSA). If that key's account moves to real code, bets are refused until an owner sets a new key; an EIP-7702 delegation keeps working. Betting is open, and the owners can close it for good with kill; the contract holds no ETH.

## Evidence

- [placeBet](https://etherscan.io/address/0x0cb4dafca182d16161dd0e131eaf3107e02ed804#code) requires the ECDSA signer of the commit to equal the stored secretSigner.
- [setSecretSigner](https://etherscan.io/address/0x0cb4dafca182d16161dd0e131eaf3107e02ed804#code) lets either of the two owners replace that key.

## Reviewer notes

### Mechanism

placeBet (line 246) hashes (commitLastBlock, commit) and requires secretSigner == ecrecover(hash, 27, r, s) (line 260); there is no other way to place a bet. secretSigner is a storage value (slot 3, 0x24cf...8fda at the block, an account without code). setSecretSigner (lines 164-166) replaces it, guarded by onlyOwner (line 131: owner1 or owner2, both accounts without code at the block). killed is false; kill (lines 195-200) sets it for good and nothing unsets it. The contract holds 0 ETH and lockedInBets and jackpotSize are 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: placeBet compares only the ecrecover result (line 260).
- Ruled out: a direct call that places a bet without the signature: placeBet is the only entry and always checks it, so this is not a signed shortcut.
- Ruled out: a gas fault: Solidity's ecrecover forwards all available gas, no constant amount is given.
- Ruled out: the path being closed: killed is false at the block and placeBet checks only that flag, the signature and the bet limits.
- Ruled out: an upgrade path: the contract is not a proxy; the key is replaced by setSecretSigner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
