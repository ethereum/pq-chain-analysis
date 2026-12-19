---
id: bridge-5427fefa-sender-gas-limits
format: 2
title: Bridge withdrawals sent with tight gas limits before EIP-8151 run out of gas
status: confirmed
severity: LOW
justification: Withdrawals sent with a tight limit set before activation run out of gas; a new estimate carries
  the cost.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x5427fefa711eff984124bfbb1ab6fbf5e3da1820#code
  copies: 5
  family: f3969f727e902e067e61f557b2769805
  upgradeable: 'no'
  admin: '0xf380166f8490f24af32bf47d1aa217fba62b6575'
value:
  usd: 1487609
  whose: users
  basis: held
activity:
  txs_90d: 4376
impact: liveness
action: 'Tell withdrawal senders to re-estimate limits set before EIP-8151: a real withdrawal used 15,500 more gas,
  13,022 above its limit.'
evidence_level: executed
checks:
- id: wd-sigs
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: contracts/Pool.sol
  line: 73
  has: verifySigs(abi.encodePacked(domain, _wdmsg), _sigs, _signers, _powers);
  says: withdraw checks the signers' signatures first
  for:
  - evidence-1
  - what
- id: wd-pay
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: contracts/Pool.sol
  line: 86
  has: _sendToken(wdmsg.receiver, wdmsg.token, wdmsg.amount);
  says: withdraw then pays the receiver from the pool
  for:
  - evidence-1
  - what
  - whose
- id: addliq
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: contracts/Pool.sol
  lines:
  - 50
  - 54
  has: IERC20(_token).safeTransferFrom(msg.sender, address(this), _amount);
  says: liquidity providers deposit their tokens into this address
  for:
  - whose
- id: recover
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: contracts/Signers.sol
  line: 106
  has: address signer = _hash.recover(_sigs[i]);
  says: each signature is recovered in a loop
  for:
  - evidence-1
  - what
- id: quorum
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: contracts/Signers.sol
  line: 100
  has: uint256 quorum = (totalPower * 2) / 3 + 1;
  says: the signers must hold two thirds of the power plus one
  for:
  - what
- id: ecr
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 107
  has: address signer = ecrecover(hash, v, r, s);
  says: recover is a plain ecrecover with no gas amount set in code
  for:
  - evidence-1
  - justification
  - what
- id: paused
  call: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  fn: paused()(bool)
  args: []
  is: false
  says: the bridge is not paused at the block
  for:
  - what
- id: tx
  tx: '0x7d87f31517f77e0d256390644aa9d99c01ceff411026a54d47ca68948c275a75'
  to: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  ok: true
  says: a real withdrawal sent directly to this address succeeds today
  for:
  - action
  - evidence-2
  - what
- id: payout
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000005427fefa711eff984124bfbb1ab6fbf5e3da1820'
  - '0x0000000000000000000000004186c746d04cb987b795822d50ba6713851d1d2d'
  from: 26394341
  to: 26394341
  count: 1
  says: in that block this address paid USDT to 0x4186...1d2d, the withdrawal's sender
  for:
  - action
  - evidence-2
  - whose
- id: sender
  code: '0x4186c746d04cb987b795822d50ba6713851d1d2d'
  is: empty
  says: the withdrawal's sender is an account without code, which sets its own gas limit
  for:
  - action
