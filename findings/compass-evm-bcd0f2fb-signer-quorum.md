---
id: compass-evm-bcd0f2fb-signer-quorum
format: 2
title: "Compass bridge pays out on forgeable signatures of two thirds of its power"
status: confirmed
severity: CRITICAL
justification: "Forged keys take whatever users send into it; nobody can change the check, and only validators sign payouts."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  name: "CompassEVM"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Take no deposits here; send users to a bridge that checks post-quantum signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  file: "Compass-EVM.vy"
  line: 98
  has: "return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)"
  says: "the signer is recovered with ecrecover and compared with the expected address"
  for: [evidence-1, what, justification, action]
- id: "match"
  source: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  file: "Compass-EVM.vy"
  line: 108
  has: "assert self.verify_signature(consensus.valset.validators[i], hash, sig), \"Invalid Signature\""
  says: "each signature must come from the validator at its index"
  for: [evidence-1, what, justification, action]
- id: "threshold"
  source: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  file: "Compass-EVM.vy"
  lines: [110, 113]
  has: "assert cumulative_power >= POWER_THRESHOLD, \"Insufficient Power\""
  says: "the matched validators must hold POWER_THRESHOLD, two thirds of the power"
  for: [evidence-1, what]
- id: "batch"
  source: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  file: "Compass-EVM.vy"
  lines: [218, 223]
  has: "self._safe_transfer(token, args.receiver[i], args.amount[i])"
  says: "submit_batch sends tokens out after the validator signatures pass"
  for: [what, whose]
- id: "logic"
  source: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  file: "Compass-EVM.vy"
  lines: [169, 171]
  has: "raw_call(args.logic_contract_address, args.payload)"
  says: "submit_logic_call makes an arbitrary call after the validator signatures pass"
  for: [what]
- id: "rotate"
  source: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  file: "Compass-EVM.vy"
  lines: [148, 153]
  has: "self.check_validator_signatures(consensus, new_checkpoint)"
  says: "update_valset installs a new set only when the current validators sign it"
  for: [evidence-2, what]
- id: "anyone"
  source: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  file: "Compass-EVM.vy"
  line: 130
  has: "# Anyone can call this function"
  says: "the code states that anyone may send update_valset; the signed functions check no caller"
  for: [what]
- id: "deposit"
  source: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  file: "Compass-EVM.vy"
  line: 189
  has: "self._safe_transfer_from(token, msg.sender, self, amount)"
  says: "users deposit tokens into the contract to bridge them"
  for: [what, whose]
- id: "cp"
  call: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  fn: "last_checkpoint()(bytes32)"
  is: "0x876460f2029e1f534d49bd440fffb1f0f5cc91eb933f367267974bddd279ea49"
  says: "a validator set checkpoint is stored at the block"
  for: [evidence-2]
- id: "last"
  tx: "0xfbe142aacd4dc1448cb1d6fa06ddacb9b528918b07339b1e6784d5c746c104ef"
  ok: true
  says: "the last call that needed the signatures, in block 18,243,745"
  for: [evidence-3, justification, action]
- id: "title"
  source: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  file: "Compass-EVM.vy"
  line: 3
  has: "@title Compass-EVM"
  says: "the verified source titles the contract Compass-EVM; the identifier drops the hyphen"
  for: [name]
- id: "no-proxy"
  storage: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the implementation slot is empty: this code is not behind a proxy"
  for: [justification, notes]
- id: "no-upgrade"
  selector: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgrade function, so the ECDSA check stays"
  for: [justification, notes]
- id: "signer-1"
  nonce: "0x8bcd6c5b6a76b0c4d381ba0648d4b343215a8ad8"
  is: 9
  says: "validator 0x8bcd6c… has sent 9 transactions from its account"
  for: [notes]
- id: "signer-2"
  nonce: "0xcfa3406843152bbb62d538cf80dfa3aa2b9b9036"
  is: 12
  says: "validator 0xcfa340… has sent 12 transactions from its account"
  for: [notes]
- id: "signer-3"
  nonce: "0x1a77aaec913bef83990f14a50e885d599a1bc0e0"
  is: 9
  says: "validator 0x1a77aa… has sent 9 transactions from its account"
  for: [notes]
