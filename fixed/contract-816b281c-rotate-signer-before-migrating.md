---
id: contract-816b281c-rotate-signer-before-migrating
format: 2
title: Brighter vault's trading signer must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can rotate the key before
  it does.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  project: brighter
  code: bytecode
  code_url: https://etherscan.io/address/0x816b281c039ddb4c2185e8852f6b4da4384cb082#code
  proxy_of: '0x1b9dd76384e5a0fa145159c92215a91341a15988'
  copies: 1
  upgradeable: 'yes'
  admin: '0x686103772635b9930529b4525685b1b2898c392d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Rotate the trading PnL signer with setTradingPnlSigner, and the wired controller's report signer, before
  that account takes real code.
evidence_level: bytecode
checks:
- id: proxy-code
  code: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  is: contract
  bytes: 163
  says: the address runs 163 bytes of its own ERC-1967 delegatecall code
  for:
  - notes
- id: impl-slot
  storage: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001b9dd76384e5a0fa145159c92215a91341a15988'
  says: the proxy's EIP-1967 implementation slot names 0x1b9dd76384e5a0fa145159c92215a91341a15988
  for:
  - notes
- id: impl-code
  code: '0x1b9dd76384e5a0fa145159c92215a91341a15988'
  is: contract
  bytes: 24309
  says: the implementation the proxy delegatecalls runs 24,309 bytes of unverified code
  for:
  - evidence-1
- id: sel-settle
  bytecode: '0x1b9dd76384e5a0fa145159c92215a91341a15988'
  has: 6217eab8
  says: the runtime code dispatches selector 0x0017eab8, settleEpoch(uint256,uint256,bytes), pushed as PUSH3 0x17eab8
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0x1b9dd76384e5a0fa145159c92215a91341a15988'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code carries the secp256k1 half-order constant of an ECDSA recovery
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x1b9dd76384e5a0fa145159c92215a91341a15988'
  has: 6001549091506001600160a01b03808316911614
  says: the code reads storage slot 1 and compares it with the recovered address
  for:
  - evidence-1
  - what
- id: mismatch
  bytecode: '0x1b9dd76384e5a0fa145159c92215a91341a15988'
  has: 6310c74b03
  says: a failed compare reverts with SignerMismatch (0x10c74b03)
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x1b9dd76384e5a0fa145159c92215a91341a15988'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x1b9dd76384e5a0fa145159c92215a91341a15988'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: ec-gas
  bytecode: '0x1b9dd76384e5a0fa145159c92215a91341a15988'
  has: 6020604051602081039080840390855afa
  says: the recovery call is given all remaining gas (GAS STATICCALL), not a fixed amount
  for:
  - notes
- id: signer
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: getTradingPnlSigner()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the vault's stored trading PnL signer is 0x686103772635b9930529b4525685b1b2898c392d
  for:
  - action
  - evidence-2
  - what
- id: signer-slot
  storage: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  slot: '0x1'
  is: '0x000000000000000000000000686103772635b9930529b4525685b1b2898c392d'
  says: storage slot 1 holds that account, the slot the compare reads
  for:
  - what
- id: bot
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: getBotAddress()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the bot address is the same account
  for:
  - evidence-2
- id: owner
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: owner()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the owner is the same account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x686103772635b9930529b4525685b1b2898c392d'
  is: empty
  says: the signer account holds no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x686103772635b9930529b4525685b1b2898c392d'
  is: 1070
  says: the signer account has sent 1,070 transactions, so it is a live key
  for:
  - notes
- id: rotate-guard
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: setTradingPnlSigner(address)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: '0x118cdaa7'
  says: a stranger's call to setTradingPnlSigner reverts OwnableUnauthorizedAccount, so only the owner can replace
    the signer
  for:
  - action
  - evidence-2
- id: rotate-ok
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: setTradingPnlSigner(address)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  is: 0x
  says: the owner's call passes with no return data, so the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: controller
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: getSettlementController()(address)
  is: '0x20813c53661c4101ffa9612cb512c10e0fc7b6ab'
  says: the vault has 0x20813c53661C4101FfA9612CB512c10e0FC7B6ab wired as its settlement controller
  for:
  - evidence-3
  - what
- id: ctrl-slot
  storage: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  slot: '0xe'
  is: '0x00000000000000000000000020813c53661c4101ffa9612cb512c10e0fc7b6ab'
  says: storage slot 0x0e holds that controller, the slot the legacy gate reads
  for:
  - notes
- id: settle-off
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: settleEpoch(uint256,uint256,bytes)()
  args:
  - 1000000000000000000
  - 1794969400
  - 0x
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  reverts_with: '0x7dbe7e0e'
  says: the owner's settle reverts LegacySettleDisabled while the controller is wired
  for:
  - evidence-3
  - justification
  - what
