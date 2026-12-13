---
id: memecardminterv7-7bdd0ce7-sender-gas-limits
format: 2
title: Meme card mints sent with a tight gas limit run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real mint runs out of gas at its sender's limit under EIP-8151; a higher gas limit is a simple
  fix.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7bdd0ce75eefead46328e260abd41c68098bf791'
  name: MemeCardMinterV7
  code: verified
  code_url: https://etherscan.io/address/0x7bdd0ce75eefead46328e260abd41c68098bf791#code
  copies: 3
  family: d61a38b0ceb2e6bd33cfc9e29a49026c
  upgradeable: 'no'
  admin: '0xb228bcc51e5067ee1ec4a373ef74512be6b4912e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 669
impact: liveness
action: Re-estimate the gas limit of mint transactions under EIP-8151 wherever it is set, and leave a margin above
  today's estimate.
evidence_level: executed
checks:
- id: recover
  source: '0x7bdd0ce75eefead46328e260abd41c68098bf791'
  file: src/MemeCardMinterV7.sol
  line: 181
  has: if (ECDSA.recover(digest, signature) != signer) revert InvalidSignature();
  says: mint reverts unless the voucher's ECDSA signer is the stored signer
  for:
  - evidence-1
  - what
- id: buyer-pays
  source: '0x7bdd0ce75eefead46328e260abd41c68098bf791'
  file: src/MemeCardMinterV7.sol
  lines:
  - 167
  - 174
  has: if (msg.value < price) revert InsufficientPayment();
  says: the caller pays the price, and the voucher is bound to the caller as buyer
  for:
  - what
  - whose
- id: buyer-mints
  source: '0x7bdd0ce75eefead46328e260abd41c68098bf791'
  file: src/MemeCardMinterV7.sol
  line: 187
  has: (tokenId, ) = cards.mint(msg.sender, tweetId, uint64(sourceId));
  says: the card is minted to the buyer who calls mint
  for:
  - whose
- id: signer
  call: '0x7bdd0ce75eefead46328e260abd41c68098bf791'
  fn: signer()(address)
  is: '0xf752a4e1a01198932b15a7c805dc1b57063df1e6'
  says: the stored signer at the block
  for:
  - evidence-1
- id: is-minter
  call: '0x63e5d2c01e81b4fd96ad037f5f2c40b11aef64ea'
  fn: isMinter(address)(bool)
  args:
  - '0x7bdd0ce75eefead46328e260abd41c68098bf791'
  is: true
  says: the MemeCards collection still lets this minter mint at the block
  for:
  - what
- id: provider-active
  call: '0xe4dca3067cab2e0dd57420ab176733fbc4eab43f'
  fn: isActive()(bool)
  is: true
  says: the randomness provider mint requires is active at the block
  for:
  - what
- id: all-gas
  source: '0x7bdd0ce75eefead46328e260abd41c68098bf791'
  file: lib/solady/src/utils/ECDSA.sol
  line: 70
  has: staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20)
  says: the recovery forwards all remaining gas to the precompile; no gas amount is fixed in code
  for:
  - action
  - justification
  - what
- id: tight-tx
  tx: '0x11e791fe7528f948c93f2ddfe0a8ab9cd7f2a795097964336bff97970eb4a57f'
  to: '0x7bdd0ce75eefead46328e260abd41c68098bf791'
  ok: true
  says: a real mint to this address that succeeded
  for:
  - evidence-2
- id: tight-today
  replay: '0x11e791fe7528f948c93f2ddfe0a8ab9cd7f2a795097964336bff97970eb4a57f'
  run: today
  ok: true
  says: the replay reproduces the mint's success under today's rules
  for:
  - evidence-2
  - justification
  - what
- id: tight-8151
  replay: '0x11e791fe7528f948c93f2ddfe0a8ab9cd7f2a795097964336bff97970eb4a57f'
  run: eip8151
  ok: false
  says: under EIP-8151 the same mint with its own gas limit fails
  for:
  - action
  - evidence-2
  - justification
  - what