- id: "pay-any"
  source: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  file: "Compass-EVM.vy"
  line: 223
  has: "self._safe_transfer(token, args.receiver[i], args.amount[i])"
  says: "the signed batch sets the receivers and the amounts, with no cap"
  for: [justification, action, notes]
- id: "set-three"
  call: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  data: "0x0ffc0bdb00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000380000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000003000000000000000000000000cfa3406843152bbb62d538cf80dfa3aa2b9b90360000000000000000000000008bcd6c5b6a76b0c4d381ba0648d4b343215a8ad80000000000000000000000001a77aaec913bef83990f14a50e885d599a1bc0e000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000076c41523000000000000000000000000000000000000000000000000000000004dd9e04a000000000000000000000000000000000000000000000000000000003b620a910000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Insufficient Power"
  says: "a batch with set 9 of the last signed call (three validators) and no signatures passes the checkpoint and stops only at the power check"
  for: [justification, notes]
- id: "set-two"
  call: "0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00"
  data: "0x0ffc0bdb00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000002e0000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000002000000000000000000000000cfa3406843152bbb62d538cf80dfa3aa2b9b90360000000000000000000000008bcd6c5b6a76b0c4d381ba0648d4b343215a8ad800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000076c41523000000000000000000000000000000000000000000000000000000004dd9e04a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Incorrect Checkpoint"
  says: "the same batch with only the first two of those validators does not match the stored checkpoint"
  for: [justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: check_validator_signatures (98-113) gates submit_batch, which pays any receivers any amounts; the stored checkpoint matches set 9's three validators (set-three passes it, set-two fails)"
  claims: "0946900414e0db96f0fa973fcd7bbfbbe5b07706c22c552702c4eb0f52ba34b4"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: 25 checks pass; payouts and calls need the three-validator ECDSA quorum, update_valset only replaces validators, and the code has no upgrade or owner."
  claims: "edd3fdce700aaea01a44e2a083f9a8189b03f733804f39dc6f9df15f01e098c7"
related:
- compassevm-bcd0f2fb-rotate-signer-before-migrating
---

## What happens

This bridge sends the tokens it holds, and makes calls, when validators with two thirds of the power sign with ECDSA. Any account may send the call. A quantum attacker who derives those keys can take any deposit, and install a validator set of its own.

## Evidence

- The [verified source](https://sourcify.dev/#/lookup/0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00) compares each recovered signer with the validator list and needs two thirds of the power.
- In the [verified source](https://sourcify.dev/#/lookup/0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00), update_valset installs a new set only with the current validators' signatures.
- The [last signed call](https://etherscan.io/tx/0xfbe142aacd4dc1448cb1d6fa06ddacb9b528918b07339b1e6784d5c746c104ef) was in September 2023.

## Reviewer notes

### Mechanism

check_validator_signatures requires ecrecover to return the validator at each place, adds its power and needs two thirds of 2^32. submit_batch pays tokens and submit_logic_call makes a call on those signatures; update_valset installs a new set on them. None reads the caller. No owner, no pause, no proxy. The last call that needed signatures ran in block 18,243,745. The validators can replace each other with update_valset; no function changes the ECDSA check. send_token_to_paloma still takes any user's tokens in. Rated CRITICAL (step 3; the owner's census session, 2026-12-26): a contract that can still take in or release value is rated as if it does. Nobody administers it, and its validators can only replace each other; a payout they sign is not a fix.

### Checks

- eth_getCode at block 26,700,000: 6,776 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xbcd0f2fbbf08d2b91bc515216970cb4304a64e00: verified, name Compass-EVM
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: none of the three functions reads the sender.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: rated CRITICAL in the first draft, MEDIUM since the lead's ruling on live signers on #5187 (step 3): three validators can sign the whole balance out.
- 2026-12-25: read again for #5237 (skylenet): the ruling's question answered: a signed batch pays any receivers any amounts, and the stored set is three live validators; MEDIUM stands.
- 2026-12-26: MEDIUM to CRITICAL (the owner's census session, 2026-12-26): rated by design, not by what it holds.