- id: settle-only-bot
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: settleEpoch(uint256,uint256,bytes)()
  args:
  - 1000000000000000000
  - 1794969400
  - 0x
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: '0xf0f76044'
  says: a stranger's settle reverts OnlyBotOrOwner, so the path is open to the bot and the owner only
  for:
  - what
- id: revive
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: setSettlementController(address)()
  args:
  - '0x0000000000000000000000000000000000000000'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  is: 0x
  says: the owner can clear the settlement controller at the block, which re-opens the signed settle
  for:
  - justification
  - what
- id: settle-gate-open
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: settleEpoch(uint256,uint256,bytes)()
  args:
  - 1000000000000000000
  - 1794969400
  - '0x3f2c9500a20ec79305dc04138df9b94435c5977751556b98e3b55869122687bf3d369c305ea5c4f18af816fe9f0e63de18e0567441142ea506ed60eb199bf8ae1c'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  override:
    '0x816b281c039ddb4c2185e8852f6b4da4384cb082':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x10c74b03'
  says: with the controller slot cleared, the same settle reaches the recovery and reverts SignerMismatch against
    the real signer
  for:
  - evidence-1
  - what
- id: settle-pass
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: settleEpoch(uint256,uint256,bytes)()
  args:
  - 1000000000000000000
  - 1794969400
  - '0x3f2c9500a20ec79305dc04138df9b94435c5977751556b98e3b55869122687bf3d369c305ea5c4f18af816fe9f0e63de18e0567441142ea506ed60eb199bf8ae1c'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  override:
    '0x816b281c039ddb4c2185e8852f6b4da4384cb082':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x5f65d414'
  says: with slot 1 pointed at the signing key, the same signature passes the compare and the call fails later with
    EpochNotInSettlingState
  for:
  - evidence-1
  - what
- id: ctrl-signer
  call: '0x20813c53661c4101ffa9612cb512c10e0fc7b6ab'
  fn: reportSigner()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the wired controller stores the same account as its report signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ctrl-owner
  call: '0x20813c53661c4101ffa9612cb512c10e0fc7b6ab'
  fn: owner()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the controller's owner is the same account, so it can rotate the controller's signer too
  for:
  - evidence-3
- id: ctrl-guard
  call: '0x20813c53661c4101ffa9612cb512c10e0fc7b6ab'
  fn: setReportSigner(address)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: '0x118cdaa7'
  says: a stranger's setReportSigner on the controller reverts OwnableUnauthorizedAccount
  for:
  - action
- id: ctrl-rotate-ok
  call: '0x20813c53661c4101ffa9612cb512c10e0fc7b6ab'
  fn: setReportSigner(address)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  is: 0x
  says: the owner's setReportSigner on the controller passes with no return data
  for:
  - action
- id: ctrl-verify
  call: '0x20813c53661c4101ffa9612cb512c10e0fc7b6ab'
  fn: settle(uint256,uint256,uint256,bytes)()
  args:
  - 1
  - 1
  - 1794969400
  - '0x111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  reverts_with: '0xf645eedf'
  says: the controller's live settle rejects a malformed report signature in the ECDSA library
  for:
  - notes
- id: ctrl-path-only
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: settleEpochFromController(uint256,uint256)()
  args:
  - 1000000000000000000
  - 1794969400
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: '0xdab7905b'
  says: the vault's other settle entry accepts only the wired controller
  for:
  - what
- id: ctrl-path
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: settleEpochFromController(uint256,uint256)()
  args:
  - 1000000000000000000
  - 1794969400
  from: '0x20813c53661c4101ffa9612cb512c10e0fc7b6ab'
  reverts_with: '0x5f65d414'
  says: the controller's call passes that gate and fails later in the settle body, so this is the live settle path
  for:
  - notes
- id: paused
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
- id: holds
  call: '0xa403b62225dd7035d75590da87da2c026cb8b4a1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  is: '0'
  says: the vault holds no USDb at the block
  for:
  - notes
- id: no-shares
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  is: '0'
  says: the vault holds no ETH at the block
  for:
  - notes
- id: name
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: name()(string)
  is: Brighter Vault
  says: the vault's on-chain name is Brighter Vault, which names the Brighter project
  for:
  - project
