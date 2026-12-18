---
id: originaltokenvaultv2-7510792a-sender-gas-limits
format: 2
title: Vault withdrawals sent with tight gas limits before EIP-8151 run out of gas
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
  address: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  name: OriginalTokenVaultV2
  project: celer-network
  code: verified
  code_url: https://etherscan.io/address/0x7510792a3b1969f9307f3845ce88e39578f2bae1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf380166f8490f24af32bf47d1aa217fba62b6575'
value:
  usd: 853506
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Tell withdrawal senders to re-estimate limits set before EIP-8151: a real withdrawal used 21,700 more gas,
  18,743 above its limit.'
evidence_level: executed
checks:
- id: verifier
  call: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  fn: sigsVerifier()(address)
  is: '0x5427FEFA711Eff984124bFBB1AB6fbf5E3DA1820'
  says: the vault checks signatures through the Bridge 0x5427fefa711eff984124bfbb1ab6fbf5e3da1820
  for:
  - evidence-1
  - what
- id: paused
  call: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - what
- id: wd-open
  source: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  file: contracts/pegged-bridge/OriginalTokenVaultV2.sol
  line: 148
  has: ) external whenNotPaused returns (bytes32) {
  says: 'withdraw has no caller check: its sender sets the gas limit'
  for:
  - action
- id: wd-verify
  source: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  file: contracts/pegged-bridge/OriginalTokenVaultV2.sol
  line: 150
  has: sigsVerifier.verifySigs(abi.encodePacked(domain, _request), _sigs, _signers, _powers);
  says: withdraw first has the Bridge check the signatures, with no gas amount set
  for:
  - evidence-1
  - justification
  - what
- id: wd-pay
  source: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  file: contracts/pegged-bridge/OriginalTokenVaultV2.sol
  line: 171
  has: _sendToken(request.receiver, request.token, request.amount);
  says: withdraw then pays the receiver from the vault
  for:
  - evidence-1
  - what
  - whose
- id: deposit
  source: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  file: contracts/pegged-bridge/OriginalTokenVaultV2.sol
  line: 81
  has: IERC20(_token).safeTransferFrom(msg.sender, address(this), _amount);
  says: users deposit the tokens the vault holds
  for:
  - whose
- id: recover
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: contracts/Signers.sol
  line: 106
  has: address signer = _hash.recover(_sigs[i]);
  says: the Bridge recovers each signature in a loop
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
- id: tx
  tx: '0xd9f99412047a55b4b07091fdaff2390d048f4b6bee48485be2a3d0d2c4c330ea'
  to: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  ok: true
  says: a real withdrawal sent directly to this vault succeeds today
  for:
  - action
  - evidence-2
  - what
- id: payout
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000006521c50810f0d882b2c64a235805d3f5241857dd'
  - '0x0000000000000000000000004186c746d04cb987b795822d50ba6713851d1d2d'
  from: 26394359
  to: 26394359
  count: 1
  says: in that block the vault's USDC-intermediary token paid USDC to 0x4186...1d2d, the withdrawal's sender
  for:
  - evidence-2
  - whose
- id: sender
  code: '0x4186c746d04cb987b795822d50ba6713851d1d2d'
  is: empty
  says: the withdrawal's sender is an account without code, which sets its own gas limit
  for:
  - action
- id: sender-nonce
  nonce: '0x4186c746d04cb987b795822d50ba6713851d1d2d'
  is: 203
  says: the sender has nonce 203 at the block
  for:
  - notes
- id: r-today
  replay: '0xd9f99412047a55b4b07091fdaff2390d048f4b6bee48485be2a3d0d2c4c330ea'
  run: today
  ok: true
  says: replayed today the withdrawal reproduces its receipt (225,452 gas)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0xd9f99412047a55b4b07091fdaff2390d048f4b6bee48485be2a3d0d2c4c330ea'
  run: eip8151
  ok: false
  says: under EIP-8151 it reverts within its 228,409 limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-more
  replay: '0xd9f99412047a55b4b07091fdaff2390d048f4b6bee48485be2a3d0d2c4c330ea'
  run: eip8151_more_gas
  ok: true
  says: with 300,000 more gas it passes, using 247,152
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 raises the price of a recovery
  for:
  - what
- id: team-staking
  source: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  file: 'contracts/staking/Staking.sol'
  line: 52
  has: '* @param _celerTokenAddress address of Celer Token Contract'
  says: the Celer staking code of this verified bundle names the Celer Token in words
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7510792a, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review: OriginalTokenVaultV2 (users'' funds). withdraw has no caller check; it
    calls the Bridge 0x5427...1820''s verifySigs with all gas, which recovers each signature with plain ecrecover.
    LOW PQ-18, impact liveness, confirmed by replay: withdrawal 0xd9f9...30ea (sent by 0x4186...1d2d, limit 228,409,
    2,957 spare) reverts under EIP-8151 alone and passes with 300,000 more using 247,152, i.e. 21,700 more (7 recoveries
    x 3,100) and 18,743 above its limit. The replay record was copied from the Bridge''s dossier into this row''s
    dossier by the author. The sender estimates, and only 1 of 11 recent withdrawals had a tight limit, so the card
    covers tight limits estimated before activation. Consistent with both Bridge cards. Refuter agreed with no objection.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team celer-network: Govern.sol line 17 of the verified source reads \"IERC20 public immutable celerToken;\"; the card's other checks still hold on the node."
  claims: "546e75e1f26994ed3e46d730a5ae456c2bd99461e4aa5ec3d316fec8275f089c"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: Celer lists it as otvault2 (celer-network/sgn-v2-networks, sgn-3/cbridge.toml at c6f3797e)."
  claims: "11a4029463271afa718bbc1e2dda185a2c75260657d784a7299436b3c5335f0f"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: celer-network: Govern.sol:17 reads \"IERC20 public immutable celerToken;\"; 14 checks and the header facts hold on the node, 4 replays or refs not re-run here"
  claims: "150dcb72351e2e0fe6e66c5a19e24e45c841c0538655c282a4d1fb655c2f437a"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (OriginalTokenVaultV2.sol:148-171) sets no gas on the Bridge's verifySigs, and the replay of 0xd9f9...30ea reverts under EIP-8151 and passes with 300,000 more."
  claims: "19614c1418396680f9d4b39f5da70db3ed0427fa1e1a1f0b854a8642f3f7a355"
related: []
---

## What happens

This vault pays a withdrawal once its Bridge confirms signatures from two thirds of the signers' power, each recovered with ecrecover given all gas. Under EIP-8151 a real withdrawal reverts at its tight limit and passes with 300,000 more; tight limits set before activation fail.

## Evidence

- [withdraw](https://etherscan.io/address/0x7510792a3b1969f9307f3845ce88e39578f2bae1#code) has the Bridge check the signers' signatures before paying; the Bridge recovers each with ecrecover, no gas amount set.
- [A real withdrawal](https://etherscan.io/tx/0xd9f99412047a55b4b07091fdaff2390d048f4b6bee48485be2a3d0d2c4c330ea) paying USDC to its own sender reverts replayed under EIP-8151 and passes with 300,000 more gas.

## Reviewer notes

### Mechanism

withdraw (OriginalTokenVaultV2.sol 143-183) has no caller check (anyone sends it; the sender sets the gas limit) and first calls sigsVerifier.verifySigs (line 150) with no gas amount, so the call gets all available gas. sigsVerifier is immutable and is the Bridge 0x5427fefa711eff984124bfbb1ab6fbf5e3da1820 at the block. verifySigs there checks the signer set hash, then recovers each signature with OpenZeppelin ECDSA.recover (Signers.sol 106), a plain ecrecover (ECDSA.sol 107), until two thirds of the power plus one is reached (line 100). When the Bridge call runs out of gas the vault reverts; otherwise it records the withdrawal and pays the receiver (line 171) or queues it above the token's delay threshold. Withdrawal 0xd9f9...30ea (block 26,394,359) was sent to this vault by 0x4186c746d04cb987b795822d50ba6713851d1d2d (no code; has nonce 203 at the block) with limit 228,409 and used 225,452; it paid 5,531,953 base units of USDC to that sender through the vault's USDC-intermediary token. Replays (copied into this row's dossier from the Bridge's): under EIP-8151 it reverts (the Bridge call runs out of gas); with 300,000 more it passes using 247,152: 21,700 more than today, 18,743 above its limit. The vault is not paused; its owner is a contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code (fixed-gas-recovery): the vault's call at line 150 sets no gas, ECDSA.sol line 107 is a plain ecrecover, and the +300,000 replay passes, so the sender's limit decides.
- Ruled out: a bundled step checking the same signer: 0xd9f9...30ea calls withdraw (0xa21a9280) here directly; its only signature check is the Bridge's verifySigs.
- Ruled out: all withdrawals failing: of the 11 Withdrawn logs in blocks 26,379,000-26,438,999, ten were sent by three accounts with 107,159 to 146,865 gas to spare, above 21,700; only 0xd9f9...30ea (2,957 spare) falls short.
- Ruled out: a lasting stop: the failing sender's limits track the gas used (2,957 above here; 2,478 above on its Bridge withdrawal 0x7d87...5a75), so it estimates per transaction and later estimates include the new price; the card covers tight limits estimated before activation.
- Ruled out: a conflict with filed cards: bridge-5427fefa-sender-gas-limits (LOW) covers withdrawals sent to the Bridge itself and named this vault's transaction as this row's; bridge-5427fefa-rotate-signer-before-migrating covers the signers' migration notice for the signer set this vault trusts; not folded here.
- Team: this bundle's Celer staking code names the Celer Token (Staking.sol line 52).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team evidence replaced for #1005: a `celerToken` identifier names no team, so the check now quotes the comment naming the Celer Token.
