---
id: harvestingeip1271-d400341a-rotate-signer-before-migrating
format: 2
title: CoW harvester stops accepting orders if its bot's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the bot's account takes real code, and the owner can replace the bot first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd400341aefed0bc75176714cfde82e8bdaa2d3b8'
  name: HarvestingEIP1271
  label: 'deployed by Origin Protocol: Deployer 3'
  code: verified
  code_url: https://etherscan.io/address/0xd400341aefed0bc75176714cfde82e8bdaa2d3b8#code
  copies: 5
  family: c9134c07f44b3a9775746f86c32c230a
  upgradeable: 'no'
  admin: '0x4ff1b9d9ba8558f5eafcec096318ea0d8b541971'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the bot with setBot before moving the bot's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd400341aefed0bc75176714cfde82e8bdaa2d3b8'
  file: contracts/harvest/HarvestingEIP1271.sol
  line: 144
  has: return ecrecover(messageHash, v, r, s);
  says: getMessageSigner recovers the order signer with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0xd400341aefed0bc75176714cfde82e8bdaa2d3b8'
  file: contracts/harvest/HarvestingEIP1271.sol
  lines:
  - 107
  - 117
  has: if (getMessageSigner(hash, r, s, v) != bot) { return INVALID_SIGNATURE; }
  says: isValidSignature rejects an order unless the recovered address is the stored bot
  for:
  - evidence-1
  - justification
  - what
- id: setbot
  source: '0xd400341aefed0bc75176714cfde82e8bdaa2d3b8'
  file: contracts/harvest/HarvestingEIP1271.sol
  lines:
  - 162
  - 166
  has: function setBot(address newBot) external onlyOwner { if (newBot == address(0)) revert ZeroAddress(); bot
    = newBot;
  says: the owner replaces the bot with any non-zero address
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xd400341aefed0bc75176714cfde82e8bdaa2d3b8'
  fn: owner()(address)
  is: '0x4ff1b9d9ba8558f5eafcec096318ea0d8b541971'
  says: the owner that can call setBot
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x4ff1b9d9ba8558f5eafcec096318ea0d8b541971'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 signatures
  for:
  - what
- id: bot
  call: '0xd400341aefed0bc75176714cfde82e8bdaa2d3b8'
  fn: bot()(address)
  is: '0x739212d5bafe6aac8be49a60b7d003bd41dbf38b'
  says: the bot whose signature the contract accepts
  for:
  - evidence-2
  - what
- id: botcode
  code: '0x739212d5bafe6aac8be49a60b7d003bd41dbf38b'
  is: empty
  says: the bot's account has no code at the block
  for:
  - what
- id: crv
  call: '0xd400341aefed0bc75176714cfde82e8bdaa2d3b8'
  fn: tokenConfigs(address)(bool,uint256)
  args:
  - '0xD533a949740bb3306d119CC777fa900bA034cd52'
  is:
  - true
  - 100000000000000000000
  says: CRV is enabled for sale with a minimum of 100 CRV
  for:
  - what
- id: settx
  tx: '0xeaeb2aa12afb03c1afa690451c3e05ca2cb95476b0918335cb9bee1b6536b36b'
  to: '0x4ff1b9d9ba8558f5eafcec096318ea0d8b541971'
  ok: true
  says: the owner Safe executed a transaction in block 26,134,253
  for:
  - evidence-2
- id: botlog
  logs: '0xd400341aefed0bc75176714cfde82e8bdaa2d3b8'
  topic: '0x936e050f0541344ea581f80dd77f6e022ecc2c49f88b7f8e001a866357de23f1'
  from: 26134253
  to: 26134253
  count: 1
  has: 739212d5bafe6aac8be49a60b7d003bd41dbf38b
  says: that transaction emitted BotUpdated on this contract for the current bot
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d400341a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed; owner Safe can replace the bot; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature accepts only ecrecover == bot (HarvestingEIP1271.sol:110,144); owner Safe (2 of 8) replaces bot via setBot (162-166); no ERC-1271 path for the bot"
  claims: "c510094e422cbca163b1100539501fd8952f109101302d84ef7b8a1063ad7327"
related: []
---

## What happens

This contract approves CoW Protocol swap orders for its tokens only when its stored bot signs them with ECDSA. If the bot's account takes real code, its orders stop counting until the owner, a 2-of-8 Safe, sets a new bot; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xd400341aefed0bc75176714cfde82e8bdaa2d3b8#code) recovers the order signature with ecrecover and accepts it only if it matches the stored bot.
- The owner Safe set the current bot with setBot in [this transaction](https://etherscan.io/tx/0xeaeb2aa12afb03c1afa690451c3e05ca2cb95476b0918335cb9bee1b6536b36b).

## Reviewer notes

### Mechanism

CoW Protocol's settlement calls isValidSignature (lines 97-118). It decodes the order and (r, s, v), checks that the order hashes to the given digest, then getMessageSigner (lines 136-145) runs ecrecover over a prefixed digest; the result must equal the stored bot (line 110), and the order must pass the token, receiver, amount, expiry and fee limits the owner sets. There is no ERC-1271 or code-size branch for the bot. setBot (lines 162-166, onlyOwner) replaces the bot with any non-zero address; renounceOwnership reverts. At block 26,438,999 the owner is a Safe 1.4.1 with threshold 2 of 8 owners, the bot is an account without code (nonce 29,342), CRV is enabled as a sell token with a minimum of 100 CRV, USDC is an allowed buy token, and the contract holds no CRV.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: a rated finding (later check of a signature someone already acted on): the order signature is checked inside the settlement that executes it, so nobody relies on it beforehand.
- Ruled out: a fault with nobody migrating: ecrecover gets all forwarded gas; the family's one replay (transaction 0x067cb282, on the copy 0x637c509383ec7da55c19a3dbf3227c1bb8a89151, same bot) succeeds under EIP-8151 alone and fails only with code at the signer. It is another address's transaction and is not cited.
- Ruled out: a direct path: no function lets the owner sell through CoW without the bot's signature; the owner can only disable a token and withdraw it with transferTokens.
- Ruled out: an unset or migrated key: bot() returns an account with no code at the block, and setBot refuses the zero address.
- Ruled out: dormancy: the owner Safe set the bot on this address in block 26,134,253 and CRV is configured for sale.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