- id: r-today
  replay: '0x7d87f31517f77e0d256390644aa9d99c01ceff411026a54d47ca68948c275a75'
  run: today
  ok: true
  says: replayed today the withdrawal reproduces its receipt (165,136 gas)
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x7d87f31517f77e0d256390644aa9d99c01ceff411026a54d47ca68948c275a75'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 167,614 limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-more
  replay: '0x7d87f31517f77e0d256390644aa9d99c01ceff411026a54d47ca68948c275a75'
  run: eip8151_more_gas
  ok: true
  says: with 300,000 more gas it passes, using 180,636
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 raises the price of a recovery
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5427fefa, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title, what-2, justification: these say every withdrawal whose limit was set before EIP-8151
    fails. Only withdrawals with a tight limit do, less than about 15,500 gas above use for 5 signatures (3,100
    per recovery). Of the 4 withdrawals in blocks 26,381,000-26,438,999, two had tight limits (0x7d87… margin 2,478;
    0xe3cb0e09… margin 2,580) and two had wide ones (0x63b5b240… 500,000 vs 161,942; 0xec2fde6c… 240,411 vs 182,318).
    The card should say ''withdrawals sent with a tight gas limit, set before (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Bridge (verified name; used on its own: empty EIP-1967 slot, holds its own funds incl. 583,796.71
    USDC, withdrawals sent to it directly). withdraw recovers each signer''s signature with plain ecrecover given
    all gas. LOW PQ-18, impact liveness, confirmed by replay: withdrawal 0x7d87...5a75 (5 signatures, sent directly)
    runs out of gas under EIP-8151 at its 167,614 limit and passes with 300,000 more, using 15,500 more (13,022
    above its limit). The sender 0x4186...1d2d estimates (limit 2,478 above use), so the card covers tight limits
    set before activation. Refuter disagreed on breadth and the label: of 4 recent withdrawals only the two with
    ~2,500 spare fall short; the reader narrowed title, justification and what-2 to withdrawals sent with tight
    limits, recorded the survey in ruled_out, and dropped the explorer label ''Celer Network: cBridge V2'' the author
    had restated under facts (not in source or chain). Notes trimmed to the limit. Resubmitted ACCEPTED. The vault
    0x7510...bae1, whose withdrawal 0xd9f9...30ea fails through this address''s verifySigs, was added as its own
    row.'
related: []
---

## What happens

This bridge pays a withdrawal once signers with two thirds of the power sign it, recovering each signature with ecrecover given all gas. Under EIP-8151 a real withdrawal runs out of gas at its tight limit and passes with 300,000 more; tight limits set before activation fail.

## Evidence

- [withdraw](https://etherscan.io/address/0x5427fefa711eff984124bfbb1ab6fbf5e3da1820#code) checks the signers' signatures before paying; each is recovered with ecrecover, with no gas amount set in code.
- [A real withdrawal](https://etherscan.io/tx/0x7d87f31517f77e0d256390644aa9d99c01ceff411026a54d47ca68948c275a75) paying its own sender fails replayed under EIP-8151 and passes with 300,000 more gas.

## Reviewer notes

### Mechanism

withdraw (Pool.sol 66-89) calls verifySigs (line 73): Signers.sol 32-41 checks the signer set hash, then _verifySignedPowers (89-123) recovers each signature with OpenZeppelin ECDSA.recover (106), a plain ecrecover given all remaining gas (ECDSA.sol 107), until two thirds of the power plus one is reached; then the receiver is paid (86). Anyone may send withdraw; the sender sets the gas limit. 0x7d87...5a75 (block 26,394,341) was sent by 0x4186...1d2d (no code; has nonce 203 at the block) and paid it USDT. Limit 167,614, used 165,136 today. Replays (dossier): under EIP-8151 it runs out of gas at its limit (OutOfGasError); with 300,000 more it passes using 180,636: 15,500 more than today, 13,022 above its limit. The same sender's vault withdrawal 0xd9f9...30ea had limit 228,409 for 225,452 used: both limits sit 1.3-1.5% above use at different gas, as an estimate gives, so this sender estimates each withdrawal and a new estimate after activation carries the new cost. Relays here are sent by signer accounts with limits about 1.6 times their use.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: a gas amount fixed in the code (fixed-gas-recovery): ECDSA.sol line 107 is a plain ecrecover given all gas, and the +300,000 replay passes, so the sender's limit decides.
- Ruled out: an implementation used only behind proxies: its EIP-1967 slot is empty, it holds its own funds, is not paused, and withdrawals and relays are sent to it directly; proxies 0x2a2a...18e8 and 0xeb07...7cba hold no ETH and show no recoveries.
- Ruled out: a bundled step that checks the same signer: 0x7d87...5a75 calls withdraw on this address directly; its receipt logs only the USDT payout and this address's WithdrawDone.
- Ruled out: the old card's tx 0xd9f9...30ea goes to vault 0x7510...bae1 (calls verifySigs here; fails under EIP-8151 alone); its sender's limit belongs to the vault's own row.
- Ruled out: relays: five recent relays had limits ~1.6x their use; withdrawal 0x63b5 had 500,000 for 161,942 used.
- Ruled out: a lasting stop: the failing sender's two limits track the gas each used (2,478 and 2,957 above), so later estimates include the new price.
- Ruled out: the signers' migration notice is the separate card bridge-5427fefa-rotate-signer-before-migrating, consistent with this one (it points the gas failure to this row); not folded here.
- Ruled out: all pre-activation withdrawals failing (refuter): of 4 recent withdrawals, 0x7d87 (2,478 spare) and 0xe3cb (2,580) fall short of 15,500; 0x63b5 (338,058) and 0xec2f (58,093) pass. Explorer label dropped (reader).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