- id: other-8151
  replay: '0xe640d75058eff629821efe35f918020fc76a0777b5c13585df7cd771e6eebeb2'
  run: eip8151
  ok: true
  says: another mint to this address, sent with a higher gas limit, passes under EIP-8151
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7bdd0ce7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: MemeCard minter V7: mint 0x11e791fe (237,711 limit, 3,030 spare) runs out of gas under EIP-8151 at
    its sender''s limit, while a mint with a 3,000,000 limit passes; the signature check forwards all gas and mint
    is open. LOW PQ-18, kept a candidate (no eip8151_more_gas replay). The signer notice is the separate confirmed
    card memecardminterv7-7bdd0ce7-rotate-signer-before-migrating. Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the study's replay of 0x11e791fe reverts under EIP-8151 at its own limit while a mint with a higher limit passes; the recovery forwards all gas"
  claims: "f4f02b2027bea3e03eb7f3a8ab96d47270d0a6c06456ed0768ad3f9f6d82912d"
related: []
---

## What happens

Buyers mint Meme Cards here by paying and sending a voucher the backend signs, checked with ECDSA; the minter is live at the block. Each check costs more under EIP-8151, so a real mint sent with almost no gas margin runs out of gas; another mint with a higher limit passes.

## Evidence

- [mint](https://etherscan.io/address/0x7bdd0ce75eefead46328e260abd41c68098bf791#code) recovers the voucher's signer with ECDSA and reverts unless it is the stored signer.
- [A real mint](https://etherscan.io/tx/0x11e791fe7528f948c93f2ddfe0a8ab9cd7f2a795097964336bff97970eb4a57f) succeeds today and runs out of gas when replayed under EIP-8151 with its own gas limit.

## Reviewer notes

### Mechanism

mint (MemeCardMinterV7.sol lines 157-214) builds the EIP-712 digest of the MintAuthorization with msg.sender as buyer, then ECDSA.recover (Solady, ECDSA.sol line 50 onward) calls the precompile with staticcall(gas(), ...), forwarding all remaining gas, and line 181 reverts InvalidSignature unless the result equals the stored signer. The cost rise under EIP-8151 is therefore paid out of the transaction's own gas: transaction 0x11e791fe... (block 26,400,957) had a gas limit of 237,711 and used 234,681 today; replayed under EIP-8151 it runs out of gas at its limit. Transaction 0xe640d750... (block 26,400,949), the same mint with a 3,000,000 limit, passes under EIP-8151 (254,869 gas against 251,769 today). At the block the minter is allowed in MemeCards (isMinter true), its randomness provider is active, and the signer is 0xf752...1e6 (no code, nonce 0).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a gas amount fixed in code: Solady ECDSA.recover forwards gas() to the precompile (ECDSA.sol line 70), so the contract fixes no gas amount.
- Ruled out: a closed path: at the block MemeCards.isMinter(this) is true and randomnessProvider().isActive() is true, so mint is open.
- Ruled out: a separate migration notice on the same contract: the backend signer 0xf752a4e1a01198932b15a7c805dc1b57063df1e6 (no code, nonce 0) is replaceable by setSigner (lines 295-299), callable by the owner 0xb228bcc51e5067ee1ec4a373ef74512be6b4912e (nonce 19); if that key moves to real code, mints stop until the owner rotates it. That is a rotate-signer-before-migrating notice for the reader to link, not folded here.
- Ruled out: the replay 0xe640d75058eff629821efe35f918020fc76a0777b5c13585df7cd771e6eebeb2 run eip8151_signer_code fails: that is the signer migration effect above, not a gas limit.
- Ruled out: copies: the dossier says 3 addresses share this code but lists none by address; this card covers this address only, which holds 0 USD.

### Questions

- No replay of 0x11e791fe7528f948c93f2ddfe0a8ab9cd7f2a795097964336bff97970eb4a57f with more gas (eip8151_more_gas) is on record; that a higher limit fixes this transaction rests on the recovery forwarding all gas and on another mint passing under EIP-8151 with a 3,000,000 limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