- id: upgrade-guard
  call: '0x816b281c039ddb4c2185e8852f6b4da4384cb082'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  - 0x
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: '0x118cdaa7'
  says: a stranger's upgradeToAndCall reverts OwnableUnauthorizedAccount, so only the owner can replace the implementation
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
- who: r-816b281c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Brighter Vault proxy 0x816b281c (163 bytes, EIP-1967 to the unverified 24,309-byte vault): settleEpoch
    recovers with ECDSA and compares the recovered address with storage slot 1, the trading PnL signer, which is
    also the owner and the bot (0x6861..., code-less, nonce 1,070); setTradingPnlSigner is onlyOwner and its body
    writes slot 1. Kept PQ-17, INFORMATIONAL, bytecode: the signed settle is dormant at the block because a settlement
    controller is wired, but the owner can clear it with setSettlementController(0) and re-open the path, and the
    vault holds no USDb, no ETH and has no shares, so nothing is locked today. Fix: rotate the trading PnL signer,
    and the controller''s report signer, before the account takes real code. The refuter agreed and showed the revive
    path with the owner''s calls.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the proxy's implementation slot and admin, the signer, bot and owner reads through the proxy, the code-less signer and its nonce, the onlyOwner setter accepted for the owner and refused for a stranger, the settle gate reverting for a stranger and while the controller is wired, the mismatch and pass probes under state overrides, the controller's report signer, both ERC-1271 selectors absent and the all-gas recovery. PQ-17 INFORMATIONAL follows: a stored signer with an owner-only setter whose migration stops the signed settle."
  claims: "b98a657ccdf16aca51637d16da2b4d7cffb7db83e4d107fb8a3c6f7fb326021f"
related: []
---

## What happens

The vault's settle accepts a report signed with ECDSA by its stored trading PnL signer. A settlement controller is wired, so that path is disabled; the owner can clear it and revive the path. If the signer's account takes real code, its signature stops recovering; an EIP-7702 delegation still works.

## Evidence

- [The vault's code](https://etherscan.io/address/0x816b281c039ddb4c2185e8852f6b4da4384cb082#code) recovers the report signature with ECDSA and reverts unless it matches the stored trading PnL signer.
- [0x6861…392d](https://etherscan.io/address/0x686103772635b9930529b4525685b1b2898c392d) is the signer, bot and owner at the block and holds no code; only the owner can replace the signer.
- [The wired controller](https://etherscan.io/address/0x20813c53661C4101FfA9612CB512c10e0FC7B6ab) stores the same account as its report signer, and the vault's signed settle reverts while it is wired.

## Reviewer notes

### Mechanism

This proxy delegatecalls 0x1b9dd76384e5a0fa145159c92215a91341a15988, a 24,309-byte unverified implementation at its EIP-1967 slot. settleEpoch(uint256,uint256,bytes) (selector 0x0017eab8) is open to the bot or owner and reverts LegacySettleDisabled (0x7dbe7e0e) while the settlement-controller slot (0x0e) is non-zero; the controller is 0x20813c53… at the block. Past that gate it recovers the 65-byte report signature with ECDSA (all remaining gas to the precompile) and reverts SignerMismatch (0x10c74b03) unless the recovered address equals slot 1. Slot 1 holds 0x686103772635b9930529b4525685b1b2898c392d, the trading PnL signer; getBotAddress() and owner() return the same account, which has no code and 1,070 transactions. setTradingPnlSigner is onlyOwner: a stranger gets OwnableUnauthorizedAccount, the owner's call passes. The owner can clear the controller (setSettlementController(0) passes), re-opening the signed path: with slot 0x0e zeroed the settle reaches the recovery and reverts SignerMismatch against the real signer, and with slot 1 holding the signing key it passes the compare and fails later with EpochNotInSettlingState (0x5f65d414). No ERC-1271 selector is in the code. The live path is the controller's: settleEpochFromController accepts only it; the controller stores the same account as its reportSigner and rejects a malformed report signature; setReportSigner is owner-guarded and the owner's call passes. The vault holds no USDb, no ETH and no shares at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code, and the settle compares the recovered address only with slot 1.
- Ruled out: a fixed gas amount on the recovery: the precompile call is given all remaining gas (GAS STATICCALL), so the higher recovery price cannot make it fail; this is not a gas finding.
- Ruled out: a signature another party already acted on and this vault re-checks later: the report signature is checked in the call that uses it, so this is a migration notice, not a signature re-check.
- Ruled out: a path closed for good: the owner can clear the settlement controller, which re-opens the signed settle.
- Ruled out: an upgrade as the fix: upgradeToAndCall is in the implementation and only the owner can call it, the same account that must rotate the key.
- Ruled out: a dead key: the signer has no code and 1,070 transactions at the block, and the vault is not paused.
- Ruled out: another copy: the dossier lists no other address running this code; this card is the proxy's own state.
- Ruled out: a sender-gas-limits issue: the study's record holds no replay of a transaction of this vault.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
