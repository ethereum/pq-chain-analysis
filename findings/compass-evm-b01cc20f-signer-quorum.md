---
id: compass-evm-b01cc20f-signer-quorum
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
  address: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  name: "Compass_EVM"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb01cc20fe02723d43822819ec57fcbadf31f1537#code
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
  source: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  file: "Compass-EVM.vy"
  line: 105
  has: "return signer == ecrecover(message_digest, sig.v, sig.r, sig.s)"
  says: "each validator signature is recovered with ecrecover and compared with the listed validator"
  for: [evidence-1, what, justification, action]
- id: "check"
  source: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  file: "Compass-EVM.vy"
  lines: [110, 120]
  has: "assert self.verify_signature(consensus.valset.validators[i], hash, sig), \"Invalid Signature\""
  says: "a mismatched signature reverts and matching signatures add validator power"
  for: [evidence-1, what, justification, action]
- id: "threshold"
  source: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  file: "Compass-EVM.vy"
  line: 13
  has: "POWER_THRESHOLD: constant(uint256) = 2_863_311_530"
  says: "the power threshold is 2,863,311,530, two thirds of 2^32"
  for: [what]
- id: "power"
  source: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  file: "Compass-EVM.vy"
  line: 120
  has: "assert cumulative_power >= POWER_THRESHOLD, \"Insufficient Power\""
  says: "signatures below the power threshold revert"
  for: [what]
- id: "checkpoint"
  source: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  file: "Compass-EVM.vy"
  line: 155
  has: "assert self.last_checkpoint == self.make_checkpoint(consensus.valset), \"Incorrect Checkpoint\""
  says: "the supplied validator set must match the stored checkpoint"
  for: [evidence-1]
- id: "update-decl"
  source: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  file: "Compass-EVM.vy"
  lines: [141, 142]
  has: "def update_valset(consensus: Consensus, new_valset: Valset):"
  says: "the caller sends the new validator set to this external function"
  for: [what]
- id: "logic"
  source: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  file: "Compass-EVM.vy"
  lines: [168, 183]
  has: "self.check_validator_signatures(consensus, args_hash)"
  says: "submit_logic_call runs its logic call only after the validator signature check"
  for: [what]
- id: "logic-decl"
  source: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  file: "Compass-EVM.vy"
  lines: [168, 169]
  has: "def submit_logic_call(consensus: Consensus, args: LogicCallArgs, message_id: uint256, deadline: uint256):"
  says: "the caller sends the signed logic call to this external function"
  for: [what]
- id: "batch"
  source: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  file: "Compass-EVM.vy"
  lines: [195, 215]
  has: "def submit_batch(consensus: Consensus, token: address, args: TokenSendArgs, batch_id: uint256, deadline: uint256):"
  says: "the caller sends the signed batch to this external function"
  for: [what]
- id: "batch-pay"
  source: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  file: "Compass-EVM.vy"
  line: 211
  has: "assert ERC20(token).transfer(args.receiver[i], args.amount[i], default_return_value=True), \"Tr fail\""
  says: "a signed batch transfers tokens to the receivers named in it"
  for: [what, whose]
- id: "last"
  tx: "0x7ee25b7ddecd4891e46638d3bceb9f21348c648eafb23e8507a83a181d894098"
  ok: true
  says: "the last call that needed the signatures, in block 19,813,039"
  for: [evidence-2, justification, action]
- id: "name-src"
  source: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  file: "Compass-EVM.vy"
  line: 5
  has: "@title Compass-EVM"
  says: "the verified source titles the contract Compass-EVM; the identifier uses an underscore"
  for: [name]
- id: "deposit"
  source: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  file: "Compass-EVM.vy"
  line: 188
  has: "assert ERC20(token).transferFrom(msg.sender, self, amount, default_return_value=True), \"TF fail\""
  says: "users send their tokens into the bridge"
  for: [whose]
- id: "no-proxy"
  storage: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the implementation slot is empty: this code is not behind a proxy"
  for: [justification, notes]
- id: "no-upgrade"
  selector: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgrade function, so the ECDSA check stays"
  for: [justification, notes]
- id: "v1"
  nonce: "0xa228292447064d5818bbc80b577c91f5212f9355"
  is: 110
  says: "the validator with the most power, 10.1%, has sent 110 transactions"
  for: [notes]
- id: "v2"
  nonce: "0x1ad90db98da083e117d5f62a1673fc0f3a5930ca"
  is: 181
  says: "the second, 5.8%, has sent 181"
  for: [notes]
- id: "pay-any"
  source: "0xb01cc20fe02723d43822819ec57fcbadf31f1537"
  file: "Compass-EVM.vy"
  line: 211
  has: "assert ERC20(token).transfer(args.receiver[i], args.amount[i], default_return_value=True), \"Tr fail\""
  says: "the signed batch sets the receivers and the amounts, with no cap"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader-5284, Grok"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: check_validator_signatures recovers each validator with ecrecover and needs two thirds of the power, submit_batch pays the receivers named in the signed batch, and there is no proxy or upgrade. The other card at this address is PQ-17, a different issue."
  claims: "07fed4f1a37b2a145395f958188480fd36acea207e96f9729cc6d26b6c6f4ed3"
- who: "skylenet:T-01a2b5b1-f0d3-71fc-a293-2720947fe023, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: check_validator_signatures needs ecrecover to return each validator and two thirds of the power; submit_batch pays named receivers; send_token_to_paloma takes deposits; no owner, proxy or setter"
  claims: "7f384d7ef95eeee3849bb21003dc59b89c51d3b1809ab3c6066a55d758277d21"
related:
- compass-evm-b01cc20f-rotate-signer-before-migrating
---

## What happens

This bridge sends the tokens it holds, and makes calls, when validators with two thirds of the power sign with ECDSA. Anyone sends the call. A quantum attacker who derives those keys can take any deposit, and install a validator set of its own.

## Evidence

- The [source](https://etherscan.io/address/0xb01cc20fe02723d43822819ec57fcbadf31f1537#code) requires ecrecover to return each validator of the stored set and two thirds of the power.
- The [last signed call](https://etherscan.io/tx/0x7ee25b7ddecd4891e46638d3bceb9f21348c648eafb23e8507a83a181d894098) was in May 2024.

## Reviewer notes

### Mechanism

check_validator_signatures requires ecrecover to return the validator at each place, adds its power and needs two thirds of 2^32. submit_batch pays tokens and submit_logic_call makes a call on those signatures; update_valset installs a new set on them. None reads the caller. No owner, no pause, no proxy. The last call that needed signatures ran in block 19,813,039 (6 May 2024), from a set of 31 validators; all 31 accounts have sent transactions. The validators can replace each other with update_valset; no function changes the ECDSA check. send_token_to_paloma still takes any user's tokens in. Rated CRITICAL (step 3; the owner's census session, 2026-12-26): a contract that can still take in or release value is rated as if it does. Nobody administers it, and its validators can only replace each other; a payout they sign is not a fix.

### Checks

- eth_getCode at block 26,700,000: 6,309 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xb01cc20fe02723d43822819ec57fcbadf31f1537: verified, name Compass-EVM
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: none of the three functions reads the sender.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: rated CRITICAL in the first draft, HIGH since the lead's ruling on live signers on #5187 (step 3): the way out needs many independent parties.
- 2026-12-25: confirmed for #5284 by siriusthemaster:reader-5284 (Grok). HIGH holds: the code cannot be upgraded, and moving what it holds needs many independent validators, at least 15 of 31.
- 2026-12-26: HIGH to CRITICAL (the owner's census session, 2026-12-26): rated by design, not by what it holds.
