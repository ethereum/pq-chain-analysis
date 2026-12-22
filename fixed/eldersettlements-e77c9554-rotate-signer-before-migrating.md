---
id: eldersettlements-e77c9554-rotate-signer-before-migrating
format: 2
title: Elven Settlement unstaking stops if its validator account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator account moves to real code; the admin can then set a new validator key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe77c955452cbbe0ffbd23e0f99e88d58ff6b1f14'
  name: ElderSettlements
  project: ethernal-elves
  code: verified
  code_url: https://etherscan.io/address/0x29a5f717884754a309892ce7a2ca82cfdf2e2207#code
  proxy_of: '0x29a5f717884754a309892ce7a2ca82cfdf2e2207'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7779f54e74fd020f25679d9af568e5ca9eed7901'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call setValidator with a new ECDSA key before the validator's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x29a5f717884754a309892ce7a2ca82cfdf2e2207'
  file: contracts/Elders/Settlements.sol
  lines:
  - 176
  - 177
  has: address signer = ecrecover(_hash, v, r, s);
  says: the signature is recovered with ecrecover and compared with the stored validator
  for:
  - evidence-1
  - justification
  - what
- id: unstake
  source: '0x29a5f717884754a309892ce7a2ca82cfdf2e2207'
  file: contracts/Elders/Settlements.sol
  lines:
  - 90
  - 94
  has: require(_isSignedByValidator(
  says: unstake returns a staked NFT only with a validator signature
  for:
  - what
- id: stake
  source: '0x29a5f717884754a309892ce7a2ca82cfdf2e2207'
  file: contracts/Elders/Settlements.sol
  lines:
  - 76
  - 77
  has: _transfer(msg.sender, address(this), _id[i]);
  says: stake moves the player's NFT into the contract and records the player
  for:
  - what
  - whose
- id: setvalidator
  source: '0x29a5f717884754a309892ce7a2ca82cfdf2e2207'
  file: contracts/Elders/Settlements.sol
  lines:
  - 141
  - 144
  has: validator = _validator;
  says: setValidator, gated by onlyOwner, replaces the validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x29a5f717884754a309892ce7a2ca82cfdf2e2207'
  file: contracts/Elders/Settlements.sol
  line: 12
  has: 'EthernalElves: Elven Settlement'
  says: the verified source names the EthernalElves game
  for:
  - project
- id: validator
  call: '0xe77c955452cbbe0ffbd23e0f99e88d58ff6b1f14'
  fn: validator()(address)
  is: '0x5A5f094437df669a2ec79a99589bB0E7aa9c26Bb'
  says: the stored validator at the block
  for:
  - what
- id: validatorcode
  code: '0x5a5f094437df669a2ec79a99589bb0e7aa9c26bb'
  is: empty
  says: the validator account has no code at the block, so its signatures recover today
  for:
  - justification
- id: admin
  call: '0xe77c955452cbbe0ffbd23e0f99e88d58ff6b1f14'
  fn: admin()(address)
  is: '0xe7AF77629e7ECEd41C7B7490Ca9C4788F7c385E5'
  says: the admin who can call setValidator
  for:
  - action
  - evidence-2
  - justification
- id: adminlive
  nonce: '0xe7af77629e7eced41c7b7490ca9c4788f7c385e5'
  min: 748
  says: the admin account has sent transactions and is presumed live
  for:
  - action
- id: held
  call: '0xe77c955452cbbe0ffbd23e0f99e88d58ff6b1f14'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe77c955452cbbe0ffbd23e0f99e88d58ff6b1f14'
  is: '253'
  says: the contract holds 253 Settlement NFTs
  for:
  - what
  - whose
- id: staked1
  call: '0xe77c955452cbbe0ffbd23e0f99e88d58ff6b1f14'
  fn: landOwner(uint256)(address)
  args:
  - '1'
  is: '0xCcB6D1e4ACec2373077Cb4A6151b1506F873a1a5'
  says: token 1 is staked for a player, so the held NFTs are players' own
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
- who: r-e77c9554, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ElderSettlements (EthernalElves proxy): unstaking the 253 staked NFTs needs a signature from one
    stored validator key without code; PQ-17 migration notice, INFORMATIONAL, impact liveness because the live admin
    can replace the validator with setValidator. Refuter agreed with no objections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unstake needs a validator ecrecover signature (Settlements.sol:90,176-177) and the live admin (nonce 748) can replace it via setValidator (141-144); stated state re-read."
  claims: "b8018b30d2a11d41f6631c420bbdb7cdd2aa282fc4bf57edd0f226277075a8a2"
related: []
---

## What happens

Players stake their Elven Settlement NFTs in this contract and get them back with unstake, which needs a signature from a stored validator key. It holds 253 staked NFTs. If the validator's account takes real code, unstaking fails until the admin sets a new validator.

## Evidence

- [_isSignedByValidator](https://etherscan.io/address/0x29a5f717884754a309892ce7a2ca82cfdf2e2207#code) recovers the signer with ecrecover and compares it with the stored validator.
- [setValidator](https://etherscan.io/address/0x29a5f717884754a309892ce7a2ca82cfdf2e2207#code) lets the admin replace the validator key.

## Reviewer notes

### Mechanism

unstake (Settlements.sol lines 82-98) requires, for each token, a signature over (id, caller, authCode) checked by _isSignedByValidator (lines 165-179), which runs ecrecover and returns signer == validator; on success it transfers the staked NFT back to the caller. validator is stored (line 18), set in initialize to 0x5a5f0944..., and replaceable by setValidator (lines 141-144), gated by onlyOwner (admin == msg.sender, line 114). At the block validator() is 0x5a5f0944... (an account with no code and nonce 0, an off-chain signing key), admin() is 0xe7af7762..., an account with no code and nonce 748, which also owns the ProxyAdmin 0x7779f54e... that can upgrade the proxy. The contract holds 253 of its own NFTs, staked by players (ownerOf(1) is the proxy, landOwner(1) a player). Under EIP-8151 a validator account with real code makes ecrecover return nothing, so unstake reverts with 'incorrect signature' until the admin calls setValidator.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the validator: _isSignedByValidator has none (lines 165-179).
- Ruled out: a direct path to get staked NFTs back: no other function transfers a token out of the contract; the staker's own transfer and transferFrom require the caller to own or be approved for the token, which the contract holds (ERC721.sol lines 58-62, 95-106).
- Ruled out: a dead admin: admin() is an account without code with nonce 748.
- Ruled out: isPlayer (lines 117-123) already refuses callers with code, including EIP-7702 delegated accounts; that is not an effect of EIP-8151 and is not part of this card.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
