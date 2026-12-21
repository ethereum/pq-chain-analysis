---
id: gamechannel-a867bf84-signature-rechecked
format: 2
title: Dicether players lose server-signed winnings if the server key takes real code
status: confirmed
severity: CRITICAL
justification: "The fixed server's signature is checked only at redemption; only its own code could vouch, which players cannot force."
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa867bf8447ec6f614ea996057e3d769b76a8aa0e'
  name: GameChannel
  project: dicether
  code: verified
  code_url: https://etherscan.io/address/0xa867bf8447ec6f614ea996057e3d769b76a8aa0e#code
  copies: 2
  family: 47d929d2374952952f8869e62b148cca
  upgradeable: 'no'
  admin: '0x324ec9421c051d1ec1855ef6fe49263c02b35c77'
value:
  usd: 212
  whose: operator
  basis: held
activity:
  txs_90d: 458
impact: funds-loss
action: Keep server account 0x437ec750 free of real code until a contract that can ask the server another way replaces
  this one.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa867bf8447ec6f614ea996057e3d769b76a8aa0e'
  file: GameChannelBase.sol
  lines:
  - 423
  - 424
  has: ecrecover(_hash, v, r, s)
  says: verify recovers the signer with ecrecover and compares it with the expected address
  for:
  - evidence-1
  - justification
  - what
- id: user-end
  source: '0xa867bf8447ec6f614ea996057e3d769b76a8aa0e'
  file: GameChannel.sol
  lines:
  - 133
  - 155
  has: serverAddress
  says: userEndGame checks the server's signature over the state the player submits
  for:
  - evidence-1
  - justification
  - what
- id: conflict
  source: '0xa867bf8447ec6f614ea996057e3d769b76a8aa0e'
  file: GameChannelConflict.sol
  lines:
  - 112
  - 137
  has: serverAddress
  says: userEndGameConflict also checks the server's signature
  for:
  - what
- id: force-end
  source: '0xa867bf8447ec6f614ea996057e3d769b76a8aa0e'
  file: GameChannelConflict.sol
  lines:
  - 233
  - 250
  has: game.balance,
  says: userForceGameEnd settles on the balance stored on chain
  for:
  - evidence-2
  - what
- id: stored
  source: '0xa867bf8447ec6f614ea996057e3d769b76a8aa0e'
  file: GameChannelConflict.sol
  line: 303
  has: game.balance = _balance;
  says: the stored balance is written in the conflict path that follows a valid signature
  for:
  - evidence-2
  - what
- id: server-fixed
  source: '0xa867bf8447ec6f614ea996057e3d769b76a8aa0e'
  file: GameChannelBase.sol
  line: 175
  has: serverAddress = _serverAddress;
  says: the server address is set in the constructor
  for:
  - action
  - justification
- id: server-eoa
  code: '0x437ec7503dff1b5f5ab4dab4455c45a270629f4d'
  is: empty
  says: the server account has no code at the block
  for:
  - action
- id: server-set
  call: '0xa867bf8447ec6f614ea996057e3d769b76a8aa0e'
  fn: serverAddress()(address)
  is: '0x437ec7503dff1b5f5ab4dab4455c45a270629f4d'
  says: the server address at the block
  for:
  - action
- id: active0
  call: '0xa867bf8447ec6f614ea996057e3d769b76a8aa0e'
  fn: activeGames()(uint256)
  is: '0'
  says: no game is open at the block
  for:
  - what
  - whose
- id: house-stake
  call: '0xa867bf8447ec6f614ea996057e3d769b76a8aa0e'
  fn: houseStake()(uint256)
  is: '117389376000000000'
  says: house stake is 0.117389376 ETH
  for:
  - whose
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa867bf8447ec6f614ea996057e3d769b76a8aa0e'
  is: '117389376000000000'
  says: the contract's whole ETH balance equals the house stake
  for:
  - whose
- id: team
  source: '0xa867bf8447ec6f614ea996057e3d769b76a8aa0e'
  file: GameChannelBase.sol
  line: 15
  has: '@author dicether'
  says: the source names dicether as its author
  for:
  - notes
  - project
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-a867bf84, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $212 held equals houseStake; it is the house''s stake, not users'' funds (no game
    open); what-2: players lose the winnings the server owed them, not ''what they owed'' (the card was edited after
    this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Dicether GameChannel: players play on game states the fixed server signs and redeem the latest on
    chain (userEndGame, userEndGameConflict recover the server''s ECDSA signature). If the server account takes
    real code, those states stop verifying and a player can only force-end on the stored balance, losing the winnings
    the server signed since. PQ-15, CRITICAL: the server is fixed in the constructor, no update path. Refuter objected
    twice, both accepted: whose is the operator''s (the 0.117 ETH held equals houseStake, no game open), and what-2
    said players lose ''what they owed'', reversed to the winnings the server signed. Checks house-stake and eth-bal
    added from the refuter.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team dicether: GameChannelBase.sol line 15 reads @author dicether; all other checks pass."
  claims: "8de1472545cedc16768dd8d475dfff17c13a55aae40ba307c3a566c87166ce4d"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: dicether: GameChannelBase.sol:15 reads \"@author dicether\"; all 12 checks and the header facts hold on the node"
  claims: "b3d1a84debdabbd50e8e564e2e2016ed25509fe780dd2cb3b79b2f0f9a31d526"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (GameChannelBase.sol 413-425) has no ERC-1271 path and takes all gas; players lose and cannot make the server vouch; activeGames 0 and serverAddress read; notes now match checks"
  claims: "f019527afe628bf92cce60e99de789f6782cd173b9cb1c918bbfe4fee12ca988"
related: []
---

## What happens

Players play off chain on game states the server signs and redeem the latest one on chain to be paid. If the server account takes real code, those states stop verifying; a player can only force-end on the stored state and loses the winnings the server signed since. No game is open at the block.

## Evidence

- [verify](https://etherscan.io/address/0xa867bf8447ec6f614ea996057e3d769b76a8aa0e#code) recovers the signer with ecrecover and requires it to equal the server address.
- [userForceGameEnd](https://etherscan.io/address/0xa867bf8447ec6f614ea996057e3d769b76a8aa0e#code) settles on the balance stored on chain, which only a signed conflict state updates.

## Reviewer notes

### Mechanism

userEndGame (GameChannel.sol 133-161) and userEndGameConflict (GameChannelConflict.sol 112-152) check the server's signature over the game state through verify (GameChannelBase.sol 413-425): ecrecover, then equality with serverAddress. serverAddress is set only in the constructor (GameChannelBase.sol 175) and the contract is not a proxy. If the server account takes real code, both calls revert. The player's only remaining exit is userCancelActiveGame then userForceGameEnd (GameChannelConflict.sol 158-250), which pays from game.balance; game.balance is written only in the conflict paths after a valid signature (line 303), so off-chain winnings in the signed states are lost. At the block activeGames is 0.

### Checks

- Team: line 15 of GameChannelBase.sol in the verified source reads "@author dicether".
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path: verify is pure and has none (GameChannelBase.sol 413-425).
- Ruled out: the server taking back without migrating: serverForceGameEnd needs SERVER_INITIATED_END, and the player can answer within the timeout with userEndGameConflict and the server-signed state.
- Ruled out: the reverse direction: a player moving to real code voids the player's signatures the server holds; the server still ends the game with serverCancelActiveGame and serverForceGameEnd, so only the operator's money is at stake.
- Ruled out: updateConflictResolution: the owner can replace the conflict-resolution contract, but the signature check stays in this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
